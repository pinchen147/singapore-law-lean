/-!
# A late share notice carries triple the jail maximum of a director's honesty breach

Provisions: Companies Act 1967, s 165(2)(a) and (9) (notice within 2 business days; up to 3 years),
s 157(1), (2) and (3)(b) (honesty, diligence, misuse of position; up to 12 months), and
Corporate and Accounting Laws (Amendment) Act 2025, s 58 (new s 157(3)(b)).

Assumptions: unlisted company; the director knew of the shareholding (no s 165(4) defence); only the
maximum terms in these two sections are compared, not other laws such as the Penal Code.
-/
namespace B10_01

/-- Section 157(3)(b) as in the 2020 Revised Edition, and as replaced by Act 24 of 2025, s 58. -/
inductive Text | revised2020 | amended2025

/-- s 157(3)(b): maximum jail, in months, for a breach of the honesty and position duties. -/
def dutyJail : Text → Nat
  | .revised2020 => 12
  | .amended2025 => 12

/-- s 157(3)(b): maximum fine in dollars. -/
def dutyFine : Text → Nat
  | .revised2020 => 5000
  | .amended2025 => 20000

/-- s 165(2)(a): the notice is late when given more than 2 business days after the acquisition. -/
def late (businessDay : Nat) : Prop := 2 < businessDay

instance (d : Nat) : Decidable (late d) := inferInstanceAs (Decidable (2 < d))

/-- s 165(9): maximum jail, in months, for a notice given on the given business day. -/
def noticeJail (businessDay : Nat) : Nat := if late businessDay then 36 else 0

/-- Every late notice, by however little, carries three times the jail cap of a s 157 breach,
under the old and the amended s 157. -/
theorem late_is_triple (d : Nat) (h : 2 < d) (t : Text) : noticeJail d = 3 * dutyJail t := by
  have hl : late d := h
  cases t <;> simp [noticeJail, hl, dutyJail]

/-- The whole gap opens between business day 2 and business day 3. -/
theorem day_two_to_three : noticeJail 2 = 0 ∧ noticeJail 3 = 36 := by decide

/-- The 2025 Act raises the s 157 fine but leaves the jail cap where it was. -/
theorem reform_moves_only_the_fine :
    dutyFine .revised2020 < dutyFine .amended2025 ∧
    dutyJail .revised2020 = dutyJail .amended2025 := by decide

#print axioms late_is_triple
#print axioms day_two_to_three
#print axioms reform_moves_only_the_fine

end B10_01
