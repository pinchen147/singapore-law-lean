/-!
# An old conviction can bar you from advising the President, not from being President

Provisions: Constitution, Arts 19(2)(d), 37E(a) and (c), 45(1)(a) and (e), 45(2).

Assumptions: only the unsound-mind and conviction disqualifications are modelled; the conviction is
one both Articles cover. Time is in days; the clock starts at release, or when a fine is imposed.
A year is taken as 365 days.
-/
namespace B19_06

structure Person where
  jailMonths : Nat
  fine : Nat
  pardoned : Bool
  /-- day of release or of the fine -/
  clockStart : Nat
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
  (Convicted p ∧ p.lifted = false ∧ day < p.clockStart + 5 * 365)

theorem president_bar_implies_adviser_bar (p : Person) (day : Nat)
    (h : PresidentBarred p day) : AdviserBarred p := by
  rcases h with h | h
  · exact Or.inl (Or.inl h.1)
  · exact Or.inr h.1

theorem after_five_years (p : Person) (day : Nat) (hc : Convicted p)
    (hu : p.nowUnsound = false) (hd : p.clockStart + 5 * 365 ≤ day) :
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

#print axioms president_bar_implies_adviser_bar
#print axioms after_five_years
#print axioms recovered_illness
end B19_06
