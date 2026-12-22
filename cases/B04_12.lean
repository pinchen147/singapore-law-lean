/-!
# A trust officer who knowingly allows bad records faces half the fine of a careless director

Business Trusts Act 2004, s 75(8) and s 80(1), (4).

Assumptions: a breach of the record-keeping rules in s 75; no intent to defraud, so s 80(3) is out.
"Officer" here means an officer who is not a director. Fines are in dollars and jail in months.
-/
namespace B04_12

/-- State of mind of the person charged. -/
inductive Mind
  | careless
  | knowing
  deriving DecidableEq

/-- A maximum sentence. -/
structure Maximum where
  fine : Nat
  months : Nat
  deriving DecidableEq

/-- s 75(8): an officer is liable only for knowing contraventions. -/
def officer : Mind → Option Maximum
  | .careless => none
  | .knowing => some ⟨50000, 12⟩

/-- s 80(1): a director who fails to take all reasonable steps, or wilfully causes the breach.
s 80(4): no jail unless the offence was wilful. -/
def director : Mind → Option Maximum
  | .careless => some ⟨100000, 0⟩
  | .knowing => some ⟨100000, 24⟩

/-- Whatever each one's state of mind, a director's maximum fine is twice any fine an officer faces. -/
theorem director_fine_double (m n : Mind) (a b : Maximum)
    (ha : officer m = some a) (hb : director n = some b) : b.fine = 2 * a.fine := by
  cases m <;> cases n <;> simp_all [officer, director] <;> subst ha <;> subst hb <;> rfl

/-- The jail maximum runs the other way: the knowing officer can be jailed, the careless director not. -/
theorem knowing_officer_v_careless_director :
    officer .knowing = some ⟨50000, 12⟩ ∧ director .careless = some ⟨100000, 0⟩ := by decide

#print axioms director_fine_double
#print axioms knowing_officer_v_careless_director

end B04_12
