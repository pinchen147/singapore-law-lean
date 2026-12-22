/-!
# A careless fire that endangers lives can bring less jail than one scorching property

Provisions: Penal Code 1871, s 285(1)(a) to (f), s 285(2)(a) to (e).

Assumptions: the fire occurred and was caused rashly or negligently; only s 285 is charged, under the paragraph with
the highest maximum. Jail is in months, fines in dollars; `none` means the section states no limit on the fine.
-/
namespace B21_10

/-- What the fire did to other people and their property. -/
structure Fire where
  endangersLife : Bool
  damagesProperty : Bool
  hurts : Bool
  grievousHurt : Bool
  kills : Bool

/-- s 285(2): the longest jail term open on the facts. -/
def maxJail (f : Fire) : Nat :=
  if f.kills then 84 else if f.grievousHurt then 72 else if f.hurts then 36
  else if f.damagesProperty then 18 else if f.endangersLife then 12 else 0

/-- s 285(2)(a) caps the fine at $5,000; paragraphs (b) to (e) state no cap. -/
def fineCap (f : Fire) : Option Nat :=
  if f.kills || f.grievousHurt || f.hurts || f.damagesProperty then none
  else if f.endangersLife then some 5000 else some 0

/-- Nobody hurt: whatever else is true, 18 months is open exactly when somebody's property was damaged. -/
theorem without_injury_property_decides (life prop : Bool) :
    maxJail ⟨life, prop, false, false, false⟩ = 18 ↔ prop = true := by
  cases life <;> cases prop <;> decide

/-- Once property is damaged, danger to life adds nothing to the maximum. -/
theorem danger_to_life_adds_nothing (prop hurt grievous death : Bool) (h : prop = true) :
    maxJail ⟨true, prop, hurt, grievous, death⟩ = maxJail ⟨false, prop, hurt, grievous, death⟩ := by
  subst h; rfl

/-- Tenants nearly trapped, nothing of theirs burnt; against a singed doormat and no danger to anyone. -/
theorem example_tenants_and_doormat :
    maxJail ⟨true, false, false, false, false⟩ = 12 ∧ fineCap ⟨true, false, false, false, false⟩ = some 5000 ∧
    maxJail ⟨false, true, false, false, false⟩ = 18 ∧ fineCap ⟨false, true, false, false, false⟩ = none := by decide

#print axioms without_injury_property_decides
#print axioms danger_to_life_adds_nothing
#print axioms example_tenants_and_doormat
end B21_10
