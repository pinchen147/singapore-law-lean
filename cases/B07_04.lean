/-!
# Gold dealers may skip checks to avoid alerting a suspect, but must then refuse the sale

Provisions: Precious Stones and Precious Metals (Prevention of Money Laundering and Terrorism Financing)
Act 2019, s 16(1), (4) and (5).

Assumptions: a check excused by s 16(4) is still one "required to be performed" for s 16(5) (s 16(4) itself
calls it a measure the dealer "is required by this section to perform"); no circumstance prescribed under
s 16(3) exists. The other duties in s 16(5) (deciding whether to report, recording why) are left out.
-/
namespace B07_04

/-- What the dealer faces. -/
structure Situation where
  designated : Bool   -- a designated transaction, such as a cash sale above $20,000
  suspects : Bool     -- reason to suspect money laundering or terrorism financing
  tipOffRisk : Bool   -- reason to believe that the check will tip off the customer

/-- What the dealer does. -/
structure Course where
  completesChecks : Bool
  saleGoesOn : Bool
  reports : Bool      -- quietly reports the suspicion

/-- s 16(1)(a), (b): checks are required. -/
def ChecksRequired (s : Situation) : Prop := s.designated = true ∨ s.suspects = true

/-- s 16(4)(a), (b): the dealer may choose not to perform or complete a check. Paragraph (a) speaks only of a
designated transaction. -/
def MaySkip (s : Situation) : Prop := s.designated = true ∧ s.suspects = true ∧ s.tipOffRisk = true

/-- s 16(1) read with (4), and s 16(5)(a), (b). -/
def Lawful (s : Situation) (c : Course) : Prop :=
  (ChecksRequired s → c.completesChecks = true ∨ MaySkip s) ∧
  (ChecksRequired s → c.completesChecks = false → c.saleGoesOn = false)

instance (s : Situation) (c : Course) : Decidable (Lawful s c) := by
  unfold Lawful ChecksRequired MaySkip; infer_instance

/-- Whenever skipping is permitted, the sale can lawfully go on only if the check is done after all. -/
theorem permitted_skip_always_ends_the_sale (s : Situation) (c : Course) (hskip : MaySkip s)
    (h : Lawful s c) : c.saleGoesOn = true → c.completesChecks = true := by
  obtain ⟨d, su, t⟩ := s
  obtain ⟨p, g, r⟩ := c
  revert hskip h
  simp only [Lawful, ChecksRequired, MaySkip]
  cases d <;> cases su <;> cases t <;> cases p <;> cases g <;> simp

/-- Reporting the suspicion does not change what is lawful. -/
theorem reporting_does_not_save_the_sale (s : Situation) (hskip : MaySkip s) (r : Bool) :
    ¬ Lawful s ⟨false, true, r⟩ := by
  intro h
  exact absurd (permitted_skip_always_ends_the_sale s _ hskip h rfl) (by simp)

/-- Skipping and refusing is lawful, so the permission in s 16(4) does have some use. -/
theorem skipping_and_refusing_is_lawful (s : Situation) (hskip : MaySkip s) (r : Bool) :
    Lawful s ⟨false, false, r⟩ := by
  exact ⟨fun _ => Or.inr hskip, fun _ _ => rfl⟩

/-- $50,000 cash gold sale, suspicion, and a risk of tipping off. -/
theorem example_gold_bars :
    Lawful ⟨true, true, true⟩ ⟨true, true, true⟩ ∧
    Lawful ⟨true, true, true⟩ ⟨false, false, true⟩ ∧
    ¬ Lawful ⟨true, true, true⟩ ⟨false, true, true⟩ := by decide

#print axioms permitted_skip_always_ends_the_sale
#print axioms reporting_does_not_save_the_sale
#print axioms skipping_and_refusing_is_lawful
#print axioms example_gold_bars
end B07_04
