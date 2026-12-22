/-!
# A company convicted of insider trading can pay a smaller penalty than one never convicted

Provisions: Securities and Futures Act 2001, ss 221(1), 232(2) and (3), 233(2), 333(1).

Assumptions
* The offender is a corporation. One contravention, one charge.
* Only the fine or civil penalty is compared. Victims' compensation, confiscation of benefits,
  licence action and the liability of officers are left out.
* Whole dollars. `gain` is the profit made or the loss avoided.
-/
namespace B08_02

/-- s 221(1): the maximum fine for insider trading, before s 333. -/
def baseFine : Nat := 250000

/-- s 333(1): a corporation's maximum is twice the ordinary maximum fine. -/
def criminalMax : Nat := 2 * baseFine

/-- s 232(2): the greater of 3 times the gain and $2 million. -/
def civilMax (gain : Nat) : Nat := max (3 * gain) 2000000

inductive Status | notProsecuted | convicted
  deriving DecidableEq

/-- The most the State can take by fine or civil penalty. After a conviction, s 233(2) stops a
civil penalty action from being commenced. -/
def mostPayable (s : Status) (gain : Nat) : Nat :=
  match s with
  | .convicted => criminalMax
  | .notProsecuted => civilMax gain

/-- For every gain, the ceiling without a conviction is at least 4 times the ceiling with one. -/
theorem conviction_lowers_ceiling (gain : Nat) :
    4 * mostPayable .convicted gain ≤ mostPayable .notProsecuted gain := by
  simp only [mostPayable, criminalMax, baseFine, civilMax]
  omega

/-- Once the gain passes $500,000, the convicted company's maximum fine is less than its gain. -/
theorem crime_can_pay (gain : Nat) (h : 500000 < gain) : mostPayable .convicted gain < gain := by
  simp only [mostPayable, criminalMax, baseFine]
  omega

/-- A $10 million gain: $500,000 if convicted, $30 million if sued instead, 60 times as much. -/
theorem example_ten_million :
    mostPayable .convicted 10000000 = 500000 ∧
    mostPayable .notProsecuted 10000000 = 30000000 ∧ 60 * 500000 = 30000000 := by decide

#print axioms conviction_lowers_ceiling
#print axioms crime_can_pay
#print axioms example_ten_million
end B08_02
