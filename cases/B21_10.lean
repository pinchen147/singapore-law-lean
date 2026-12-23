/-!
# A careless fire that endangers lives can bring less jail than one scorching property

Penal Code 1871, ss 44 and 285. A fire occurred after the accused rashly or negligently
caused or substantially contributed to the risk of it. Only s 285 is compared.
Each flag selects a supported ground under s 285(1) for comparison. An unselected ground
may also fit the facts. We take the highest single jail ceiling among the selected grounds.
Amounts are dollars and terms are months. Zero denotes no selected ground.
-/
namespace B21_10

structure Grounds where
  /-- (a) Likely hurt or injury to another, even without danger to life. -/
  likelyHurtOrInjury : Bool
  /-- (b) Danger to human life. -/
  endangersLife : Bool
  /-- (c) Damage or diminished value or utility of another's or government property. -/
  damagesProperty : Bool
  /-- (d) Hurt or injury to another. Under s 44 injury includes illegally caused
      harm to body, mind, reputation or property. This ground can overlap (c). -/
  hurtOrInjury : Bool
  /-- (e) Grievous hurt to another. -/
  grievousHurt : Bool
  /-- (f) Death of another. -/
  kills : Bool

def maxJail (g : Grounds) : Nat :=
  if g.kills then 84 else if g.grievousHurt then 72 else if g.hurtOrInjury then 36
  else if g.damagesProperty then 18 else if g.likelyHurtOrInjury || g.endangersLife then 12 else 0

/-- None means s 285 states no numerical fine ceiling. -/
def fineCap (g : Grounds) : Option Nat :=
  if g.kills || g.grievousHurt || g.hurtOrInjury || g.damagesProperty then none
  else if g.likelyHurtOrInjury || g.endangersLife then some 5000 else some 0

theorem without_injury_property_decides (likely life prop : Bool) :
    maxJail ⟨likely, life, prop, false, false, false⟩ = 18 ↔ prop = true := by
  cases likely <;> cases life <;> cases prop <;> decide

theorem danger_to_life_adds_nothing (likely injury grievous death : Bool) :
    maxJail ⟨likely, true, true, injury, grievous, death⟩ =
    maxJail ⟨likely, false, true, injury, grievous, death⟩ := by
  cases death <;> cases grievous <;> cases injury <;> rfl

theorem likely_injury_alone :
    maxJail ⟨true, false, false, false, false, false⟩ = 12 ∧
    fineCap ⟨true, false, false, false, false, false⟩ = some 5000 := by decide

/-- If both (c) and (d) are selected, (d) has the higher ceiling. -/
theorem overlapping_injury :
    maxJail ⟨false, false, true, true, false, false⟩ = 36 := by decide

/-- Charge (b) alone for the tenants and (c) alone for the doormat. -/
theorem example_tenants_and_doormat :
    maxJail ⟨false, true, false, false, false, false⟩ = 12 ∧
    fineCap ⟨false, true, false, false, false, false⟩ = some 5000 ∧
    maxJail ⟨false, false, true, false, false, false⟩ = 18 ∧
    fineCap ⟨false, false, true, false, false, false⟩ = none := by decide

#print axioms without_injury_property_decides
#print axioms danger_to_life_adds_nothing
#print axioms likely_injury_alone
#print axioms overlapping_injury
#print axioms example_tenants_and_doormat
end B21_10
