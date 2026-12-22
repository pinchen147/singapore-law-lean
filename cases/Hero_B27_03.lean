/-!
# The letters diagram: B27_03 with the maximum penalty added

Provisions: Postal Services Act 1999, ss 5(1)(a), 33(a), 52.
Assumptions: those of B27_03, on the reading that lets an unpaid friend use the exception in s 5(1)(a).
-/
namespace Hero_B27_03

/-- A maximum penalty: jail in months and a fine in dollars. -/
structure Penalty where
  jail : Nat
  fine : Nat
  deriving DecidableEq

/-- s 5(1)(a): letters not exceeding 3 in number, carried without reward. -/
def excepted (letters : Nat) : Bool := letters ≤ 3

/-- s 33(a): an unpaid friend without a licence conveys a letter outside the exception. -/
def offence (letters : Nat) : Bool := 0 < letters && !excepted letters

/-- s 52, the general penalty. -/
def penalty (letters : Nat) : Penalty := if offence letters then ⟨36, 10000⟩ else ⟨0, 0⟩

theorem offence_iff (n : Nat) : offence n = true ↔ 4 ≤ n := by
  simp [offence, excepted]; omega

theorem jail_iff (n : Nat) : 0 < (penalty n).jail ↔ 4 ≤ n := by
  rw [← offence_iff]; unfold penalty; split <;> simp_all

#print axioms offence_iff
#print axioms jail_iff
end Hero_B27_03
