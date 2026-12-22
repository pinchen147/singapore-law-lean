/-!
# One delivery on foot can double a car courier's assessed CPF earnings

Provisions: Central Provident Fund Act 1953, new Fourth Schedule, Part 1, paras 1, 2, 3(b) and table
(Platform Workers Act 2024, Fourth Schedule).

Assumptions: all tasks are in one platform service for one operator, and the earnings for each task
cannot be determined singly. `e` is the total platform earnings; assessed amounts are times 100.
-/
namespace B18_13

inductive Mode where
  | car            -- motor vehicle other than a motorcycle
  | motorcycle     -- or personal mobility device or power-assisted bicycle
  | foot           -- or public transport or ordinary bicycle
  deriving DecidableEq

/-- The table: fixed expenses deduction in percent. -/
def percent : Mode → Nat
  | .car => 60
  | .motorcycle => 35
  | .foot => 20

/-- para 3(b): the lowest of the percentages for the tasks. -/
def lowest : List Mode → Nat
  | [] => 60
  | m :: ms => min (percent m) (lowest ms)

/-- para 1: earnings less the deduction, times 100. -/
def assessed100 (e : Nat) (tasks : List Mode) : Nat := e * (100 - lowest tasks)

theorem lowest_ge (l : List Mode) : 20 ≤ lowest l := by
  induction l with
  | nil => decide
  | cons m ms ih =>
    have : 20 ≤ percent m := by cases m <;> decide
    simp only [lowest]
    omega

theorem foot_sets_the_rate (l : List Mode) (h : Mode.foot ∈ l) : lowest l = 20 := by
  induction l with
  | nil => cases h
  | cons m ms ih =>
    have hg := lowest_ge ms
    simp only [lowest]
    rcases List.mem_cons.mp h with h | h
    · rw [← h]
      simp only [percent]
      omega
    · have := ih h
      have : 20 ≤ percent m := by cases m <;> decide
      omega

theorem all_car (n : Nat) : lowest (List.replicate n .car) = 60 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [List.replicate_succ, lowest, ih, percent]; decide

/-- For any earnings and any number of car jobs, adding a single job on foot for the same total pay
exactly doubles the assessed earnings. -/
theorem one_walk_doubles (e n : Nat) :
    assessed100 e (.foot :: List.replicate n .car) = 2 * assessed100 e (List.replicate n .car) := by
  unfold assessed100
  rw [foot_sets_the_rate _ (List.mem_cons_self ..), all_car]
  omega

/-- $2,000 for 100 car jobs: $800 assessed. With one of the 100 on foot: $1,600. -/
theorem worked_example :
    assessed100 2000 (List.replicate 100 .car) = 800 * 100 ∧
    assessed100 2000 (.foot :: List.replicate 99 .car) = 1600 * 100 := by
  rw [one_walk_doubles]
  unfold assessed100
  rw [all_car, all_car]
  decide

#print axioms foot_sets_the_rate
#print axioms one_walk_doubles
#print axioms worked_example
end B18_13
