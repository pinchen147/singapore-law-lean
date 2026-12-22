/-!
# As written, arranging sex between two unmarried adults can mean up to seven years

Provisions: Women's Charter 1961, s 140(1)(b), (c) and (1A)(a).

Assumptions
* "Procures" has its ordinary meaning of bringing something about, by persuasion or arrangement.
  A court may read it more narrowly.
* First offence.
-/
namespace B17_08

/-- What happened. Everything after `womanProcured` is there to test whether it matters. -/
structure Facts where
  womanProcured : Bool
  /-- the act is carnal connection with a male person -/
  sexWithMan : Bool
  marriedToEachOther : Bool
  womanAge : Nat
  threats : Bool
  deceit : Bool
  payment : Bool

/-- s 140(1)(b), first limb. -/
def limbB (f : Facts) : Bool := f.womanProcured && f.sexWithMan && !f.marriedToEachOther

/-- s 140(1)(c): the same, by threats or intimidation. -/
def limbC (f : Facts) : Bool := f.threats && limbB f

/-- s 140(1A)(a): maximum years for a first offence under (b) or (c). -/
def maxYears (f : Facts) : Nat := if limbB f || limbC f then 7 else 0

/-- Age, threats, deceit and payment make no difference: only marriage does. -/
theorem nothing_else_matters (married : Bool) (age : Nat) (t d p : Bool) :
    maxYears ⟨true, true, married, age, t, d, p⟩ = if married then 0 else 7 := by
  cases married <;> simp [maxYears, limbB, limbC]

/-- Read this widely, (b) swallows (c): every threat case is already covered. A court could use
this as a reason to read (b) more narrowly. -/
theorem threats_limb_redundant (f : Facts) (h : limbC f = true) : limbB f = true := by
  simp [limbC] at h
  exact h.2

/-- A willing woman of 30, no threats, no deceit, no payment: up to 7 years, or none if the
couple are married to each other. -/
theorem example_friend :
    maxYears ⟨true, true, false, 30, false, false, false⟩ = 7 ∧
    maxYears ⟨true, true, true, 30, false, false, false⟩ = 0 := by decide

#print axioms nothing_else_matters
#print axioms threats_limb_redundant
#print axioms example_friend
end B17_08
