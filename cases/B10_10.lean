/-!
# In a five-person co-op, the 20% cap forces equal shares unless an exception applies

Provisions: Co-operative Societies Act 1979, s 5(1) (at least 5 persons) and s 43(1) (a member cannot
hold more than 20% of the share capital).

Assumptions: all members are individuals (s 43(3) exempts societies and trade unions), the Registrar
has approved no larger holding (s 43(2)), and the members hold all the share capital.
-/
namespace B10_10

/-- s 43(1): the holding is at most 20% of the total. -/
def withinCap (holding total : Nat) : Prop := 100 * holding ≤ 20 * total

/-- With five members, all within the cap, every holding is the same. -/
theorem five_must_be_equal (a b c d e : Nat)
    (ha : withinCap a (a + b + c + d + e)) (hb : withinCap b (a + b + c + d + e))
    (hc : withinCap c (a + b + c + d + e)) (hd : withinCap d (a + b + c + d + e))
    (he : withinCap e (a + b + c + d + e)) : a = b ∧ b = c ∧ c = d ∧ d = e := by
  unfold withinCap at *
  omega

/-- From equal holdings of any size, one extra share for one member breaks the cap. -/
theorem one_more_share_breaks_it (n : Nat) :
    withinCap n (5 * n) ∧ ¬ withinCap (n + 1) (5 * n + 1) := by
  unfold withinCap
  omega

/-- Four individuals could not hold the capital lawfully at all. -/
theorem four_cannot (a b c d : Nat) (h : 0 < a + b + c + d) :
    ¬ (withinCap a (a + b + c + d) ∧ withinCap b (a + b + c + d) ∧
       withinCap c (a + b + c + d) ∧ withinCap d (a + b + c + d)) := by
  unfold withinCap
  omega

#print axioms five_must_be_equal
#print axioms one_more_share_breaks_it
#print axioms four_cannot

end B10_10
