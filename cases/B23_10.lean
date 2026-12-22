/-!
# Carbon Pricing Act: ignoring an inspector's notice carries twice the maximum for lying

Provisions: Carbon Pricing Act 2018, s 49(4) (not complying with a notice), s 53(b) (knowingly false answer).

Assumptions: a false answer is punished under s 53(b) alone, not also as a failure to comply or under s 56 or another
Act, such as s 182 of the Penal Code; no reasonable excuse for silence. Whole dollars and months.
-/
namespace B23_10

inductive Reply
  | truthful | knownLie | silence

structure Penalty where
  fine : Nat
  months : Nat
  dailyAfterConviction : Nat

def maximum : Reply → Penalty
  | .truthful => ⟨0, 0, 0⟩
  | .knownLie => ⟨5000, 6, 0⟩
  | .silence => ⟨10000, 12, 100⟩

/-- Most that can be fined if the breach runs `days` days after conviction. -/
def maxFine (r : Reply) (days : Nat) : Nat := (maximum r).fine + (maximum r).dailyAfterConviction * days

theorem silence_is_the_worst_reply (r : Reply) (days : Nat) :
    maxFine r days ≤ maxFine .silence days ∧ (maximum r).months ≤ (maximum .silence).months := by
  cases r <;> simp only [maxFine, maximum] <;> omega

theorem exactly_double (days : Nat) :
    (maximum .silence).months = 2 * (maximum .knownLie).months ∧
    maxFine .silence days = 2 * maxFine .knownLie days + 100 * days := by
  refine ⟨rfl, ?_⟩
  simp only [maxFine, maximum]; omega

#print axioms silence_is_the_worst_reply
#print axioms exactly_double
end B23_10
