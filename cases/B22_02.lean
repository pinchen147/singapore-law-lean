/-!
# Holding a stake at illegal gambling is punished above the gambling itself

Provisions: Gambling Control Act 2022, s 20(2), (3) (gambling at an unlawful gambling place), s 36(1)(c), (d)
(possessing an unlawful gambling instrument), s 3(1) (that term means any money or gambling article used for or
in connection with unlawful gambling).

Assumptions: the player knows the place is unlawful; the game is not social gambling; money kept at the table
for the next bet counts as money used in connection with the gambling; no s 36(2) defence. Statutory
maximums; dollars and months.
-/
namespace B22_02

structure Player where
  /-- gambles at a place known to be an unlawful gambling place, s 20(2) -/
  gambles : Bool
  /-- present at unlawful gambling, s 36(1)(a) -/
  present : Bool
  /-- dollars held for or in connection with the gambling -/
  stake : Nat
  /-- repeat offender, s 36(1)(d) -/
  repeated : Bool

structure Ceiling where
  fine : Nat
  months : Nat
deriving DecidableEq

/-- s 20(3). -/
def gamblingCeiling (p : Player) : Ceiling := if p.gambles then ⟨10000, 6⟩ else ⟨0, 0⟩

/-- s 36(1): any money at all is enough; there is no minimum amount. -/
def possessionCeiling (p : Player) : Ceiling :=
  if p.present ∧ p.stake > 0 then (if p.repeated then ⟨700000, 120⟩ else ⟨500000, 84⟩) else ⟨0, 0⟩

/-- For every player holding any money at all, holding it carries at least 50 times the fine and 14 times the
jail of the gambling. -/
theorem holding_beats_gambling (p : Player) (h1 : p.present = true) (h2 : p.stake > 0) :
    50 * (gamblingCeiling p).fine ≤ (possessionCeiling p).fine ∧
    14 * (gamblingCeiling p).months ≤ (possessionCeiling p).months := by
  simp only [gamblingCeiling, possessionCeiling, h1, h2, and_self, ite_true]
  cases p.gambles <;> cases p.repeated <;> decide

/-- A bystander who does not bet but holds the money still faces the full possession ceiling. -/
theorem bystander_faces_more_than_player (stake : Nat) (h : stake > 0) :
    (gamblingCeiling ⟨true, true, 0, false⟩).fine < (possessionCeiling ⟨false, true, stake, false⟩).fine := by
  simp [gamblingCeiling, possessionCeiling, h]

/-- A $50 stake: $10,000 and 6 months for the bet, $500,000 and 84 months for the money. -/
theorem example_numbers :
    gamblingCeiling ⟨true, true, 50, false⟩ = ⟨10000, 6⟩ ∧
    possessionCeiling ⟨true, true, 50, false⟩ = ⟨500000, 84⟩ := by decide

#print axioms holding_beats_gambling
#print axioms bystander_faces_more_than_player
#print axioms example_numbers
end B22_02
