/-!
# As written, an insurance formula can scale up small family claims beyond the policy

Provision: Insurance Act 1966, s 150(11)(b), with s 150(2)(b) and (10).

Assumptions: the printed formula is read as (A / B) x C; no nomination and no qualifying will; the
prescribed amount C is set outside the Act, so it stays a variable here and $150,000 in the example is
only an illustration. Whole dollars, fractions of a dollar dropped.
-/
namespace B06_01

/-- s 150(11)(b): A is this claim in full, B is all the claims in full, C is the prescribed amount. -/
def payable (a b c : Nat) : Nat := a * c / b

/-- Whenever the claims together are below the prescribed amount, no claim is cut below its full amount. -/
theorem small_claims_never_cut (a b c : Nat) (hb : 0 < b) (h : b ≤ c) : a ≤ payable a b c := by
  unfold payable
  exact (Nat.le_div_iff_mul_le hb).mpr (Nat.mul_le_mul_left a h)

/-- If the prescribed amount is at least `k` times the claims, every claim is scaled up at least `k` times. -/
theorem scaled_up_k_times (a b c k : Nat) (hb : 0 < b) (h : k * b ≤ c) :
    k * a ≤ payable a b c := by
  unfold payable
  refine (Nat.le_div_iff_mul_le hb).mpr ?_
  calc k * a * b = a * (k * b) := by rw [Nat.mul_comm k a, Nat.mul_assoc]
    _ ≤ a * c := Nat.mul_le_mul_left a h

/-- Two equal claims, of any size, are together allotted the whole prescribed amount (when it is even). -/
theorem two_equal_claims_get_all (a h : Nat) (ha : 0 < a) :
    payable a (a + a) (2 * h) + payable a (a + a) (2 * h) = 2 * h := by
  have e : payable a (a + a) (2 * h) = h := by
    unfold payable
    have : a * (2 * h) = h * (a + a) := by
      rw [← Nat.two_mul, Nat.mul_left_comm, Nat.mul_left_comm h 2 a, Nat.mul_comm h a]
    rw [this]
    exact Nat.mul_div_cancel h (by omega)
  omega

/-- A $30,000 policy with two $15,000 claims, against a $300,000 policy with two $150,000 claims. -/
theorem example_numbers :
    payable 15000 30000 150000 = 75000 ∧ payable 150000 300000 150000 = 75000 ∧
    payable 15000 30000 150000 + payable 15000 30000 150000 = 5 * 30000 := by decide

#print axioms small_claims_never_cut
#print axioms scaled_up_k_times
#print axioms two_equal_claims_get_all
#print axioms example_numbers
end B06_01
