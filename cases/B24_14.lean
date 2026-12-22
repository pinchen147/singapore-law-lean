/-!
# Fake tiger products count as real tiger if the label says so

Provisions: Endangered Species (Import and Export) Act 2006, s 2(1) ("readily recognisable part or
derivative", "scheduled species") and s 4(1)(a) and (2)(a), as amended by Act 21 of 2022; the
Schedule, Appendix I (Panthera tigris).

Assumptions
* The importer is an individual with no permit, and the goods are not in transit.
* Every packet counts as one specimen.
-/
namespace B24_14

structure Packet where
  containsTiger : Bool   -- a recognisable part of a real tiger
  claimsTiger : Bool     -- someone claims, or the label says, that it contains tiger

/-- s 2(1): real parts are included, and so is any thing claimed or labelled to contain one. -/
def countsAsTiger (p : Packet) : Bool := p.containsTiger || p.claimsTiger

/-- s 4(2)(a): maximum fine for n packets, $100,000 each, capped at $500,000 or their market value,
whichever is higher. -/
def maxFine (p : Packet) (n marketValue : Nat) : Nat :=
  if countsAsTiger p then min (100000 * n) (max 500000 marketValue) else 0

/-- Once the label says tiger, what is inside makes no difference, for any number and value. -/
theorem contents_irrelevant (real₁ real₂ : Bool) (n v : Nat) :
    maxFine ⟨real₁, true⟩ n v = maxFine ⟨real₂, true⟩ n v := by
  simp [maxFine, countsAsTiger]

/-- For a packet with no tiger in it, the label alone decides. -/
theorem label_alone_decides (label : Bool) : countsAsTiger ⟨false, label⟩ = label := by
  simp [countsAsTiger]

/-- One packet of flour: nothing if plain, up to $100,000 if labelled tiger bone. -/
theorem flour_example :
    maxFine ⟨false, false⟩ 1 10 = 0 ∧ maxFine ⟨false, true⟩ 1 10 = 100000 := by decide

#print axioms contents_irrelevant
#print axioms label_alone_decides
#print axioms flour_example
end B24_14
