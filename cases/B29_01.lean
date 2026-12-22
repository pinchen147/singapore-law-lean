/-!
# Telecoms law: up to ten years for having fraud gear, three for the fraud

Provisions: Telecommunications Act 1999, ss 63, 64(1), (2)(a)(i) and (5), 85.
Assumptions: only this Act is counted; the sentence compared is the highest available for any one
offence made out; the service is one to which s 63 applies.
Fines are in whole dollars and jail terms in months.
-/
namespace B29_01

structure Penalty where
  fine : Nat
  months : Nat
deriving DecidableEq

/-- What a person has done, as far as ss 63 and 64(1)-(2)(a)(i) ask. -/
structure Facts where
  hasThing : Bool
  intendsDishonestUse : Bool
  usedServiceDishonestly : Bool

/-- s 63: dishonestly using the service with intent to avoid payment. -/
def s63 (f : Facts) : Bool := f.usedServiceDishonestly

/-- s 64(1), (2)(a)(i): having the thing and intending to use it to get the service dishonestly. -/
def s64 (f : Facts) : Bool := f.hasThing && f.intendsDishonestUse

inductive Offence | fraudulentUse | possession

/-- The penalty written in the offence section itself, if there is one. s 63 has none; s 64(5) has. -/
def stated : Offence → Option Penalty
  | .fraudulentUse => none
  | .possession => some ⟨100000, 120⟩

/-- s 85: the general penalty where none is expressly provided. -/
def general : Penalty := ⟨10000, 36⟩

def penalty (o : Offence) : Penalty := (stated o).getD general

/-- The highest fine and jail term open to the court for one offence on these facts. -/
def exposure (f : Facts) : Penalty :=
  let a := if s63 f then penalty .fraudulentUse else ⟨0, 0⟩
  let b := if s64 f then penalty .possession else ⟨0, 0⟩
  ⟨max a.fine b.fine, max a.months b.months⟩

theorem anyone_with_gear_and_intent (f : Facts) (h : s64 f = true) :
    exposure f = ⟨100000, 120⟩ := by
  cases hu : s63 f <;> simp [exposure, h, hu, penalty, stated, general]

theorem user_without_gear (f : Facts) (hu : f.usedServiceDishonestly = true)
    (hn : f.hasThing = false) : exposure f = ⟨10000, 36⟩ := by
  simp [exposure, s63, s64, hu, hn, penalty, stated, general]

theorem using_adds_nothing_once_equipped (f : Facts) (h : s64 f = true) :
    exposure { f with usedServiceDishonestly := true } = exposure f := by
  have h' : s64 { f with usedServiceDishonestly := true } = true := h
  rw [anyone_with_gear_and_intent _ h', anyone_with_gear_and_intent _ h]

/-- Ann has a device and has made no call; Ben made the calls and has no device. -/
theorem example_ann_ben :
    exposure ⟨true, true, false⟩ = ⟨100000, 120⟩ ∧
    exposure ⟨false, false, true⟩ = ⟨10000, 36⟩ := by decide

#print axioms anyone_with_gear_and_intent
#print axioms user_without_gear
#print axioms using_adds_nothing_once_equipped
#print axioms example_ann_ben
end B29_01
