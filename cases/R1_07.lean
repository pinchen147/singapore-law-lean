/-!
# Some bond issuers must put project news in a report abolished in 2016

Provisions: Securities and Futures Act 2001, ss 268(1), 268A(1), (2), 270(1), (2); Act 34 of 2012, s 57(a).

Assumptions: the debentures have a trustee and the prospectus names a purpose or project; the
borrower is not a prescribed entity under s 261(1A). "In the report required
under section 268(1)" can be obeyed only if that subsection requires a report.
-/
namespace R1_07

/-- A subsection number with the letters after it. -/
abbrev Sub := Nat × List Char

/-- The subsections of s 268 before Act 34 of 2012 took (1) to (3) away on 19 August 2016. -/
def before2016 : List Sub :=
  [(1, []), (2, []), (3, []), (4, []), (5, []), (6, []), (7, []), (8, []), (9, []), (10, []),
   (11, []), (12, []), (13, [])]

/-- s 57(a), (c) and (d) of Act 34 of 2012: delete (1), (2) and (3), add (6A) and (7A). -/
def amended : List Sub := before2016.filter (fun s => s.1 > 3) ++ [(6, ['A']), (7, ['A'])]

/-- s 270(2): the progress report counts only if it is inside a report required by s 268(1). -/
def obeys270_2 (section268 : List Sub) (putInside : Sub) : Prop :=
  putInside = (1, []) ∧ putInside ∈ section268

/-- After 19 August 2016 no choice of report obeys s 270(2). -/
theorem impossible_after_2016 : ¬ ∃ s, obeys270_2 amended s := by
  rintro ⟨s, h, hm⟩
  subst h
  exact absurd hm (by decide)

/-- Before that it could be obeyed. -/
theorem possible_before_2016 : ∃ s, obeys270_2 before2016 s := ⟨(1, []), rfl, by decide⟩

structure Bond where
  listed : Bool
  tenureMonths : Nat

/-- s 268A(1) and (2): the newer half-yearly report to the trustee. -/
def halfYearlyReport (b : Bond) : Prop := b.listed = false ∧ 12 ≤ b.tenureMonths

/-- Reading s 270(2) as meaning the newer report still leaves out exactly the listed bonds and those under
12 months. -/
theorem newer_report_leaves_gaps (b : Bond) :
    ¬ halfYearlyReport b ↔ b.listed = true ∨ b.tenureMonths < 12 := by
  cases b with
  | mk l t => cases l <;> simp [halfYearlyReport]

#print axioms impossible_after_2016
#print axioms possible_before_2016
#print axioms newer_report_leaves_gaps
end R1_07
