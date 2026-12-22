/-!
# A lender can seize pledged furniture if you won't show your rent receipt

Provisions: Bills of Sale Act 1886, ss 8(1), 9(1), 9(2).

Assumptions: a valid, attested and registered bill of sale in the statutory form, given as security for
money, which lets the lender seize for the causes in s 8. The borrower has not obtained a court order
under s 8(3).
-/
namespace B09_13

/-- The state of the loan and of the borrower. -/
structure Loan where
  defaulted : Bool              -- s 8(1)(a)
  bankruptOrDistrained : Bool   -- s 8(1)(b)
  fraudulentRemoval : Bool      -- s 8(1)(c)
  receiptsDemanded : Bool       -- s 8(1)(d): written demand for last rent and property tax receipts
  receiptsProduced : Bool
  reasonableExcuse : Bool
  executionLevied : Bool        -- s 8(1)(e)

/-- s 8(1)(d) alone. -/
def ReceiptCause (l : Loan) : Prop :=
  l.receiptsDemanded = true ∧ l.receiptsProduced = false ∧ l.reasonableExcuse = false

/-- s 8(1): the goods may be seized for these causes and no other. -/
def MaySeize (l : Loan) : Prop :=
  l.defaulted = true ∨ l.bankruptOrDistrained = true ∨ l.fraudulentRemoval = true ∨
  ReceiptCause l ∨ l.executionLevied = true

/-- For a borrower who has done nothing else wrong and paid every instalment, the receipts decide. -/
theorem for_a_perfect_payer_the_receipts_decide (d p e : Bool) :
    MaySeize ⟨false, false, false, d, p, e, false⟩ ↔ d = true ∧ p = false ∧ e = false := by
  simp [MaySeize, ReceiptCause]

/-- Paid up in full, asked in writing, no receipt and no excuse: the furniture can be seized. -/
theorem paid_up_but_seized : MaySeize ⟨false, false, false, true, false, false, false⟩ := by
  simp [MaySeize, ReceiptCause]

/-- Producing the receipts restores full protection to the same borrower. -/
theorem the_receipt_saves_the_furniture (d e : Bool) :
    ¬ MaySeize ⟨false, false, false, d, true, e, false⟩ := by
  simp [MaySeize, ReceiptCause]

#print axioms for_a_perfect_payer_the_receipts_decide
#print axioms paid_up_but_seized
#print axioms the_receipt_saves_the_furniture
end B09_13
