/-!
# A special copyright rule for older recordings that, as written, changes no result

Provision: Copyright Act 2021, s 122(1), (2) and (3).

Assumptions: a recording is not published before the year it is made; the year it is made is the year its
making was completed. Copyright ends at the end of the year given.
-/
namespace B11_12

/-- s 122(1): the ordinary rule. -/
def ordinary (made published : Nat) : Nat :=
  if made ≤ published ∧ published ≤ made + 50 then published + 70 else made + 70

/-- s 122(2): the special rule for recordings first published on or before 31 December 2022. -/
def special (published : Nat) : Nat := published + 70

/-- s 122(3) keeps out recordings completed before 10 April 1987, so `made` is 1987 or later.
For every recording the special rule reaches, it gives the ordinary answer. -/
theorem never_matters (made published : Nat) (h3 : 1987 ≤ made) (h2 : published ≤ 2022)
    (order : made ≤ published) : special published = ordinary made published := by
  have : published ≤ made + 50 := by omega
  simp [special, ordinary, order, this]

/-- It would matter only for a recording published more than 50 years after it was made. -/
theorem matters_iff (made published : Nat) (order : made ≤ published) :
    special published ≠ ordinary made published ↔ made + 50 < published := by
  simp only [special, ordinary]; split <;> omega

/-- The first year in which a recording covered by s 122 could be that late is 2038. -/
theorem not_before_2038 (made published : Nat) (h3 : 1987 ≤ made) (h : made + 50 < published) :
    2038 ≤ published := by omega

#print axioms never_matters
#print axioms matters_iff
#print axioms not_before_2038

end B11_12
