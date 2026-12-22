/-!
One share can decide whether a company's past losses survive or vanish forever.
Provisions: Income Tax Act 1947, s 37(12), (13) and (14)(a); s 43(1)(a) for the 17% rate.
Assumptions: fully paid shares of one kind; the Comptroller accepts holders of exactly 50% as the same
shareholders (the Act makes 50% a minimum); the Comptroller accepts holders of exactly 50% as the same
shareholders (the Act makes 50% a minimum); no exemption by the Minister under s 37(16);
the company later has enough profit taxed at 17% to use the loss.
Money in whole dollars.
-/
namespace B02_06

/-- s 37(14)(a): the same persons hold not less than 50% of the issued shares on both dates. -/
def sameOwners (issued same : Nat) : Bool := 2 * same ≥ issued

/-- s 37(12) and (13): the loss usable in the `k`-th year it is claimed, where `same j` is the
number of shares still held by the same persons at the `j`-th claim. One failure is final. -/
def usable (issued loss : Nat) (same : Nat → Nat) : Nat → Nat
  | 0 => if sameOwners issued (same 0) then loss else 0
  | k + 1 => if sameOwners issued (same (k + 1)) then usable issued loss same k else 0

/-- For a company of any even size, exactly half keeps the whole loss, one share less keeps none. -/
theorem one_share (n loss : Nat) (hn : n ≥ 1) :
    usable (2 * n) loss (fun _ => n) 0 = loss ∧
    usable (2 * n) loss (fun _ => n - 1) 0 = 0 := by
  constructor
  · simp [usable, sameOwners]
  · simp [usable, sameOwners]; omega

/-- Once the test fails, the loss is zero in every later year, even if the old owners return. -/
theorem lost_forever (issued loss : Nat) (same : Nat → Nat) (j : Nat)
    (h : 2 * same j < issued) (k : Nat) : usable issued loss same (j + k) = 0 := by
  have hf : sameOwners issued (same j) = false := by simp [sameOwners]; omega
  induction k with
  | zero => cases j <;> simp_all [usable]
  | succ k ih =>
    show usable issued loss same (j + k + 1) = 0
    simp [usable, ih]

/-- 1,000,000 shares and a $1,000,000 loss: the one share is worth $170,000 of tax. -/
theorem example_value :
    usable 1000000 1000000 (fun _ => 500000) 0 * 17 / 100 = 170000 ∧
    usable 1000000 1000000 (fun _ => 499999) 0 * 17 / 100 = 0 := by decide

#print axioms one_share
#print axioms lost_forever
#print axioms example_value
end B02_06
