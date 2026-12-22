import Law
import Tables.IndependenceOfSingaporeAgreement
/-! Independence of Singapore Agreement 1965. 2020 Revised Edition. 0 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.IndependenceOfSingaporeAgreement

def counts : Counts := ⟨1, 0, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, 0, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted

end Law.IndependenceOfSingaporeAgreement
