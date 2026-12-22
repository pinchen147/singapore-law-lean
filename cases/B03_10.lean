/-!
# Under a 1958 customs Act, an unpaid $25 fine can mean two months' jail

Provisions: States of Malaya Customs Duties Collection Act 1958, ss 36, 47(d) and 49;
Criminal Procedure Code 2010, s 319(1)(d)(iii), which s 36 overrides ("Notwithstanding").

Assumptions: the fine is not paid and the court uses the top of the scale; only complete hundreds after the
first $100 count. Whole dollars and months.
-/
namespace B03_10

/-- s 36: the longest prison term for not paying a fine. -/
def defaultMonths (fine : Nat) : Nat :=
  if fine = 0 then 0
  else if fine ≤ 25 then 2
  else if fine ≤ 50 then 4
  else if fine ≤ 100 then 6
  else min 36 (6 + 2 * ((fine - 100) / 100))

/-- s 47(d): prison for a first assault on an officer. -/
def firstAssaultMonths : Nat := 9

/-- s 49: the largest fine for an offence with no penalty of its own; the section has no prison term. -/
def catchAllFine : Nat := 2000

/-- Criminal Procedure Code, s 319(1)(d)(iii): the ordinary limit when the offence carries no prison term. -/
def generalLimit : Nat := 6

/-- The scale in s 36 goes past the ordinary limit exactly from a $200 fine. -/
theorem above_general_limit_from_200 (fine : Nat) :
    generalLimit < defaultMonths fine ↔ 200 ≤ fine := by
  unfold defaultMonths generalLimit
  repeat' split
  all_goals omega

/-- The three-year ceiling is reached exactly from $1,600. -/
theorem ceiling_from_1600 (fine : Nat) : defaultMonths fine = 36 ↔ 1600 ≤ fine := by
  unfold defaultMonths
  repeat' split
  all_goals omega

/-- An unpaid fine can mean longer than a first assault exactly from $300. -/
theorem longer_than_assault_from_300 (fine : Nat) :
    firstAssaultMonths < defaultMonths fine ↔ 300 ≤ fine := by
  unfold defaultMonths firstAssaultMonths
  repeat' split
  all_goals omega

/-- $25: 2 months. $100: 6. $300: 10. The top catch-all fine: 36, four times a first assault. -/
theorem example_scale :
    defaultMonths 25 = 2 ∧ defaultMonths 100 = 6 ∧ defaultMonths 300 = 10 ∧
    defaultMonths catchAllFine = 4 * firstAssaultMonths := by decide

#print axioms above_general_limit_from_200
#print axioms ceiling_from_1600
#print axioms longer_than_assault_from_300
#print axioms example_scale
end B03_10
