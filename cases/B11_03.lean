/-!
# In votes to settle a bankruptcy, creditors who stay silent count as yes

Provisions: Insolvency, Restructuring and Dissolution Act 2018, s 357(1) and (8).

Assumptions: only creditors who have proved their debts are counted, and all had proper notice. Debts are
in whole dollars. A creditor who dissents by letter under s 357(5) or (6) counts as a no.
-/
namespace B11_03

/-- A group of creditors: how many, and the total they are owed. -/
structure Group where
  number : Nat
  value : Nat

/-- s 357(8): a majority in number and at least three-fourths in value of the creditors who have proved
their debts, taking the silent ones as having voted in favour. -/
def passes (yes no silent : Group) : Prop :=
  2 * (yes.number + silent.number) > yes.number + no.number + silent.number ∧
  4 * (yes.value + silent.value) ≥ 3 * (yes.value + no.value + silent.value)

/-- If nobody answers at all, the resolution passes, whatever is owed. -/
theorem total_silence_passes (n v : Nat) (h : 0 < n) : passes ⟨0, 0⟩ ⟨0, 0⟩ ⟨n, v⟩ := by
  simp only [passes]; omega

/-- A silent creditor has exactly the same effect as one who votes yes. -/
theorem silence_is_yes (no : Group) (n v : Nat) :
    passes ⟨0, 0⟩ no ⟨n, v⟩ ↔ passes ⟨n, v⟩ no ⟨0, 0⟩ := by
  simp only [passes]; omega

/-- 100 creditors owed $1,000 each, `k` vote no, the rest say nothing: it passes exactly when at most
25 object, without a single yes. -/
theorem hundred_creditors (k : Nat) (h : k ≤ 100) :
    passes ⟨0, 0⟩ ⟨k, 1000 * k⟩ ⟨100 - k, 1000 * (100 - k)⟩ ↔ k ≤ 25 := by
  simp only [passes]; omega

#print axioms total_silence_passes
#print axioms silence_is_yes
#print axioms hundred_creditors

end B11_03
