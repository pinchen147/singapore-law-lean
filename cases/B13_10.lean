/-!
# Owe your condo $1: barred from its council election. Bankrupt but declared: allowed

Provision: Building Maintenance and Strata Management Act 2004, s 53(7)(a) and (9).

Assumptions: the candidate is an owner aged 21 or more, otherwise eligible under s 53(6) and (8).
`arrears d` is what is overdue on the lot on day `d`, in cents.
-/
namespace B13_10

structure Candidate where
  arrears : Int → Nat
  bankrupt : Bool
  /-- declared in writing at nomination, s 53(9) -/
  declared : Bool

/-- s 53(7)(a): the test is applied on the 3rd day before the election. s 53(9): a bankrupt must declare. -/
def eligible (c : Candidate) (election : Int) : Bool :=
  decide (c.arrears (election - 3) = 0) && (!c.bankrupt || c.declared)

/-- Any arrears at all on the third day before bar the owner, whatever is paid afterwards. -/
theorem one_cent_bars (c : Candidate) (election : Int) (h : 0 < c.arrears (election - 3)) :
    eligible c election = false := by
  have : c.arrears (election - 3) ≠ 0 := by omega
  simp [eligible, this]

/-- Every bankrupt who declares it and is paid up on that day may stand. -/
theorem declared_bankrupt_may_stand (c : Candidate) (election : Int)
    (h : c.arrears (election - 3) = 0) (hd : c.declared = true) :
    eligible c election = true := by
  simp [eligible, h, hd]

/-- Owes $1.20 until two days before the election, then pays: barred. Declared bankrupt, paid up: allowed. -/
theorem example_pair :
    eligible ⟨fun d => if d < 98 then 120 else 0, false, false⟩ 100 = false ∧
    eligible ⟨fun _ => 0, true, true⟩ 100 = true := by decide

#print axioms one_cent_bars
#print axioms declared_bankrupt_may_stand
#print axioms example_pair
end B13_10
