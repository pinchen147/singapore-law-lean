import Law
import Tables.UndesirablePublicationsAct
import Tables.CopyrightAct
import Tables.InfoCommunicationsMediaDevelopmentAuthorityAct
/-! Undesirable Publications Act 1967. 2020 Revised Edition. 40 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.UndesirablePublicationsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 18(3) | 18(3)
2 | 18(2) | 18(2)
2 | 18(1) | 18(1)
2 | 4 | 4
2 | 3 | 3
2 | 5 | 5
5(2) | (1) | 5(1)
5(3) | (1) | 5(1)
5(4) | (1) | 5(1)
5(5) | (1) | 5(1)
6(3) | (2) | 6(2)
7(2) | (1) | 7(1)
8(2) | 6 | 6
8(2) | 7 | 7
10(2) | (1) | 10(1)
13(1) | 11 | 11
13(1) | 12 | 12
13(2) | 11 | 11
13(2) | 12 | 12
13(3)(a) | 11 | 11
13(3)(a) | 12 | 12
13(3)(a) | (2) | 13(2)
15(2) | (1) | 15(1)
15(2)(b) | 20 | 20
16(3) | (2)(b) | 16(2)(b)
16(3)(b)(i) | 20 | 20
16(4) | (1) | 16(1)
17(2) | (1) | 17(1)
20(1) | 15 | 15
20(1) | 16 | 16
20(2) | (1) | 20(1)
20(2) | (3) | 20(3)
20(3) | 15 | 15
20(3) | 16 | 16
20(3) | (1) | 20(1)
20(4) | (3) | 20(3)
20(5) | 15 | 15
20(5) | 16 | 16"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Copyright Act 2021. -/
noncomputable def toCopyrightAct : Tree Ref := refs% "
2 | 27 | 27"

theorem toCopyrightAct_checked : Checked provisions CopyrightAct.provisions toCopyrightAct .nil :=
  checked CopyrightAct.sorted (by decide +kernel)

/-- To Info-Communications Media Development Authority Act 2016. -/
noncomputable def toInfoCommunicationsMediaDevelopmentAuthorityAct : Tree Ref := refs% "
21(5) | 3 | 3"

theorem toInfoCommunicationsMediaDevelopmentAuthorityAct_checked : Checked provisions InfoCommunicationsMediaDevelopmentAuthorityAct.provisions toInfoCommunicationsMediaDevelopmentAuthorityAct .nil :=
  checked InfoCommunicationsMediaDevelopmentAuthorityAct.sorted (by decide +kernel)

def counts : Counts := ⟨127, 40, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCopyrightAct.size + toInfoCommunicationsMediaDevelopmentAuthorityAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCopyrightAct_checked
#print axioms toInfoCommunicationsMediaDevelopmentAuthorityAct_checked

end Law.UndesirablePublicationsAct
