/-!
# Defying an online takedown order after conviction: up to $100,000 a day, person or company

Provisions: Online Criminal Harms Act 2023, s 50(7)(a), (b) (disabling direction), s 50(8) (access blocking
direction).

Assumptions: no reasonable excuse; the breach continues for `days` days after conviction, and for the internet
provider `days` counts every day of breach; fines only, jail ignored. Each part-day counts as a day. Whole dollars.
-/
namespace B22_04

/-- s 50(7)(a). -/
def individual (days : Nat) : Nat := 20000 + 100000 * days

/-- s 50(7)(b). -/
def corporation (days : Nat) : Nat := 1000000 + 100000 * days

/-- s 50(8): $20,000 a day, "but not exceeding in total $500,000". -/
def internetProvider (days : Nat) : Nat := min (20000 * days) 500000

/-- From day 5 on, and not before, one person's ceiling is above any internet provider's, however long
the provider has been in breach. -/
theorem individual_passes_provider_cap_iff (d : Nat) :
    (∀ p, internetProvider p < individual d) ↔ d ≥ 5 := by
  constructor
  · intro h
    have := h 25
    simp only [internetProvider, individual] at this; omega
  · intro h p
    simp only [internetProvider, individual]; omega

/-- The gap stays $980,000. The ratio of the corporate ceiling to the individual ceiling tends to 1. -/
theorem gap_never_grows (d : Nat) : corporation d = individual d + 980000 := by
  simp only [corporation, individual]; omega

/-- Section 50(8) reaches the total cap on day 25 of the breach. -/
theorem provider_cap_iff (p : Nat) : internetProvider p = 500000 ↔ p ≥ 25 := by
  unfold internetProvider
  omega

/-- Ten days: $1,020,000 for a person, of which $1,000,000 is the daily part; $2,000,000 for a corporation. -/
theorem example_numbers :
    individual 0 = 20000 ∧ corporation 0 = 50 * individual 0 ∧ individual 10 = 1020000 ∧
    corporation 10 = 2000000 ∧ individual 5 = 520000 ∧
    internetProvider 10 = 200000 ∧ internetProvider 25 = 500000 ∧ internetProvider 1000 = 500000 := by decide

#print axioms individual_passes_provider_cap_iff
#print axioms gap_never_grows
#print axioms provider_cap_iff
#print axioms example_numbers
end B22_04
