/-!
# Under the old air conventions a passenger's life is capped like 500 kg of cargo, in gold

Provision: Carriage by Air Act 1988, Second Schedule (Warsaw Convention) and First Schedule
(Warsaw (Hague) Convention), art 22.

Assumptions: one of these two conventions governs the flight; no special contract, no declared value,
no wilful misconduct. The caps are maximums, not payouts. Weights in whole kilograms.
-/
namespace B13_03

inductive Convention | warsaw | hague

/-- art 22(1): cap for each passenger, in gold francs. -/
def passengerCap : Convention → Nat
  | .warsaw => 125000
  | .hague => 250000

/-- art 22(2): cap for registered baggage and cargo, in gold francs. -/
def cargoCap (kg : Nat) : Nat := 250 * kg

/-- The weight at which cargo reaches the passenger cap. -/
def breakEvenKg : Convention → Nat
  | .warsaw => 500
  | .hague => 1000

/-- Cargo has a higher cap than a passenger exactly when it weighs more than 500 kg (Warsaw) or
1,000 kg (Hague), whatever a franc is worth. -/
theorem cargo_beats_passenger_iff (c : Convention) (kg price : Nat) (hp : 0 < price) :
    passengerCap c * price < cargoCap kg * price ↔ breakEvenKg c < kg := by
  rw [Nat.mul_lt_mul_right hp]
  cases c <;> simp only [passengerCap, cargoCap, breakEvenKg] <;> omega

/-- art 22(4)/(5): a franc is 65.5 mg of gold, 900 parts in 1,000 fine. In hundredths of a milligram
of pure gold that is 655 * 9. -/
def pureGold (francs : Nat) : Nat := francs * (655 * 9)

/-- 7,368.75 g of pure gold per passenger under Warsaw, 14,737.5 g under Hague. -/
theorem gold_per_passenger :
    pureGold (passengerCap .warsaw) = 736875 * 1000 ∧
    pureGold (passengerCap .hague) = 1473750 * 1000 := by decide

#print axioms cargo_beats_passenger_iff
#print axioms gold_per_passenger
end B13_03
