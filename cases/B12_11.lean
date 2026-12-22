/-!
# At $500,000 in capital, a local company automatically joins the Singapore Business Federation

Provisions: Singapore Business Federation Act 2001, ss 5(1)(a), 12(1), (3) and (4).

Assumptions
* A local company, with no exemption or changed amount under s 5(2), and membership not terminated.
* The rate set by the Council is unknown. It is a number no larger than $1,500 a year (s 12(3)).
-/
namespace B12_11

/-- s 5(1)(a): membership "without election, admission or appointment". -/
def Member (paidUp : Nat) : Prop := 500000 ≤ paidUp

instance (n : Nat) : Decidable (Member n) := by unfold Member; infer_instance

/-- s 12: yearly subscription, for a rate chosen by the Council. -/
def subscription (rate paidUp : Nat) : Nat := if Member paidUp then min rate 1500 else 0

/-- Exactly one dollar of capital separates owing nothing from owing the full rate. -/
theorem one_dollar_cliff (rate n : Nat) (hr : 0 < rate) :
    (subscription rate n = 0 ∧ 0 < subscription rate (n + 1)) ↔ n = 499999 := by
  simp only [subscription, Member]
  split <;> split <;> omega

/-- The sum never exceeds $1,500 a year, whatever the rate and the capital. -/
theorem capped (rate n : Nat) : subscription rate n ≤ 1500 := by
  simp only [subscription]
  split <;> omega

/-- At the highest lawful rate: $0 at $499,999, $1,500 at $500,000, $15,000 over ten years. -/
theorem example_max :
    subscription 1500 499999 = 0 ∧ subscription 1500 500000 = 1500 ∧
      10 * subscription 1500 500000 = 15000 := by decide

#print axioms one_dollar_cliff
#print axioms capped
#print axioms example_max
end B12_11
