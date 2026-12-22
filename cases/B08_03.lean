/-!
# Your brother buys shares in a trust company, and you can commit an offence

Provisions: Trust Companies Act 2005, s 16(1), (3) and (4)(c)(i), s 20(1) to (4).

Assumptions
* The trust company is licensed, incorporated in Singapore, and no approval or exemption was given.
* "Become" a 20% controller includes crossing the line passively, as s 20(3)(a) presupposes.
* Holdings are in hundredths of a percent of the issued shares (2000 = 20%).
-/
namespace B08_03

/-- s 16(3): a 20% controller holds, alone or together with associates, 20% or more but less
than 50%. -/
def twentyController (own associates : Nat) : Prop :=
  2000 ≤ own + associates ∧ own + associates < 5000

instance (o a : Nat) : Decidable (twentyController o a) := by
  unfold twentyController; infer_instance

/-- s 16(1): becoming a 20% controller without prior approval, by a change in holdings. -/
def contravenes (own own' assoc assoc' : Nat) : Prop :=
  ¬ twentyController own assoc ∧ twentyController own' assoc'

/-- The facts that matter to the two defences. -/
structure Response where
  /-- aware of the contravention when it happened -/
  aware : Bool
  /-- caused by a relative's purchase, with no arrangement between them -/
  relativeActedAlone : Bool
  /-- days from the contravention to the notice -/
  daysFromContravention : Nat
  /-- days from becoming aware to the notice -/
  daysFromAwareness : Nat
  /-- did what the Authority directed -/
  obeyed : Bool

/-- s 20(2), (3) and (4): the only defences. -/
def hasDefence (r : Response) : Prop :=
  (r.aware = false ∧ r.daysFromAwareness ≤ 14 ∧ r.obeyed = true) ∨
  (r.relativeActedAlone = true ∧ r.daysFromContravention ≤ 14 ∧ r.obeyed = true)

/-- Whatever you hold, if you and your relatives are below 20%, there is a purchase by a relative
that puts you in contravention while your own holding does not change at all. -/
theorem relative_can_make_you_contravene (own assoc : Nat) (h : own + assoc < 2000) :
    ∃ bought, 0 < bought ∧ contravenes own own assoc (assoc + bought) := by
  refine ⟨2000 - (own + assoc), by omega, ?_⟩
  unfold contravenes twentyController
  omega

/-- If you knew at once, reporting on any day after the 14th leaves no defence, even though you had
no arrangement with your relative. -/
theorem late_report_no_defence (r : Response) (ha : r.aware = true)
    (hl : 14 < r.daysFromContravention) : ¬ hasDefence r := by
  intro h
  rcases h with ⟨h, _⟩ | ⟨_, h, _⟩
  · simp [ha] at h
  · omega

/-- You hold 15%, your brother goes from 4.9% to 5.0%, and you have contravened s 16(1). -/
theorem example_brother : contravenes 1500 1500 490 500 := by
  unfold contravenes twentyController; omega

#print axioms relative_can_make_you_contravene
#print axioms late_report_no_defence
#print axioms example_brother
end B08_03
