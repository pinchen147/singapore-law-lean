/-!
# Co-op leaders: a paperwork conviction can bar for life, a fraud conviction need not

Provisions: Co-operative Societies Act 1979, s 60(1)(d) (any offence under the Act: not eligible, no
end date, no approval route) and s 60(3)(a) (fraud under another law, jailed: until 5 years after
release, or earlier with the Registrar's written approval).

Assume a non-credit society, one conviction that still stands, no other disqualification
and no ministerial exemption under s 97 or 97A. Day 0 is the date of conviction.
For s 60(3)(a), lastBarredDay is the last day covered by the statutory period ending
5 calendar years after release, absent written approval. It is supplied as an input.
-/
namespace B10_05

/-- The two convictions being compared. -/
inductive Conviction
  | underCoopAct
  | fraudJailed (lastBarredDay : Nat)

/-- s 60(1)(d) and (3)(a): is a person convicted on day 0 barred on the given day? -/
def barred (c : Conviction) (approval : Bool) (day : Nat) : Prop :=
  match c with
  | .underCoopAct => True
  | .fraudJailed lastBarredDay => approval = false ∧ day ≤ lastBarredDay

/-- A conviction under the co-op Act bars on every later day, approval or not. -/
theorem coop_offence_bars_for_ever (approval : Bool) (day : Nat) :
    barred .underCoopAct approval day := trivial

/-- After the statutory period the fraud bar no longer applies, even without approval. -/
theorem fraud_bar_ends (lastBarredDay day : Nat) (h : lastBarredDay < day) (approval : Bool) :
    ¬ barred (.fraudJailed lastBarredDay) approval day := by
  intro hb
  have := hb.2
  omega

/-- The fraud bar does not apply when the Registrar gives written approval. -/
theorem fraud_bar_can_be_waived (lastBarredDay day : Nat) :
    ¬ barred (.fraudJailed lastBarredDay) true day := by
  intro hb
  exact absurd hb.1 (by decide)

/-- So from some day on, only the person convicted under the co-op Act is still barred. -/
theorem eventually_only_the_coop_offender (lastBarredDay : Nat) :
    ∃ start, ∀ day, start ≤ day →
      barred .underCoopAct true day ∧ ¬ barred (.fraudJailed lastBarredDay) false day :=
  ⟨lastBarredDay + 1, fun day h =>
    ⟨trivial, fraud_bar_ends lastBarredDay day (by omega) false⟩⟩

#print axioms coop_offence_bars_for_ever
#print axioms fraud_bar_ends
#print axioms fraud_bar_can_be_waived
#print axioms eventually_only_the_coop_offender

end B10_05
