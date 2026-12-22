/-!
# Co-op leaders: a paperwork conviction can bar for life, a fraud conviction need not

Provisions: Co-operative Societies Act 1979, s 60(1)(d) (any offence under the Act: not eligible, no
end date, no approval route) and s 60(3)(a) (fraud under another law, jailed: until 5 years after
release, or earlier with the Registrar's written approval).

Assumptions: a non-credit society; no exemption order by the Minister under s 97 or s 97A; no other disqualification in s 60 applies; one conviction, not set
aside. Time is counted in whole days, and 5 years is taken as 1,826 days.
-/
namespace B10_05

/-- The two convictions being compared. For fraud, the day of release from prison. -/
inductive Conviction
  | underCoopAct
  | fraudJailed (release : Nat)

/-- s 60(1)(d) and (3)(a): is a person convicted on day 0 barred on the given day? -/
def barred (c : Conviction) (approval : Bool) (day : Nat) : Prop :=
  match c with
  | .underCoopAct => True
  | .fraudJailed release => approval = false ∧ day ≤ release + 1826

/-- A conviction under the co-op Act bars on every later day, approval or not. -/
theorem coop_offence_bars_for_ever (approval : Bool) (day : Nat) :
    barred .underCoopAct approval day := trivial

/-- Whatever the length of the sentence, the fraud bar runs out even without approval. -/
theorem fraud_bar_ends (release day : Nat) (h : release + 1826 < day) (approval : Bool) :
    ¬ barred (.fraudJailed release) approval day := by
  intro hb
  have := hb.2
  omega

/-- With the Registrar's approval the fraud bar never bites at all. -/
theorem fraud_bar_can_be_waived (release day : Nat) :
    ¬ barred (.fraudJailed release) true day := by
  intro hb
  exact absurd hb.1 (by decide)

/-- So from some day on, only the person convicted under the co-op Act is still barred. -/
theorem eventually_only_the_coop_offender (release : Nat) :
    ∃ start, ∀ day, start ≤ day →
      barred .underCoopAct true day ∧ ¬ barred (.fraudJailed release) false day :=
  ⟨release + 1827, fun day h =>
    ⟨trivial, fraud_bar_ends release day (by omega) false⟩⟩

#print axioms coop_offence_bars_for_ever
#print axioms fraud_bar_ends
#print axioms fraud_bar_can_be_waived
#print axioms eventually_only_the_coop_offender

end B10_05
