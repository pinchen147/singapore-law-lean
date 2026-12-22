/-!
# Selling a candy cigarette can be punished harder than selling a child real ones

Provisions: Tobacco (Control of Advertisements and Sale) Act 1993 (renamed the Tobacco and Vaporisers Control
Act 1993 in 2026), s 10(1)(a) and (d); new s 16A(1)(a)(i), (2)(a) and (4), from Act 9 of 2026, s 7, in force since
1 May 2026; the old s 16(4), as history.

Assumptions
* Maximum penalties only, and only under this Act.
* The seller of real cigarettes holds a valid licence, so only s 10 is broken.
* Section 16A is not itself read as reaching real cigarettes (see B12_02).
* Jail is counted in months. "Repeat" means the higher tier in the Act applies.
-/
namespace B12_01

/-- A maximum penalty: a fine in dollars and jail in months. -/
structure Penalty where
  fine : Nat
  jail : Nat
deriving DecidableEq

/-- Strictly harsher on both counts. -/
def Harsher (p q : Penalty) : Prop := q.fine < p.fine ∧ q.jail < p.jail

/-- s 10(1)(d): selling a tobacco product to an under-aged person. -/
def realToChild (repeatOffender : Bool) : Penalty :=
  if repeatOffender then ⟨10000, 0⟩ else ⟨5000, 0⟩

/-- s 16A(4), the law since 1 May 2026: selling an imitation tobacco product to anybody. -/
def imitation (repeatOffender : Bool) : Penalty :=
  if repeatOffender then ⟨200000, 72⟩ else ⟨100000, 36⟩

/-- The old s 16(4), before 1 May 2026. -/
def imitationBefore2026 (repeatOffender : Bool) : Penalty :=
  if repeatOffender then ⟨20000, 12⟩ else ⟨10000, 6⟩

/-- Like for like, the imitation seller always faces the bigger fine and the longer jail term. -/
theorem imitation_harsher (r : Bool) : Harsher (imitation r) (realToChild r) := by
  cases r <;> simp [Harsher, imitation, realToChild]

/-- No record of offending gives a seller of real cigarettes a jail term, while every imitation
seller risks one. -/
theorem jail_only_for_imitation (r s : Bool) :
    (realToChild r).jail = 0 ∧ 0 < (imitation s).jail := by
  cases r <;> cases s <;> simp [imitation, realToChild]

/-- Even a first-time imitation seller outranks a repeat seller to under-aged people. -/
theorem first_beats_repeat (r s : Bool) : Harsher (imitation r) (realToChild s) := by
  cases r <;> cases s <;> simp [Harsher, imitation, realToChild]

/-- Like for like, the fine for the imitation is exactly 20 times the fine for the real thing. -/
theorem twenty_times (r : Bool) : (imitation r).fine = 20 * (realToChild r).fine := by
  cases r <;> rfl

/-- For a first offence, the 2026 change multiplied the fine by 10 and the jail by 6. -/
theorem raised_in_2026 :
    (imitation false).fine = 10 * (imitationBefore2026 false).fine ∧
    (imitation false).jail = 6 * (imitationBefore2026 false).jail := by decide

#print axioms imitation_harsher
#print axioms jail_only_for_imitation
#print axioms first_beats_repeat
#print axioms twenty_times
#print axioms raised_in_2026
end B12_01
