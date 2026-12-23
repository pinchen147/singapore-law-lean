/-!
# Two owners out of a thousand can be enough for a condo's general meeting

Provision: Building (Strata Management) Act 2004, First Schedule, para 3.

Assumptions: the meeting was properly notified and was not requisitioned by owners (para 3(4)).
presentShare counts the share value of owners present in person or by proxy.
-/
namespace B13_11

structure Meeting where
  totalShare : Nat
  /-- share value of owners present in person or by proxy -/
  presentShare : Nat
  /-- owners present in person -/
  inPerson : Nat
  /-- The first half-hour has elapsed without a quorum at any point. -/
  noQuorumInFirstHalfHour : Bool

/-- para 3(2): owners of at least 30% of the share value. -/
def ordinaryQuorum (m : Meeting) : Bool := decide (30 * m.totalShare ≤ 100 * m.presentShare)

/-- para 3(1) and (3): a quorum suffices. If none formed in the first half-hour,
at least two owners present in person suffice. -/
def mayProceed (m : Meeting) : Bool :=
  ordinaryQuorum m || (m.noQuorumInFirstHalfHour && decide (2 ≤ m.inPerson))

/-- After half an hour without a quorum, two owners in person are enough whatever share they hold. -/
theorem two_are_enough (m : Meeting) (h : m.noQuorumInFirstHalfHour = true) (h2 : 2 ≤ m.inPerson) :
    mayProceed m = true := by simp [mayProceed, h, h2]

/-- Two equal shares among at least seven fall below 30%. For every positive k,
they can also account for less than one part in k of the condominium. -/
theorem no_minimum_share (k : Nat) :
    ∃ m : Meeting, m.inPerson = 2 ∧ m.presentShare = 2 ∧ ordinaryQuorum m = false ∧
      mayProceed m = true ∧ k * m.presentShare < m.totalShare := by
  refine ⟨⟨2 * k + 7, 2, 2, true⟩, rfl, rfl, ?_, two_are_enough _ rfl (Nat.le_refl 2), ?_⟩
  · simp [ordinaryQuorum] <;> omega
  · simp only; omega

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
