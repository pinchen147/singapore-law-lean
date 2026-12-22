/-!
# Soldiers can be caned for absence, but the offence of looting the dead carries no caning

Provisions: Singapore Armed Forces Act 1972, s 118(16), ss 17, 18, 19 (as amended by Act 24 of 2022), 21, 22, 23, 47.

Assumptions: the military offence itself is charged, not a civil offence through s 112; no active service; where a
section has several maximums, the highest is used; any caning is confirmed by the Armed Forces Council.
-/
namespace B16_11

/-- s 118(16): sections for which a military court may order caning. -/
def caneable : List Nat := [17, 19, 21, 22, 23, 47]

/-- Each section with its longest jail term in years. -/
def maxYears : List (Nat × Nat) := [(17, 3), (18, 7), (19, 4), (21, 2), (22, 2), (23, 10), (47, 3)]

def strokes (sec : Nat) : Nat := if sec ∈ caneable then 12 else 0

def looting : Nat := 18
def absence : Nat := 22

theorem looting_is_not_on_the_list : looting ∉ caneable ∧ strokes looting = 0 ∧ strokes absence = 12 := by decide

/-- Every caneable offence except desertion (s 23) carries a shorter maximum jail term than looting. -/
theorem lesser_offences_get_the_cane :
    ∀ p ∈ maxYears, p.1 ∈ caneable → p.1 ≠ 23 → p.2 < 7 ∧ strokes p.1 = 12 := by decide

theorem example_terms : maxYears.lookup looting = some 7 ∧ maxYears.lookup absence = some 2 := by decide

#print axioms looting_is_not_on_the_list
#print axioms lesser_offences_get_the_cane
#print axioms example_terms
end B16_11
