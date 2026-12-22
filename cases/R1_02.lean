/-!
# From 2019, condo law required votes on spending items it did not list

Provisions: Building Maintenance and Strata Management Act 2004, s 38(3), (3A), (3B); Act 35 of 2017, s 27(e) (not
started); Act 15 of 2026, ss 15 and 16 (inserts the missing items).

Assumptions: section 27(e) of the 2017 Act was never started, as its deletion in 2026 indicates. The 2026 text
took effect on 1 October 2026.
-/
namespace R1_02

/-- The paragraphs of s 38(3) in the 2020 Revised Edition. -/
def printed : List Char := ['a', 'b', 'c']

/-- The paragraphs of s 38(3) after s 16 of Act 15 of 2026. -/
def after2026 : List Char := ['a', 'b', 'c', 'd', 'e', 'f']

/-- The paragraphs named in s 38(3A) and (3B). -/
def named : List Char := ['d', 'e']

/-- s 38(3A): spending needs a budget vote under this rule when it is a matter under a paragraph of subsection (3)
that exists and is one of those named. -/
def needsBudgetVote (paragraphs : List Char) (p : Char) : Prop := p ∈ paragraphs ∧ p ∈ named

/-- No paragraph at all triggers the vote in the printed text, so the rule has nothing to apply to. -/
theorem vote_rule_was_empty : ∀ p : Char, ¬ needsBudgetVote printed p := by
  intro p ⟨h, hn⟩
  simp [printed] at h
  simp [named] at hn
  rcases h with h | h | h <;> subst h <;> revert hn <;> decide

/-- After the 2026 Act the vote covers exactly items (d) and (e): social activities and legal services. -/
theorem vote_rule_filled_in_2026 (p : Char) : needsBudgetVote after2026 p ↔ p = 'd' ∨ p = 'e' := by
  constructor
  · intro h
    simpa [named] using h.2
  · rintro (h | h) <;> subst h <;> exact ⟨by decide, by decide⟩

#print axioms vote_rule_was_empty
#print axioms vote_rule_filled_in_2026
end R1_02
