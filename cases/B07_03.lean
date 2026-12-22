/-!
# A gold dealer defying a stop order can be fined less than for bad records

Provisions: Precious Stones and Precious Metals (Prevention of Money Laundering and Terrorism Financing)
Act 2019, ss 16(6), 17(4), 18(5), 19(3), 20(2), 21(3), 22(5).

Assumptions: only the maximum court sentence for each offence is compared, one offence at a time.
Fines in whole dollars, imprisonment in months.
-/
namespace B07_03

/-- Every offence created by Part 3 of the Act (ss 15 to 22). -/
inductive Breach
  | dueDiligence     -- s 16(1), (3) or (5)
  | cashReport       -- s 17(1), (2) or (3)
  | records          -- s 18(1), (3) or (4)
  | programmes       -- s 19(1)
  | sanctions        -- s 20(1)
  | copyOfReport     -- s 21(2): not sending the Registrar a copy of a suspicion report
  | defyDirection    -- s 22, for example an order to stop dealing with a customer
  deriving DecidableEq

/-- A sentence a court might pass. -/
structure Sentence where
  fine : Nat
  months : Nat

/-- Highest fine for each offence. -/
def maxFine : Breach → Nat
  | .dueDiligence => 100000  -- s 16(6)
  | .cashReport => 20000     -- s 17(4)
  | .records => 100000       -- s 18(5)
  | .programmes => 100000    -- s 19(3)
  | .sanctions => 100000     -- s 20(2)
  | .copyOfReport => 20000   -- s 21(3)
  | .defyDirection => 20000  -- s 22(5)

/-- Longest imprisonment for each offence, in months. -/
def maxMonths : Breach → Nat
  | .cashReport => 24        -- s 17(4)
  | _ => 0

/-- The court may pass this sentence for this offence. -/
def Allowed (b : Breach) (s : Sentence) : Prop := s.fine ≤ maxFine b ∧ s.months ≤ maxMonths b

instance (b : Breach) (s : Sentence) : Decidable (Allowed b s) := by
  unfold Allowed; infer_instance

theorem defiance_is_never_punished_more (b : Breach) (s : Sentence)
    (h : Allowed .defyDirection s) : Allowed b s := by
  obtain ⟨h1, h2⟩ := h
  cases b <;> simp only [Allowed, maxFine, maxMonths] at * <;> omega

/-- Apart from failing to send the Registrar a copy of a report, every other breach has a higher maximum. -/
theorem other_breaches_can_be_punished_more (b : Breach) (hb : b ≠ .defyDirection)
    (hc : b ≠ .copyOfReport) :
    ∃ s, Allowed b s ∧ ¬ Allowed .defyDirection s := by
  cases b
  · exact ⟨⟨100000, 0⟩, by decide⟩
  · exact ⟨⟨20000, 24⟩, by decide⟩
  · exact ⟨⟨100000, 0⟩, by decide⟩
  · exact ⟨⟨100000, 0⟩, by decide⟩
  · exact ⟨⟨100000, 0⟩, by decide⟩
  · exact absurd rfl hc
  · exact absurd rfl hb

theorem records_fine_is_five_times : maxFine .records = 5 * maxFine .defyDirection := by decide

#print axioms defiance_is_never_punished_more
#print axioms other_breaches_can_be_punished_more
#print axioms records_fine_is_five_times
end B07_03
