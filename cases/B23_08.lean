/-!
# Vandals smash a boundary mark and the landowners can get the bill

Provisions: Boundaries and Survey Maps Act 1998, s 10(2) (Chief Surveyor may recover repair costs from the owners),
s 11(1) (vandal: fine up to $1,000 and up to 3 times the cost), s 11(3) (vandal not found: owners may be ordered to
pay).

Assumptions: the mark serves as a boundary of the owners' lands and was put up by the Chief Surveyor; the powers are
used to the full; no survey is needed, so the cost is the repair alone. Whole dollars.
-/
namespace B23_08

structure Damage where
  repairCost : Nat
  vandalFound : Bool
  ownersAtFault : Bool

/-- s 10(2): a mark that "has been injured, destroyed or removed", by anyone. No fault is asked for. -/
def section10 (d : Damage) : Nat := d.repairCost

/-- s 11(3): the same cost, when the offender cannot be found. -/
def section11_3 (d : Damage) : Nat := if d.vandalFound then 0 else d.repairCost

/-- The cost is recovered once: whichever section gives more. -/
def ownersCanBeBilled (d : Damage) : Nat := max (section10 d) (section11_3 d)

/-- s 11(1): the most a convicted vandal can be made to pay. -/
def vandalPays (d : Damage) : Nat := if d.vandalFound then 1000 + 3 * d.repairCost else 0

theorem owners_billed_in_full_whatever_happened (d : Damage) : ownersCanBeBilled d = d.repairCost := by
  simp only [ownersCanBeBilled, section10, section11_3]; split <;> omega

theorem catching_the_vandal_collects_over_four_times (d : Damage) (h : d.vandalFound = true) :
    vandalPays d + ownersCanBeBilled d = 1000 + 4 * d.repairCost := by
  rw [owners_billed_in_full_whatever_happened]; simp only [vandalPays, h, ite_true]; omega

/-- A $2,000 mark and blameless owners. -/
theorem two_thousand_dollar_mark :
    ownersCanBeBilled ⟨2000, false, false⟩ = 2000 ∧ ownersCanBeBilled ⟨2000, true, false⟩ = 2000 ∧
    vandalPays ⟨2000, true, false⟩ = 7000 := by decide

#print axioms owners_billed_in_full_whatever_happened
#print axioms catching_the_vandal_collects_over_four_times
#print axioms two_thousand_dollar_mark
end B23_08
