/-!
# As written, lawyers fined for skipping an ordered course miss the usual appeal

Legal Profession Act 1966, s 88(1), (1A)(b)(iii), (2), (3), s 94(3)(a), (3A)(b)(ii), s 95(1).

Assumptions: "subsection (1)" does not include subsection (1A), and "94(3)(a)" does not include 94(3A);
only rights written in ss 88 and 95 are modelled. Whole dollars.
-/
namespace B20_12

/-- Every power of the Council to order a penalty in ss 88 and 94. -/
inductive Source where
  | s88_1 | s88_1A_b_iii | s94_3_a | s94_3A_b_ii
deriving DecidableEq

/-- The maximum penalty under each power. -/
def maxPenalty : Source → Nat
  | .s88_1 | .s88_1A_b_iii => 10000
  | .s94_3_a | .s94_3A_b_ii => 20000

/-- s 95(1): the orders a lawyer may ask a Judge to set aside within 21 days. -/
def s95Orders : List Source := [.s88_1, .s94_3_a]

/-- s 88(3): the penalties for which the Council must first give notice and a hearing. -/
def s88_3Orders : List Source := [.s88_1]

/-- The penalty for not completing a remedial measure, from the two powers that create it. -/
def forMissedMeasure : Source → Bool
  | .s88_1A_b_iii | .s94_3A_b_ii => true
  | .s88_1 | .s94_3_a => false

/-- The s 95(1) application is missing exactly for the penalties for a missed remedial measure. -/
theorem no_application_iff (s : Source) : s ∉ s95Orders ↔ forMissedMeasure s = true := by
  cases s <;> decide

/-- For every such penalty there is one of the same maximum size that does carry the application. -/
theorem same_size_has_application (s : Source) (h : forMissedMeasure s = true) :
    s ∉ s95Orders ∧ ∃ t, t ∈ s95Orders ∧ maxPenalty t = maxPenalty s := by
  cases s
  · exact absurd h (by decide)
  · exact ⟨by decide, .s88_1, by decide, rfl⟩
  · exact absurd h (by decide)
  · exact ⟨by decide, .s94_3_a, by decide, rfl⟩

/-- Two $10,000 maximums under s 88: one with a hearing and an application, one with neither. -/
theorem example_two_lawyers :
    maxPenalty .s88_1 = maxPenalty .s88_1A_b_iii ∧
    (.s88_1 ∈ s88_3Orders ∧ .s88_1 ∈ s95Orders) ∧
    (.s88_1A_b_iii ∉ s88_3Orders ∧ .s88_1A_b_iii ∉ s95Orders) := by decide

#print axioms no_application_iff
#print axioms same_size_has_application
#print axioms example_two_lawyers
end B20_12
