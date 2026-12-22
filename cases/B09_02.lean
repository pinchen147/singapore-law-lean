/-!
# Under a 2025 law not yet started, knowingly toxic animal feed risks less jail than unlicensed feed

Provisions: Food Safety and Security Act 2025, ss 16(3), 202(1), 202(3)(a), 203(1), 203(2)(a), 204(2)(a).

Assumptions: the sections quoted are treated as in force, though no start notice was found as of December 2026; the producer is an individual making feed in the course of a business;
only these three offences are compared. Fines in dollars, jail in months.
-/
namespace B09_02

/-- One act of producing animal feed in the course of a business. -/
structure Production where
  licensed : Bool
  fit : Bool        -- s 16(3)
  knew : Bool       -- s 203(1)(b): knew, or ought reasonably to have known, it was unfit
  repeated : Bool   -- s 202(4): earlier conviction under the same subsection within 5 years

/-- Highest fine and longest jail term. -/
structure Maximum where
  fine : Nat
  months : Nat
  deriving DecidableEq

/-- s 202(1) and (3)(a): producing without a licence. -/
def unlicensed (p : Production) : Option Maximum :=
  if p.licensed then none else some (if p.repeated then ⟨20000, 8⟩ else ⟨10000, 6⟩)

/-- s 203(1) and (2)(a): producing unfit feed knowingly. There is no repeat tier. -/
def knowinglyUnfit (p : Production) : Option Maximum :=
  if !p.fit && p.knew then some ⟨12000, 3⟩ else none

/-- s 204(1) and (2)(a): producing unfit feed, strict liability. -/
def strictlyUnfit (p : Production) : Option Maximum :=
  if !p.fit then some ⟨8000, 3⟩ else none

/-- Whenever one person is guilty of knowing toxicity and another only of lacking a licence,
the second faces at least twice the jail. -/
theorem paperwork_always_risks_twice_the_jail (p q : Production) (m n : Maximum)
    (hp : knowinglyUnfit p = some m) (hq : unlicensed q = some n) : 2 * m.months ≤ n.months := by
  unfold knowinglyUnfit at hp
  unfold unlicensed at hq
  split at hp
  · split at hq
    · cases hq
    · split at hq <;> cases hp <;> cases hq <;> decide
  · cases hp

/-- On a repeat, the unlicensed maker's maximum is higher on the fine as well. -/
theorem repeat_paperwork_is_worse_on_both (p q : Production) (m n : Maximum)
    (hp : knowinglyUnfit p = some m) (hq : unlicensed q = some n) (hr : q.repeated = true) :
    m.fine < n.fine ∧ m.months < n.months := by
  unfold knowinglyUnfit at hp
  simp only [unlicensed, hr, ite_true] at hq
  split at hp
  · split at hq
    · cases hq
    · cases hp; cases hq; decide
  · cases hp

/-- Knowing about the danger adds nothing to the longest jail term. -/
theorem knowledge_adds_no_jail (p : Production) (m n : Maximum)
    (hp : knowinglyUnfit p = some m) (hs : strictlyUnfit p = some n) : m.months = n.months := by
  unfold knowinglyUnfit at hp
  unfold strictlyUnfit at hs
  split at hp
  · split at hs
    · cases hp; cases hs; rfl
    · cases hs
  · cases hp

theorem first_time_example :
    unlicensed ⟨false, true, false, false⟩ = some ⟨10000, 6⟩ ∧
    knowinglyUnfit ⟨true, false, true, false⟩ = some ⟨12000, 3⟩ := by decide

#print axioms paperwork_always_risks_twice_the_jail
#print axioms repeat_paperwork_is_worse_on_both
#print axioms knowledge_adds_no_jail
#print axioms first_time_example
end B09_02
