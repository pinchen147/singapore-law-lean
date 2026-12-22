/-!
# Stealing a government pen can mean caning; stealing a neighbour's ring cannot

Provisions: Vandalism Act 1966, s 2 ("act of vandalism", para (b)), s 3 (2020 edition), and s 3 as replaced by
Act 21 of 2025, s 73, row 6; Penal Code 1871, s 379.

Assumptions: the thief is a man who can lawfully be caned; the theft is simple theft, not from a home, by a
servant or with force; a theft of public property is charged as vandalism. Values in whole dollars.
-/
namespace B22_09

inductive Owner where
  | government | neighbour
deriving DecidableEq

inductive Edition where
  /-- s 3 in the 2020 Revised Edition -/
  | revised2020
  /-- s 3 as replaced by Act 21 of 2025 -/
  | amended2025
deriving DecidableEq

structure Theft where
  owner : Owner
  value : Nat

/-- s 2, para (b): "stealing, destroying or damaging any public property". The value is not mentioned. -/
def isVandalism (t : Theft) : Bool := t.owner == .government

/-- (fewest, most) strokes that can be ordered. Penal Code s 379 has none. -/
def strokes (e : Edition) (t : Theft) : Nat × Nat :=
  if isVandalism t then
    match e with
    | .revised2020 => (3, 8)
    | .amended2025 => (0, 8)
  else (0, 0)

/-- However cheap the public thing and however dear the private one, only the first can bring the cane. -/
theorem value_is_irrelevant (e : Edition) (pen ring : Nat) :
    (strokes e ⟨.government, pen⟩).2 = 8 ∧ (strokes e ⟨.neighbour, ring⟩).2 = 0 := by
  cases e <;> simp [strokes, isVandalism]

/-- In the 2020 edition caning for the public theft was compulsory: at least 3 strokes. In 2025 the floor goes. -/
theorem floor_removed (v : Nat) :
    (strokes .revised2020 ⟨.government, v⟩).1 = 3 ∧ (strokes .amended2025 ⟨.government, v⟩).1 = 0 := by
  simp [strokes, isVandalism]

/-- A $1 pen against a $20,000 ring. -/
theorem example_numbers :
    strokes .revised2020 ⟨.government, 1⟩ = (3, 8) ∧ strokes .amended2025 ⟨.government, 1⟩ = (0, 8) ∧
    strokes .amended2025 ⟨.neighbour, 20000⟩ = (0, 0) := by decide

#print axioms value_is_irrelevant
#print axioms floor_removed
#print axioms example_numbers
end B22_09
