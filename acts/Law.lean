import Lean.Elab.Term
/-!
# How an Act is written down here

A provision is named the way a lawyer cites it: `10(2)(a)`, `Sch1:7(2)`, `Sch2:Art5(1)`, `Part3Div2`.
Inside Lean the name is the number whose base-256 digits are its ASCII characters, so two names are
equal exactly when the numbers are, and the kernel compares them in one step.

* `Table`: every provision of one Act, as a search tree.
* `Ref`: one cross-reference: the provision it is `at`, and the provision it `cites`.
* `Checked own target refs missing`: every reference stands in a real provision of `own` and cites a
  real provision of `target`, except those in `missing`; and every one of those truly is absent.

`table%`, `refs%`, `list%` and `aside%` only turn printed text into this data. They print each name back
and stop if it differs from what was read. Nothing about them is trusted by the theorems, which are
about the resulting data and are checked by the kernel.
-/
namespace Law

inductive Tree (α : Type) where
  | nil : Tree α
  | node (l : Tree α) (v : α) (r : Tree α) : Tree α

abbrev Table := Tree Nat

structure Ref where
  «at» : Nat
  cites : Nat

/-- Why a reference is not looked up in a table. -/
inductive Why where
  | earlierVersion | earlierLaw | notHeld | amendingAct | foreignLaw | treaty | subsidiary
  | otherDocument | unusedNumber
  | quotedText | unclearAct | treatyNumbering | severalDivisions | scheduleSubsection
  | noAntecedent | otherPart | noSchedule | unreadable | brokenTable

/-- A reference that points outside the tables (`true`), or whose words do not settle a target (`false`). -/
structure Aside where
  «at» : Nat
  why : Why

namespace Tree
variable {α : Type}

inductive Mem (a : α) : Tree α → Prop where
  | here {l r} : Mem a (node l a r)
  | left {l v r} : Mem a l → Mem a (node l v r)
  | right {l v r} : Mem a r → Mem a (node l v r)

instance : Membership α (Tree α) := ⟨fun t a => Mem a t⟩

noncomputable def all (p : α → Bool) (t : Tree α) : Bool :=
  Tree.rec (motive := fun _ => Bool) true (fun _ v _ a b => Bool.rec false (Bool.rec false b a) (p v)) t

noncomputable def any (p : α → Bool) (t : Tree α) : Bool :=
  Tree.rec (motive := fun _ => Bool) false (fun _ v _ a b => Bool.rec (Bool.rec b true a) true (p v)) t

noncomputable def size (t : Tree α) : Nat :=
  Tree.rec (motive := fun _ => Nat) 0 (fun _ _ _ a b => Nat.succ (Nat.add a b)) t

theorem all_iff {p : α → Bool} {t : Tree α} : t.all p = true → ∀ a ∈ t, p a = true := by
  induction t with
  | nil => intro _ a h; cases h
  | node l v r hl hr =>
    intro h a ha
    have e : (node l v r).all p = Bool.rec false (Bool.rec false (r.all p) (l.all p)) (p v) := rfl
    rw [e] at h
    cases hv : p v <;> cases hc : l.all p <;> simp only [hv, hc] at h
    · exact absurd h (by decide)
    · exact absurd h (by decide)
    · exact absurd h (by decide)
    · cases ha with
      | here => exact hv
      | left m => exact hl hc a m
      | right m => exact hr h a m

theorem any_mem {p : α → Bool} {t : Tree α} : t.any p = true → ∃ a, a ∈ t ∧ p a = true := by
  induction t with
  | nil => intro h; exact Bool.noConfusion (show false = true from h)
  | node l v r hl hr =>
    intro h
    have e : (node l v r).any p = Bool.rec (Bool.rec (r.any p) true (l.any p)) true (p v) := rfl
    rw [e] at h
    cases hv : p v <;> cases hc : l.any p <;> simp only [hv, hc] at h
    · obtain ⟨a, m, q⟩ := hr h; exact ⟨a, .right m, q⟩
    · obtain ⟨a, m, q⟩ := hl hc; exact ⟨a, .left m, q⟩
    · exact ⟨v, .here, hv⟩
    · exact ⟨v, .here, hv⟩

end Tree

/-- Binary search. -/
noncomputable def has (t : Table) (k : Nat) : Bool :=
  Tree.rec (motive := fun _ => Bool) false
    (fun _ v _ a b => Bool.rec (Bool.rec b a (Nat.ble k v)) true (Nat.beq k v)) t

/-- Names are in order, strictly between `lo` and `hi`; so no name is listed twice. -/
noncomputable def ordered (t : Table) : Nat → Nat → Bool :=
  Tree.rec (motive := fun _ => Nat → Nat → Bool) (fun _ _ => true)
    (fun _ v _ a b lo hi =>
      Bool.rec false (Bool.rec false (Bool.rec false (b v hi) (a lo v)) (Nat.ble (Nat.succ v) hi))
        (Nat.ble (Nat.succ lo) v)) t

def top : Nat := 2 ^ 512
def Sorted (t : Table) : Prop := ordered t 0 top = true

