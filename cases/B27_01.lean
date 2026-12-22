/-!
# An all-foreign limited partnership counts as "Singapore-controlled"

Provisions: Foreign Interference (Countermeasures) Act 2021, ss 55(1), 56(a).

Assumptions: the recipient is not a "Part 4" person; the donor gives its own money. Whether business is carried on
wholly or mainly in Singapore, and whether other law or the constitution bars the gift, are inputs.
-/
namespace B27_01

/-- How the partnership is registered. -/
inductive Registration
  | firm                -- Business Names Registration Act 2014
  | limitedPartnership  -- Limited Partnerships Act 2008

structure Partnership where
  registration : Registration
  citizens : Nat          -- partners who are citizens
  singaporeEntities : Nat -- partners that are Singapore entities
  others : Nat            -- every other partner
  businessInSingapore : Prop
  barredFromDonating : Prop

/-- Section 55(1), "Singapore-controlled partnership": (a) a firm needs a majority; (b) registration is enough. -/
def SingaporeControlled (p : Partnership) : Prop :=
  match p.registration with
  | .firm => p.others < p.citizens + p.singaporeEntities
  | .limitedPartnership => True

/-- Section 55(1), "permissible donor" (c), for a partnership. -/
def PermissibleDonor (p : Partnership) : Prop :=
  SingaporeControlled p ∧ p.businessInSingapore ∧ ¬ p.barredFromDonating

/-- For a limited partnership, who the partners are never matters. -/
theorem limited_partnership_donor_iff (p : Partnership) (h : p.registration = .limitedPartnership) :
    PermissibleDonor p ↔ p.businessInSingapore ∧ ¬ p.barredFromDonating := by
  simp [PermissibleDonor, SingaporeControlled, h]

/-- An ordinary firm with no citizen and no Singapore entity among its partners is never a permissible donor. -/
theorem foreign_firm_never (p : Partnership) (h : p.registration = .firm)
    (hc : p.citizens = 0) (he : p.singaporeEntities = 0) : ¬ PermissibleDonor p := by
  simp [PermissibleDonor, SingaporeControlled, h, hc, he]

/-- The same all-foreign partners, any number of them: barred as a firm, allowed as a limited partnership. -/
theorem same_partners_opposite_answers (n : Nat) :
    ¬ PermissibleDonor ⟨.firm, 0, 0, n, True, False⟩ ∧
    PermissibleDonor ⟨.limitedPartnership, 0, 0, n, True, False⟩ := by
  simp [PermissibleDonor, SingaporeControlled]

#print axioms limited_partnership_donor_iff
#print axioms foreign_firm_never
#print axioms same_partners_opposite_answers

end B27_01
