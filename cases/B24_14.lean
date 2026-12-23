/-!
# Fake tiger products count as real tiger if the label says so

Endangered Species (Import and Export) Act 2006, ss 2(1), 4(1)(a), 4(2)(a)
and Schedule, Appendix I (Panthera tigris), as amended in 2022.
An individual outside s 5A(2) imports the goods without a permit. The goods
are not in transit. No exemption or s 6 defence applies. Only tiger bone
is at issue. Each qualifying packet represents one specimen.
-/
namespace B24_14

/-- Each field indicates a claim or appearance of tiger content under s 2(1). -/
structure Indications where
  person : Bool := false
  document : Bool := false
  packaging : Bool := false
  label : Bool := false
  mark : Bool := false
  otherCircumstances : Bool := false

def claimsTiger (i : Indications) : Bool :=
  i.person || i.document || i.packaging || i.label || i.mark || i.otherCircumstances

structure Packet where
  containsTiger : Bool
  indications : Indications

def countsAsTiger (p : Packet) : Bool := p.containsTiger || claimsTiger p.indications

/-- The aggregate limit uses total market value at the time of the offence. -/
def maxFine (p : Packet) (n marketValue : Nat) : Nat :=
  if countsAsTiger p then min (100000 * n) (max 500000 marketValue) else 0

theorem contents_irrelevant (real₁ real₂ : Bool) (i : Indications)
    (h : claimsTiger i = true) (n v : Nat) :
    maxFine ⟨real₁, i⟩ n v = maxFine ⟨real₂, i⟩ n v := by
  simp [maxFine, countsAsTiger, h]

theorem indications_decide (i : Indications) :
    countsAsTiger ⟨false, i⟩ = claimsTiger i := by
  simp [countsAsTiger]

theorem flour_example (v : Nat) :
    maxFine ⟨false, {}⟩ 1 v = 0 ∧
    maxFine ⟨false, { label := true }⟩ 1 v = 100000 := by
  simp [maxFine, countsAsTiger, claimsTiger]
  <;> omega

#print axioms contents_irrelevant
#print axioms indications_decide
#print axioms flour_example
end B24_14
