/-!
# Losing its licence can make a finance firm's broken order fifty times costlier

Provisions: Financial Services and Markets Act 2022, ss 3(4), 60(1), 60(6), 61(1), 61(3).

Assumptions: the firm is a "specified financial institution" until it ceases to be one; the old order is a
direction under s 3 that applied to it at that moment and has not been cancelled; a new order after that
point is made under s 60(1). Fines in dollars, on the first conviction. Days are counted from any start.
-/
namespace B09_07

/-- An order given on day `issued` to a firm that stopped being regulated on day `ceased`,
broken on day `broken`. -/
structure Breach where
  issued : Nat
  ceased : Nat
  broken : Nat

/-- Highest fine for the breach. -/
def maxFine (b : Breach) : Nat :=
  if b.broken < b.ceased then 20000          -- s 3(4): still regulated
  else if b.issued < b.ceased then 1000000   -- s 61(3): old order carried over by s 61(1)
  else 125000                                -- s 60(6): new order under s 60(1)

/-- The same old order costs fifty times more once the firm has left supervision. -/
theorem leaving_multiplies_by_fifty (i c d e : Nat) (hi : i < c) (hd : d < c) (he : c ≤ e) :
    maxFine ⟨i, c, e⟩ = 50 * maxFine ⟨i, c, d⟩ := by
  simp only [maxFine]
  rw [ite_eq_right (by omega), ite_eq_left hi, ite_eq_left hd]

/-- After the firm has left, breaking an old order costs eight times breaking a new one. -/
theorem old_orders_cost_eight_times_new (i j c e : Nat) (hi : i < c) (hj : c ≤ j) (he : c ≤ e) :
    maxFine ⟨i, c, e⟩ = 8 * maxFine ⟨j, c, e⟩ := by
  simp only [maxFine]
  rw [ite_eq_right (by omega), ite_eq_left hi, ite_eq_right (by omega), ite_eq_right (by omega)]

/-- The regulator's order given one day before the exit, compared with one given on the day. -/
theorem one_day_apart : maxFine ⟨99, 100, 120⟩ = 1000000 ∧ maxFine ⟨100, 100, 120⟩ = 125000 := by
  decide

#print axioms leaving_multiplies_by_fifty
#print axioms old_orders_cost_eight_times_new
#print axioms one_day_apart
end B09_07
