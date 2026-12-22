/-!
# Refusing mobilised auxiliary police leave: up to 3 years' jail. Sacking them: up to 6 months

Provisions: Police Force Act 2004, s 97(6) (two things an employer may not do), s 97(7) (their penalties).

Assumptions: the officer was mobilised under s 97(1) and the sacking is mainly because of it. For several officers,
one offence is counted for each and the maximum terms are added up. Jail is in months, fines in dollars.
-/
namespace B21_14

inductive Breach where
  /-- s 97(6)(a) -/
  | dismiss
  /-- s 97(6)(b) -/
  | refuseLeave

/-- s 97(7)(a) and (b): maximum jail. -/
def maxJail : Breach → Nat
  | .dismiss => 6
  | .refuseLeave => 36

/-- s 97(7)(a) and (b): maximum fine. -/
def maxFine : Breach → Nat
  | .dismiss => 2000
  | .refuseLeave => 5000

/-- Total maximum jail for a list of breaches. -/
def total (bs : List Breach) : Nat := (bs.map maxJail).foldr (· + ·) 0

theorem total_for_sackings (n : Nat) : total (List.replicate n .dismiss) = 6 * n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    simp only [total, List.replicate_succ, List.map_cons, List.foldr_cons] at *
    rw [ih]; simp only [maxJail]; omega

/-- It takes six sackings to reach the jail exposure of refusing leave to one officer. -/
theorem one_refusal_outweighs_up_to_five_sackings (n : Nat) :
    total (List.replicate n .dismiss) < total [.refuseLeave] ↔ n ≤ 5 := by
  rw [total_for_sackings]
  have : total [.refuseLeave] = 36 := rfl
  omega

theorem refusal_is_worse_on_both_scales :
    maxJail .refuseLeave = 6 * maxJail .dismiss ∧ maxFine .refuseLeave > maxFine .dismiss := by decide

#print axioms total_for_sackings
#print axioms one_refusal_outweighs_up_to_five_sackings
#print axioms refusal_is_worse_on_both_scales
end B21_14
