/-!
# One gram of tobacco over 2 kg can triple the minimum smuggling fine

Provisions: Customs Act 1960, s 128L(2) and (4).

Assumptions: first offence; the duty can be ascertained; the court imposes a fine rather than jail alone.
Weight in grams, duty and fines in whole dollars. The duty is an input because its rate is not in the Act.
-/
namespace B01_12

/-- s 128L(2)(a) up to 2 kg: 10 times the duty or $5,000, whichever is less, but at least $1,000.
s 128L(4)(a)(i) above 2 kg: 15 times the duty, but at least $1,000. -/
def minFine (grams duty : Nat) : Nat :=
  if grams > 2000 then max (15 * duty) 1000 else max (min (10 * duty) 5000) 1000

/-- s 128L(2)(b) and s 128L(4)(a)(ii): 20 times the duty, or $5,000 ($10,000 above 2 kg) if greater. -/
def maxFine (grams duty : Nat) : Nat :=
  if grams > 2000 then max (20 * duty) 10000 else max (20 * duty) 5000

theorem capped_up_to_2kg (grams duty : Nat) (h : grams ≤ 2000) : minFine grams duty ≤ 5000 := by
  have : ¬ grams > 2000 := by omega
  simp only [minFine, this, ite_false]; omega

theorem one_gram_raises_minimum (duty : Nat) (h : duty ≥ 67) : minFine 2000 duty < minFine 2001 duty := by
  simp only [minFine]; simp; omega

theorem at_least_half_as_much_again (duty : Nat) (h : duty ≥ 100) :
    2 * minFine 2001 duty ≥ 3 * minFine 2000 duty := by
  simp only [minFine]; simp; omega

/-- From $1,000 of duty, the extra gram at least triples the minimum fine. -/
theorem triples (duty : Nat) (h : duty ≥ 1000) : minFine 2001 duty ≥ 3 * minFine 2000 duty := by
  simp only [minFine]; simp; omega

/-- $1,000 of duty: minimum $5,000 at 2,000 g, $15,000 at 2,001 g; the maximum is $20,000 for both. -/
theorem example_numbers :
    minFine 2000 1000 = 5000 ∧ minFine 2001 1000 = 15000 ∧
    maxFine 2000 1000 = 20000 ∧ maxFine 2001 1000 = 20000 := by decide

#print axioms capped_up_to_2kg
#print axioms one_gram_raises_minimum
#print axioms at_least_half_as_much_again
#print axioms triples
#print axioms example_numbers
end B01_12
