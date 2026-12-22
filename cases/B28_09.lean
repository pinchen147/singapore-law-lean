/-!
# A hidden water-company controller's time to own up can expire before he knows

Provisions: Public Utilities Act 2001, s 44F(1), (3), (11)(a) and (b), (13)(a) and (b), (14).

Assumptions: the person truly did not know of the breach when it happened; the Board gave no direction under s 44G,
or it was obeyed; nobody had prior approval. Days are counted as whole numbers.
-/
namespace B28_09

/-- s 44F(11): a 12% or 30% controller must notify within 14 days after becoming aware. -/
def shareholderDefence (breach aware notified : Nat) : Prop :=
  breach < aware ∧ aware ≤ notified ∧ notified ≤ aware + 14

/-- s 44F(13): an indirect controller must notify within 14 days after the contravention itself. -/
def indirectDefence (breach aware notified : Nat) : Prop :=
  breach < aware ∧ aware ≤ notified ∧ notified ≤ breach + 14

theorem late_discovery_kills_the_defence (breach aware : Nat) (h : breach + 14 < aware) :
    ∀ notified, ¬ indirectDefence breach aware notified := by
  intro n d
  obtain ⟨_, a, b⟩ := d
  omega

theorem shareholder_can_always_still_confess (breach aware : Nat) (h : breach < aware) :
    shareholderDefence breach aware aware := ⟨h, Nat.le_refl _, by omega⟩

/-- Breach on 1 March, found out and reported on 16 March. -/
theorem example_16_march : shareholderDefence 1 16 16 ∧ ¬ indirectDefence 1 16 16 :=
  ⟨shareholder_can_always_still_confess 1 16 (by decide), late_discovery_kills_the_defence 1 16 (by decide) 16⟩

#print axioms late_discovery_kills_the_defence
#print axioms shareholder_can_always_still_confess
#print axioms example_16_march
end B28_09
