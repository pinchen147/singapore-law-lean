/-!
These sections had not started, as far as we could find, in December 2026; the model shows what they will do.
On its words, one more staff shareholder can create 100 reportable "5% controllers" at once.
Provisions: Digital Infrastructure Act 2026, s 30(1) "5% controller", s 32(1)(h) and s 33(a).
Assumptions: all listed holders work for the same employer and have no other associates with
shares; no regulations exclude colleagues or disregard staff shares.
Units: voting shares.
-/
namespace B30_05

/-- Shares held by the `i`-th employee together with associates. By s 32(1)(h) every other employee
of the same employer is an associate. -/
def withAssociates : List Nat → Nat → Nat
  | hs, i => hs.getD i 0 + (hs.eraseIdx i).sum

/-- s 30(1): holds 5% or more of the total, alone or together with associates. -/
def controller (total : Nat) (hs : List Nat) (i : Nat) : Prop :=
  100 * withAssociates hs i ≥ 5 * total

/-- Each employee is credited with the whole staff holding. -/
theorem credited_with_all (hs : List Nat) : ∀ i, i < hs.length → withAssociates hs i = hs.sum := by
  induction hs with
  | nil => intro i h; simp at h
  | cons a t ih =>
    intro i h
    cases i with
    | zero => simp [withAssociates]
    | succ n =>
      have h' : n < t.length := by simpa using h
      have := ih n h'
      simp [withAssociates] at this ⊢
      omega

/-- All or nothing: if one employee is a 5% controller, so is every other, whatever they hold. -/
theorem all_or_nothing (total : Nat) (hs : List Nat) (i j : Nat)
    (hi : i < hs.length) (hj : j < hs.length) :
    controller total hs i ↔ controller total hs j := by
  simp [controller, credited_with_all hs i hi, credited_with_all hs j hj]

/-- 99 employees with 500 of 1,000,000 shares each: nobody is a controller. -/
theorem ninety_nine (i : Nat) (h : i < 99) :
    ¬ controller 1000000 (List.replicate 99 500) i := by
  have hs : (List.replicate 99 500).sum = 49500 := by decide
  have hc := credited_with_all (List.replicate 99 500) i (by simpa using h)
  rw [controller, hc, hs]
  decide

/-- Add a 100th: all 100 are controllers. -/
theorem one_hundred (i : Nat) (h : i < 100) :
    controller 1000000 (List.replicate 100 500) i := by
  have hs : (List.replicate 100 500).sum = 50000 := by decide
  have hc := credited_with_all (List.replicate 100 500) i (by simpa using h)
  rw [controller, hc, hs]
  decide

#print axioms credited_with_all
#print axioms all_or_nothing
#print axioms ninety_nine
#print axioms one_hundred
end B30_05
