/-!
# A one-person company legally needs a second person

Provisions: Companies Act 1967, s 145(1) (a sole director may also be the sole member), s 171(1) (every
company must have a secretary) and s 171(1E) (a sole director must not be the secretary).

Assumption: the office of secretary is filled, as it must be within 6 months (s 171(4A)).
-/
namespace B10_12

/-- People are numbered. `directors` lists the different people who are directors. -/
structure Company where
  directors : List Nat
  secretary : Nat

/-- s 145(1): at least one director. s 171(1E): a sole director is not the secretary. -/
def lawful (c : Company) : Prop :=
  c.directors ≠ [] ∧ c.directors.Nodup ∧ ∀ d, c.directors = [d] → c.secretary ≠ d

/-- No lawful company has one person in every post. -/
theorem one_person_is_never_enough (c : Company) (h : lawful c) (p : Nat) :
    ¬ (c.secretary = p ∧ ∀ d ∈ c.directors, d = p) := by
  rintro ⟨hs, hall⟩
  obtain ⟨hne, hnd, hsole⟩ := h
  match hd : c.directors with
  | [] => exact hne hd
  | [d] => exact hsole d hd (by rw [hs, hall d (by simp [hd])])
  | d :: e :: rest =>
    have h1 := hall d (by simp [hd])
    have h2 := hall e (by simp [hd])
    rw [hd] at hnd
    simp [h1, h2] at hnd

/-- Two people are enough, either as director and secretary or as two directors. -/
theorem two_people_suffice : lawful ⟨[1], 2⟩ ∧ lawful ⟨[1, 2], 1⟩ := by
  constructor <;> simp [lawful]

#print axioms one_person_is_never_enough
#print axioms two_people_suffice

end B10_12
