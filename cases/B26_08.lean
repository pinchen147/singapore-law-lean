/-!
# When joint owners split at an en bloc meeting, the first-listed name wins

Land Titles (Strata) Act 1967, Second Schedule, para 4(2), (3).

Assumptions: a general meeting governed by the Second Schedule. The strata roll is the list of the lot's
co-owners in order; each may have voted yes, voted no, or not voted.
-/
namespace B26_08

/-- para 4(3): the vote of the senior who casts a vote, seniority being order on the roll. -/
def ownersVote : List (Option Bool) → Option Bool
  | [] => none
  | some v :: _ => some v
  | none :: rest => ownersVote rest

/-- para 4(2): if the first mortgagee votes, the owners' vote is not counted. -/
def lotVote (bank : Option Bool) (roll : List (Option Bool)) : Option Bool :=
  match bank with
  | some v => some v
  | none => ownersVote roll

/-- If the first name votes, no later co-owner can change the result, however many disagree. -/
theorem first_name_wins (v : Bool) (rest : List (Option Bool)) :
    lotVote none (some v :: rest) = some v := rfl

/-- When two co-owners disagree, swapping their names on the roll always flips the flat's vote. -/
theorem swap_flips (a b : Bool) (h : a ≠ b) :
    lotVote none [some a, some b] ≠ lotVote none [some b, some a] := by
  simpa [lotVote, ownersVote] using h

/-- If the bank votes, the owners' votes make no difference at all. -/
theorem bank_displaces_owners (v : Bool) (r₁ r₂ : List (Option Bool)) :
    lotVote (some v) r₁ = lotVote (some v) r₂ := rfl

/-- Tan yes, Lim no: "Tan, Lim" is a yes, "Lim, Tan" is a no, and a bank's yes counts either way. -/
theorem example_tan_lim :
    lotVote none [some true, some false] = some true ∧
    lotVote none [some false, some true] = some false ∧
    lotVote (some true) [some false, some false] = some true := by decide

#print axioms first_name_wins
#print axioms swap_flips
#print axioms bank_displaces_owners
#print axioms example_tan_lim
end B26_08
