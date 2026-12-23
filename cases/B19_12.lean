import Std
/-!
# An unmarried father is left off the list for bereavement damages when his child is killed

Provisions: Civil Law Act 1909, s 21(2)(a) to (e), (4) and (5).

Assumptions: the $15,000 has not been changed by order; no deductions for costs or fault; both parents survive unless
stated; "illegitimate" means the parents never married and the child was not adopted.
-/
namespace B19_12

inductive Who where
  | spouse | child (n : Nat) | mother | father | otherByMarriage (n : Nat) | sibling (n : Nat)
  deriving DecidableEq

structure Family where
  spouse : Bool
  children : Nat
  mother : Bool
  father : Bool
  legitimate : Bool
  minorAtDeath : Bool
  /-- Other surviving people who treated the deceased as a child of their family
  during a marriage, each counted once. -/
  othersByMarriage : Nat
  /-- The father did so in another marriage. -/
  fatherByMarriage : Bool
  siblings : Nat

/-- s 21(2)(c): the parents, or only the mother if the deceased was illegitimate. -/
def parents (f : Family) : List Who :=
  (if f.mother then [.mother] else []) ++ (if f.father ∧ f.legitimate then [.father] else [])

/-- s 21(2)(d): people who treated a minor as a child of the family in a marriage. -/
def byMarriage (f : Family) : List Who :=
  if f.minorAtDeath then
    (if f.father ∧ f.fatherByMarriage then [.father] else []) ++
    (List.range f.othersByMarriage).map .otherByMarriage
  else []

/-- s 21(2): the first class with anyone in it takes the award. -/
def takers (f : Family) : List Who :=
  if f.spouse then [.spouse]
  else if f.children > 0 then (List.range f.children).map .child
  else if parents f ≠ [] then parents f
  else if byMarriage f ≠ [] then byMarriage f
  else (List.range f.siblings).map .sibling

/-- s 21(4) and (5): $15,000 divided equally. -/
def share (f : Family) (w : Who) : Rat :=
  if w ∈ takers f then 15000 / ((takers f).length : Rat) else 0

/-- He gets nothing if the mother is alive, or if he has no claim through a marriage of his own. -/
theorem unmarried_father_gets_nothing (f : Family) (h : f.legitimate = false)
    (hx : f.mother = true ∨ f.fatherByMarriage = false ∨ f.minorAtDeath = false) : share f .father = 0 := by
  have : Who.father ∉ takers f := by
    rcases hx with hx | hx | hx
    · simp only [takers, parents, h, hx]
      repeat' split
      all_goals simp_all
    · simp only [takers, parents, byMarriage, h, hx]
      repeat' split
      all_goals simp_all
    · simp only [takers, parents, byMarriage, h, hx]
      repeat' split
      all_goals simp_all
  simp [share, this]

/-- The side route: mother dead, minor child raised in the father's marriage to someone else who has
no claim here. -/
theorem side_route : share ⟨false, 0, false, true, false, true, 0, true, 1⟩ .father = 15000 := by
  decide +kernel

theorem married_parents_split (f : Family) (hs : f.spouse = false) (hc : f.children = 0)
    (hm : f.mother = true) (hf : f.father = true) (hl : f.legitimate = true) :
    share f .father = 7500 ∧ share f .mother = 7500 := by
  simp [share, takers, parents, hs, hc, hm, hf, hl] <;> decide +kernel

/-- No claimant under paragraphs (a) through (d). One sibling survives. -/
theorem sibling_comes_before_father :
    share ⟨false, 0, false, true, false, true, 0, false, 1⟩ (.sibling 0) = 15000 ∧
    share ⟨false, 0, false, true, false, true, 0, false, 1⟩ .father = 0 := by decide +kernel

theorem example_two_couples :
    share ⟨false, 0, true, true, true, true, 0, false, 0⟩ .father = 7500 ∧
    share ⟨false, 0, true, true, false, true, 0, false, 0⟩ .mother = 15000 ∧
    share ⟨false, 0, true, true, false, true, 0, false, 0⟩ .father = 0 := by decide +kernel

theorem other_claimants :
    let f : Family := ⟨false, 0, false, true, false, true, 6, true, 1⟩
    share f (.sibling 0) = 0 ∧ share f .father * 7 = 15000 := by decide +kernel

#print axioms other_claimants
#print axioms unmarried_father_gets_nothing
#print axioms side_route
#print axioms married_parents_split
#print axioms sibling_comes_before_father
#print axioms example_two_couples
end B19_12
