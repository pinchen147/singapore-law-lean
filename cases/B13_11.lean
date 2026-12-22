/-!
# Two owners out of a thousand can be enough for a condo's general meeting

Provision: Building Maintenance and Strata Management Act 2004, First Schedule, para 3.

Assumptions: the meeting was properly notified and was not requisitioned by owners (para 3(4)).
Shares are share values; every owner attends in person or by proxy.
-/
namespace B13_11

structure Meeting where
  totalShare : Nat
  /-- share value of owners present in person or by proxy -/
  presentShare : Nat
  /-- owners present in person -/
  inPerson : Nat
  halfHourPassed : Bool

/-- para 3(2): owners of at least 30% of the share value. -/
def ordinaryQuorum (m : Meeting) : Bool := decide (30 * m.totalShare ≤ 100 * m.presentShare)

/-- para 3(1) and (3): with a quorum, or after half an hour with 2 owners present in person. -/
def mayProceed (m : Meeting) : Bool :=
  ordinaryQuorum m || (m.halfHourPassed && decide (2 ≤ m.inPerson))

/-- After half an hour, two owners in person are enough whatever share they hold. -/
theorem two_are_enough (m : Meeting) (h : m.halfHourPassed = true) (h2 : 2 ≤ m.inPerson) :
    mayProceed m = true := by simp [mayProceed, h, h2]

/-- No share is too small: for every `k` there is a valid meeting whose owners hold less than
one part in `k` of the condominium. -/
theorem no_minimum_share (k : Nat) :
    ∃ m : Meeting, mayProceed m = true ∧ k * m.presentShare < m.totalShare :=
  ⟨⟨2 * k + 1, 2, 2, true⟩, two_are_enough _ rfl (Nat.le_refl 2), by simp only; omega⟩

/-- One owner alone needs 30% of the share value, proxies included, however long the wait. -/
theorem one_alone_needs_thirty_percent (m : Meeting) (h : m.inPerson ≤ 1) :
    mayProceed m = true ↔ 30 * m.totalShare ≤ 100 * m.presentShare := by
  have : ¬ (2 ≤ m.inPerson) := by omega
  simp [mayProceed, ordinaryQuorum, this]

/-- 1,000 equal flats: 2 owners cannot start on time, and can start half an hour later. -/
theorem example_thousand :
    mayProceed ⟨1000, 2, 2, false⟩ = false ∧ mayProceed ⟨1000, 2, 2, true⟩ = true := by decide

#print axioms two_are_enough
#print axioms no_minimum_share
#print axioms one_alone_needs_thirty_percent
#print axioms example_thousand
end B13_11
