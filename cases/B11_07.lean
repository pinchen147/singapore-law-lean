/-!
# As written, a one-member company can never reach quorum at its final meeting

Provisions: Companies Act 1967, s 20A; Insolvency, Restructuring and Dissolution Act 2018, s 180(3)
and (5).

Assumptions: voluntary winding up outside the simplified programme (where s 250L replaces s 180 and
there is no meeting); "2 members" means two different members; the Court has made no special order.
-/
namespace B11_07

/-- s 20A: a company must have at least one member. -/
def lawfulRegister (register : List Nat) : Prop := 1 ≤ register.length

/-- s 180(5): the quorum at a meeting of the company is 2 members. `present` lists different members, all
on the register. -/
def quorate (register present : List Nat) : Prop :=
  present.Nodup ∧ (∀ m ∈ present, m ∈ register) ∧ 2 ≤ present.length

/-- With one member on the register, no attendance whatever makes a quorum. -/
theorem one_member_never_quorate (m : Nat) (present : List Nat) : ¬ quorate [m] present := by
  intro ⟨nd, sub, len⟩
  match present, nd, sub, len with
  | [], _, _, len => simp at len
  | [_], _, _, len => simp at len
  | x :: y :: rest, nd, sub, _ =>
    have hx : x = m := by simpa using sub x (by simp)
    have hy : y = m := by simpa using sub y (by simp)
    simp [hx, hy] at nd

/-- Such a company is nevertheless lawful. -/
theorem one_member_is_lawful (m : Nat) : lawfulRegister [m] := by simp [lawfulRegister]

/-- Two members are enough for a quorum. -/
theorem two_members_can (a b : Nat) (h : a ≠ b) : quorate [a, b] [a, b] := by
  simp [quorate, h]

#print axioms one_member_never_quorate
#print axioms one_member_is_lawful
#print axioms two_members_can

end B11_07
