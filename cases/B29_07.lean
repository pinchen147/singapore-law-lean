/-!
# A trap that could kill people carries a lower maximum than trapping protected wildlife

Provisions: Wildlife Act 1965, ss 5C(1), 5C(3) and 7(1), (3).
Assumptions: no written approval and no exemption; first offence; not in the course of an
animal-related business; only this Act is counted and the highest single offence is compared.
Fines are in whole dollars and jail terms in months.
-/
namespace B29_07

inductive Catch | nothing | ordinary | protectedWildlife

structure Trapping where
  /-- s 7(1): the device is likely to endanger human life or cause grievous hurt. -/
  dangerousToPeople : Bool
  caught : Catch

/-- s 5C(3): (a) protected wildlife; (b)(ii)(A) any other wildlife, first offence. -/
def s5C : Catch → Nat × Nat
  | .nothing => (0, 0)
  | .ordinary => (10000, 6)
  | .protectedWildlife => (50000, 24)

/-- s 7(3): setting the device, whether or not anything is caught. -/
def s7 (t : Trapping) : Nat × Nat := if t.dangerousToPeople then (20000, 12) else (0, 0)

def maxFine (t : Trapping) : Nat := max (s5C t.caught).1 (s7 t).1
def maxMonths (t : Trapping) : Nat := max (s5C t.caught).2 (s7 t).2

theorem protected_catch_dominates (t : Trapping) (d : Bool) (h : ¬ t.caught = .protectedWildlife) :
    maxFine t < maxFine ⟨d, .protectedWildlife⟩ ∧
    2 * maxMonths t ≤ maxMonths ⟨d, .protectedWildlife⟩ := by
  obtain ⟨p, c⟩ := t
  cases c <;> cases p <;> cases d <;> simp_all [maxFine, maxMonths, s5C, s7]

/-- Once protected wildlife is trapped, danger to people adds nothing to the maximum. -/
theorem human_danger_adds_nothing :
    maxFine ⟨true, .protectedWildlife⟩ = maxFine ⟨false, .protectedWildlife⟩ ∧
    maxMonths ⟨true, .protectedWildlife⟩ = maxMonths ⟨false, .protectedWildlife⟩ := by decide

theorem example_spring_gun_and_net :
    (maxFine ⟨true, .nothing⟩, maxMonths ⟨true, .nothing⟩) = (20000, 12) ∧
    (maxFine ⟨false, .protectedWildlife⟩, maxMonths ⟨false, .protectedWildlife⟩) = (50000, 24) := by
  decide

#print axioms protected_catch_dominates
#print axioms human_danger_adds_nothing
#print axioms example_spring_gun_and_net
end B29_07
