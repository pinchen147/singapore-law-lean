/-!
# Not paying a $5,000 customs fine can bring up to 54 months in jail

Provisions: Customs Act 1960, s 119 (scale), s 136(1) (petrol, fine only), s 138(1) (bribes, 3 years),
s 139 (catch-all, fine only); Criminal Procedure Code 2010, s 319(1)(d) (the general rule).

Assumptions: the fine is wholly unpaid; s 119 displaces the general rule, as its opening words say; an extra
month is added for each complete $100. All figures are the most a court may order, not what it must order.
Fines in whole dollars, jail in months.
-/
namespace B01_02

/-- Customs Act s 119: the longest jail for not paying a fine of `f` dollars. -/
def customsDefault (f : Nat) : Nat :=
  if f ≤ 50 then 2 else if f ≤ 100 then 4 else if f ≤ 200 then 6 else min 72 (6 + (f - 200) / 100)

/-- Criminal Procedure Code s 319(1)(d), scaled by 6 to stay in whole numbers: half of the offence's maximum
jail if 24 months or more, a third if less, and 6 months if the offence carries no jail. -/
def generalDefaultTimes6 (jail : Nat) : Nat :=
  if jail = 0 then 36 else if jail ≥ 24 then 3 * jail else 2 * jail

theorem fine_only_offence_beats_general_cap (f : Nat) (h : f ≥ 300) :
    6 * customsDefault f > generalDefaultTimes6 0 := by
  have h1 : ¬ f ≤ 50 := by omega
  have h2 : ¬ f ≤ 100 := by omega
  have h3 : ¬ f ≤ 200 := by omega
  simp only [customsDefault, generalDefaultTimes6, h1, h2, h3, ite_false, ite_true]; omega

theorem unpaid_fine_can_outlast_bribery (f : Nat) (h : f ≥ 3300) : customsDefault f > 36 := by
  have h1 : ¬ f ≤ 50 := by omega
  have h2 : ¬ f ≤ 100 := by omega
  have h3 : ¬ f ≤ 200 := by omega
  simp only [customsDefault, h1, h2, h3, ite_false]; omega

theorem ceiling_reached_exactly_at_6800 (f : Nat) : customsDefault f = 72 ↔ f ≥ 6800 := by
  unfold customsDefault; repeat' split
  all_goals omega

/-- $500 petrol fine: 9 months. $5,000 fine: 54 months, against 6 for a fine-only offence and 18 for bribery
under the general rule. -/
theorem example_numbers :
    customsDefault 500 = 9 ∧ customsDefault 5000 = 54 ∧
    generalDefaultTimes6 0 = 6 * 6 ∧ generalDefaultTimes6 36 = 6 * 18 := by decide

#print axioms fine_only_offence_beats_general_cap
#print axioms unpaid_fine_can_outlast_bribery
#print axioms ceiling_reached_exactly_at_6800
#print axioms example_numbers
end B01_02
