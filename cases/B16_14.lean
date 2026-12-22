/-!
# One unpaid taxi and one unpaid ride-hail trip can make two first offences

Provisions: Public Transport Council Act 1987, s 56(1) to (5).

Assumptions: every conviction is under s 56 itself, not the older s 24D, which counts towards both kinds; s 420A of
the Penal Code is not charged.
-/
namespace B16_14

inductive Ride where
  | streetHail  -- s 56(1)
  | rideHail    -- s 56(2)
deriving DecidableEq

/-- s 56(4)(a), (5)(a): only an earlier conviction of the same kind makes a repeat offender. -/
def isRepeat (earlier : List Ride) (now : Ride) : Bool := decide (now ∈ earlier)

/-- s 56(3): maximum fine in dollars and maximum jail in months. -/
def maximum (earlier : List Ride) (now : Ride) : Nat × Nat := if isRepeat earlier now then (2000, 6) else (1000, 0)

theorem other_kind_never_counts (earlier : List Ride) (now : Ride) (h : ∀ r ∈ earlier, r ≠ now) :
    maximum earlier now = (1000, 0) := by
  have : now ∉ earlier := fun hm => h now hm rfl
  simp [maximum, isRepeat, this]

/-- The trick works once: after one conviction of each kind, the next is always a repeat. -/
theorem third_conviction_is_always_repeat (now : Ride) :
    maximum [.streetHail, .rideHail] now = (2000, 6) := by cases now <;> decide

theorem example_pairs :
    maximum [.streetHail] .streetHail = (2000, 6) ∧ maximum [.streetHail] .rideHail = (1000, 0) := by decide

#print axioms other_kind_never_counts
#print axioms third_conviction_is_always_repeat
#print axioms example_pairs
end B16_14
