/-!
# The candy cigarette diagram: B12_01 with the buyer added

Provisions: Tobacco (Control of Advertisements and Sale) Act 1993, s 10(1)(a) and (d), and new s 16A(2)(a) and
(4)(a), added by Act 9 of 2026, s 7, in force from 1 May 2026 (Gazette notice S 238/2026). Before that date:
s 16(1)(a) and (4)(a).
Assumptions: those of B12_01. A first offence, with no prior qualifying conviction. The shop holds a retail licence. The defence in s 10(2) fails.
Only ss 10 and 16A are modelled.
-/
namespace Hero_B12_01

inductive Item
  | real | candy
  deriving DecidableEq

inductive Buyer
  | child | adult
  deriving DecidableEq

/-- A maximum penalty: jail in months and a fine in dollars. -/
structure Penalty where
  jail : Nat
  fine : Nat
  deriving DecidableEq

/-- s 10 asks who the buyer is. s 16A does not. -/
def penalty : Item → Buyer → Penalty
  | .real, .child => ⟨0, 5000⟩
  | .real, .adult => ⟨0, 0⟩
  | .candy, _ => ⟨36, 100000⟩

/-- Old s 16(4)(a), for a sale before 1 May 2026. -/
def candyBefore : Penalty := ⟨6, 10000⟩

theorem jail_iff_candy (i : Item) (b : Buyer) : 0 < (penalty i b).jail ↔ i = .candy := by
  cases i <;> cases b <;> decide

theorem candy_to_anyone_beats_real_to_a_child (b : Buyer) :
    (penalty .real .child).fine < (penalty .candy b).fine ∧
    (penalty .real .child).jail < (penalty .candy b).jail := by
  cases b <;> decide

/-- The change multiplied the longest jail term by 6 and the highest fine by 10. -/
theorem raised (b : Buyer) :
    (penalty .candy b).jail = 6 * candyBefore.jail ∧ (penalty .candy b).fine = 10 * candyBefore.fine := by
  cases b <;> decide

#print axioms raised
#print axioms jail_iff_candy
#print axioms candy_to_anyone_beats_real_to_a_child
end Hero_B12_01
