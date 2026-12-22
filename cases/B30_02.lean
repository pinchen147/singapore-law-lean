/-!
Insulting race can be an offence without a public-order risk; for religion, ordinary speakers need one.
Provisions: Maintenance of Racial Harmony Act 2025, s 40(2); Maintenance of Religious Harmony Act
1990, s 17F(2) and (4).
Assumptions: the insult is knowing and no defence is proved; it is about race only or religion only.
-/
namespace B30_02

/-- The facts on which the two offences differ. -/
structure Speech where
  /-- s 17F(2)(d): the speaker is a religious leader. -/
  leader : Bool
  /-- s 17F(4)(d): the insult would threaten public peace or public order. -/
  threatensOrder : Bool

/-- What the knowing insult is about. -/
inductive Topic | race | religion

/-- Racial insult, s 40(2): complete once the insult is knowing. Religious insult: s 17F(2) needs a
religious leader, s 17F(4) needs a threat to public order. -/
def offence : Topic → Speech → Prop
  | .race, _ => True
  | .religion, s => s.leader = true ∨ s.threatensOrder = true

/-- Whatever makes a religious insult criminal, the same facts make a racial insult criminal. -/
theorem religion_implies_race (s : Speech) : offence .religion s → offence .race s :=
  fun _ => trivial

/-- The two laws part company exactly when an ordinary speaker causes no threat to order. -/
theorem differ_iff (s : Speech) :
    (offence .race s ∧ ¬ offence .religion s) ↔ (s.leader = false ∧ s.threatensOrder = false) := by
  simp [offence]

/-- The bus stop: an ordinary speaker, nobody stirred up. -/
theorem bus_stop : offence .race ⟨false, false⟩ ∧ ¬ offence .religion ⟨false, false⟩ := by
  simp [offence]

#print axioms religion_implies_race
#print axioms differ_iff
#print axioms bus_stop
end B30_02
