/-!
# Sell over $18,000 of goods a year? As written, every sale needs a receipt

Provision: Income Tax Act 1947, s 67(1)(b).

Assumptions: open all 365 days; no sales machine accepted under s 67(2); no waiver under s 67(4).
-/
namespace B03_11

/-- s 67(1)(b): last year's gross receipts (cents) exceeded $18,000 from goods or $12,000 from services. -/
def ReceiptsRequired (goodsCents servicesCents : Nat) : Prop :=
  goodsCents > 1800000 ∨ servicesCents > 1200000

instance (g s : Nat) : Decidable (ReceiptsRequired g s) := by unfold ReceiptsRequired; infer_instance

/-- For whole-dollar daily takings from goods, the duty starts at exactly $50 a day. -/
theorem goods_line_is_fifty_a_day (d : Nat) : ReceiptsRequired (365 * (100 * d)) 0 ↔ 50 ≤ d := by
  unfold ReceiptsRequired; omega

/-- For services it starts at exactly $33 a day. -/
theorem services_line_is_33_a_day (d : Nat) : ReceiptsRequired 0 (365 * (100 * d)) ↔ 33 ≤ d := by
  unfold ReceiptsRequired; omega

/-- At $1.50 a cup the duty starts at exactly 33 cups a day. -/
theorem kopi_line_is_33_cups (cups : Nat) : ReceiptsRequired (365 * (150 * cups)) 0 ↔ 33 ≤ cups := by
  unfold ReceiptsRequired; omega

/-- 34 cups: $18,615 a year, required, 12,410 receipts. 32 cups: $17,520, not required. -/
theorem example_kopi_stalls :
    365 * (150 * 34) = 1861500 ∧ ReceiptsRequired (365 * (150 * 34)) 0 ∧ 365 * 34 = 12410 ∧
    365 * (150 * 32) = 1752000 ∧ ¬ ReceiptsRequired (365 * (150 * 32)) 0 := by decide

#print axioms goods_line_is_fifty_a_day
#print axioms services_line_is_33_a_day
#print axioms kopi_line_is_33_cups
#print axioms example_kopi_stalls
end B03_11
