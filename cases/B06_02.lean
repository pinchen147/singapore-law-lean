/-!
# After one beneficiary dies, the survivors' consent alone can't cancel an insurance trust

Provision: Insurance Act 1966, s 132(7) and (10).

Assumptions: a trust nomination under s 132(2); an appointment of an outside trustee was validly made.
-/
namespace B06_02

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

/-- Owner is the only trustee and one nominee has died: no set of consents allows revocation. -/
theorem dead_nominee_freezes (ns : List Nominee) (p : Bool) (d : Nominee)
    (hd : d ∈ ns) (dead : d.alive = false) : ¬ CanRevoke [] ns p := by
  rintro ⟨h | ⟨_, h⟩, _⟩
  · exact h.1 rfl
  · have := (h d hd).1; rw [dead] at this; exact Bool.noConfusion this

/-- With an outside trustee who refuses, a death also closes the nominees' route. -/
theorem dead_nominee_leaves_only_trustees (others : List Bool) (ns : List Nominee) (d : Nominee)
    (hd : d ∈ ns) (dead : d.alive = false) (p : Bool) (h : CanRevoke others ns p) :
    true ∈ others := by
  obtain ⟨⟨_, h | h⟩ | ⟨_, h⟩, _⟩ := h
  · exact h
  · have := (h d hd).1; rw [dead] at this; exact Bool.noConfusion this
  · have := (h d hd).1; rw [dead] at this; exact Bool.noConfusion this

/-- One consenting outside trustee reopens it, whoever has died or objects. -/
theorem outside_trustee_reopens (others : List Bool) (ns : List Nominee) :
    CanRevoke (true :: others) ns true := by
  refine ⟨Or.inl ⟨by simp, Or.inl (by simp)⟩, rfl⟩

/-- Wife and two children: all alive and consenting, then one child dead and the other two consenting. -/
theorem example_family :
    CanRevoke [] [⟨true, true⟩, ⟨true, true⟩, ⟨true, true⟩] true ∧
    ¬ CanRevoke [] [⟨true, true⟩, ⟨true, true⟩, ⟨false, false⟩] true := by
  constructor
  · refine ⟨Or.inr ⟨rfl, ?_⟩, rfl⟩
    intro n hn; simp at hn; subst hn; exact ⟨rfl, rfl⟩
  · exact dead_nominee_freezes _ _ ⟨false, false⟩ (by simp) rfl

#print axioms dead_nominee_freezes
#print axioms dead_nominee_leaves_only_trustees
#print axioms outside_trustee_reopens
#print axioms example_family
end B06_02
