/-!
# With no agreement, a partner who invested nothing still shares lost capital equally

Provisions: Partnership Act 1890, ss 24(a), 24(f) and 44.

Assumptions
* Two partners, and no agreement, express or implied, about losses or pay.
* No debts to outsiders and no advances. Whole dollars, with an even loss so that halves are exact.
-/
namespace B12_10

/-- s 24(a): each of the two partners bears half of the loss of capital. -/
def lossShare (capital left : Int) : Int := (capital - left) / 2

/-- s 44: what a partner finally receives (negative: must pay in), given what that partner put in. -/
def settlement (putIn capital left : Int) : Int := putIn - lossShare capital left

/-- The settlements hand out exactly what is left, for any two contributions. -/
theorem adds_up (a b left h : Int) (hl : a + b - left = 2 * h) :
    settlement a (a + b) left + settlement b (a + b) left = left := by
  simp only [settlement, lossShare]
  omega

/-- A partner who put in nothing must pay in half of whatever was lost. -/
theorem worker_pays_half (capital left h : Int) (hl : capital - left = 2 * h) :
    settlement 0 capital left = -h := by
  simp only [settlement, lossShare]
  omega

/-- Whatever each put in, both end up the same amount out of pocket. -/
theorem equal_pain (a b left : Int) :
    a - settlement a (a + b) left = b - settlement b (a + b) left := by
  simp only [settlement]
  omega

/-- Ann $100,000, Ben $0, $40,000 left: Ann receives $70,000 and Ben pays $30,000. -/
theorem example_ann_ben :
    settlement 100000 100000 40000 = 70000 ∧ settlement 0 100000 40000 = -30000 := by decide

#print axioms adds_up
#print axioms worker_pays_half
#print axioms equal_pain
#print axioms example_ann_ben
end B12_10
