/-!
Selling an unapproved banknote T-shirt can mean jail; burning the note, only a fine.
Provisions: Currency Act 1967, s 20(1)(b), (5); s 23(1)(a).
Assumptions: only the Currency Act is applied (s 23(4) keeps the Penal Code available); each course of
conduct is charged as one offence; no IBNS exception applies.
-/
namespace B05_09

inductive Conduct where
  /-- Selling merchandise that shows a note or part of one; size in percent of the original. -/
  | sellPicture (shirts sizePercent : Nat) (permission : Bool)
  /-- Destroying real currency notes of the given total value. -/
  | destroyNotes (value : Nat)

structure Penalty where
  maxFine : Nat
  maxMonths : Nat
deriving DecidableEq

/-- Section 20(1)(b) and (5): "in any size, scale or colour"; $2,000, 3 months, or both.
Section 23(1)(a): $2,000, with no imprisonment. -/
def penalty : Conduct → Penalty
  | .sellPicture shirts _ permission =>
      if shirts = 0 ∨ permission = true then ⟨0, 0⟩ else ⟨2000, 3⟩
  | .destroyNotes value => if value = 0 then ⟨0, 0⟩ else ⟨2000, 0⟩

/-- Selling even one unpermitted picture, at any size, risks more jail than destroying any
amount of real money, and never a smaller maximum fine. -/
theorem picture_worse_than_money (shirts size value : Nat) (h : 0 < shirts) :
    (penalty (.destroyNotes value)).maxMonths < (penalty (.sellPicture shirts size false)).maxMonths ∧
    (penalty (.destroyNotes value)).maxFine ≤ (penalty (.sellPicture shirts size false)).maxFine := by
  have h0 : shirts ≠ 0 := by omega
  by_cases hv : value = 0 <;> simp [penalty, h0, hv]

/-- One T-shirt with a giant note against $1,000 of real notes burnt. -/
theorem one_shirt_against_1000 :
    penalty (.sellPicture 1 500 false) = ⟨2000, 3⟩ ∧ penalty (.destroyNotes 1000) = ⟨2000, 0⟩ := by
  decide

#print axioms picture_worse_than_money
#print axioms one_shirt_against_1000
end B05_09
