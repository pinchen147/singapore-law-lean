/-!
President silent on a racial harmony order: it can stand if disputed, and lapses if agreed.
Provisions: Maintenance of Racial Harmony Act 2025, s 34(2), (3) and (4); Constitution,
Art 21A(1), (2)(a)(iv) and (5)(a).
Assumptions: the Minister does not revoke; the 30 days are neither shortened nor extended; the
deeming rule confirms only when confirmation is what the Cabinet seeks.
Units: days since the President received the Council's recommendation and the Cabinet's advice.
-/
namespace B30_01

/-- What a body wants done with the order: s 33(7) for the Council, s 34(1) for the Cabinet. -/
inductive View | cancel | confirm
deriving DecidableEq

/-- s 34(3): the President has a discretion only if the Cabinet's advice is contrary to the
Council's recommendation. -/
def discretion (council cabinet : View) : Prop := council ≠ cabinet

/-- Art 21A(5)(a): after 30 days of silence in a discretionary case, the confirmation sought is
deemed given. -/
def deemedConfirmed (council cabinet : View) (signed : Option Nat) (day : Nat) : Prop :=
  discretion council cabinet ∧ cabinet = .confirm ∧ signed = none ∧ 30 ≤ day

/-- s 34(4): the order is saved by (a) confirmation or deemed confirmation where there is a
discretion, or (b) in any other case only by confirmation within 30 days. -/
def saved (council cabinet : View) (signed : Option Nat) (day : Nat) : Prop :=
  (discretion council cabinet ∧ ((∃ d, signed = some d) ∨ deemedConfirmed council cabinet signed day))
  ∨ (¬ discretion council cabinet ∧ ∃ d, signed = some d ∧ d ≤ 30)

/-- If the Council and the Cabinet agree, silence never saves the order, however long. -/
theorem agreed_silence_lapses (v : View) (day : Nat) : ¬ saved v v none day := by
  simp [saved, discretion]

/-- If the Cabinet wants the order confirmed, 30 days of silence saves it exactly when the Council
objected. -/
theorem silence_saves_iff_council_objects (council : View) (day : Nat) (h : 30 ≤ day) :
    saved council .confirm none day ↔ council = .cancel := by
  cases council <;> simp [saved, discretion, deemedConfirmed, h]

#print axioms agreed_silence_lapses
#print axioms silence_saves_iff_council_objects
end B30_01
