/-!
# An old conviction can bar you from advising the President, not from being President

Provisions: Constitution, Arts 19(2)(d), 37E(a) and (c), 45(1)(a) and (e), 45(2).

Assumptions: only the unsound-mind and conviction disqualifications are modelled; the conviction is
one both Articles cover. Dates are ordered Gregorian dates (YYYYMMDD).
Use the actual expiry date supplied for the case, five calendar years from release or
imposition of the fine. The model compares dates after conviction.
-/
namespace B19_06

structure Person where
  jailMonths : Nat
  fine : Nat
  pardoned : Bool
  /-- First date outside the five-calendar-year period, absent early removal. -/
  expiryDate : Nat
  /-- the President lifted the Art 45 disqualification early -/
  lifted : Bool
  everUnsound : Bool
  nowUnsound : Bool

/-- The conviction test, in the same words in Arts 37E(c) and 45(1)(e). -/
def Convicted (p : Person) : Prop :=
  (p.jailMonths ≥ 12 ∨ p.fine ≥ 10000) ∧ p.pardoned = false

/-- Art 37E: the adviser. No end date. -/
def AdviserBarred (p : Person) : Prop :=
  (p.nowUnsound = true ∨ p.everUnsound = true) ∨ Convicted p

/-- Art 45 read with Art 19(2)(d): the President. Ends after 5 years or when lifted. -/
def PresidentBarred (p : Person) (day : Nat) : Prop :=
  (p.nowUnsound = true ∧ p.everUnsound = true) ∨
  (Convicted p ∧ p.lifted = false ∧ day < p.expiryDate)

theorem president_bar_implies_adviser_bar (p : Person) (day : Nat)
    (h : PresidentBarred p day) : AdviserBarred p := by
  rcases h with h | h
  · exact Or.inl (Or.inl h.1)
  · exact Or.inr h.1

theorem after_five_years (p : Person) (day : Nat) (hc : Convicted p)
    (hu : p.nowUnsound = false) (hd : p.expiryDate ≤ day) :
    ¬ PresidentBarred p day ∧ AdviserBarred p := by
  refine ⟨?_, Or.inr hc⟩
  rintro (h | h)
  · simp [hu] at h
  · omega

theorem recovered_illness (p : Person) (day : Nat) (he : p.everUnsound = true)
    (hn : p.nowUnsound = false) (hc : ¬ Convicted p) :
    ¬ PresidentBarred p day ∧ AdviserBarred p := by
  refine ⟨?_, Or.inl (Or.inr he)⟩
  rintro (h | h)
  · simp [hn] at h
  · exact hc h.1

/-- Release on 1 January 2020. The bar still applies on 30 and 31 December 2024. -/
theorem january_example :
    let p : Person := ⟨12, 0, false, 20250101, false, false, false⟩
    PresidentBarred p 20241230 ∧ PresidentBarred p 20241231 ∧
    ¬ PresidentBarred p 20250101 ∧ AdviserBarred p := by
  simp [PresidentBarred, AdviserBarred, Convicted]

#print axioms january_example
#print axioms president_bar_implies_adviser_bar
#print axioms after_five_years
#print axioms recovered_illness
end B19_06
