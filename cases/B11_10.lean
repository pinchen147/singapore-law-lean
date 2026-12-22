/-!
# In bankruptcy, one $98 dividend is paid; two $49 dividends can pay nothing

Provisions: Insolvency, Restructuring and Dissolution Act 2018, ss 385(6) and 434(3)(a).

Assumptions: each declared dividend is tested on its own, and an unpaid small dividend is not carried
forward to the next. The Act has no carry-forward rule; subsidiary rules were not available. Cents.
-/
namespace B11_10

/-- s 385(6): no dividend is paid to a creditor which does not amount to $50. -/
def paid (dividend : Nat) : Nat := if dividend < 5000 then 0 else dividend

/-- What a creditor receives from a series of declared dividends. -/
def received (dividends : List Nat) : Nat := (dividends.map paid).sum

/-- However much they add up to, dividends that are each below $50 pay nothing. -/
theorem small_dividends_pay_nothing (ds : List Nat) (h : ∀ d ∈ ds, d < 5000) : received ds = 0 := by
  induction ds with
  | nil => rfl
  | cons d ds ih =>
    have hd : d < 5000 := h d (by simp)
    have hr : received ds = 0 := ih (fun x hx => h x (by simp [hx]))
    simp only [received] at hr
    simp [received, paid, hd, hr]

/-- A $980 debt: one 10% dividend against two 5% dividends. -/
theorem example_980 :
    received [98000 * 10 / 100] = 9800 ∧
    received [98000 * 5 / 100, 98000 * 5 / 100] = 0 := by decide

/-- s 434(3)(a): dividends "which do not exceed $50" may be swept into the Insolvency Assistance Fund. -/
def swept (dividend : Nat) : Prop := dividend ≤ 5000

/-- Exactly $50 is the only amount both payable and small enough to be swept. -/
theorem fifty_is_both (d : Nat) : (¬ d < 5000 ∧ swept d) ↔ d = 5000 := by
  simp only [swept]; omega

#print axioms small_dividends_pay_nothing
#print axioms example_980
#print axioms fifty_is_both

end B11_10
