/-!
# A tent peg near a buried power cable looks like earthworks needing a licensed check

Provisions: Electricity Act 2001, s 2 (definition of "earthworks", paras (c) and (d)), s 79(1) to (3).

Assumptions: a tent peg is a "bar, rod, pole [or] picket"; only paras (c) and (d) are modelled; the
cable is a low voltage cable managed by an electricity licensee.
-/
namespace B19_09

inductive Work where
  /-- driving or sinking a rod to a depth in millimetres -/
  | driveRod (depthMm : Nat) (machine : Bool)
  /-- boring, dredging, jacking, levelling, piling or tunnelling -/
  | bore (machine : Bool)

/-- Para (c) needs "any mechanical means"; para (d) names no method, depth or size. -/
def isEarthworks : Work → Bool
  | .driveRod _ _ => true
  | .bore machine => machine

structure Site where
  nearCable : Bool
  checkedByLicensedWorker : Bool
  safetyReason : Bool
  isLicensee : Bool

/-- s 79(1), with the exceptions in s 79(2) and (3). -/
def Contravenes (w : Work) (s : Site) : Prop :=
  isEarthworks w = true ∧ s.nearCable = true ∧ s.checkedByLicensedWorker = false ∧
  s.safetyReason = false ∧ s.isLicensee = false

theorem any_depth_by_hand (depth : Nat) (m : Bool) (s : Site) (hn : s.nearCable = true)
    (hc : s.checkedByLicensedWorker = false) (hr : s.safetyReason = false)
    (hl : s.isLicensee = false) : Contravenes (.driveRod depth m) s :=
  ⟨rfl, hn, hc, hr, hl⟩

theorem no_cable_no_offence (w : Work) (s : Site) (h : s.nearCable = false) :
    ¬ Contravenes w s := by simp [Contravenes, h]

theorem boring_needs_a_machine_but_a_rod_does_not (depth : Nat) :
    isEarthworks (.bore false) = false ∧ isEarthworks (.driveRod depth false) = true := ⟨rfl, rfl⟩

#print axioms any_depth_by_hand
#print axioms no_cable_no_offence
#print axioms boring_needs_a_machine_but_a_rod_does_not
end B19_09
