/-!
Selling one share first can cost an exactly-20% shareholder its guaranteed tax exemption.
Provisions: Income Tax Act 1947, s 13W(1)(b); for sales from 1 January 2026, s 13W(1A)(b)(i)
inserted by Act 25 of 2025.
Assumptions: only ordinary shares; no group company holds shares; no buying back; none of the
exclusions in s 13W(8) applies; the holding was long enough before the first sale.
Days are numbered; `low t` is the smallest holding at any time on day `t`.
-/
namespace B02_04

/-- s 13W(1)(b): at all times in the `w` days ending the day before the sale on day `d`, the
seller owned at least 20% of the `total` ordinary shares. -/
def exempt (w total : Nat) (low : Nat → Nat) (d : Nat) : Prop :=
  ∀ t, d - w ≤ t → t < d → 5 * low t ≥ total

/-- A holding of `held` shares until `sold` of them are sold on day `d`. -/
def after (held sold d : Nat) : Nat → Nat := fun t => if t < d then held else held - sold

/-- The first sale is exempt, whatever number of shares is sold in it. -/
theorem first_sale_exempt (w total held sold d : Nat) (h : 5 * held ≥ total) :
    exempt w total (after held sold d) d := by
  intro t _ ht
  simp [after, ht, h]

/-- If the first sale takes the holding below 20%, no sale on any later day is exempt. -/
theorem later_sale_not_exempt (w total held sold d d' : Nat) (hw : w ≥ 1)
    (hbelow : 5 * (held - sold) < total) (hd : d < d') :
    ¬ exempt w total (after held sold d) d' := by
  intro h
  have h1 := h (d' - 1) (by omega) (by omega)
  have h2 : ¬ (d' - 1 < d) := by omega
  simp only [after, h2, ite_false] at h1
  omega

/-- At exactly 20%, selling even one share is enough, for a company of any size. -/
theorem one_share_is_enough (w held d d' : Nat) (hw : w ≥ 1) (hh : held ≥ 1) (hd : d < d') :
    exempt w (5 * held) (after held 1 d) d ∧ ¬ exempt w (5 * held) (after held 1 d) d' :=
  ⟨first_sale_exempt _ _ _ _ _ (Nat.le_refl _),
   later_sale_not_exempt _ _ _ _ _ _ hw (by omega) hd⟩

/-- 200,000 of 1,000,000 shares, 730-day window, first sale on day 1000: selling all at once is
exempt; after selling one share, the sale two days later is not. -/
theorem example_two_paths :
    exempt 730 1000000 (after 200000 200000 1000) 1000 ∧
    ¬ exempt 730 1000000 (after 200000 1 1000) 1002 :=
  ⟨first_sale_exempt _ _ _ _ _ (by decide),
   later_sale_not_exempt _ _ _ _ _ _ (by decide) (by decide) (by decide)⟩

#print axioms first_sale_exempt
#print axioms later_sale_not_exempt
#print axioms one_share_is_enough
#print axioms example_two_paths
end B02_04
