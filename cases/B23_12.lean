/-!
# Late charity paperwork can mean up to three years’ jail, the same maximum as lying

Provisions: Charities Act 1994, s 14(2) (report due in 6 months), s 16 (default), s 45(1) and (3) (false information).

Assumptions: no extension and no reasonable excuse; maximum penalties. Whole dollars and years.
-/
namespace B23_12

inductive Wrong
  | lateReport (daysAfterConviction : Nat)
  | knowingLie

def maxFine : Wrong → Nat
  | .lateReport d => 10000 + 100 * d
  | .knowingLie => 10000

def maxJailYears : Wrong → Nat
  | .lateReport _ => 3
  | .knowingLie => 3

theorem lateness_never_below_lying (d : Nat) :
    maxFine (.lateReport d) ≥ maxFine .knowingLie ∧ maxJailYears (.lateReport d) = maxJailYears .knowingLie := by
  refine ⟨?_, rfl⟩
  simp only [maxFine]; omega

theorem lateness_costs_more_once_it_outlasts_conviction (d : Nat) :
    maxFine (.lateReport d) > maxFine .knowingLie ↔ d > 0 := by
  simp only [maxFine]; omega

theorem fifty_days : maxFine (.lateReport 50) = 15000 ∧ maxFine .knowingLie = 10000 := by decide

#print axioms lateness_never_below_lying
#print axioms lateness_costs_more_once_it_outlasts_conviction
#print axioms fifty_days
end B23_12
