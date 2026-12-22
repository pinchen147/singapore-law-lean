/-!
# The offence of using a child to spread obscene films carries half the first-time jail

Provisions: Films Act 1981, ss 29(1) to (4) and 32(1); Penal Code 1871, ss 108 and 109.

Assumptions
* The film is obscene and the organiser knows it.
* The adult-helper case is abetment of the section 29 offence, punished at the section 29 level.
* Only statutory maximums are compared. The Penal Code route may also be open for a child helper.
-/
namespace B24_01

/-- A maximum penalty: fine in dollars and jail in months. -/
structure Max where
  fine : Nat
  jail : Nat
deriving DecidableEq

/-- The four dealings in section 29(1) to (4). -/
inductive Dealing where
  | make | importFilm | distribute | exhibit

/-- s 29: maximum for the dealing itself, and through Penal Code s 109 for abetting it. -/
def s29 : Dealing → (repeated : Bool) → Max
  | .make, false => ⟨40000, 24⟩
  | .importFilm, false => ⟨40000, 12⟩
  | .distribute, false => ⟨80000, 24⟩
  | .exhibit, false => ⟨40000, 24⟩
  | _, true => ⟨100000, 24⟩

/-- s 32(1): maximum for causing a child or young person to commit any of those offences. -/
def s32 : (repeated : Bool) → Max
  | false => ⟨80000, 12⟩
  | true => ⟨100000, 24⟩

/-- The child offence never has a longer maximum jail term than the section 29 offence. -/
theorem child_offence_never_more_jail (d : Dealing) (r : Bool) :
    (s32 r).jail ≤ (s29 d r).jail := by
  cases d <;> cases r <;> decide

/-- On a first conviction for distributing: same fine, half the jail. -/
theorem distribute_half_jail :
    (s32 false).fine = (s29 .distribute false).fine ∧
    2 * (s32 false).jail = (s29 .distribute false).jail := by decide

/-- On a first conviction the jail limit is lower for every dealing except importing. -/
theorem lower_except_import (d : Dealing) :
    (s32 false).jail < (s29 d false).jail ↔ d ≠ .importFilm := by
  cases d <;> simp [s32, s29]

#print axioms child_offence_never_more_jail
#print axioms distribute_half_jail
#print axioms lower_except_import
end B24_01
