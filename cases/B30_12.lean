/-!
The offence made for disguising a banned foreign donation has no jail; sitting on the committee
that received it has.
Provisions: Maintenance of Racial Harmony Act 2025, s 30(2) and s 29(1)(b), (4) and (5).
Assumptions: the outsider is charged under s 30 and not with abetment under the Penal Code; the
group is under an order that bans the donation.
Units: whole dollars; months of jail.
-/
namespace B30_12

/-- The person charged. A committee member may prove all reasonable steps (s 29(4)). -/
inductive Accused | fixer | committee (reasonableSteps : Bool)

/-- A maximum punishment, or `none` if not guilty. -/
structure Max where
  fine : Nat
  jail : Nat
deriving DecidableEq

/-- s 30(2) and s 29(5): `again` means a second or subsequent conviction. -/
def maximum : Accused → (again : Bool) → Option Max
  | .fixer, false => some ⟨10000, 0⟩
  | .fixer, true => some ⟨20000, 0⟩
  | .committee true, _ => none
  | .committee false, false => some ⟨10000, 24⟩
  | .committee false, true => some ⟨20000, 36⟩

/-- On every conviction the fines match, and only the committee member can be jailed. -/
theorem same_fine_only_committee_jailed (again : Bool) :
    ∃ f c, maximum .fixer again = some f ∧ maximum (.committee false) again = some c ∧
      f.fine = c.fine ∧ f.jail = 0 ∧ 24 ≤ c.jail := by
  cases again
  · exact ⟨⟨10000, 0⟩, ⟨10000, 24⟩, by decide⟩
  · exact ⟨⟨20000, 0⟩, ⟨20000, 36⟩, by decide⟩

/-- A repeat fixer still faces less jail than a first-time committee member. -/
theorem repeat_fixer_less_jail :
    ∃ f c, maximum .fixer true = some f ∧ maximum (.committee false) false = some c ∧
      f.jail < c.jail :=
  ⟨⟨20000, 0⟩, ⟨10000, 24⟩, by decide⟩

#print axioms same_fine_only_committee_jailed
#print axioms repeat_fixer_less_jail
end B30_12
