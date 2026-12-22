/-!
# A friend made trustee can approve cancelling your spouse's insurance trust without your spouse

Provisions: Insurance Act 1966, s 132(7) and (12)(b).

Assumptions: the outside trustee was validly appointed under s 132(12), which asks for no nominee's
consent; any prescribed requirements in s 132(7)(c) are met. Breach of trust is not modelled.
-/
namespace B06_03

/-- One nominee. `consents` is the nominee's written consent, or a parent's or guardian's if under 18. -/
structure Nominee where
  alive : Bool
  consents : Bool

/-- The nominees' route in s 132(7)(a)(ii) and (b): no nominee has died, and every one consents. -/
def nomineeRoute (ns : List Nominee) : Prop := ∀ n ∈ ns, n.alive = true ∧ n.consents = true

/-- s 132(7). `others` holds, for each trustee who is not the policy owner, whether that trustee consents.
`prescribed` is s 132(7)(c). -/
def CanRevoke (others : List Bool) (ns : List Nominee) (prescribed : Bool) : Prop :=
  ((others ≠ [] ∧ (true ∈ others ∨ nomineeRoute ns)) ∨ (others = [] ∧ nomineeRoute ns)) ∧
    prescribed = true

/-- While the owner is the only trustee, one refusing nominee blocks revocation. -/
theorem refusal_blocks (ns : List Nominee) (p : Bool) (w : Nominee)
    (hw : w ∈ ns) (no : w.consents = false) : ¬ CanRevoke [] ns p := by
  rintro ⟨h | ⟨_, h⟩, _⟩
  · exact h.1 rfl
  · have := (h w hw).2; rw [no] at this; exact Bool.noConfusion this

/-- Add one consenting outside trustee and the test is met, whatever any nominee or other trustee says. -/
theorem friend_is_enough (others : List Bool) (ns : List Nominee) :
    CanRevoke (true :: others) ns true := by
  refine ⟨Or.inl ⟨by simp, Or.inl (by simp)⟩, rfl⟩

/-- For every group with a refusing nominee, appointing one consenting friend flips the answer. -/
theorem appointment_flips (ns : List Nominee) (w : Nominee) (hw : w ∈ ns) (no : w.consents = false) :
    ¬ CanRevoke [] ns true ∧ CanRevoke [true] ns true :=
  ⟨refusal_blocks ns true w hw no, friend_is_enough [] ns⟩

/-- A wife, sole nominee, who refuses. -/
theorem example_wife : ¬ CanRevoke [] [⟨true, false⟩] true ∧ CanRevoke [true] [⟨true, false⟩] true :=
  appointment_flips _ ⟨true, false⟩ (by simp) rfl

#print axioms refusal_blocks
#print axioms friend_is_enough
#print axioms appointment_flips
#print axioms example_wife
end B06_03
