/-!
# Under the GST Act, posing as a taxman avoids the triple penalty for fake GST

Provisions: Goods and Services Tax Act 1993, s 64A(2), (3) and s 65(b).

Assumptions: the collector acted without reasonable excuse or negligently; only the GST Act is compared, not
the Penal Code; the figures are the most that can be ordered. Whole dollars.
-/
namespace B01_03

inductive Collector where
  /-- registered traders and others listed in s 64A(5) -/
  | specified
  /-- appointed to administer the Act, s 64A(3)(b) -/
  | official
  /-- not appointed, but claims to be, s 64A(3)(c) -/
  | impostor
  /-- everyone else -/
  | ordinary
deriving DecidableEq

/-- s 64A(3): who is taken out of the offence in s 64A(2). -/
def excluded : Collector → Bool
  | .specified => true
  | .official => true
  | .impostor => true
  | .ordinary => false

/-- s 64A(2): a penalty of 3 times the amount, plus a fine of up to $10,000. Zero if excluded. -/
def under64A (c : Collector) (amount : Nat) : Nat := if excluded c then 0 else 3 * amount + 10000

/-- s 65(b): an impostor who collects tax faces a fine of up to $10,000. -/
def under65b (c : Collector) : Nat := if c = .impostor then 10000 else 0

/-- The most money at stake under these two offences together. -/
def exposure (c : Collector) (amount : Nat) : Nat := under64A c amount + under65b c

theorem impostor_exposure_never_grows (amount : Nat) : exposure .impostor amount = 10000 := by
  simp [exposure, under64A, under65b, excluded]

theorem posing_as_taxman_is_always_cheaper (amount : Nat) (h : amount > 0) :
    exposure .impostor amount < exposure .ordinary amount := by
  simp [exposure, under64A, under65b, excluded]; omega

/-- $50,000 collected: $160,000 against $10,000, sixteen times. -/
theorem example_numbers :
    exposure .ordinary 50000 = 160000 ∧ exposure .impostor 50000 = 10000 ∧
    exposure .ordinary 50000 = 16 * exposure .impostor 50000 := by decide

#print axioms impostor_exposure_never_grows
#print axioms posing_as_taxman_is_always_cheaper
#print axioms example_numbers
end B01_03
