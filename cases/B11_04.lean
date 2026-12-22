/-!
# Naming a mystery author can end copyright 20 years in the past

Provisions: Copyright Act 2021, ss 12, 114(1) and 114(3).

Assumptions: one author; first publication is also the first time the work reaches the public (so
s 114(2) is not needed); published after 2022, so s 115 does not apply; not a Government work; copyright
subsists. Years are calendar years, and copyright ends at the end of the year given. The author counts as
identified only from the year in which the identity becomes known or reasonably ascertainable.
-/
namespace B11_04

/-- "Identified within 70 years after the end of" year `start`. -/
def identifiedWithin (start : Nat) : Option Nat → Bool
  | none => false
  | some y => y ≤ start + 70

/-- s 114(1) and (3): the last year of copyright. -/
def lastYear (made published death : Nat) (identified : Option Nat) : Nat :=
  let start := if published ≤ made + 50 then published else made
  if identifiedWithin start identified then death + 70 else start + 70

/-- For a work published within 50 years of making and after the author's death, any identification
within 70 years of publication shortens copyright by the years between death and publication. -/
theorem naming_shortens (made published death y : Nat) (hp : published ≤ made + 50)
    (hd : death < published) (hy : y ≤ published + 70) :
    lastYear made published death (some y) + (published - death) =
      lastYear made published death none := by
  simp [lastYear, identifiedWithin, hp, hy]; omega

/-- If the author is named more than 70 years after dying, copyright turns out to have already ended. -/
theorem already_over (made published death y : Nat) (hp : published ≤ made + 50)
    (hy : y ≤ published + 70) (hlate : death + 70 < y) :
    lastYear made published death (some y) < y := by
  simp [lastYear, identifiedWithin, hp, hy]; omega

/-- Made 1989, author died 1990, published 2030. Never named: protected to the end of 2100.
Named in 2080: protection ended with 2060, twenty years earlier. -/
theorem example_2080 :
    lastYear 1989 2030 1990 none = 2100 ∧ lastYear 1989 2030 1990 (some 2080) = 2060 := by decide

#print axioms naming_shortens
#print axioms already_over
#print axioms example_2080

end B11_04
