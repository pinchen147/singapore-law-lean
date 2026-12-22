/-!
# Self-incrimination rule points to an offence number that does not exist

Provisions: Payment Services Act 2019, ss 75(2), 94; s 75(2) as passed (Act 2 of 2019).

Assumptions: the 2020 Revised Edition prints "94(4)", as our text copy does. The words are read literally, without
the correction a court would probably make.
-/
namespace R1_08

/-- The subsections of s 94 in the 2020 Revised Edition. -/
def section94 : List Nat := [1, 2, 3]

/-- An offence with which a person is charged. -/
inductive Charge
  | under94 (subsection : Nat)
  | other
  deriving DecidableEq

/-- A charge under s 94 is possible only for a subsection that is there. -/
def possible : Charge → Prop
  | .under94 n => n ∈ section94
  | .other => True

/-- s 75(2): once the person has claimed the protection, the statement may be used only on the excepted charge. -/
def usable (exceptedSubsection : Nat) (claimed : Bool) (c : Charge) : Prop :=
  claimed = true → c = .under94 exceptedSubsection

/-- As printed, a statement made after the claim can be used on no charge that anyone could face. -/
theorem never_usable_as_printed (c : Charge) (h : possible c) : ¬ usable 4 true c := by
  intro hu
  have hc := hu rfl
  subst hc
  have h4 : 4 ∈ section94 := h
  exact absurd h4 (by decide)

/-- As passed in 2019, it could be used on exactly one charge: false information under s 94(3). -/
theorem usable_for_one_charge_as_passed (c : Charge) : usable 3 true c ↔ c = .under94 3 := by
  simp [usable]

/-- The passed version's exception was a real charge; the printed one is not. -/
theorem only_the_old_number_is_real : possible (.under94 3) ∧ ¬ possible (.under94 4) := by
  simp [possible, section94]

#print axioms never_usable_as_printed
#print axioms usable_for_one_charge_as_passed
#print axioms only_the_old_number_is_real
end R1_08
