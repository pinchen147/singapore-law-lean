import Law
import Tables.DaughtersOfCharityOfTheCanossianInstituteIncorporationOrdinance
/-! Daughters of Charity of the Canossian Institute Incorporation Ordinance 1949. 2020 Revised Edition. 2 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.DaughtersOfCharityOfTheCanossianInstituteIncorporationOrdinance

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 4 | 4
4 | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨17, 2, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.DaughtersOfCharityOfTheCanossianInstituteIncorporationOrdinance
