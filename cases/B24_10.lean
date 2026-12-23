/-!
# Walk out of a welfare home you chose to enter: possible jail, then back again

Provisions: Destitute Persons Act 1989, ss 5, 11, 12, 16(b), 17, 19 and 20.

Assumptions
* The resident entered on the person's own application under s 5.
* The court imposes the punishment listed in s 16, without a general power such as a discharge.
* Sentences are served in full, and s 19 ("must be returned to a welfare home") is carried out.
-/
namespace B24_10

/-- Legal status only. A resident can be outside the home under ss 13 and 14. -/
inductive State where
  | home | jail | free
deriving DecidableEq

inductive Event where
  | walkOutAndConvicted   -- a fresh s 16(b) conviction for leaving a qualifying home without permission
  | sentenceEnds          -- s 19
  | discharged            -- s 11, s 12 or s 20
deriving DecidableEq

/-- How each event moves a person who entered voluntarily. -/
def step : State → Event → State
  | .home, .walkOutAndConvicted => .jail
  | .jail, .sentenceEnds => .home
  | .home, .discharged => .free
  | s, _ => s

/-- Without discharge the modelled events preserve resident or prisoner status. -/
theorem never_free_without_discharge (es : List Event) (h : Event.discharged ∉ es) (s : State)
    (hs : s ≠ .free) : es.foldl step s ≠ .free := by
  induction es generalizing s with
  | nil => exact hs
  | cons e t ih =>
    simp only [List.mem_cons, not_or] at h
    apply ih h.2
    cases s <;> cases e <;> simp_all [step]

/-- After imprisonment the person returns to a welfare home, possibly a different one. -/
theorem round_trip : [Event.walkOutAndConvicted, .sentenceEnds].foldl step .home = .home := by
  decide

/-- Elapsed days in the calendar terms from the applicable start date. -/
structure CalendarLimits where
  sixMonths : Nat
  twoYears : Nat
  positive : 0 < sixMonths
  ordered : sixMonths < twoYears

inductive Sentence where
  | fine (dollars : Nat) | jail (days : Nat)

/-- Section 16 lists imprisonment only. -/
def leavingAllows (c : CalendarLimits) : Sentence → Prop
  | .fine _ => False
  | .jail d => 0 < d ∧ d ≤ c.sixMonths

/-- Section 17 lists a fine or imprisonment. -/
def attackAllows (c : CalendarLimits) : Sentence → Prop
  | .fine x => 0 < x ∧ x ≤ 3000
  | .jail d => 0 < d ∧ d ≤ c.twoYears

theorem fine_only_for_attack (c : CalendarLimits) (x : Nat) (h : 0 < x ∧ x ≤ 3000) :
    attackAllows c (.fine x) ∧ ¬ leavingAllows c (.fine x) := ⟨h, fun f => f⟩

#print axioms never_free_without_discharge
#print axioms round_trip
#print axioms fine_only_for_attack
end B24_10
