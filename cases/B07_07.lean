/-!
# As written, e-wallets of up to $1,000 can escape a total cap with new emails

Provisions: Payment Services Act 2019, s 24(1)(a), (1)(c)(i), (2)(a) and (5).

Assumptions: one user and one major payment institution, which chooses to use the exclusion; no licence
condition or notice limits the number of accounts. The cap is prescribed outside the Act, so it is a variable
here; $5,000 is only an illustration. Identifiers (emails, phone numbers) are modelled as numbers.
-/
namespace B07_07

structure Account where
  balance : Nat
  identifier : Nat

/-- s 24(5): "small personal payment account". -/
def isSmall (a : Account) : Bool := decide (a.balance ≤ 1000)

/-- s 24(2)(a): small, and no other account of this user has the same unique customer identifier. -/
def excludable (all : List Account) (a : Account) : Bool :=
  isSmall a && decide ((all.map Account.identifier).count a.identifier = 1)

/-- The money the user really holds with the institution. -/
def total (all : List Account) : Nat := (all.map Account.balance).sum

/-- s 24(1)(c)(i) as computed under s 24(2)(a). -/
def countedTotal (all : List Account) : Nat :=
  total (all.filter (fun a => !excludable all a))

/-- s 24(1)(a) and (1)(c)(i): each account and the counted total stay within the cap. -/
def WithinCap (cap : Nat) (all : List Account) : Prop :=
  (∀ a ∈ all, a.balance ≤ cap) ∧ countedTotal all ≤ cap

instance (cap : Nat) (all : List Account) : Decidable (WithinCap cap all) := by
  unfold WithinCap; infer_instance

/-- One account filled to the cap, plus `n` accounts of $1,000, each under its own identifier. -/
def wallets (cap n : Nat) : List Account :=
  ⟨cap, 0⟩ :: (List.range n).map (fun i => ⟨1000, i + 1⟩)

theorem identifiers (cap n : Nat) :
    (wallets cap n).map Account.identifier = List.range (n + 1) := by
  rw [List.range_succ_eq_map]
  simp [wallets, Function.comp_def]

theorem extra_excluded (cap n i : Nat) (h : i < n) :
    excludable (wallets cap n) ⟨1000, i + 1⟩ = true := by
  have hc : (List.range (n + 1)).count (i + 1) = 1 := by
    have hle := List.nodup_iff_count.mp (List.nodup_range (n := n + 1)) (i + 1)
    have hpos : 0 < (List.range (n + 1)).count (i + 1) :=
      List.count_pos_iff.mpr (List.mem_range.mpr (by omega))
    omega
  simp [excludable, isSmall, identifiers, hc]

theorem total_wallets (cap n : Nat) : total (wallets cap n) = cap + n * 1000 := by
  have h : ∀ n : Nat, ((List.range n).map (fun _ => 1000)).sum = n * 1000 := by
    intro n
    induction n with
    | zero => simp
    | succ k ih => rw [List.range_succ, List.map_append, List.sum_append, ih]; simp; omega
  simp [total, wallets, Function.comp_def, h]

theorem counted_wallets (cap n : Nat) : countedTotal (wallets cap n) ≤ cap := by
  have hnil : ((List.range n).map (fun i => (⟨1000, i + 1⟩ : Account))).filter
      (fun a => !excludable (wallets cap n) a) = [] := by
    rw [List.filter_eq_nil_iff]
    intro a ha
    obtain ⟨i, hi, rfl⟩ := List.mem_map.mp ha
    simp [extra_excluded cap n i (List.mem_range.mp hi)]
  have hsplit : (wallets cap n).filter (fun a => !excludable (wallets cap n) a) =
      ([⟨cap, 0⟩] : List Account).filter (fun a => !excludable (wallets cap n) a) := by
    conv => lhs; rw [show wallets cap n = [⟨cap, 0⟩] ++
      (List.range n).map (fun i => (⟨1000, i + 1⟩ : Account)) from rfl]
    rw [List.filter_append]
    have := hnil
    simp only [wallets, List.cons_append, List.nil_append] at *
    rw [this]; simp
  unfold countedTotal
  rw [hsplit]
  cases h : excludable (wallets cap n) ⟨cap, 0⟩ <;> simp [h, total]

/-- For every cap of at least $1,000 and every amount, one user can lawfully hold more than that amount. -/
theorem no_real_limit (cap amount : Nat) (hcap : 1000 ≤ cap) :
    ∃ all, WithinCap cap all ∧ total all > amount := by
  refine ⟨wallets cap (amount + 1), ⟨?_, counted_wallets cap _⟩, ?_⟩
  · intro a ha
    simp only [wallets, List.mem_cons, List.mem_map] at ha
    rcases ha with rfl | ⟨i, _, rfl⟩
    · exact Nat.le_refl _
    · exact hcap
  · rw [total_wallets]; omega

/-- Illustrative cap $5,000: $15,000 in two accounts breaks it, $15,000 in eleven accounts does not,
and raising the ten small accounts to $1,001 breaks it again. -/
theorem fifteen_thousand_two_ways :
    total [⟨7500, 0⟩, ⟨7500, 1⟩] = 15000 ∧ ¬ WithinCap 5000 [⟨7500, 0⟩, ⟨7500, 1⟩] ∧
    total (wallets 5000 10) = 15000 ∧ WithinCap 5000 (wallets 5000 10) ∧
    ¬ WithinCap 5000 (⟨5000, 0⟩ :: (List.range 10).map (fun i => ⟨1001, i + 1⟩)) := by decide

#print axioms no_real_limit
#print axioms fifteen_thousand_two_ways
end B07_07
