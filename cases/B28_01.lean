/-!
# Over-height lorry: normally at least a year's jail. Careless driving that kills: possibly only a fine

Provisions: Road Traffic Act 1961, s 79(1) and (2)(a); Criminal Procedure Code 2010, s 303A(2) and (3) (what a
presumptive minimum means); Road Traffic Act 1961, s 65(6)(a) as replaced by Act 2 of 2025, s 5.

Both drivers are at least 21 and drive on a road. No exemption applies.
The lorry driver commits a first s 79 offence and qualifies under s 303A(5).
The careless driver is neither a repeat offender nor also convicted under s 67 or s 70(4)
for this driving. The model compares fines and jail only, counting whole dollars and
approximating a calendar year as 365 days. An escort includes an auxiliary police officer.
-/
namespace B28_01

structure Sentence where
  jailDays : Nat
  fine : Nat

/-- s 79(1): a heavy motor vehicle over 4.5 metres (450 cm) high, driven without a police escort. -/
def overHeight (heavy escorted : Bool) (heightCm : Nat) : Bool := heavy && !escorted && decide (heightCm > 450)

/-- s 79(2)(a) with Code s 303A: one to three years, plus up to $2,000. If the court finds that
exceptional circumstances make the minimum unjust, it must impose a shorter jail term. -/
def allowedOverHeight (exceptional : Bool) (s : Sentence) : Prop :=
  s.fine ≤ 2000 ∧ s.jailDays ≤ 3 * 365 ∧
    (if exceptional then 0 < s.jailDays ∧ s.jailDays < 365 else 365 ≤ s.jailDays)

/-- s 65(6)(a): a fine up to $10,000, or up to three years, or both. -/
def allowedCarelessDeath (s : Sentence) : Prop :=
  s.fine ≤ 10000 ∧ s.jailDays ≤ 3 * 365 ∧ (0 < s.fine ∨ 0 < s.jailDays)

theorem over_height_always_means_jail (exceptional : Bool) (s : Sentence)
    (h : allowedOverHeight exceptional s) : 0 < s.jailDays := by
  obtain ⟨_, _, h⟩ := h
  cases exceptional <;> simp at h <;> omega

theorem normally_at_least_a_year (s : Sentence) (h : allowedOverHeight false s) : 365 ≤ s.jailDays := by
  obtain ⟨_, _, h⟩ := h
  simpa using h

theorem exceptional_below_a_year (s : Sentence) (h : allowedOverHeight true s) :
    s.jailDays < 365 := by
  exact h.2.2.2

theorem careless_death_can_be_fine_only (fine : Nat) (h0 : 0 < fine) (h : fine ≤ 10000) :
    allowedCarelessDeath ⟨0, fine⟩ := ⟨h, by simp, Or.inl h0⟩

theorem no_fine_only_sentence_for_height (exceptional : Bool) (fine : Nat) :
    ¬ allowedOverHeight exceptional ⟨0, fine⟩ := fun h =>
  Nat.lt_irrefl 0 (over_height_always_means_jail exceptional ⟨0, fine⟩ h)

/-- 4.50 m is no offence under s 79; 4.51 m is; with an escort 4.51 m is not. -/
theorem one_centimetre : overHeight true false 450 = false ∧ overHeight true false 451 = true ∧
    overHeight true true 451 = false := by decide

#print axioms over_height_always_means_jail
#print axioms normally_at_least_a_year
#print axioms exceptional_below_a_year
#print axioms careless_death_can_be_fine_only
#print axioms no_fine_only_sentence_for_height
#print axioms one_centimetre
end B28_01
