/-!
# One classroom copying rule: 5 pages from a 500-page book, 25 from 501

Provision: Copyright Act 2021, s 197(2)(c)(i) and (ii).

Assumptions: only the s 197 permission is used and its other conditions are met (course of education,
premises or network, nothing copied from the work in the previous 14 days). Whole pages of a paged
edition. Other permissions, such as s 198 and fair use, are not modelled.
-/
namespace B11_05

/-- s 197(2)(c): `k` pages from an edition of `pages` pages do not exceed the limit. -/
def allowed (pages k : Nat) : Prop :=
  if pages ≤ 500 then k ≤ 5 else 100 * k ≤ 5 * pages

/-- Every edition of 500 pages or less has the same limit: 5 pages. -/
theorem up_to_500 (pages k : Nat) (h : pages ≤ 500) : allowed pages k ↔ k ≤ 5 := by
  simp [allowed, h]

/-- Every longer edition allows at least 25 pages. -/
theorem above_500 (pages : Nat) (h : 500 < pages) : allowed pages 25 := by
  have : ¬ pages ≤ 500 := by omega
  simp only [allowed, this, ite_false]; omega

/-- The jump: at 500 pages the most is 5, at 501 pages the most is 25. -/
theorem one_page_more (k : Nat) :
    (allowed 500 k ↔ k ≤ 5) ∧ (allowed 501 k ↔ k ≤ 25) := by
  simp only [allowed]
  constructor
  · simp
  · simp; omega

#print axioms up_to_500
#print axioms above_500
#print axioms one_page_more

end B11_05
