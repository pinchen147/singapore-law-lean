/-!
# Read literally, a pawnshop that pays a loan by bank transfer commits an offence

Pawnbrokers Act 2015, ss 4, 43, 46 and 72(2). Currency Act 1967, ss 13, 18 and 29.
The Act applies, no waiver applies, and "legal tender" has its Currency Act meaning.
Amounts are in cents. The two predicates identify usable notes and coins by face value.
These are current, issued or deemed issued by the Authority, have not been illegally
dealt with and are not subject to an applicable written refusal.
-/
namespace B06_10

structure Currency where
  note : Nat → Prop
  coin : Nat → Prop

/-- A notes component lists the face value of each note actually tendered. -/
inductive Part where
  | notes (faces : List Nat)
  | coins (face count : Nat)
  | bankTransfer (cents : Nat)

def value : Part → Nat
  | .notes faces => faces.sum
  | .coins f n => f * n
  | .bankTransfer c => c

def total (ps : List Part) : Nat := (ps.map value).sum

def ValidPart (money : Currency) (p : Part) : Prop :=
  0 < value p ∧ match p with
    | .notes faces => ∀ f ∈ faces, 0 < f ∧ money.note f
    | .coins f _ => 0 < f ∧ money.coin f
    | .bankTransfer _ => True

def Valid (money : Currency) (ps : List Part) : Prop :=
  0 < total ps ∧ ∀ p ∈ ps, ValidPart money p

/-- Count each denomination across the entire payment, even if split into batches. -/
def coinCount (f : Nat) : List Part → Nat
  | [] => 0
  | .coins g n :: ps => (if g = f then n else 0) + coinCount f ps
  | _ :: ps => coinCount f ps

def withinLimit (f : Nat) (ps : List Part) : Prop :=
  f * coinCount f ps ≤ 20 * f

/-- On valid inputs, s 72(2) read literally with Currency Act s 13. -/
def Offence (money : Currency) (ps : List Part) : Prop :=
  Valid money ps ∧ ((∃ c, Part.bankTransfer c ∈ ps) ∨
    (∃ f, 0 < f ∧ money.coin f ∧ ¬ withinLimit f ps))

theorem any_transfer_is_offence (money : Currency) (ps : List Part) (c : Nat)
    (valid : Valid money ps) (h : Part.bankTransfer c ∈ ps) :
    0 < c ∧ Offence money ps :=
  ⟨(valid.2 _ h).1, valid, Or.inl ⟨c, h⟩⟩

def PayableInNotes (money : Currency) (c : Nat) : Prop :=
  ∃ faces : List Nat, faces.sum = c ∧ ∀ f ∈ faces, 0 < f ∧ money.note f

theorem same_amount_two_results (money : Currency) (c : Nat) (pos : 0 < c)
    (payable : PayableInNotes money c) :
    (∃ faces, total [.notes faces] = c ∧ Valid money [.notes faces] ∧
      ¬ Offence money [.notes faces]) ∧
    (total [.bankTransfer c] = c ∧ Offence money [.bankTransfer c]) := by
  obtain ⟨faces, sum, good⟩ := payable
  constructor
  · refine ⟨faces, by simp [total, value, sum], ?_, ?_⟩
    · simp [Valid, ValidPart, total, value, sum, pos]
      exact good
    · rintro ⟨_, ⟨v, hv⟩ | ⟨f, _, _, over⟩⟩
      · simp at hv
      · exact over (by simp [withinLimit, coinCount])
  · have valid : Valid money [.bankTransfer c] := by
      simp [Valid, ValidPart, total, value, pos]
    exact ⟨by simp [total, value], (any_transfer_is_offence money _ c valid (by simp)).2⟩

theorem twenty_coin_limit (f : Nat) (ps : List Part) (hf : 0 < f) :
    withinLimit f ps ↔ coinCount f ps ≤ 20 := by
  unfold withinLimit
  rw [Nat.mul_comm f]
  exact Nat.mul_le_mul_right_iff hf

theorem split_coins (money : Currency) (issued : money.coin 50) :
    Offence money [.coins 50 20, .coins 50 1] := by
  refine ⟨?_, Or.inr ⟨50, by decide, issued, by simp [withinLimit, coinCount]⟩⟩
  simp [Valid, ValidPart, total, value, issued]

#print axioms any_transfer_is_offence
#print axioms same_amount_two_results
#print axioms twenty_coin_limit
#print axioms split_coins
end B06_10
