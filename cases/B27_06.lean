/-!
# Parks Act: picking a reserve's leaf can mean jail; felling giants elsewhere, only fines

Provisions: Parks and Trees Act 2005, ss 8(1)(a), 8(3), 13(1), 14(1), 14(2), 14(6).

Assumptions: no approval in either case; the big tree is in a tree conservation area, which s 13(1) keeps outside
parks and reserves, or on vacant land outside them, and is no immediate danger; daily fines for continuing offences are left out. Girth in centimetres.
-/
namespace B27_06

structure Penalty where
  fine : Nat
  months : Nat
  deriving DecidableEq

/-- Section 8(1)(a) and (3): collecting any part of any plant in a national park or nature reserve. -/
def leafInReserve : Penalty := ⟨50000, 6⟩

/-- Section 14(1) and (2): felling a tree in a conservation area or on vacant land, by girth. Nothing at or under one metre. -/
def fellingInConservationArea (girthCm : Nat) : Penalty :=
  if 100 < girthCm then ⟨50000, 0⟩ else ⟨0, 0⟩

/-- However large the tree, s 14 never allows jail, while the leaf always does. -/
theorem no_jail_for_any_tree (g : Nat) :
    (fellingInConservationArea g).months = 0 ∧ 0 < leafInReserve.months := by
  unfold fellingInConservationArea leafInReserve; split <;> simp

/-- The fine for the biggest tree is never above the fine for the leaf. -/
theorem fine_never_higher (g : Nat) : (fellingInConservationArea g).fine ≤ leafInReserve.fine := by
  unfold fellingInConservationArea leafInReserve; split <;> simp

/-- Section 14 starts just above one metre: a tree of exactly one metre is unprotected by it. -/
theorem protected_iff (g : Nat) : 0 < (fellingInConservationArea g).fine ↔ 100 < g := by
  unfold fellingInConservationArea; split <;> simp_all

#print axioms no_jail_for_any_tree
#print axioms fine_never_higher
#print axioms protected_iff

end B27_06
