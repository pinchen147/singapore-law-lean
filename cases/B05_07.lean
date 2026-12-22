/-!
For CPF home insurance, a temporary total loss can count as 'total permanent disability'.
Provisions: Central Provident Fund Act 1953, s 28(1) "total permanent disability"; s 36(2)(b), (4).
Assumptions: "or" has its ordinary meaning; the loss arose on or after 1 May 2016; the case is one where
instalments are paid under s 36(2)(b), and s 36(6) is not triggered; whole months.
-/
namespace B05_07

structure Condition where
  neverWorkAgain : Bool
  eyes : Nat
  limbs : Nat
  total : Bool
  permanent : Bool

/-- Paragraph (b)(i) to (iii): 2 eyes; 2 limbs; or one eye and one limb. -/
def enoughParts (c : Condition) : Prop :=
  2 ≤ c.eyes ∨ 2 ≤ c.limbs ∨ (1 ≤ c.eyes ∧ 1 ≤ c.limbs)

/-- Section 28(1) as printed: "the total OR permanent loss". -/
def tpd (c : Condition) : Prop :=
  c.neverWorkAgain = true ∨ ((c.total = true ∨ c.permanent = true) ∧ enoughParts c)

/-- What the label suggests: total AND permanent. -/
def tpdAsLabelled (c : Condition) : Prop :=
  c.neverWorkAgain = true ∨ ((c.total = true ∧ c.permanent = true) ∧ enoughParts c)

/-- Section 36(2)(b) and (4): instalments stop on recovery and never run beyond 2 years. -/
def monthsPaid (monthsIncapacitated : Nat) : Nat := min monthsIncapacitated 24

/-- Any total loss in enough limbs or eyes qualifies, permanent or not. -/
theorem temporary_total_loss_qualifies (c : Condition) (ht : c.total = true) (hp : enoughParts c) :
    tpd c := Or.inr ⟨Or.inl ht, hp⟩

/-- The printed definition is wider than the label exactly when the person will work again and
the loss is total or permanent but not both. -/
theorem wider_than_label_iff (c : Condition) :
    (tpd c ∧ ¬ tpdAsLabelled c) ↔
      c.neverWorkAgain = false ∧ enoughParts c ∧ c.total ≠ c.permanent := by
  rcases c with ⟨w, e, l, t, p⟩
  cases w <;> cases t <;> cases p <;> simp [tpd, tpdAsLabelled]

/-- Both legs totally paralysed for 3 months, then full recovery: "permanent" under the
definition, not under the label, and 3 months of instalments. -/
theorem three_months :
    tpd ⟨false, 0, 2, true, false⟩ ∧ ¬ tpdAsLabelled ⟨false, 0, 2, true, false⟩ ∧ monthsPaid 3 = 3 := by
  simp [tpd, tpdAsLabelled, enoughParts, monthsPaid]

#print axioms temporary_total_loss_qualifies
#print axioms wider_than_label_iff
#print axioms three_months
end B05_07
