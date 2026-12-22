/-!
# A six-day legal deadline can end three days after a seven-day one

Interpretation Act 1965, s 50(a), (b), (d).

Assumptions: the law setting the deadline shows no contrary intention. Days are numbered; `off d` says
that day d is a Sunday or public holiday (an "excluded day").
-/
namespace B26_05

/-- Number of days that are not excluded among the n days after the event; s 50(a) skips the event day. -/
def working (off : Nat → Bool) (event : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => working off event n + (if off (event + (n + 1)) then 0 else 1)

/-- s 50(d): a limit of k days, k at most 6, ends on the k-th day that is not excluded. -/
def ShortEnd (off : Nat → Bool) (event k d : Nat) : Prop :=
  off (event + d) = false ∧ working off event d = k

/-- s 50(b): a limit of n days, n at least 7, ends on day n, or the next day that is not excluded. -/
def LongEnd (off : Nat → Bool) (event n d : Nat) : Prop :=
  n ≤ d ∧ off (event + d) = false ∧ ∀ m, n ≤ m → m < d → off (event + m) = true

theorem working_mono (off : Nat → Bool) (event a : Nat) :
    ∀ k, working off event a ≤ working off event (a + k)
  | 0 => Nat.le_refl _
  | k + 1 => Nat.le_trans (working_mono off event a k) (Nat.le_add_right _ _)

/-- On any calendar: if two or more of the seven days after the event are excluded (a Sunday and one
holiday, say) and the seventh is an ordinary day, the six-day limit ends after the seven-day limit. -/
theorem six_after_seven (off : Nat → Bool) (event s l : Nat)
    (two : working off event 7 ≤ 5) (ord : off (event + 7) = false)
    (hs : ShortEnd off event 6 s) (hl : LongEnd off event 7 l) : l < s := by
  have hl7 : l = 7 := by
    rcases Nat.lt_or_ge 7 l with h | h
    · have := hl.2.2 7 (Nat.le_refl _) h
      rw [ord] at this; cases this
    · exact Nat.le_antisymm h hl.1
  rcases Nat.lt_or_ge l s with h | h
  · exact h
  · have m := working_mono off event s (7 - s)
    rw [show s + (7 - s) = 7 by omega, hs.2] at m
    omega

/-- February 2026: Sundays 15 and 22, Chinese New Year on 17 and 18. -/
def feb2026 (d : Nat) : Bool := d == 15 || d == 17 || d == 18 || d == 22

/-- Event on Friday 13 February: the seven-day limit ends on the 20th, the six-day limit on the 23rd. -/
theorem example_cny : LongEnd feb2026 13 7 7 ∧ ShortEnd feb2026 13 6 10 := by
  refine ⟨⟨Nat.le_refl _, by decide, ?_⟩, by decide, by decide⟩
  intro m h1 h2; omega

#print axioms six_after_seven
#print axioms example_cny
end B26_05
