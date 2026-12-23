/-!
# A tent peg near a buried power cable looks like earthworks needing a licensed check

Provisions: Electricity Act 2001, s 2 (definition of "earthworks", paras (c) and (d)), s 79(1) to (3).

Assumptions: a tent peg is a rod. Only paras (c) and (d) are modelled. No s 97 exemption
applies. A nearby cable means a low voltage cable owned, managed or
controlled by an electricity licensee. Depth is in arbitrary units.
-/
namespace B19_09

inductive Work where
  /-- driving or sinking a rod to a depth measured in the chosen unit -/
  | driveRod (depth : Nat) (machine : Bool)
  /-- boring, dredging, jacking, levelling, piling or tunnelling -/
  | bore (machine : Bool)

/-- Para (c) needs "any mechanical means"; para (d) names no method, depth or size. -/
def isEarthworks : Work → Bool
  | .driveRod depth _ => decide (0 < depth)
  | .bore machine => machine

structure Site where
  nearCable : Bool
  checkedByLicensedWorker : Bool
  /-- Reasonable cause to believe the work necessary for public or private safety. -/
  safetyReason : Bool
  /-- The person doing the work is the licensee owning, managing or controlling this cable. -/
  isLicenseeForThisCable : Bool

/-- s 79(1), with the exceptions in s 79(2) and (3). -/
def Contravenes (w : Work) (s : Site) : Prop :=
  isEarthworks w = true ∧ s.nearCable = true ∧ s.checkedByLicensedWorker = false ∧
  s.safetyReason = false ∧ s.isLicenseeForThisCable = false

theorem any_depth_by_hand (depth : Nat) (hd : 0 < depth) (m : Bool) (s : Site) (hn : s.nearCable = true)
    (hc : s.checkedByLicensedWorker = false) (hr : s.safetyReason = false)
    (hl : s.isLicenseeForThisCable = false) : Contravenes (.driveRod depth m) s :=
  ⟨decide_eq_true hd, hn, hc, hr, hl⟩

theorem no_cable_no_offence (w : Work) (s : Site) (h : s.nearCable = false) :
    ¬ Contravenes w s := by simp [Contravenes, h]

theorem boring_needs_a_machine_but_a_rod_does_not (depth : Nat) (hd : 0 < depth) :
    isEarthworks (.bore false) = false ∧ isEarthworks (.driveRod depth false) = true := ⟨rfl, decide_eq_true hd⟩

theorem zero_depth (m : Bool) (s : Site) : ¬ Contravenes (.driveRod 0 m) s := by
  simp [Contravenes, isEarthworks]

#print axioms zero_depth
#print axioms any_depth_by_hand
#print axioms no_cable_no_offence
#print axioms boring_needs_a_machine_but_a_rod_does_not
end B19_09
