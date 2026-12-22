/-!
# Read literally, a trace of nicotine turns a tomato from food into tobacco

Provisions: Tobacco (Control of Advertisements and Sale) Act 1993, s 2(1) ("tobacco substitute",
"tobacco product") and s 18(3); Sale of Food Act 1973, s 2A(2)(a) and (3)(f).

Assumptions
* Outside fact, not in the Acts: some vegetables, tomatoes among them, contain traces of nicotine.
* "Contains" has no minimum amount, because none is stated.
* Since 28 November 2025 the Food Safety and Security Act 2025, s 4, also leaves tobacco substitutes out of food.
* The item is not tobacco, a tobacco derivative or a registered therapeutic product.
* No exemption order under s 22 applies.
-/
namespace B12_14

/-- A thing on a grocer's shelf. Nicotine is measured in picograms. -/
structure Thing where
  nicotinePg : Nat
  isTobaccoOrDerivative : Bool
  isTherapeuticProduct : Bool
  isRawVegetable : Bool

/-- s 2(1): "any article, object or thing that contains nicotine" (since 1 May 2026, "or a nicotine analogue"), less the listed exclusions. -/
def TobaccoSubstitute (t : Thing) : Prop :=
  0 < t.nicotinePg ∧ t.isTobaccoOrDerivative = false ∧ t.isTherapeuticProduct = false

/-- s 2(1): a tobacco substitute is a tobacco product, and so is tobacco itself. -/
def TobaccoProduct (t : Thing) : Prop :=
  t.isTobaccoOrDerivative = true ∨ TobaccoSubstitute t

/-- Sale of Food Act s 2A(2)(a) and (3)(f), for vegetables: food, unless a tobacco substitute. -/
def VegetableIsFood (t : Thing) : Prop :=
  t.isRawVegetable = true ∧ ¬ TobaccoProduct t

/-- A vegetable with a given amount of nicotine. -/
def vegetable (pg : Nat) : Thing := ⟨pg, false, false, true⟩

/-- For a vegetable, a single picogram decides everything: tobacco product if there is any nicotine,
food if there is none, and never both. -/
theorem any_trace_flips (pg : Nat) :
    (TobaccoProduct (vegetable pg) ↔ 0 < pg) ∧ (VegetableIsFood (vegetable pg) ↔ pg = 0) := by
  constructor
  · simp [TobaccoProduct, TobaccoSubstitute, vegetable]
  · simp [VegetableIsFood, TobaccoProduct, TobaccoSubstitute, vegetable]

/-- No safe level: for every positive limit, a vegetable at or below it is still caught. -/
theorem no_safe_level (limit : Nat) (h : 0 < limit) :
    ∃ pg, pg ≤ limit ∧ TobaccoProduct (vegetable pg) :=
  ⟨1, h, (any_trace_flips 1).1.mpr (by decide)⟩

/-- A tomato with a millionth of a gram (1,000,000 pg) against a carrot with none. -/
theorem example_tomato_carrot :
    TobaccoProduct (vegetable 1000000) ∧ ¬ VegetableIsFood (vegetable 1000000) ∧
      VegetableIsFood (vegetable 0) := by
  refine ⟨(any_trace_flips _).1.mpr (by decide), ?_, (any_trace_flips 0).2.mpr rfl⟩
  intro h
  exact absurd ((any_trace_flips _).2.mp h) (by decide)

#print axioms any_trace_flips
#print axioms no_safe_level
#print axioms example_tomato_carrot
end B12_14
