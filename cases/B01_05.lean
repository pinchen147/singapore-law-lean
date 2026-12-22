/-!
# Overclaiming $1 of customs refund can bring a $3 million fine

Provisions: Customs Act 1960, s 134 (drawback) and s 128L(2)(b) (evasion); Interpretation Act 1965, s 41.

Assumptions: the figures are ceilings (Interpretation Act s 41); the evader is a first offender, no tobacco is
involved and the duty can be ascertained. Whole dollars.
-/
namespace B01_05

/-- s 134: a claim above what is due risks 3 times the value of the goods or $5,000, whichever is greater. -/
def refundFine (value due claimed : Nat) : Nat := if claimed > due then max (3 * value) 5000 else 0

/-- s 128L(2)(b): evading `duty` risks 20 times the duty or $5,000, whichever is greater. -/
def evasionFine (duty : Nat) : Nat := max (20 * duty) 5000

theorem size_of_overclaim_is_irrelevant (value due extra1 extra2 : Nat) (h1 : extra1 > 0) (h2 : extra2 > 0) :
    refundFine value due (due + extra1) = refundFine value due (due + extra2) := by
  simp [refundFine, h1, h2]

theorem one_dollar_overclaim_can_beat_evasion (value due duty : Nat) (h : 3 * value > 20 * duty)
    (hv : 3 * value > 5000) : refundFine value due (due + 1) > evasionFine duty := by
  have : due + 1 > due := by omega
  simp only [refundFine, evasionFine, this, ite_true]; omega

/-- Goods worth $1,000,000 and a $1 overclaim: $3,000,000. Evading $1,000 of duty: $20,000. 150 times. -/
theorem example_numbers :
    refundFine 1000000 50000 50001 = 3000000 ∧ evasionFine 1000 = 20000 ∧
    refundFine 1000000 50000 50001 = 150 * evasionFine 1000 := by decide

#print axioms size_of_overclaim_is_irrelevant
#print axioms one_dollar_overclaim_can_beat_evasion
#print axioms example_numbers
end B01_05
