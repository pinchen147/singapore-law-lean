/-!
SAMPLE. The Kite Offences Act is made up. Fines are in whole dollars.
-/
namespace S01_02

inductive Offence | theft | lateReturn

/-- s 4(1) and s 9(3): the highest fine for each offence. -/
def maxFine : Offence → Nat
  | .theft => 1000
  | .lateReturn => 5000

theorem late_exceeds_theft : maxFine .theft < maxFine .lateReturn := by decide

#print axioms late_exceeds_theft

end S01_02
