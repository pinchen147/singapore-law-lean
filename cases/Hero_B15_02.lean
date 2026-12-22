/-!
# The kidney diagram: B15_02 with the fines added

Provisions: Human Organ Transplant Act 1987, s 13(2), (3)(a) and the penalty of s 13(3).
Assumptions: those of B15_02. The buyer pays a living donor who is somebody else.
-/
namespace Hero_B15_02

/-- Who receives the kidney. -/
inductive Recipient
  | buyer | child | spouse | friend
  deriving DecidableEq

/-- A maximum penalty: jail in months and a fine in dollars. -/
structure Penalty where
  jail : Nat
  fine : Nat
  deriving DecidableEq

/-- s 13(3)(a) spares only an organ "for the purpose of transplantation to his or her body", the buyer's. -/
def penalty (r : Recipient) : Penalty :=
  if r = .buyer then ⟨12, 10000⟩ else ⟨120, 100000⟩

theorem heavier_iff_for_another (r : Recipient) : penalty r = ⟨120, 100000⟩ ↔ r ≠ .buyer := by
  cases r <;> decide

theorem ten_times_for_anyone_else (r : Recipient) (h : r ≠ .buyer) :
    (penalty r).jail = 10 * (penalty .buyer).jail ∧ (penalty r).fine = 10 * (penalty .buyer).fine := by
  cases r <;> first | exact absurd rfl h | decide

#print axioms heavier_iff_for_another
#print axioms ten_times_for_anyone_else
end Hero_B15_02
