/-!
# In a Muslim marriage, a girl under 18 may get an exception; a boy cannot

Provisions: Administration of Muslim Law Act 1966, s 96(4), (5).

Assumptions: every other condition of Muslim law and the Act is met; only the words of this Act are
considered.
-/
namespace B18_11

inductive Sex where
  | boy
  | girl
  deriving DecidableEq

structure Party where
  sex : Sex
  age : Nat
  puberty : Bool

/-- s 96(4), (5): may a Kadi solemnise a marriage for this party, as far as age goes? -/
def AgeAllows (p : Party) (specialCircumstances : Bool) : Prop :=
  18 ≤ p.age ∨ (p.sex = .girl ∧ p.puberty = true ∧ specialCircumstances = true)

/-- For a boy under 18 no circumstances are special enough. -/
theorem no_exception_for_boys (p : Party) (s : Bool) (hb : p.sex = .boy) (h : p.age < 18) :
    ¬ AgeAllows p s := by
  rintro (h' | ⟨hg, _⟩)
  · omega
  · rw [hb] at hg
    exact absurd hg (by decide)

/-- For a girl under 18 the only test on her side is puberty; her age in years drops out. -/
theorem for_girls_only_puberty_counts (p : Party) (hg : p.sex = .girl) (h : p.age < 18) :
    AgeAllows p true ↔ p.puberty = true := by
  constructor
  · rintro (h' | ⟨_, hp, _⟩)
    · omega
    · exact hp
  · exact fun hp => Or.inr ⟨hg, hp, rfl⟩

/-- At 17, both past puberty and in the same special circumstances: she may, he may not. -/
theorem seventeen : AgeAllows ⟨.girl, 17, true⟩ true ∧ ¬ AgeAllows ⟨.boy, 17, true⟩ true :=
  ⟨Or.inr ⟨rfl, rfl, rfl⟩, no_exception_for_boys _ _ rfl (by decide)⟩

#print axioms no_exception_for_boys
#print axioms for_girls_only_puberty_counts
#print axioms seventeen
end B18_11
