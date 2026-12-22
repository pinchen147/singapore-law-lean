/-!
# The Constitution sets the President a deadline under Articles it does not contain

Provisions: Constitution, Arts 21A(2)(a)(i) and 37IF(5); Constitution (Amendment) Act 2016, s 3.

Assumptions
* The legislative history is right that s 3 of the 2016 Act (Arts 5A, 5B and 5C) has not started.
* Only the 30-day limb about introducing a Bill is modelled, not the other limbs of Art 21A.
-/
namespace R2_02

/-- An Article: its number and the letters after it. -/
structure Article where
  num : Nat
  letters : List Char
  deriving DecidableEq

/-- The start of the Constitution as printed, Articles 1 to 9. -/
def printed : List Article :=
  [⟨1, []⟩, ⟨2, []⟩, ⟨3, []⟩, ⟨4, []⟩, ⟨5, []⟩, ⟨6, []⟩, ⟨7, []⟩, ⟨8, []⟩, ⟨9, []⟩]

/-- The same Articles once s 3 of the 2016 Act starts. -/
def asPlanned : List Article := printed ++ [⟨5, ['A']⟩, ⟨5, ['B']⟩, ⟨5, ['C']⟩]

/-- What a Bill would change: something Art 5A protects, something Art 5B protects, or neither. -/
inductive Bill
  | protectedBy5A
  | protectedBy5B
  | other

/-- "a Bill to which Article 5A or 5B applies": an Article applies only if it is in the text. -/
def Applies (text : List Article) : Bill → Prop
  | .protectedBy5A => ⟨5, ['A']⟩ ∈ text
  | .protectedBy5B => ⟨5, ['B']⟩ ∈ text
  | .other => False

/-- Art 21A(2)(a)(i): the 30-day clock for deciding whether the Bill may be introduced. -/
def ThirtyDayClock (text : List Article) (b : Bill) : Prop := Applies text b

/-- None of the three cited Articles is in the text. -/
theorem cited_articles_absent :
    ∀ a ∈ [Article.mk 5 ['A'], ⟨5, ['B']⟩, ⟨5, ['C']⟩], a ∉ printed := by decide

/-- In the text in force, no Bill of any kind can start the clock. -/
theorem clock_never_starts (b : Bill) : ¬ ThirtyDayClock printed b := by
  cases b <;> simp [ThirtyDayClock, Applies, printed]

/-- With the missing Articles in place, exactly the protected Bills start it. -/
theorem clock_as_planned (b : Bill) : ThirtyDayClock asPlanned b ↔ b ≠ .other := by
  cases b <;> simp [ThirtyDayClock, Applies, asPlanned, printed]

#print axioms cited_articles_absent
#print axioms clock_never_starts
#print axioms clock_as_planned
end R2_02
