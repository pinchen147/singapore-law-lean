/-!
# In one labour law, illegal strikes risk twice the jail of life-endangering walkouts

Provisions: Trade Disputes Act 1941, ss 3(1), 5(1), 9 and 11.

Assumptions
* Only offences under this Act are compared. The Penal Code may add more for violence or harm.
* Jail is counted in months; fines are in dollars. All figures are maximums.
-/
namespace B12_08

/-- s 3(1): the three ways industrial action becomes illegal. None requires harm or violence. -/
structure Action where
  otherObject : Bool        -- s 3(1)(a)
  beforeCourt : Bool        -- s 3(1)(b)
  coercesGovernment : Bool  -- s 3(1)(c)
  peaceful : Bool

def Illegal (a : Action) : Prop :=
  a.otherObject = true ∨ a.beforeCourt = true ∨ a.coercesGovernment = true

instance (a : Action) : Decidable (Illegal a) := by unfold Illegal; infer_instance

/-- s 5(1): maximum jail for a person who takes part. -/
def strikeJail (a : Action) : Nat := if Illegal a then 6 else 0

/-- The other wrongs punished by the Act. -/
inductive Wrong
  | violenceToCompel        -- s 9(a)
  | breachEndangeringLife   -- s 11

/-- ss 9 and 11: (maximum fine, maximum jail). -/
def wrongPenalty : Wrong → Nat × Nat
  | .violenceToCompel => (2000, 3)
  | .breachEndangeringLife => (2000, 3)

/-- Any illegal action, however peaceful, carries twice the jail of either wrong. -/
theorem strike_double (a : Action) (w : Wrong) (h : Illegal a) :
    strikeJail a = 2 * (wrongPenalty w).2 := by
  cases w <;> simp [strikeJail, h, wrongPenalty]

/-- Whether the action was peaceful never changes the maximum. -/
theorem peace_is_no_discount (a : Action) (p : Bool) :
    strikeJail { a with peaceful := p } = strikeJail a := rfl

/-- A peaceful sympathy strike: 6 months. Malicious breach that endangers life: 3 months. -/
theorem example_sympathy :
    strikeJail ⟨true, false, false, true⟩ = 6 ∧ (wrongPenalty .breachEndangeringLife).2 = 3 := by
  decide

#print axioms strike_double
#print axioms peace_is_no_discount
#print axioms example_sympathy
end B12_08
