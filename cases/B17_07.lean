/-!
# A Women's Charter refuge rule says 'any woman', then bars everyone from age 21

Provisions: Women's Charter 1961, s 163(1), (4) and (5).

Assumptions
* Only reception under s 163 is modelled. Shelters outside the Charter may take anyone.
* The Director-General is satisfied that the need for refuge is urgent.
-/
namespace B17_07

structure Woman where
  /-- completed years of age -/
  age : Nat
  /-- whether she has married -/
  married : Bool

/-- s 163(1): who may apply. The words are "any woman or girl". -/
def mayApply (_w : Woman) : Prop := True

/-- s 163(4): must not be received after she attains 21 or marries. -/
def barred (w : Woman) : Prop := 21 ≤ w.age ∨ w.married = true

/-- s 163(1) read with (4). -/
def mayBeReceived (w : Woman) : Prop := mayApply w ∧ ¬ barred w

/-- Everyone who can be received is an unmarried person under 21, and nobody else is. -/
theorem received_iff (w : Woman) : mayBeReceived w ↔ w.age < 21 ∧ w.married = false := by
  cases w with
  | mk age married => cases married <;> simp [mayBeReceived, mayApply, barred]

/-- From 21 the answer is no, married or not. -/
theorem none_from_21 (w : Woman) (h : 21 ≤ w.age) : mayApply w ∧ ¬ mayBeReceived w :=
  ⟨trivial, fun r => r.2 (Or.inl h)⟩

/-- A married woman is shut out at every age. -/
theorem no_married_woman (age : Nat) : ¬ mayBeReceived ⟨age, true⟩ :=
  fun r => r.2 (Or.inr rfl)

/-- 20 and unmarried: yes. 21: no. 19 and married: no. -/
theorem examples :
    mayBeReceived ⟨20, false⟩ ∧ ¬ mayBeReceived ⟨21, false⟩ ∧ ¬ mayBeReceived ⟨19, true⟩ := by
  simp [received_iff]

#print axioms received_iff
#print axioms none_from_21
#print axioms no_married_woman
#print axioms examples
end B17_07
