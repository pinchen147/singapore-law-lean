/-!
# Read literally, swatting a mosquito without written approval is a wildlife offence

Provisions: Wildlife Act 1965, s 2 ("animal", "wildlife", "wildlife species"), s 5C(1), s 6(1), s 20.
Assumptions: no other written law authorises the killing; whether a general approval or exemption
exists is an input, because approvals and exemption orders are not in the Acts.
The slight-harm exception in Penal Code s 95 is not modelled.
-/
namespace B29_06

/-- The classes named in the definition of "animal". -/
inductive Class | mammal | bird | reptile | amphibian | fish | invertebrate
deriving DecidableEq

/-- The only exclusions from "wildlife species". -/
inductive Excluded
  | domesticDog | domesticCat | horse | cattle | sheep | goat | domesticPig | poultry
deriving DecidableEq

structure Creature where
  cls : Class
  ofWildNature : Bool
  listed : Option Excluded

/-- Which class each excluded kind belongs to. -/
def Excluded.cls : Excluded → Class
  | .poultry => .bird
  | _ => .mammal

/-- A listed creature has the class of its kind. -/
def WellFormed (c : Creature) : Prop := ∀ e, c.listed = some e → c.cls = e.cls

/-- s 2: a species of a wild nature that is not one of the exclusions. -/
def Wildlife (c : Creature) : Prop := c.ofWildNature = true ∧ c.listed = none

structure Act where
  target : Creature
  intentional : Bool
  approved : Bool
  exempted : Bool
  foundDamagingOccupiersProperty : Bool

/-- s 5C(1), subject to ss 6(1) and 20. -/
def Offence (a : Act) : Prop :=
  Wildlife a.target ∧ a.intentional = true ∧ a.approved = false ∧ a.exempted = false ∧
    a.foundDamagingOccupiersProperty = false

instance (a : Act) : Decidable (Offence a) := by unfold Offence Wildlife; infer_instance

/-- The exclusion list holds mammals and birds only, so every wild invertebrate is wildlife. -/
theorem every_wild_invertebrate_is_wildlife (c : Creature) (hw : WellFormed c)
    (hi : c.cls = .invertebrate) (hn : c.ofWildNature = true) : Wildlife c := by
  refine ⟨hn, ?_⟩
  cases hl : c.listed with
  | none => rfl
  | some e =>
    have h := hw e hl
    rw [hi] at h
    cases e <;> simp [Excluded.cls] at h

def mosquito : Creature := ⟨.invertebrate, true, none⟩
def strayCat : Creature := ⟨.mammal, true, some .domesticCat⟩

theorem example_mosquito :
    Offence ⟨mosquito, true, false, false, false⟩ ∧
    ¬ Offence ⟨mosquito, true, true, false, false⟩ ∧
    ¬ Offence ⟨strayCat, true, false, false, false⟩ := by decide

#print axioms every_wild_invertebrate_is_wildlife
#print axioms example_mosquito
end B29_06
