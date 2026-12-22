/-!
# Under a 2025 law not yet started, a food licence ban covers shift managers but not directors

Provisions: Food Safety and Security Act 2025, ss 3(1) "officer", 298(2)(b), 298(3), 298(7).

Assumptions: the sections quoted are treated as in force, though no start notice was found as of December 2026; the banned person held the revoked food business licence; the new business
is a company that holds its own licence of the same type, with no licence condition about the person.
-/
namespace B09_06

/-- Posts in the company. s 3(1): the first five are officers of a corporation. -/
inductive Post
  | director | chiefExecutive | manager | secretary | similarOfficer
  | employee
  deriving DecidableEq

def IsOfficer : Post → Bool
  | .employee => false
  | _ => true

/-- A person's place in the company's food business. -/
structure Role where
  post : Post
  worksForProprietor : Bool   -- s 298(7)(a): employed by, or acting for or by arrangement with it
  runsDailyOperations : Bool  -- s 298(7)(b)

/-- s 298(7): all three limbs. -/
def ExecutiveStaffer (r : Role) : Prop :=
  r.worksForProprietor = true ∧ r.runsDailyOperations = true ∧ IsOfficer r.post = false

/-- s 298(2)(b): the ban on taking part in someone else's business of the same type. -/
def Barred (disqualified : Bool) (r : Role) : Prop := disqualified = true ∧ ExecutiveStaffer r

/-- The ban never reaches an officer, whatever that officer does day to day. -/
theorem no_officer_is_ever_barred (d : Bool) (r : Role) (h : IsOfficer r.post = true) :
    ¬ Barred d r := by
  rintro ⟨_, _, _, h3⟩
  rw [h] at h3
  cases h3

/-- Same person, same daily work: barred as an employee, free once made a director. -/
theorem promotion_lifts_the_ban :
    Barred true ⟨.employee, true, true⟩ ∧ ¬ Barred true ⟨.director, true, true⟩ := by
  simp [Barred, ExecutiveStaffer, IsOfficer]

#print axioms no_officer_is_ever_barred
#print axioms promotion_lifts_the_ban
end B09_06
