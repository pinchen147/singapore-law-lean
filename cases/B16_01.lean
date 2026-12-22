/-!
# Voting is compulsory, but telling someone to vote on polling day looks criminal

Provisions: Presidential Elections Act 1991, s 26(1) (every elector must vote), s 62(1)(a) and (2).

Assumptions: s 62(1)(a) is read as written, so "persuade any person to give ... his or her vote" is not limited to
messages naming a candidate; the listener is an elector.
-/
namespace B16_01

/-- What a message to an elector urges. A plea to vote may or may not name a candidate. -/
inductive Message where
  | vote (candidate : Option Nat)
  | stayAway
  | unrelated

/-- s 62(1)(a), first limb: endeavours to persuade a person to give his or her vote. -/
def urgesGiving : Message → Bool
  | .vote _ => true
  | _ => false

/-- s 62(1)(a), second limb: endeavours to dissuade a person from giving his or her vote. -/
def urgesNotGiving : Message → Bool
  | .stayAway => true
  | _ => false

/-- s 62(1), (2): the offence, for a message sent `daysBefore` days before polling day. -/
def canvassingOffence (daysBefore : Nat) (m : Message) : Bool :=
  (daysBefore == 0 || daysBefore == 1) && (urgesGiving m || urgesNotGiving m)

/-- s 26(1): an elector complies only by voting. -/
def compliesWithDuty (voted : Bool) : Bool := voted

/-- What the elector does on following the message; `own` is what he or she would have done anyway. -/
def follow (own : Bool) : Message → Bool
  | .vote _ => true
  | .stayAway => false
  | .unrelated => own

theorem urging_the_legal_duty_is_an_offence (m : Message)
    (h : ∀ own, compliesWithDuty (follow own m) = true) :
    canvassingOffence 0 m = true ∧ canvassingOffence 1 m = true := by
  cases m with
  | vote c => exact ⟨rfl, rfl⟩
  | stayAway => exact absurd (h true) (by decide)
  | unrelated => exact absurd (h false) (by decide)

theorem naming_no_candidate_does_not_help (d c : Nat) :
    canvassingOffence d (.vote none) = canvassingOffence d (.vote (some c)) := rfl

theorem two_days_before_is_lawful (d : Nat) (m : Message) (h : d ≥ 2) : canvassingOffence d m = false := by
  have h0 : (d == 0) = false := by simp; omega
  have h1 : (d == 1) = false := by simp; omega
  simp [canvassingOffence, h0, h1]

#print axioms urging_the_legal_duty_is_an_offence
#print axioms naming_no_candidate_does_not_help
#print axioms two_days_before_is_lawful
end B16_01
