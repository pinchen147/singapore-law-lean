/-!
# A child's scooter becomes a regulated vehicle on the 12th birthday

Provisions: Active Mobility Act 2017, s 2(1) ("wheeled toy", "pedestrian" para (d), "personal mobility device"),
s 15(1), (4)(a).

Assumptions: a foot-powered child's scooter built to carry people; a pedestrian-only path; the rider is not
crossing it or avoiding an obstruction; no Gazette order excludes the scooter; first offence. Age in whole years.
-/
namespace B22_10

inductive Wheels where
  | childScooter | inlineSkates
deriving DecidableEq

inductive Status where
  | pedestrian | deviceRider
deriving DecidableEq

/-- s 2(1): a child's scooter is a wheeled toy only while used by a child below 12; otherwise it is a personal
mobility device. Skates make the user a pedestrian at any age. -/
def status (w : Wheels) (age : Nat) : Status :=
  match w with
  | .inlineSkates => .pedestrian
  | .childScooter => if age < 12 then .pedestrian else .deviceRider

/-- s 15(4)(a): the most a first offender can be fined for riding on a pedestrian-only path. -/
def maxFine (w : Wheels) (age : Nat) : Nat := if status w age = .deviceRider then 2000 else 0

/-- On the scooter, the offence starts exactly at 12 and never stops. -/
theorem scooter_offence_iff_12 (age : Nat) : maxFine .childScooter age = 2000 ↔ age ≥ 12 := by
  by_cases h : age < 12
  · simp [maxFine, status, h]
  · simp [maxFine, status, h]; omega

/-- On skates there is no offence at any age. -/
theorem skater_never (age : Nat) : maxFine .inlineSkates age = 0 := by simp [maxFine, status]

theorem example_numbers :
    maxFine .childScooter 11 = 0 ∧ maxFine .childScooter 12 = 2000 ∧ maxFine .inlineSkates 40 = 0 := by decide

#print axioms scooter_offence_iff_12
#print axioms skater_never
#print axioms example_numbers
end B22_10
