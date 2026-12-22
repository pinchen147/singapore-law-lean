/-!
# Under the Telecommunications Act, careless digging can cost twenty times the fine for sabotage

Provisions: Telecommunications Act 1999, s 68(1), (2) and (4).
Assumptions: the thing damaged is a cable of a telecommunication system licensee, which is also
"installation or plant used for telecommunications"; only this Act is counted.
Fines are in whole dollars and jail terms in months.
-/
namespace B29_02

structure Damage where
  wilful : Bool
  duringEarthworks : Bool
  /-- s 68(4): all reasonable precautions and all due diligence are proved. -/
  provedDueDiligence : Bool

/-- s 68(1): wilful damage. -/
def s68_1 (d : Damage) : Bool := d.wilful

/-- s 68(2) read with the defence in s 68(4). -/
def s68_2 (d : Damage) : Bool := d.duringEarthworks && !d.provedDueDiligence

/-- Highest fine; subsection (2) applies "despite subsection (1)". -/
def maxFine (d : Damage) : Nat :=
  if s68_2 d then 1000000 else if s68_1 d then 50000 else 0

/-- Highest jail term, in months. -/
def maxMonths (d : Damage) : Nat :=
  if s68_2 d then 60 else if s68_1 d then 36 else 0

theorem no_earthworks_never_above_50000 (d : Damage) (h : d.duringEarthworks = false) :
    maxFine d ≤ 50000 ∧ maxMonths d ≤ 36 := by
  cases hw : d.wilful <;> simp [maxFine, maxMonths, s68_1, s68_2, h, hw]

theorem digging_same_whether_wilful_or_not (d : Damage) (he : d.duringEarthworks = true)
    (hp : d.provedDueDiligence = false) : maxFine d = 1000000 ∧ maxMonths d = 60 := by
  simp [maxFine, maxMonths, s68_2, he, hp]

theorem careless_digger_beats_every_saboteur (digger saboteur : Damage)
    (he : digger.duringEarthworks = true) (hp : digger.provedDueDiligence = false)
    (hs : saboteur.duringEarthworks = false) :
    20 * maxFine saboteur ≤ maxFine digger ∧ maxMonths saboteur < maxMonths digger := by
  have h1 := digging_same_whether_wilful_or_not digger he hp
  have h2 := no_earthworks_never_above_50000 saboteur hs
  omega

/-- An axe in a cable duct against a digger whose driver skipped a check. -/
theorem example_axe_and_digger :
    maxFine ⟨true, false, false⟩ = 50000 ∧ maxFine ⟨false, true, false⟩ = 1000000 ∧
    maxFine ⟨false, true, true⟩ = 0 := by decide

#print axioms no_earthworks_never_above_50000
#print axioms digging_same_whether_wilful_or_not
#print axioms careless_digger_beats_every_saboteur
#print axioms example_axe_and_digger
end B29_02
