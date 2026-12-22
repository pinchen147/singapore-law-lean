/-!
Shred a commodity broker's records and the law presumes you meant no obstruction.
Provisions: Commodity Trading Act 1992, s 25(1) and (2); Securities and Futures Act 2001, s 111(1) and (2).
Assumptions: the presumption is applied as printed; the evidence on intent proves intent, disproves it,
or settles nothing.
-/
namespace B05_01

/-- What the evidence settles about intent to obstruct the audit. -/
inductive Evidence where
  | provesIntent | provesNoIntent | settlesNothing
deriving DecidableEq

/-- Commodity Trading Act s 25(2): "presumed until the contrary is proved" that the person
did NOT act with intent. Intent is found only when it is proved. -/
def intentFoundCTA : Evidence → Bool
  | .provesIntent => true
  | .provesNoIntent => false
  | .settlesNothing => false

/-- Securities and Futures Act s 111(2): the onus of proving no intent lies on the accused.
Intent is found unless it is disproved. -/
def intentFoundSFA : Evidence → Bool
  | .provesIntent => true
  | .provesNoIntent => false
  | .settlesNothing => true

/-- No presumption at all: the prosecution must prove intent. -/
def intentFoundOrdinary (e : Evidence) : Bool := decide (e = .provesIntent)

/-- Subsection (1) of both sections: destruction together with intent. -/
def convicted (rule : Evidence → Bool) (destroyed : Bool) (e : Evidence) : Bool :=
  destroyed && rule e

/-- The two Acts disagree exactly when the shredding is proved and nothing settles intent. -/
theorem acts_disagree_iff (d : Bool) (e : Evidence) :
    convicted intentFoundCTA d e ≠ convicted intentFoundSFA d e ↔
      d = true ∧ e = .settlesNothing := by
  cases d <;> cases e <;> decide

/-- In every case the commodity presumption gives the prosecution nothing it did not already have. -/
theorem presumption_never_helps_prosecution (d : Bool) (e : Evidence) :
    convicted intentFoundCTA d e = convicted intentFoundOrdinary d e := by
  cases d <;> cases e <;> decide

/-- Same proved shredding, no other evidence: convicted under one Act, acquitted under the other. -/
theorem same_shredding_opposite_verdicts :
    convicted intentFoundSFA true .settlesNothing = true ∧
    convicted intentFoundCTA true .settlesNothing = false := by decide

#print axioms acts_disagree_iff
#print axioms presumption_never_helps_prosecution
#print axioms same_shredding_opposite_verdicts
end B05_01
