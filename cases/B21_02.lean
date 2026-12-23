/-!
# Visiting three voters' homes on polling day can make you a presumed illegal canvasser

Provisions: Parliamentary Elections Act 1954, s 80(1) (no canvassing or election visits), s 80(5) (presumption).

Assumptions: each entry of the list is a different house or place of work at which the person was seen on polling
day or its eve; a flat is a "house". "More than 2 ... in the same polling district" is counted district by district.
-/
namespace B21_02

/-- A house or place of work where the person was seen. -/
structure Place where
  district : Nat
  ofElector : Bool
  visitorsOwn : Bool

/-- s 80(5) counts electors' places in the district, other than the visitor's own. -/
def counts (d : Nat) (p : Place) : Bool := p.district == d && p.ofElector && !p.visitorsOwn

def seenAt (d : Nat) (ps : List Place) : Nat := (ps.filter (counts d)).length

/-- s 80(5): presumed to have committed the offence if the number is more than 2. The reason for the visits is
not a condition; it matters only when the person tries to prove the contrary. -/
def presumed (d : Nat) (ps : List Place) : Prop := seenAt d ps > 2

instance (d : Nat) (ps : List Place) : Decidable (presumed d ps) := inferInstanceAs (Decidable (_ > _))

theorem two_places_never_enough (d : Nat) (ps : List Place) (h : ps.length ≤ 2) : ¬ presumed d ps := by
  have := List.length_filter_le (counts d) ps
  simp only [presumed, seenAt]; omega

theorem one_more_home_tips_it (d : Nat) (ps : List Place) (p : Place) (hp : counts d p = true)
    (h : seenAt d ps = 2) : ¬ presumed d ps ∧ presumed d (p :: ps) := by
  simp only [presumed, seenAt] at *
  simp only [List.filter_cons, hp, ite_true, List.length_cons]; omega

/-- A courier with three deliveries in one district, and the same three spread over two districts. -/
theorem example_courier :
    (∀ d, ¬ presumed d [⟨1, true, false⟩, ⟨1, true, false⟩]) ∧
    presumed 1 [⟨1, true, false⟩, ⟨1, true, false⟩, ⟨1, true, false⟩] ∧
    (∀ d, ¬ presumed d [⟨1, true, false⟩, ⟨1, true, false⟩, ⟨2, true, false⟩]) := by
  refine ⟨fun d => two_places_never_enough d _ (by decide), by decide, ?_⟩
  intro d
  by_cases h₁ : 1 = d
  · subst d
    decide
  by_cases h₂ : 2 = d
  · subst d
    decide
  simp [presumed, seenAt, counts, h₁, h₂]

#print axioms two_places_never_enough
#print axioms one_more_home_tips_it
#print axioms example_courier
end B21_02