theorem mem_of_has {t : Table} {k : Nat} : has t k = true → k ∈ t := by
  induction t with
  | nil => intro h; exact Bool.noConfusion (show false = true from h)
  | node l v r hl hr =>
    intro h
    have e : has (.node l v r) k = Bool.rec (Bool.rec (has r k) (has l k) (Nat.ble k v)) true (Nat.beq k v) := rfl
    rw [e] at h
    cases hb : Nat.beq k v
    · cases hc : Nat.ble k v <;> simp only [hb, hc] at h
      · exact .right (hr h)
      · exact .left (hl h)
    · have := Nat.eq_of_beq_eq_true hb; subst this; exact .here

theorem ordered_node {l r : Table} {v lo hi : Nat} (h : ordered (.node l v r) lo hi = true) :
    lo < v ∧ v < hi ∧ ordered l lo v = true ∧ ordered r v hi = true := by
  have e : ordered (.node l v r) lo hi =
    Bool.rec false (Bool.rec false (Bool.rec false (ordered r v hi) (ordered l lo v)) (Nat.ble (Nat.succ v) hi))
        (Nat.ble (Nat.succ lo) v) := rfl
  rw [e] at h
  cases h1 : Nat.ble (Nat.succ lo) v <;> cases h2 : Nat.ble (Nat.succ v) hi <;>
    cases h3 : ordered l lo v <;> simp only [h1, h2, h3] at h <;>
    first
      | exact absurd h (by decide)
      | exact ⟨Nat.le_of_ble_eq_true h1, Nat.le_of_ble_eq_true h2, rfl, h⟩

theorem between {t : Table} : ∀ {lo hi : Nat}, ordered t lo hi = true → ∀ k ∈ t, lo < k ∧ k < hi := by
  induction t with
  | nil => intro _ _ _ k h; cases h
  | node l v r hl hr =>
    intro lo hi h k hk
    obtain ⟨a, b, c, d⟩ := ordered_node h
    cases hk with
    | here => exact ⟨a, b⟩
    | left m => exact ⟨(hl c k m).1, Nat.lt_trans (hl c k m).2 b⟩
    | right m => exact ⟨Nat.lt_trans a (hr d k m).1, (hr d k m).2⟩

theorem has_of_mem {t : Table} {k : Nat} : ∀ {lo hi : Nat}, ordered t lo hi = true → k ∈ t → has t k = true := by
  induction t with
  | nil => intro _ _ _ h; cases h
  | node l v r hl hr =>
    intro lo hi h hk
    obtain ⟨_, _, c, d⟩ := ordered_node h
    have e : has (.node l v r) k = Bool.rec (Bool.rec (has r k) (has l k) (Nat.ble k v)) true (Nat.beq k v) := rfl
    rw [e]
    cases hb : Nat.beq k v
    · cases hk with
      | here => rw [Nat.beq_refl] at hb; exact absurd hb (by decide)
      | left m =>
        have : Nat.ble k v = true := Nat.ble_eq_true_of_le (Nat.le_of_lt (between c k m).2)
        simp only [this]; exact hl c m
      | right m =>
        have lt := (between d k m).1
        cases hc : Nat.ble k v
        · exact hr d m
        · exact absurd (Nat.le_of_ble_eq_true hc) (Nat.not_le_of_lt lt)
    · rfl

noncomputable def sameRef (a b : Ref) : Bool := Bool.rec false (Nat.beq a.cites b.cites) (Nat.beq a.at b.at)

theorem eq_of_sameRef {a b : Ref} (h : sameRef a b = true) : a = b := by
  cases a with | mk a1 a2 => cases b with | mk b1 b2 =>
  have e : sameRef ⟨a1, a2⟩ ⟨b1, b2⟩ = Bool.rec false (Nat.beq a2 b2) (Nat.beq a1 b1) := rfl
  rw [e] at h
  cases h1 : Nat.beq a1 b1 <;> simp only [h1] at h
  · exact absurd h (by decide)
  · rw [Nat.eq_of_beq_eq_true h1, Nat.eq_of_beq_eq_true h]

/-- What is proved about the references from one Act (`own`) to one Act (`target`, often the same). -/
def Checked (own target : Table) (refs missing : Tree Ref) : Prop :=
  (∀ r ∈ refs, r.at ∈ own ∧ (r.cites ∈ target ∨ r ∈ missing)) ∧
  (∀ r ∈ missing, r ∈ refs ∧ ¬ r.cites ∈ target)

noncomputable def check (own target : Table) (refs missing : Tree Ref) : Bool :=
  Bool.rec false
    (missing.all fun r => Bool.rec false (refs.any (sameRef r)) (Bool.rec true false (has target r.cites)))
    (refs.all fun r => Bool.rec false
      (Bool.rec (missing.any (sameRef r)) true (has target r.cites)) (has own r.at))

