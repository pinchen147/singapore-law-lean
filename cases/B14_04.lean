/-!
# As written, a foreign guest in your home is presumed to be your employee

Provisions: Employment of Foreign Manpower Act 1990, s 6 (presumption), s 2 ("foreigner",
"premises", "occupier").

Assumptions: a home is a "building" and so "premises". The presumption is rebuttable, and it covers
employment only: the other parts of a s 5 offence are not modelled.
-/
namespace B14_04

/-- s 2: a foreigner is anyone who is neither a citizen nor a permanent resident. -/
inductive Status where
  | citizen
  | permanentResident
  | neither
deriving DecidableEq

/-- s 2 "premises" includes buildings, land and vehicles; a home is a building. -/
inductive Place where
  | home
  | worksite
  | land
  | vehicle
deriving DecidableEq

inductive Purpose where
  | visiting
  | working
deriving DecidableEq

structure Found where
  status : Status
  place : Place
  purpose : Purpose

def isPremises : Place → Bool
  | .home | .worksite | .land | .vehicle => true

/-- s 6: where a foreigner is found at any premises, the occupier is presumed to employ him,
until the contrary is proved. -/
def PresumedEmployed (f : Found) (contraryProved : Bool) : Prop :=
  f.status = .neither ∧ isPremises f.place = true ∧ contraryProved = false

/-- Place and purpose never matter: only the person's status does. -/
theorem only_status_matters (f : Found) :
    PresumedEmployed f false ↔ f.status = .neither := by
  cases f with
  | mk s p q => cases p <;> simp [PresumedEmployed, isPremises]

/-- A friend from abroad visiting your home is presumed to work for you; a citizen friend is not. -/
theorem foreign_and_local_guest :
    PresumedEmployed ⟨.neither, .home, .visiting⟩ false ∧
    ¬ PresumedEmployed ⟨.citizen, .home, .visiting⟩ false := by
  simp [PresumedEmployed, isPremises]

/-- Proving the contrary always ends the presumption. -/
theorem proof_rebuts (f : Found) : ¬ PresumedEmployed f true := by
  simp [PresumedEmployed]

#print axioms only_status_matters
#print axioms foreign_and_local_guest
#print axioms proof_rebuts
end B14_04
