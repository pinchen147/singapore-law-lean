/-!
# An injured new driver can get more daily injury pay than an experienced one

Provisions: Work Injury Compensation Act 2019, new Fifth Schedule, Part 3, paras 4(1)(c), (d), 4(2),
6(1)(b), (c) (Platform Workers Act 2024, Ninth Schedule).

Assumptions: both work by car; ordinary medical leave only, within one year; the experienced driver
worked on at least 90 days, so P = 90; the first-day driver's ADE is "unavailable"; $27 x D is the
total for D days; the Commissioner makes no adjustment under para 6(5).
Money in cents. ADE = E / 90 x 40% = E / 225, so amounts are compared after multiplying by 675.
-/
namespace B18_08

/-- Days of leave in thirds of a day's ADE: 3 thirds for the first 14 days, 2 thirds after. -/
def thirds (days : Nat) : Nat := 3 * min days 14 + 2 * (days - 14)

/-- Experienced driver, gross `e` cents in 90 days: total pay in cents, times 675. -/
def experienced675 (e days : Nat) : Nat := e * thirds days

/-- First-day driver: $27 a day, in cents, times 675. -/
def firstDay675 (days : Nat) : Nat := 2700 * days * 675

/-- Below $6,075 gross in 90 days, the experienced driver gets less for every length of leave. -/
theorem below_6075_always_less (e days : Nat) (he : e < 607500) (hd : 0 < days) :
    experienced675 e days < firstDay675 days := by
  have h1 : thirds days ≤ 3 * days := by unfold thirds; omega
  have h2 : e * thirds days ≤ e * (3 * days) := Nat.mul_le_mul_left e h1
  have h3 : e * (3 * days) < 607500 * (3 * days) :=
    Nat.mul_lt_mul_of_pos_right he (by omega)
  unfold experienced675 firstDay675
  omega

/-- For leave of 14 days or less, $6,075 is the exact line. -/
theorem exact_line_up_to_14_days (e days : Nat) (hd : 0 < days) (h14 : days ≤ 14) :
    experienced675 e days < firstDay675 days ↔ e < 607500 := by
  constructor
  · intro h
    apply Nat.lt_of_not_le
    intro hle
    have ht : thirds days = 3 * days := by unfold thirds; omega
    have := Nat.mul_le_mul_right (3 * days) hle
    unfold experienced675 firstDay675 at h
    rw [ht] at h
    omega
  · intro h
    exact below_6075_always_less e days h hd

/-- For 30 days of leave the line rises: $7,388.51 gross still loses, $7,388.52 does not. -/
theorem line_for_30_days (e : Nat) :
    experienced675 e 30 < firstDay675 30 ↔ e ≤ 738851 := by
  have ht : thirds 30 = 74 := by decide
  unfold experienced675 firstDay675
  rw [ht]
  omega

/-- $4,500 gross, 30 days: $493.33 against $810.00. -/
theorem worked_example :
    experienced675 450000 30 / 675 = 49333 ∧ firstDay675 30 / 675 = 81000 := by decide

#print axioms below_6075_always_less
#print axioms exact_line_up_to_14_days
#print axioms line_for_30_days
#print axioms worked_example
end B18_08
