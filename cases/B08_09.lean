/-!
# Progress reports must be included in a report that no longer exists

Provisions: Securities and Futures Act 2001, s 270(1) and (2), s 268.

Assumptions
* No other provision or regulation re-creates the s 268(1) report.
* The borrower is not a prescribed entity freed from ss 268 to 270 by s 261(1A).
* A report "required under" a subsection exists only if that subsection is in force.
-/
namespace B08_09

inductive Sub | s1 | s2 | s3 | s4 | s5 | s6 | s6A | s7 | s7A | s8 | s9 | s10 | s11 | s12 | s13
  deriving DecidableEq

/-- The subsections of s 268 in force. (1), (2) and (3) are marked "[Deleted by Act 34 of 2012]". -/
def section268 : List Sub :=
  [.s4, .s5, .s6, .s6A, .s7, .s7A, .s8, .s9, .s10, .s11, .s12, .s13]

/-- A progress report, and the subsection of s 268 requiring the report it is placed in, if any. -/
structure ProgressReport where
  givenToTrustee : Bool
  includedIn : Option Sub

/-- s 270(1): the borrower must report progress to the trustee. -/
def meets270_1 (r : ProgressReport) : Prop := r.givenToTrustee = true

/-- A report can only be placed in a report that the law in force still requires. -/
def possible (r : ProgressReport) : Prop := ∀ s, r.includedIn = some s → s ∈ section268

/-- s 270(2): it must be included in the report required under s 268(1). -/
def meets270_2 (r : ProgressReport) : Prop := r.includedIn = some .s1

/-- The cited subsection is not in the section. -/
theorem target_absent : Sub.s1 ∉ section268 := by decide

/-- So no progress report anybody could actually send satisfies s 270(2). -/
theorem duty_cannot_be_met (r : ProgressReport) (h : possible r) : ¬ meets270_2 r :=
  fun h2 => target_absent (h .s1 h2)

/-- A stand-alone report is possible and meets s 270(1), but not s 270(2). -/
theorem standalone_report :
    ∃ r, possible r ∧ meets270_1 r ∧ ¬ meets270_2 r :=
  ⟨⟨true, none⟩, fun _ h => by simp at h, rfl, by simp [meets270_2]⟩

#print axioms target_absent
#print axioms duty_cannot_be_met
#print axioms standalone_report
end B08_09
