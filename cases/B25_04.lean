/-!
# Inherit a share of any land and HDB may take your flat

Provisions: Housing and Development Act 1959, s 63(1)(b) and (2).

Assumptions: the person is the owner, the spouse or an authorised occupier; the inherited interest has actually
passed to that person; no exemption under s 63(10). The ground only gives HDB a power, which it need not use.
Values in whole dollars; the $250,000 limit has not been raised by the Minister.
-/
namespace B25_04

inductive Asset
  | land | home | commercial | cash
  deriving DecidableEq

structure Gain where
  asset : Asset
  value : Nat              -- value of the property in dollars
  shareOneIn : Nat         -- a share of one part in this many
  byOperationOfLaw : Bool  -- came without the person choosing it
  priorConsent : Bool      -- HDB's prior written consent
  forBusiness : Bool

/-- Section 63(2): commercial property, prior written consent, at most $250,000, for business use. -/
def exempt (g : Gain) : Bool :=
  g.asset == .commercial && g.priorConsent && decide (g.value ≤ 250000) && g.forBusiness

/-- Section 63(1)(b): any title, estate or interest in any other flat, house, building or land,
"whether by operation of law or otherwise". -/
def groundB (g : Gain) : Bool := g.asset != .cash && !exempt g

/-- Any gain of real property without HDB's prior consent meets the ground, whatever its value or share. -/
theorem any_share_without_consent (g : Gain) (hp : g.asset ≠ .cash) (hc : g.priorConsent = false) :
    groundB g = true := by
  simp [groundB, exempt, hp, hc]

/-- For land or a home, not even HDB's consent brings the s 63(2) exemption. -/
theorem consent_no_exemption_for_land (g : Gain) (h : g.asset = .land ∨ g.asset = .home) :
    groundB g = true := by
  rcases h with h | h <;> simp [groundB, exempt, h]

/-- Inherited money never meets the ground, however large the sum. -/
theorem cash_never (g : Gain) (h : g.asset = .cash) : groundB g = false := by
  simp [groundB, h]

/-- One-twentieth of a $20,000 plot meets the ground; $1 million in cash does not. -/
theorem plot_versus_million :
    groundB ⟨.land, 20000, 20, true, false, false⟩ = true ∧
    groundB ⟨.cash, 1000000, 1, true, false, false⟩ = false := by decide

#print axioms any_share_without_consent
#print axioms consent_no_exemption_for_land
#print axioms cash_never
#print axioms plot_versus_million

end B25_04
