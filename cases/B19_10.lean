/-!
# The 24-stroke cap on total caning covers only sentences given at one sitting

Provisions: Criminal Procedure Code 2010, s 328(1) and (6).

Assumptions: an adult; every offence is punishable by caning; no other law sets a lower total; the
courts could lawfully give each sentence by itself.
-/
namespace B19_10

def total : List Nat → Nat
  | [] => 0
  | x :: xs => x + total xs

/-- s 328(1): the limit applies to 2 or more offences sentenced at the same sitting. -/
def oneSitting (strokes : List Nat) : Nat :=
  if strokes.length ≥ 2 then min (total strokes) 24 else total strokes

/-- All sittings together. -/
def allSittings : List (List Nat) → Nat
  | [] => 0
  | s :: rest => oneSitting s + allSittings rest

theorem two_offences (a b : Nat) :
    allSittings [[a, b]] = min (a + b) 24 ∧ allSittings [[a], [b]] = a + b := by
  simp [allSittings, oneSitting, total]

/-- Splitting hurts exactly when the two sentences add up to more than 24. -/
theorem split_is_worse_iff (a b : Nat) :
    allSittings [[a, b]] < allSittings [[a], [b]] ↔ a + b > 24 := by
  simp only [two_offences]; omega

/-- `n` separate sittings of 15 strokes each have no overall limit. -/
theorem no_overall_limit (n : Nat) : allSittings (List.replicate n [15]) = 15 * n := by
  induction n with
  | zero => rfl
  | succ k ih => simp only [List.replicate_succ, allSittings, ih, oneSitting, total]; simp; omega

theorem example_fifteen_twice :
    allSittings [[15, 15]] = 24 ∧ allSittings [[15], [15]] = 30 := by decide

#print axioms two_offences
#print axioms split_is_worse_iff
#print axioms no_overall_limit
#print axioms example_fifteen_twice
end B19_10
