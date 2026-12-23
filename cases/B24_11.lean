/-!
# Trawl nets and poison under the Fisheries Act 1966

Sections 6, 10(1), 12, 13(1) and 25, with Criminal Procedure Code 2010 s 303A.
The trawl net is used or operated with or without assistance in Singapore territorial
waters. Poison is used with intent to stupefy, poison or kill fish. No licence or
exemption applies. Only ordinary initial penalties are compared, excluding probation,
discharge, reformative training and other alternative orders.
-/
namespace B24_11

/-- Days in the three calendar terms, supplied for the relevant start date. -/
structure CalendarLimits where
  threeMonths : Nat
  twelveMonths : Nat
  threeYears : Nat
  positive : 0 < threeMonths
  monthsOrdered : threeMonths < twelveMonths
  yearsOrdered : twelveMonths < threeYears

structure Sentence where
  fine : Nat
  jailDays : Nat

structure Findings where
  firstTimeUnder303A5 : Bool
  courtFindsExceptionalCircumstances : Bool
  courtFindsMinimumUnjustBecauseOfThem : Bool
  circumstancesOutweighPublicInterestInMinimum : Bool

/-- Section 303A(3) and its explanation. First-time status alone is insufficient. -/
def exceptional (f : Findings) : Bool :=
  f.firstTimeUnder303A5 && f.courtFindsExceptionalCircumstances &&
  f.courtFindsMinimumUnjustBecauseOfThem && f.circumstancesOutweighPublicInterestInMinimum

def trawlAllows (c : CalendarLimits) (f : Findings) (s : Sentence) : Prop :=
  s.fine = 0 ∧ s.jailDays ≤ c.threeYears ∧
    (if exceptional f then 0 < s.jailDays ∧ s.jailDays < c.threeMonths
     else c.threeMonths ≤ s.jailDays)

def poisonAllows (c : CalendarLimits) (s : Sentence) : Prop :=
  s.fine ≤ 10000 ∧ s.jailDays ≤ c.twelveMonths ∧ (0 < s.fine ∨ 0 < s.jailDays)

theorem trawl_always_jail (c : CalendarLimits) (f : Findings) (s : Sentence)
    (h : trawlAllows c f s) : 0 < s.jailDays := by
  have hterm := h.2.2
  split at hterm
  · exact hterm.1
  · exact Nat.lt_of_lt_of_le c.positive hterm

theorem fine_only_for_poison (c : CalendarLimits) (f : Findings) (x : Nat)
    (h1 : 1 ≤ x) (h2 : x ≤ 10000) :
    poisonAllows c ⟨x, 0⟩ ∧ ¬ trawlAllows c f ⟨x, 0⟩ :=
  ⟨⟨h2, Nat.zero_le _, Or.inl h1⟩, fun h => absurd (trawl_always_jail c f _ h) (by simp)⟩

#print axioms trawl_always_jail
#print axioms fine_only_for_poison
end B24_11
