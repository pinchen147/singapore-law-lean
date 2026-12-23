/-!
# Illegal exhaust: up to two years' jail. Joyriding: up to three months

Provisions: Road Traffic Act 1961, s 5(5), (6) and (7)(a) as replaced by Act 5 of 2026, s 52; s 96(1) and (2).

Assumptions: both are individuals and first offenders; the vehicle offence is on or after 27 February 2026; the taker is
charged under s 96 and not with theft under the Penal Code. The taker has neither consent nor lawful authority
and establishes neither reasonable belief under s 96(2). Jail is in months, fines in whole dollars.
-/
namespace B28_02

structure Sentence where
  months : Nat
  fine : Nat

/-- s 5(7)(a)(i): up to $20,000, or up to 2 years, or both. -/
def allowedModifying (s : Sentence) : Prop := s.fine ≤ 20000 ∧ s.months ≤ 24

/-- s 96(1): up to $1,000, or up to 3 months, and not both. -/
def allowedTaking (s : Sentence) : Prop := s.fine ≤ 1000 ∧ s.months ≤ 3 ∧ (s.fine = 0 ∨ s.months = 0)

theorem every_joyrider_sentence_fits_the_exhaust (s : Sentence) (h : allowedTaking s) : allowedModifying s := by
  obtain ⟨a, b, _⟩ := h
  exact ⟨by omega, by omega⟩

theorem exhaust_jail_beyond_any_joyrider (m f : Nat) (h : 3 < m) (h2 : m ≤ 24) (hf : f ≤ 20000) :
    allowedModifying ⟨m, f⟩ ∧ ¬ allowedTaking ⟨m, f⟩ :=
  ⟨⟨hf, h2⟩, fun t => absurd t.2.1 (by simp; omega)⟩

/-- Each limit must be attainable and bound every permitted sentence in that dimension. -/
def maximumFor (allowed : Sentence → Prop) (measure : Sentence → Nat) (limit : Nat) : Prop :=
  (∃ s, allowed s ∧ measure s = limit) ∧ ∀ s, allowed s → measure s ≤ limit

theorem ratios :
    maximumFor allowedTaking Sentence.months 3 ∧
    maximumFor allowedTaking Sentence.fine 1000 ∧
    maximumFor allowedModifying Sentence.months (8 * 3) ∧
    maximumFor allowedModifying Sentence.fine (20 * 1000) ∧
    allowedModifying ⟨8 * 3, 20 * 1000⟩ := by
  have jail : allowedTaking ⟨3, 0⟩ := by unfold allowedTaking; decide
  have fine : allowedTaking ⟨0, 1000⟩ := by unfold allowedTaking; decide
  have both : allowedModifying ⟨8 * 3, 20 * 1000⟩ := by unfold allowedModifying; decide
  exact ⟨⟨⟨_, jail, rfl⟩, fun _ h => h.2.1⟩,
         ⟨⟨_, fine, rfl⟩, fun _ h => h.1⟩,
         ⟨⟨_, both, rfl⟩, fun _ h => h.2⟩,
         ⟨⟨_, both, rfl⟩, fun _ h => h.1⟩, both⟩

#print axioms every_joyrider_sentence_fits_the_exhaust
#print axioms exhaust_jail_beyond_any_joyrider
#print axioms ratios
end B28_02
