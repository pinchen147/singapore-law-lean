/-!
# Read literally, a Minister may start trade probes alone yet needs a petition

Provisions: Countervailing and Anti-Dumping Duties Act 1996, s 4(1), (6), (8); the same words are in s 19.

Assumption: "Despite any provision in this section" is read literally, so subsection (8) overrides
subsection (6), and its two conditions cannot be met when no petition exists. A court could read (8) as
limited to investigations begun by petition.
-/
namespace B01_08

/-- Output of the producers who support, who oppose, and of the whole domestic industry. -/
structure Petition where
  support : Nat
  oppose : Nat
  industry : Nat

structure Case where
  specialCircumstances : Prop
  sufficientEvidence : Prop
  petition : Option Petition

/-- s 4(8)(a), (b): over 50% of those expressing a view, and at least 25% of the whole industry. -/
def Supported (p : Petition) : Prop :=
  2 * p.support > p.support + p.oppose ∧ 4 * p.support ≥ p.industry

/-- s 4(6): the Minister may start on his or her own accord. -/
def OwnAccordAllowed (c : Case) : Prop := c.specialCircumstances ∧ c.sufficientEvidence

/-- s 4(8): the Minister must not start unless the written petition has the support required. -/
def Barred (c : Case) : Prop := ¬ ∃ p, c.petition = some p ∧ Supported p

theorem no_petition_always_barred (c : Case) (h : c.petition = none) : Barred c := by
  intro ⟨p, hp, _⟩; rw [h] at hp; cases hp

theorem allowed_and_forbidden_at_once :
    ∃ c : Case, OwnAccordAllowed c ∧ Barred c :=
  ⟨⟨True, True, none⟩, ⟨trivial, trivial⟩, no_petition_always_barred _ rfl⟩

theorem own_accord_only_works_with_a_petition (c : Case) (_ : OwnAccordAllowed c) (h : ¬ Barred c) :
    ∃ p, c.petition = some p ∧ Supported p := Classical.not_not.mp h

#print axioms no_petition_always_barred
#print axioms allowed_and_forbidden_at_once
#print axioms own_accord_only_works_with_a_petition
end B01_08
