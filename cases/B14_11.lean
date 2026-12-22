/-!
# A court officer caught extorting can be fined at most $100 per offence in the court's own inquiry

Provisions: Family Justice Act 2014, s 44(3); Environmental Public Health Act 1987, s 21(1)(c)(i).

Assumptions: only the summary inquiry in s 44 is modelled, with full repayment ordered. Damages, costs,
discipline and ordinary criminal law are separate.
-/
namespace B14_11

/-- s 44(3): the fine the District Judge may impose, in dollars, for a number of offences. -/
def AllowedFine (offences fine : Nat) : Prop := fine ≤ 100 * offences

/-- Environmental Public Health Act, s 21(1)(c)(i): first littering conviction. -/
def litterCap : Nat := 2000

/-- For one offence the fine is smaller than the sum extorted whenever that sum is over $100. -/
theorem fine_below_the_takings (extorted fine : Nat) (h : 100 < extorted)
    (hf : AllowedFine 1 fine) : fine < extorted := by
  simp only [AllowedFine] at hf; omega

/-- It takes at least 20 offences before the fine can reach the cap for one piece of litter. -/
theorem twenty_offences_to_match_litter (offences : Nat) :
    AllowedFine offences litterCap ↔ 20 ≤ offences := by
  simp only [AllowedFine, litterCap]; omega

#print axioms fine_below_the_takings
#print axioms twenty_offences_to_match_litter
end B14_11
