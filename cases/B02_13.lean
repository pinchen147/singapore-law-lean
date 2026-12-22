/-!
Careless and deliberate false cash-payout claims both carry up to 3 years' jail.
Provisions: Income Tax Act 1947, s 37S(1) to (4) (inserted by Act 30 of 2023), same figures as
s 37M(1) to (4).
Assumptions: one conviction, so the minimum terms for repeat offenders do not arise.
Money in whole dollars.
-/
namespace B02_13

/-- One step on the ladder: multiple of the payout, maximum fine, maximum jail in years. -/
structure Tier where
  multiple : Nat
  maxFine : Nat
  maxJail : Nat

/-- s 37S(1) false information; (2) without reasonable excuse or through negligence; (3) wilfully
with intent; (4) wilfully with false books or fraud. -/
def ladder : List Tier := [⟨1, 0, 0⟩, ⟨2, 5000, 3⟩, ⟨3, 10000, 3⟩, ⟨4, 50000, 5⟩]

/-- The most money a conviction can cost for a false claim of `payout`. -/
def money (t : Tier) (payout : Nat) : Nat := t.multiple * payout + t.maxFine

/-- Every pair of neighbouring steps, lower step first. -/
def steps : List (Tier × Tier) := ladder.zip ladder.tail

/-- For every payout, the money rises at every step of the ladder. -/
theorem money_always_rises (payout : Nat) :
    ∀ p ∈ steps, money p.1 payout < money p.2 payout := by
  intro p hp
  simp only [steps, ladder, List.tail, List.zip, List.zipWith, List.mem_cons, List.not_mem_nil,
    or_false] at hp
  rcases hp with h | h | h <;> subst h <;> simp only [money] <;> omega

/-- The maximum jail term fails to rise at exactly one step: from careless to deliberate. -/
theorem jail_flat_at_one_step :
    steps.map (fun p => decide (p.1.maxJail < p.2.maxJail)) = [true, false, true] := by decide

/-- A $10,000 claim: at most $25,000 if careless and $40,000 if deliberate. -/
theorem example_claim :
    ladder.map (fun t => money t 10000) = [10000, 25000, 40000, 90000] := by decide

#print axioms money_always_rises
#print axioms jail_flat_at_one_step
#print axioms example_claim
end B02_13
