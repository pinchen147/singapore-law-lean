/-!
# A serviceman with several wives must nominate one, or no widow gets relief

Provisions: Income Tax Act 1947, s 39(2)(m)(iii) and (iv).

Assumptions: the marriages are valid; every widow is a citizen who otherwise qualifies and makes no claim
under s 39(2)(n); s 39(2)(m)(vi) does not block the claim. Widows are numbered.
-/
namespace B03_04

/-- s 39(2)(m)(iv): with more than one widow, only the nominated one is allowed the deduction. -/
def allowed (widows : List Nat) (nominee : Option Nat) : List Nat :=
  if widows.length > 1 then widows.filter (fun w => nominee == some w) else widows

/-- $750 for each widow allowed the deduction. -/
def total (widows : List Nat) (nominee : Option Nat) : Nat := 750 * (allowed widows nominee).length

/-- A single widow gets $750 whether or not anyone was ever nominated. -/
theorem single_widow_always_gets_it (w : Nat) (n : Option Nat) : total [w] n = 750 := by
  simp [total, allowed]

/-- Two or more widows and no nomination: nobody gets anything. -/
theorem no_nomination_no_relief (widows : List Nat) (h : widows.length > 1) : total widows none = 0 := by
  have : widows.filter (fun w => (none : Option Nat) == some w) = [] := by
    rw [List.filter_eq_nil_iff]
    intro a _ hEq
    simp at hEq
  simp only [total, allowed, h, ite_true, this, List.length_nil, Nat.mul_zero]

/-- The same if the nominated wife is no longer among the widows (she died first, or they divorced). -/
theorem lost_nominee_no_relief (widows : List Nat) (n : Nat) (h : widows.length > 1) (hn : n ∉ widows) :
    total widows (some n) = 0 := by
  have : widows.filter (fun w => some n == some w) = [] := by
    rw [List.filter_eq_nil_iff]
    intro a ha hEq
    have : n = a := by simpa using hEq
    exact hn (this ▸ ha)
  simp only [total, allowed, h, ite_true, this, List.length_nil, Nat.mul_zero]

/-- One widow: $750. Two, first nominated: $750. Two, none nominated: $0. -/
theorem example_three_families :
    total [1] none = 750 ∧ total [1, 2] (some 1) = 750 ∧ total [1, 2] none = 0 := by decide

#print axioms single_widow_always_gets_it
#print axioms no_nomination_no_relief
#print axioms lost_nominee_no_relief
#print axioms example_three_families
end B03_04
