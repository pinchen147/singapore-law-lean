/-!
# Walk out of a welfare home you chose to enter: possible jail, then back again

Provisions: Destitute Persons Act 1989, ss 5, 11, 12, 16(b), 17, 19 and 20.

Assumptions
* The resident entered on the person's own application under s 5.
* The court imposes the punishment listed in s 16, without a general power such as a discharge.
* Sentences are served in full, and s 19 ("must be returned to a welfare home") is carried out.
-/
namespace B24_10

inductive State where
  | home | jail | free
deriving DecidableEq

inductive Event where
  | walkOutAndConvicted   -- leaves without permission, s 16(b)
  | sentenceEnds          -- s 19
  | discharged            -- s 11, s 12 or s 20
deriving DecidableEq

/-- How each event moves a person who entered voluntarily. -/
def step : State → Event → State
  | .home, .walkOutAndConvicted => .jail
  | .jail, .sentenceEnds => .home
  | .home, .discharged => .free
  | s, _ => s

/-- Whatever the sequence of walk-outs and completed sentences, without an official discharge a
voluntary resident is never free: only in the home or in jail. -/
theorem never_free_without_discharge (es : List Event) (h : Event.discharged ∉ es) (s : State)
    (hs : s ≠ .free) : es.foldl step s ≠ .free := by
  induction es generalizing s with
  | nil => exact hs
  | cons e t ih =>
    simp only [List.mem_cons, not_or] at h
    apply ih h.2
    cases s <;> cases e <;> simp_all [step]

/-- One full round ends where it began. -/
theorem round_trip : [Event.walkOutAndConvicted, .sentenceEnds].foldl step .home = .home := by
  decide

/-- A listed sentence: fine in dollars or jail in days. -/
inductive Sentence where
  | fine (dollars : Nat) | jail (days : Nat)

/-- s 16: jail of up to 6 months is the only listed punishment. -/
def leavingAllows : Sentence → Prop
  | .fine _ => False
  | .jail d => d ≤ 184

/-- s 17: a fine of up to $3,000 or jail of up to 2 years. -/
def attackAllows : Sentence → Prop
  | .fine x => x ≤ 3000
  | .jail d => d ≤ 731

/-- Any fine up to $3,000 is open for attacking an officer and never for leaving. -/
theorem fine_only_for_attack (x : Nat) (h : x ≤ 3000) :
    attackAllows (.fine x) ∧ ¬ leavingAllows (.fine x) := ⟨h, fun f => f⟩

#print axioms never_free_without_discharge
#print axioms round_trip
#print axioms fine_only_for_attack
end B24_10
