/-!
# Skipping a GST check can cost you even if checking would have found nothing

Provisions: Goods and Services Tax Act 1993, s 20(2A), (2D), (2E)(a), (2F) and s 45A(1).

Assumptions: the purchase really was part of an arrangement to cause loss of public revenue; the trader did
not actually know; the surcharge is not remitted. Whole dollars.
-/
namespace B01_10

inductive Conclusion where
  | clean
  | unable
  | none
deriving DecidableEq

structure Trader where
  /-- s 20(2D)(a): the circumstances carried a reasonable risk -/
  risk : Bool
  /-- took reasonable steps to check -/
  checked : Bool
  /-- what the trader concluded after checking -/
  conclusion : Conclusion
  /-- would a reasonable person who checked have concluded it was clean? -/
  reasonableSaysClean : Bool

/-- s 20(2D): when the trader "should have known". -/
def shouldHaveKnown (t : Trader) : Bool :=
  t.risk && (!t.checked || (t.conclusion != .clean) || !t.reasonableSaysClean)

/-- s 20(2A) and s 45A(1): the credit is lost and a 10% surcharge added, in tenths of a dollar. -/
def costTenths (t : Trader) (gst : Nat) : Nat := if shouldHaveKnown t then 10 * gst + gst else 0

theorem not_checking_is_never_excused (t : Trader) (hr : t.risk = true) (hc : t.checked = false) (gst : Nat) :
    costTenths t gst = 11 * gst := by
  simp [costTenths, shouldHaveKnown, hr, hc]; omega

theorem checking_and_finding_nothing_is_safe (t : Trader) (hc : t.checked = true)
    (hn : t.conclusion = .clean) (hs : t.reasonableSaysClean = true) (gst : Nat) :
    costTenths t gst = 0 := by
  simp [costTenths, shouldHaveKnown, hc, hn, hs]

/-- $90,000 of GST, fraud no reasonable check would find: $0 if checked, $99,000 if not. -/
theorem example_numbers :
    costTenths ⟨true, true, .clean, true⟩ 90000 = 0 ∧
    costTenths ⟨true, false, .none, true⟩ 90000 = 10 * 99000 := by decide

#print axioms not_checking_is_never_excused
#print axioms checking_and_finding_nothing_is_safe
#print axioms example_numbers
end B01_10
