/-!
# Delivering four letters for a friend looks like a crime; three looks allowed

Provisions: Postal Services Act 1999, ss 4(2), 5(1)(a), 5(1)(d)(ii), 33(a).

Assumptions: the letters go on one errand from one sender; the carrier has no licence and is not the Postal
Authority's employee or agent; no exception other than (a) and (d)(ii) applies, and no order under s 5(2)
or class licence under s 6.
Exception (a) can be read two ways, because "for delivery by the person" may mean a carrier or the sender. Both
readings are modelled.
-/
namespace B27_03

inductive Carrier
  | sender | friend
  deriving DecidableEq

/-- Two readings of "sent by a person for delivery by the person to another". -/
inductive Reading
  | anyUnpaidCarrier | senderOnly

structure Errand where
  letters : Nat
  carrier : Carrier
  paid : Bool

/-- Section 5(1)(a): letters not exceeding 3 in number, without hire, reward or other profit. -/
def ExceptionA (r : Reading) (e : Errand) : Prop :=
  e.letters ≤ 3 ∧ e.paid = false ∧
    match r with
    | .anyUnpaidCarrier => True
    | .senderOnly => e.carrier = .sender

/-- Section 5(1)(d)(ii): any letter conveyed by the sender personally. -/
def ExceptionD (e : Errand) : Prop := e.carrier = .sender

/-- Section 33(a), subject to section 5: conveying any letter without a licence. -/
def Offence (r : Reading) (e : Errand) : Prop :=
  0 < e.letters ∧ ¬ ExceptionA r e ∧ ¬ ExceptionD e

/-- On the generous reading an unpaid friend commits an offence exactly from the fourth letter on. -/
theorem friend_offence_iff (n : Nat) :
    Offence .anyUnpaidCarrier ⟨n, .friend, false⟩ ↔ 4 ≤ n := by
  simp [Offence, ExceptionA, ExceptionD]; omega

/-- Four or more letters carried by a friend are an offence on either reading. -/
theorem four_is_offence_on_any_reading (r : Reading) (n : Nat) (paid : Bool) (h : 4 ≤ n) :
    Offence r ⟨n, .friend, paid⟩ := by
  refine ⟨by simp only; omega, fun a => ?_, by simp [ExceptionD]⟩
  have := a.1; simp only at this; omega

/-- On the strict reading even one letter carried by a friend is an offence. -/
theorem strict_reading_one_letter : Offence .senderOnly ⟨1, .friend, false⟩ := by
  simp [Offence, ExceptionA, ExceptionD]

/-- The sender may carry any number of letters personally. -/
theorem sender_never (r : Reading) (n : Nat) (paid : Bool) : ¬ Offence r ⟨n, .sender, paid⟩ := by
  simp [Offence, ExceptionD]

#print axioms friend_offence_iff
#print axioms four_is_offence_on_any_reading
#print axioms strict_reading_one_letter
#print axioms sender_never

end B27_03
