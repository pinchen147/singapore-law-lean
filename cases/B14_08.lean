/-!
# Under the work pass law, the illegal worker risks twice the boss's jail

Provisions: Employment of Foreign Manpower Act 1990, s 5(6) (employer without a valid work pass for
the worker), s 5(7) (the worker); Immigration Act 1959, s 57(1)(e), (1AA)(c) (employing an
immigration offender).

Assumptions: the employer is an individual and is charged under s 5(6), not with abetting the worker's
own offence under s 23(1). Maximum jail is compared, in months.
-/
namespace B14_08

/-- s 5(6)(a) and (b)(i): an individual employer's maximum jail, by number of earlier convictions. -/
def employerMaxJail (earlier : Nat) : Nat := if earlier = 0 then 12 else 12

/-- s 5(7): the worker's maximum jail; the subsection has no separate repeat tier. -/
def workerMaxJail : Nat := 24

/-- Immigration Act s 57(1AA)(c): maximum jail for employing an immigration offender, in months. -/
def immigrationActMaxJail : Nat := 24

/-- The boss's maximum jail across the two Acts. The Immigration Act applies only if the worker is
an immigration offender. -/
def bossMaxJail (earlier : Nat) (immigrationOffender : Bool) : Nat :=
  max (employerMaxJail earlier) (if immigrationOffender then immigrationActMaxJail else 0)

/-- s 5(6): the lowest fine a first-time employer who is fined can get, and the highest. -/
def employerFine : Nat × Nat := (5000, 30000)

/-- s 5(7): the worker's highest fine. -/
def workerMaxFine : Nat := 20000

/-- However often the employer has been convicted, the worker's maximum is double. -/
theorem worker_double_always (earlier : Nat) :
    workerMaxJail = 2 * employerMaxJail earlier := by
  simp [workerMaxJail, employerMaxJail]

/-- The caveat: the two maximums are equal exactly when the worker is also an immigration offender. -/
theorem gap_closes_for_immigration_offenders (earlier : Nat) (o : Bool) :
    bossMaxJail earlier o = workerMaxJail ↔ o = true := by
  cases o <;> simp [bossMaxJail, workerMaxJail, employerMaxJail, immigrationActMaxJail]

/-- The fines run the other way: the employer's cap is $10,000 higher. -/
theorem fines_run_the_other_way : employerFine.2 = workerMaxFine + 10000 := by decide

#print axioms worker_double_always
#print axioms gap_closes_for_immigration_offenders
#print axioms fines_run_the_other_way
end B14_08
