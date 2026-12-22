/-!
# A crime with no jail term can mean more jail for unpaid fines

Provisions: Criminal Procedure Code 2010, s 319(1)(d)(i) to (iii).

Assumptions: the offence has no default rule of its own; terms are whole months; maximums only.
-/
namespace B19_02

/-- `none`: the offence carries no imprisonment. `some m`: up to `m` months. -/
abbrev MaxJail := Option Nat

/-- s 319(1)(d): may the court order `t` months in default of paying the fine? -/
def Allowed (o : MaxJail) (t : Nat) : Prop :=
  match o with
  | none => t ≤ 6
  | some m => if m ≥ 24 then 2 * t ≤ m else 3 * t ≤ m

instance (o : MaxJail) (t : Nat) : Decidable (Allowed o t) := by
  unfold Allowed; split
  · infer_instance
  · split <;> infer_instance

theorem six_months_needs_eighteen (m : Nat) : Allowed (some m) 6 ↔ 18 ≤ m := by
  simp only [Allowed]; split <;> omega

theorem jailable_offence_is_never_worse_below_18 (m t : Nat) (hm : m < 18)
    (h : Allowed (some m) t) : t < 6 ∧ Allowed none t := by
  simp only [Allowed] at *; split at h <;> omega

theorem one_month_more_adds_five :
    (∀ t, Allowed (some 23) t ↔ t ≤ 7) ∧ (∀ t, Allowed (some 24) t ↔ t ≤ 12) := by
  constructor <;> intro t <;> simp [Allowed] <;> omega

theorem example_ceilings :
    (Allowed none 6 ∧ ¬ Allowed none 7) ∧ (Allowed (some 6) 2 ∧ ¬ Allowed (some 6) 3) ∧
    (Allowed (some 12) 4 ∧ ¬ Allowed (some 12) 5) := by decide

#print axioms six_months_needs_eighteen
#print axioms jailable_offence_is_never_worse_below_18
#print axioms one_month_more_adds_five
#print axioms example_ceilings
end B19_02