theorem checked {own target : Table} {refs missing : Tree Ref} (s : Sorted target)
    (h : check own target refs missing = true) : Checked own target refs missing := by
  unfold check at h
  cases h1 : refs.all (fun r => Bool.rec false
      (Bool.rec (missing.any (sameRef r)) true (has target r.cites)) (has own r.at)) <;> simp only [h1] at h
  · exact absurd h (by decide)
  refine ⟨fun r hr => ?_, fun r hr => ?_⟩
  · have q := Tree.all_iff h1 r hr
    cases ho : has own r.at <;> simp only [ho] at q
    · exact absurd q (by decide)
    refine ⟨mem_of_has ho, ?_⟩
    cases ht : has target r.cites <;> simp only [ht] at q
    · obtain ⟨a, m, e⟩ := Tree.any_mem q
      rw [eq_of_sameRef e]; exact .inr m
    · exact .inl (mem_of_has ht)
  · have q := Tree.all_iff h r hr
    cases ht : has target r.cites <;> simp only [ht] at q
    · obtain ⟨a, m, e⟩ := Tree.any_mem q
      refine ⟨by rw [eq_of_sameRef e]; exact m, fun hm => ?_⟩
      have := has_of_mem s hm
      rw [ht] at this; exact absurd this (by decide)
    · exact absurd q (by decide)

/-- Every aside stands in a real provision of the Act. -/
def Placed (own : Table) (asides : Tree Aside) : Prop := ∀ a ∈ asides, a.at ∈ own

theorem placed {own : Table} {asides : Tree Aside} (h : asides.all (fun a => has own a.at) = true) :
    Placed own asides := fun a ha => mem_of_has (Tree.all_iff h a ha)

/-- A named list of provisions printed as deleted, none of which is in the table. -/
theorem absent {t : Table} {gone : Tree Nat} (s : Sorted t)
    (h : gone.all (fun k => Bool.rec true false (has t k)) = true) : ∀ k ∈ gone, ¬ k ∈ t := fun k hk hm => by
  have q := Tree.all_iff h k hk
  rw [has_of_mem s hm] at q; exact absurd q (by decide)

/-- provisions, references looked up, of which missing, asides pointing outside, asides unclear -/
structure Counts where
  provisions : Nat
  looked : Nat
  missing : Nat
  outside : Nat
  unclear : Nat
  deriving DecidableEq

def Counts.add (a b : Counts) : Counts :=
  ⟨Nat.add a.1 b.1, Nat.add a.2 b.2, Nat.add a.3 b.3, Nat.add a.4 b.4, Nat.add a.5 b.5⟩

/-! ## Reading the printed text -/
open Lean Elab Term Meta

def encode (s : String) : Nat := s.toUTF8.foldl (fun n b => n * 256 + b.toNat) 0
partial def decode (n : Nat) (acc : List Char := []) : String :=
  if n = 0 then String.ofList acc else decode (n / 256) (Char.ofNat (n % 256) :: acc)

def name (s : String) : MetaM Expr := do
  let n := encode s
  unless decode n = s && s.length > 0 && s.length < 64 do throwError "not a provision name: '{s}'"
  return mkRawNatLit n

partial def build (ty : Expr) (xs : Array Expr) (lo hi : Nat) : Expr :=
  if lo ≥ hi then mkApp (mkConst ``Tree.nil) ty
  else
    let m := (lo + hi) / 2
    mkApp4 (mkConst ``Tree.node) ty (build ty xs lo m) xs[m]! (build ty xs (m + 1) hi)

def lines (s : String) : Array (Array String) :=
  ((s.splitOn "\n").filterMap fun l =>
    let l := l.trimAscii.toString
    if l.isEmpty then none else some (((l.splitOn " | ").map fun x => x.trimAscii.toString).toArray)).toArray

/-- Provision names separated by spaces and line breaks, in any order; the tree holds them in order. -/
elab "table% " s:str : term => do
  let ws := ((s.getString.split (·.isWhitespace)).toList.map (·.toString)).filter (· ≠ "")
  let ks := (ws.toArray.map fun w => (encode w, w)).qsort (·.1 < ·.1)
  let es ← ks.mapM fun k => name k.2
  return build (mkConst ``Nat) es 0 es.size

/-- One reference a line: `where it stands | the words used | what it cites`, then any remark. -/
elab "refs% " s:str : term => do
  let es ← (lines s.getString).mapM fun (l : Array String) => do
    if l.size < 3 then throwError "expected `at | words | cites`: {l}"
    return mkApp2 (mkConst ``Ref.mk) (← name l[0]!) (← name l[2]!)
  return build (mkConst ``Ref) es 0 es.size

/-- One reference a line: `where it stands | the words used | why it is not looked up`. -/
elab "aside% " s:str : term => do
  let es ← (lines s.getString).mapM fun (l : Array String) => do
    if l.size < 3 then throwError "expected `at | words | why`: {l}"
    let c := (``Why).str l[2]!
    unless (← getEnv).contains c do throwError "unknown reason {l[2]!}"
    return mkApp2 (mkConst ``Aside.mk) (← name l[0]!) (mkConst c)
  return build (mkConst ``Aside) es 0 es.size

end Law
