/-!
# On its words, the Architects Act bans the job title “software architect”

Provisions: Architects Act 1991, s 3(2) (Act does not apply to naval and landscape architects), s 10(3)(a) (no use of
the word "architect" in a business designation unless registered with a practising certificate).

Assumptions: a job title is a "business designation"; the closing words "that will lead to the belief that the person
is an architect" qualify only "any other words, name or designation"; no exemption order under s 36; not acting for
the Government (s 3(1)).
-/
namespace B23_05

inductive Calling
  | buildings | naval | landscape | software | network | solutions
  deriving DecidableEq

structure Worker where
  calling : Calling
  usesWordArchitect : Bool
  registeredWithCertificate : Bool

/-- s 3(2): the two callings the Act leaves alone. -/
def outsideAct (c : Calling) : Prop := c = .naval ∨ c = .landscape

/-- s 10(3)(a), first limb. -/
def breaksTitleRule (w : Worker) : Prop :=
  ¬ outsideAct w.calling ∧ w.usesWordArchitect = true ∧ w.registeredWithCertificate = false

theorem unregistered_user_is_safe_only_if_naval_or_landscape (w : Worker) (hu : w.usesWordArchitect = true)
    (hr : w.registeredWithCertificate = false) :
    ¬ breaksTitleRule w ↔ w.calling = .naval ∨ w.calling = .landscape := by
  constructor
  · intro h
    exact Decidable.byContradiction fun hn => h ⟨hn, hu, hr⟩
  · intro h hb
    exact hb.1 h

theorem software_yes_naval_no :
    breaksTitleRule ⟨.software, true, false⟩ ∧ ¬ breaksTitleRule ⟨.naval, true, false⟩ := by
  constructor
  · exact ⟨by simp [outsideAct], rfl, rfl⟩
  · intro h; exact h.1 (Or.inl rfl)

#print axioms unregistered_user_is_safe_only_if_naval_or_landscape
#print axioms software_yes_naval_no
end B23_05
