/-!
Making an unauthorised bearer note payable on demand can bring a fine up to its face value.
Provisions: Currency Act 1967, s 14(1)(a), (2), (3); s 23(1)(a).
Assumptions: a completed instrument (the note is signed and delivered), whole dollars, one instrument, one offence; destroying the cash is charged as one offence;
the fine "equal to the amount" is a maximum (Interpretation Act 1965, s 41).
-/
namespace B05_08

structure Instrument where
  amount : Nat
  toBearer : Bool
  onDemand : Bool
  permitted : Bool
  /-- A customer or constituent draws a cheque or draft on a banker or agent
  against money held by that banker or agent at the drawer’s disposal. -/
  qualifiesUnderSection14_2 : Bool

/-- Section 14(1)(a), subject to the full exception in s 14(2). -/
def forbidden (i : Instrument) : Bool :=
  i.toBearer && i.onDemand && !i.permitted && !i.qualifiesUnderSection14_2

/-- The largest fine. Section 14(3): "a fine equal to the amount of the bill, note or engagement". -/
def bearerFineMax (i : Instrument) : Nat := if forbidden i then i.amount else 0

/-- Section 23(1): destroying currency notes, at most $2,000 whatever their value. -/
def burningFineMax (valueBurnt : Nat) : Nat := if valueBurnt = 0 then 0 else 2000

/-- No ceiling: for any figure there is a forbidden note whose maximum fine is larger. -/
theorem no_ceiling (cap : Nat) : ∃ i : Instrument, forbidden i = true ∧ cap < bearerFineMax i :=
  ⟨⟨cap + 1, true, true, false, false⟩, rfl, by simp [bearerFineMax, forbidden]⟩

/-- Any forbidden note above $2,000 has a higher maximum fine than burning any quantity of cash. -/
theorem worse_than_burning (i : Instrument) (hf : forbidden i = true) (ha : 2000 < i.amount)
    (burnt : Nat) : burningFineMax burnt < bearerFineMax i := by
  simp only [burningFineMax, bearerFineMax, hf, ite_true]; split <;> omega

/-- A note payable only to a real identified payee has no bearer status here.
The hypothesis is non-bearer status. Naming someone alone does not establish it.
See Bills of Exchange Act 1949, ss 7(4), 8(3), 93 and 98. -/
theorem naming_a_payee_escapes (i : Instrument) (h : i.toBearer = false) :
    bearerFineMax i = 0 := by simp [bearerFineMax, forbidden, h]

/-- $1,000,000 promised to bearer against $1,000,000 burnt: 500 times the maximum fine. -/
theorem example_million :
    bearerFineMax ⟨1000000, true, true, false, false⟩ = 500 * burningFineMax 1000000 := by decide

#print axioms no_ceiling
#print axioms worse_than_burning
#print axioms naming_a_payee_escapes
#print axioms example_million
end B05_08
