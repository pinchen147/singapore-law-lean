/-!
# Jail for contempt of Parliament can run years or one day, depending on timing

Parliament (Privileges, Immunities and Powers) Act 1962, s 20(1)(a), (4)(a); Constitution, Art 65(4) and the
definition of "session" in Art 2(1).

Assumptions: the session runs its full length without prorogation or early dissolution; Parliament
uses the longest term open to it; no second punishment in the next session under s 22(3).
Days are counted from the first sitting; the session ends at the end of day `len`.
-/
namespace B20_11

/-- s 20(4)(a): a term "not extending beyond the current session of Parliament". -/
def lawfulTerm (len day term : Nat) : Prop := day + term ≤ len

/-- The longest lawful term when committed on `day`. -/
def longest (len day : Nat) : Nat := len - day

/-- `longest` really is the longest lawful term. -/
theorem longest_is_max (len day term : Nat) (h : day ≤ len) :
    lawfulTerm len day term ↔ term ≤ longest len day := by
  unfold lawfulTerm longest; omega

/-- Each day later in the session takes exactly one day off the longest term. -/
theorem later_is_shorter (len d k : Nat) (h : d + k ≤ len) :
    longest len d = longest len (d + k) + k := by
  unfold longest; omega

/-- Art 65(4): Parliament lasts 5 years at most, so no session and no term can pass 1,827 days. -/
theorem never_over_five_years (len day term : Nat) (hl : len ≤ 1827) (h : lawfulTerm len day term) :
    term ≤ 1827 := by
  unfold lawfulTerm at h; omega

/-- A full 5-year session of 1,826 days: 1,796 days if committed on day 30, one day if on day 1,825. -/
theorem example_early_late : longest 1826 30 = 1796 ∧ longest 1826 1825 = 1 := by decide

#print axioms longest_is_max
#print axioms later_is_shorter
#print axioms never_over_five_years
#print axioms example_early_late
end B20_11
