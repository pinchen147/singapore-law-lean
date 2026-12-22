/-!
# As written, two $15,000 gold sales in a day are added up; two purchases are not

Provisions: Precious Stones and Precious Metals (Prevention of Money Laundering and Terrorism Financing)
Act 2019, s 15, "designated transaction" (a), (b), (c) and "threshold amount".

Assumptions: the threshold is $20,000; nothing is prescribed under paragraph (d); all payments are cash; one
customer, who is not a dealer; the shop is a secondhand goods dealer; no suspicion. Whole dollars.
-/
namespace B07_06

/-- s 15, "threshold amount". -/
def threshold : Nat := 20000

/-- Paragraphs (a) and (b), for the sales to one customer in a single day. -/
def SalesCaught (day : List Nat) : Prop :=
  (∃ x ∈ day, x > threshold) ∨ (day.length ≥ 2 ∧ day.sum > threshold)

/-- Paragraph (c), for the purchases from one customer in a single day: each stands alone. -/
def PurchasesCaught (day : List Nat) : Prop := ∃ x ∈ day, x > threshold

instance (d : List Nat) : Decidable (SalesCaught d) := by unfold SalesCaught; infer_instance
instance (d : List Nat) : Decidable (PurchasesCaught d) := by unfold PurchasesCaught; infer_instance

/-- Any day's sales are caught as soon as the total passes the threshold, however they are split. -/
theorem sales_cannot_be_split (day : List Nat) (h : day.sum > threshold) : SalesCaught day := by
  match day, h with
  | [], h => simp [threshold] at h
  | [x], h => left; exact ⟨x, by simp, by simpa using h⟩
  | x :: y :: t, h => right; exact ⟨by simp, h⟩

theorem sum_replicate (n x : Nat) : (List.replicate n x).sum = n * x := by
  induction n with
  | zero => simp
  | succ k ih => rw [List.replicate_succ, List.sum_cons, ih, Nat.succ_mul, Nat.add_comm]

/-- For any amount, a single day's cash purchases can exceed it and still not be caught. -/
theorem purchases_can_be_split_without_limit (amount : Nat) :
    ∃ day : List Nat, day.sum > amount ∧ ¬ PurchasesCaught day := by
  refine ⟨List.replicate (amount + 1) threshold, ?_, ?_⟩
  · rw [sum_replicate]; simp only [threshold]; omega
  · rintro ⟨x, hx, hgt⟩
    have := (List.mem_replicate.mp hx).2
    omega

/-- Twice $15,000: caught as sales on one day, not as purchases, and not as sales on two days. -/
theorem twice_fifteen_thousand :
    SalesCaught [15000, 15000] ∧ ¬ PurchasesCaught [15000, 15000] ∧ ¬ SalesCaught [15000] := by decide

#print axioms sales_cannot_be_split
#print axioms purchases_can_be_split_without_limit
#print axioms twice_fifteen_thousand
end B07_06
