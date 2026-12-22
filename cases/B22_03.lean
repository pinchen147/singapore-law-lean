/-!
# As written, two 20-year-olds betting together can each face a $300,000 offence

Provisions: Gambling Control Act 2022, s 12(1) (social gambling), s 13(1), item 5 (underaged: below 21),
s 30(1)(a), (3) (gambling with an underaged individual), s 31(1), (2), (7) (gambling while underaged).

Assumptions: a card game for money under item 5, with no class licence; two players betting against each other
"gamble with" each other; no s 30(2) defence. Statutory maximums in dollars.
-/
namespace B22_03

structure Game where
  /-- s 12(1)(a): played in the home of an individual -/
  inHome : Bool
  /-- s 12(1)(b) to (f): friends, spontaneous, no outside profit, and so on -/
  otherConditions : Bool

/-- s 12(1): all the conditions are needed. -/
def social (g : Game) : Bool := g.inHome && g.otherConditions

/-- s 13(1), item 5. -/
def underaged (age : Nat) : Prop := age < 21

instance (age : Nat) : Decidable (underaged age) := inferInstanceAs (Decidable (age < 21))

/-- s 31(2): a player who is underaged. -/
def ownAgeFine (g : Game) (me : Nat) : Nat := if social g = false ∧ underaged me then 1500 else 0

/-- s 30(3): "a person" who gambles with someone underaged. The person's own age is not mentioned. -/
def withUnderagedFine (g : Game) (other : Nat) : Nat := if social g = false ∧ underaged other then 300000 else 0

/-- Any two underaged players outside a home: each is caught by both offences, at 200 times the fine. -/
theorem both_underaged_both_offences (g : Game) (a b : Nat) (hg : g.inHome = false)
    (ha : underaged a) (hb : underaged b) :
    ownAgeFine g a = 1500 ∧ withUnderagedFine g b = 200 * ownAgeFine g a ∧
    ownAgeFine g b = 1500 ∧ withUnderagedFine g a = 200 * ownAgeFine g b := by
  have hs : social g = false := by simp [social, hg]
  simp [ownAgeFine, withUnderagedFine, hs, ha, hb]

/-- Between two people aged 21 or over neither of these two offences is committed. -/
theorem two_adults_neither (g : Game) (a b : Nat) (ha : a ≥ 21) (hb : b ≥ 21) :
    ownAgeFine g a = 0 ∧ withUnderagedFine g b = 0 := by
  have h1 : ¬ underaged a := by unfold underaged; omega
  have h2 : ¬ underaged b := by unfold underaged; omega
  simp [ownAgeFine, withUnderagedFine, h1, h2]

/-- Two friends aged 20: void deck against living room. -/
theorem example_numbers :
    ownAgeFine ⟨false, true⟩ 20 = 1500 ∧ withUnderagedFine ⟨false, true⟩ 20 = 300000 ∧
    ownAgeFine ⟨true, true⟩ 20 = 0 ∧ withUnderagedFine ⟨true, true⟩ 20 = 0 := by decide

#print axioms both_underaged_both_offences
#print axioms two_adults_neither
#print axioms example_numbers
end B22_03
