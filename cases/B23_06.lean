/-!
# On its words, hiring a licensed architecture company looks like an offence

Provisions: Architects Act 1991, s 10(5)(a) (who may supply), s 12(1A) (whom a client may engage), s 2 and s 15
(registered architects are persons on the register, by degree and examination), s 20 (licences for companies).

Assumptions: the client engages the company itself, for building works; no exemption order under s 36; the words
"subject to the provisions of this Act" in s 12(1A) are not read as letting in s 10(5) or s 25.
-/
namespace B23_06

/-- Who is offering the services. `inOrder`: has a practising certificate, or needs none and keeps to the conditions
of registration. -/
inductive Supplier
  | architect (inOrder : Bool)
  | licensedCorporation
  | licensedLLP
  | unlicensedCompany

/-- s 10(5)(a)(i) to (iii). -/
def maySupply : Supplier → Prop
  | .architect inOrder => inOrder = true
  | .licensedCorporation => True
  | .licensedLLP => True
  | .unlicensedCompany => False

/-- s 12(1A)(a) and (b): only a registered architect in good order. -/
def clientMayEngage : Supplier → Prop
  | .architect inOrder => inOrder = true
  | _ => False

theorem lawful_to_sell_unlawful_to_buy (s : Supplier) :
    (maySupply s ∧ ¬ clientMayEngage s) ↔ (s = .licensedCorporation ∨ s = .licensedLLP) := by
  cases s <;> simp [maySupply, clientMayEngage]

theorem licence_makes_no_difference_to_client :
    maySupply .licensedCorporation ∧ ¬ maySupply .unlicensedCompany ∧
    ¬ clientMayEngage .licensedCorporation ∧ ¬ clientMayEngage .unlicensedCompany := by
  simp [maySupply, clientMayEngage]

#print axioms lawful_to_sell_unlawful_to_buy
#print axioms licence_makes_no_difference_to_client
end B23_06
