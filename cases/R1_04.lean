/-!
# In 2021 the law punished misuse of a data right that had not started

Provisions: Personal Data Protection Act 2012, ss 48H(1)(c), 51(1), (1A), (2); Act 40 of 2020, s 14 (not started).

Assumptions: section 14 of the 2020 Act has not been started; no start notice was found as of December 2026. A request can be made "under" a section only if that
section is in the Act.
-/
namespace R1_04

/-- A section number with the letters after it. -/
abbrev Sec := Nat × List Char

/-- Every section printed from 21 to 27 in the 2020 Revised Edition. -/
def printed : List Sec :=
  [(21, []), (22, []), (22, ['A']), (23, []), (24, []), (25, []), (26, []), (26, ['A']), (26, ['B']),
   (26, ['C']), (26, ['D']), (26, ['E']), (27, [])]

/-- The same range with the data portability Part, sections 26F to 26J, in force. -/
def withPortability : List Sec := printed ++ [(26, ['F']), (26, ['G']), (26, ['H']), (26, ['I']), (26, ['J'])]

/-- A request about another individual: the section it is made under and whether that individual authorised it. -/
structure Request where
  under : Sec
  authorised : Bool

/-- s 51(1)(a) access, (b) correction, (c) porting: an offence if made under the section without authority.
The s 51(1A) exception for one's own activity data is left out; it only narrows (c). -/
def offence (act : List Sec) (r : Request) : Prop :=
  r.under ∈ act ∧ r.authorised = false ∧
    (r.under = (21, []) ∨ r.under = (22, []) ∨ r.under = (26, ['H']))

/-- No porting request can ever amount to the offence in the printed Act. -/
theorem porting_offence_cannot_be_committed (r : Request) (h : r.under = (26, ['H'])) :
    ¬ offence printed r := by
  intro ho
  have hm := ho.1
  rw [h] at hm
  exact absurd hm (by decide)

/-- So the only offences left are those about access and correction. -/
theorem only_access_and_correction_remain (r : Request) (h : offence printed r) :
    r.under = (21, []) ∨ r.under = (22, []) := by
  rcases h.2.2 with h1 | h2 | h3
  · exact Or.inl h1
  · exact Or.inr h2
  · exact absurd h (porting_offence_cannot_be_committed r h3)

/-- Once the missing Part starts, the same unauthorised porting request is an offence. -/
theorem offence_wakes_up_with_the_part : offence withPortability ⟨(26, ['H']), false⟩ :=
  ⟨by decide, rfl, Or.inr (Or.inr rfl)⟩

#print axioms porting_offence_cannot_be_committed
#print axioms only_access_and_correction_remain
#print axioms offence_wakes_up_with_the_part
end R1_04
