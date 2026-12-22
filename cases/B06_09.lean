/-!
# A niece can claim small insurance money without probate; a grandchild usually cannot

Provisions: Insurance Act 1966, s 150(12); Central Provident Fund Act 1953, s 25(7); Intestate Succession
Act 1967, s 7, rules 3 and 6.

Assumptions: no nomination or qualifying will; "child" does not include a grandchild; the deceased left no
spouse or parent, and any child who died left the grandchildren counted here.
-/
namespace B06_09

inductive Kin where
  | widower | widow | child | grandchild | parent | brother | sister | nephew | niece
  | grandparent | uncle | aunt
  deriving DecidableEq

open Kin

/-- Insurance Act s 150(12), "proper claimant", paragraph (b). -/
def insuranceList : List Kin := [widower, widow, parent, child, brother, sister, nephew, niece]

/-- CPF Act s 25(7), "proper claimant", paragraph (b). -/
def cpfList : List Kin :=
  [widower, widow, child, grandchild, parent, brother, sister, nephew, niece, grandparent, uncle, aunt]

/-- Paragraph (a) or (b) of the definition: an executor, or a listed relative. -/
def properClaimant (executor : Bool) (r : Kin) : Prop := executor = true ∨ r ∈ insuranceList

/-- Whether nephews and nieces inherit, with no spouse or parent alive: only if there are no
descendants (rules 3 and 6). -/
def nieceInherits (children grandchildren : Nat) : Bool := children + grandchildren == 0

/-- A grandchild qualifies only by being the executor. -/
theorem grandchild_only_as_executor (e : Bool) : properClaimant e grandchild ↔ e = true := by
  cases e <;> simp [properClaimant, insuranceList]

/-- Any number of grandchildren shuts the niece out of the estate, yet she is a proper claimant. -/
theorem niece_claims_but_never_inherits (c g : Nat) (hg : 0 < g) :
    properClaimant false niece ∧ ¬ properClaimant false grandchild ∧ nieceInherits c g = false := by
  refine ⟨by simp [properClaimant, insuranceList], by simp [properClaimant, insuranceList], ?_⟩
  simp [nieceInherits]; omega

/-- The CPF list has everyone on the insurance list, plus exactly four more relations. -/
theorem cpf_list_is_wider (r : Kin) :
    (r ∈ insuranceList → r ∈ cpfList) ∧
    (r ∈ cpfList ∧ r ∉ insuranceList ↔ r = grandchild ∨ r = grandparent ∨ r = uncle ∨ r = aunt) := by
  cases r <;> decide

#print axioms grandchild_only_as_executor
#print axioms niece_claims_but_never_inherits
#print axioms cpf_list_is_wider
end B06_09
