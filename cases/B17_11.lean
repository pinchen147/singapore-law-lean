/-!
# Read literally, ten sick days would pay some gig workers $2,700, not $270

Provision: Work Injury Compensation Act 2019, Fifth Schedule, Part 3, para 4(2), inserted by the
Platform Workers Act 2024, Ninth Schedule.

Assumptions
* The worker's average daily earnings are unavailable, so para 4(2) applies.
* All leave days fall within one year of the accident.
Units: whole dollars.
-/
namespace B17_11

/-- The formula in para 4(2): $27 x D, where D is the number of days of leave. -/
def formula (D : Nat) : Nat := 27 * D

/-- Sensible reading: the formula is the whole payment. -/
def intended (D : Nat) : Nat := formula D

/-- Literal reading: the worker is entitled "for each day" of leave to the formula amount. -/
def literal (D : Nat) : Nat := ((List.range D).map (fun _ => formula D)).sum

/-- The literal total grows with the square of the days: D times the sensible one. -/
theorem literal_eq (D : Nat) : literal D = D * intended D := by
  unfold literal intended
  rw [List.map_const', List.sum_replicate_nat, List.length_range]

/-- The two readings agree only for no leave or a single day. -/
theorem agree_iff (D : Nat) : literal D = intended D ↔ D ≤ 1 := by
  rw [literal_eq]
  unfold intended formula
  constructor
  · intro h
    by_cases hD : D ≤ 1
    · exact hD
    · have h2 : 2 * (27 * D) ≤ D * (27 * D) := Nat.mul_le_mul_right _ (by omega)
      omega
  · intro h
    have : D = 0 ∨ D = 1 := by omega
    rcases this with rfl | rfl <;> rfl

/-- Ten days: $270 or $2,700. One hundred days: $2,700 or $270,000. -/
theorem example_days :
    intended 10 = 270 ∧ literal 10 = 2700 ∧ intended 100 = 2700 ∧ literal 100 = 270000 := by
  simp [literal_eq, intended, formula]

#print axioms literal_eq
#print axioms agree_iff
#print axioms example_days
end B17_11
