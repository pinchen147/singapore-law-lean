import Law
import Tables.MaritimeOffencesAct
import Tables.ArmsOffencesAct
import Tables.CorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct
import Tables.ExplosiveSubstancesAct
import Tables.KidnappingAct
import Tables.MerchantShippingAct
import Tables.ExtraditionAct
/-! Maritime Offences Act 2003. 2020 Revised Edition. 135 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MaritimeOffencesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(b) | (a) | 2(a)
2(a) | 8 | 8
2(a) | 9 | 9
2(a) | 10 | 10
2(a) | 3 | 3
2(a) | 4 | 4
2(a) | 5 | 5
2(a) | 6 | 6
3(1) | (2) | 3(2)
3(2) | (1) | 3(1)
4(1) | (5) | 4(5)
4(2) | (5) | 4(5)
4(3) | (2) | 4(2)
4(3)(a) | (1) | 4(1)
4(4) | (5) | 4(5)
4(4) | (1) | 4(1)
4(4) | (2) | 4(2)
4(5) | (1) | 4(1)
4(5) | (2) | 4(2)
5(1) | (6) | 5(6)
5(2) | (1) | 5(1)
5(3) | (6) | 5(6)
5(4) | (3) | 5(3)
5(5) | (6) | 5(6)
5(5) | (1) | 5(1)
5(5) | (3) | 5(3)
5(6) | (1) | 5(1)
5(6) | (3) | 5(3)
6(1)(a) | 4(1) | 4(1)
6(2) | (4) | 6(4)
6(2)(a) | 5(1) | 5(1)
6(3) | (4) | 6(4)
6(3) | (1) | 6(1)
6(3) | (2) | 6(2)
6(4) | 4(5) | 4(5)
6(4) | (1) | 6(1)
6(4) | 4(1) | 4(1)
6(4) | 5(6) | 5(6)
6(4) | (2) | 6(2)
6(4) | 5(1) | 5(1)
7(1) | 3 | 3
7(1) | 4 | 4
7(2) | (1) | 7(1)
7(3)(a) | 3(2) | 3(2)
7(3)(b) | 4(5) | 4(5)
7(3)(c) | 5(6) | 5(6)
7(3)(d) | 6(4) | 6(4)
7(4) | 3 | 3
7(4) | 4 | 4
7(4) | 5 | 5
7(4) | 6 | 6
7(5) | 3 | 3
7(5) | 4 | 4
7(5) | 5 | 5
7(5) | 6 | 6
8(1) | (2) | 8(2)
8(2) | (1) | 8(1)
9(1) | (5) | 9(5)
9(2) | (5) | 9(5)
9(3) | (2) | 9(2)
9(3)(a) | (1) | 9(1)
9(4) | (5) | 9(5)
9(4) | (1) | 9(1)
9(4) | (2) | 9(2)
9(5) | (1) | 9(1)
9(5) | (2) | 9(2)
10(1)(a) | 9(1) | 9(1)
10(2) | (3) | 10(3)
10(2) | (1) | 10(1)
10(2) | (1) | 10(1)
10(3) | 9(5) | 9(5)
10(3) | (1) | 10(1)
10(3) | 9(1) | 9(1)
11(1) | 8 | 8
11(2)(a) | 8(2) | 8(2)
11(2)(a) | 8 | 8
11(2)(b) | 9(5) | 9(5)
11(2)(b) | 9 | 9
11(2)(c) | 10(3) | 10(3)
11(2)(c) | 10 | 10
11(3) | 8 | 8
11(3) | 9 | 9
11(3) | 10 | 10
11(4) | 8 | 8
11(4) | 9 | 9
11(4) | 10 | 10
12(3) | (2) | 12(2)
12(4) | (2) | 12(2)
12(4) | (3) | 12(3)
12(5) | (4) | 12(4)
12(5)(b) | (a) | 12(5)(a)
12(6) | (2) | 12(2)
12(6) | (3) | 12(3)
12(7) | (4) | 12(4)
12(7) | (6) | 12(6)
12(8) | (7) | 12(7)
12(8) | (4) | 12(4)
12(8)(b)(i) | (5) | 12(5)
12(9)(a)(i) | (2) | 12(2)
12(9)(a)(i) | (6) | 12(6)
12(9)(a)(ii) | (4) | 12(4)
13(2) | (1) | 13(1)
13(2) | 7(1) | 7(1)
13(2) | 11(1) | 11(1)
14(2) | (1) | 14(1)
15(2)(b) | (4) | 15(4)
15(2)(b) | (a) | 15(2)(a)
15(3)(b) | (4) | 15(4)
15(3)(b) | (a) | 15(3)(a)
15(4) | (2) | 15(2)
15(4) | (3) | 15(3)
15(5)(a)(i) | 3(2) | 3(2)
15(5)(a)(i) | 4(5) | 4(5)
15(5)(a)(i) | 5(6) | 5(6)
15(5)(a)(i) | 6(4) | 6(4)
15(5)(a)(i) | 8(2) | 8(2)
15(5)(a)(i) | 9(5) | 9(5)
15(5)(a)(i) | 10(3) | 10(3)
15(5)(b)(i) | 3(2) | 3(2)
15(5)(b)(i) | 4(5) | 4(5)
15(5)(b)(i) | 5(6) | 5(6)
15(5)(b)(i) | 6(4) | 6(4)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Arms Offences Act 1973. -/
noncomputable def toArmsOffencesAct : Tree Ref := refs% "
2(a)(i) | 4 | 4"

theorem toArmsOffencesAct_checked : Checked provisions ArmsOffencesAct.provisions toArmsOffencesAct .nil :=
  checked ArmsOffencesAct.sorted (by decide +kernel)

/-- To Corrosive and Explosive Substances and Offensive Weapons Act 1958. -/
noncomputable def toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct : Tree Ref := refs% "
2(a)(ii) | 3 | 3
2(a)(ii) | 4 | 4"

theorem toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct_checked : Checked provisions CorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct.provisions toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct .nil :=
  checked CorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct.sorted (by decide +kernel)

/-- To Explosive Substances Act 1924. -/
noncomputable def toExplosiveSubstancesAct : Tree Ref := refs% "
2(a)(iii) | 3 | 3
2(a)(iii) | 4 | 4"

theorem toExplosiveSubstancesAct_checked : Checked provisions ExplosiveSubstancesAct.provisions toExplosiveSubstancesAct .nil :=
  checked ExplosiveSubstancesAct.sorted (by decide +kernel)

/-- To Kidnapping Act 1961. -/
noncomputable def toKidnappingAct : Tree Ref := refs% "
2(a)(iv) | 3 | 3"

theorem toKidnappingAct_checked : Checked provisions KidnappingAct.provisions toKidnappingAct .nil :=
  checked KidnappingAct.sorted (by decide +kernel)

/-- To Merchant Shipping Act 1995. -/
noncomputable def toMerchantShippingAct : Tree Ref := refs% "
7(2) | 180 | 180"

theorem toMerchantShippingAct_checked : Checked provisions MerchantShippingAct.provisions toMerchantShippingAct .nil :=
  checked MerchantShippingAct.sorted (by decide +kernel)

/-- To Extradition Act 1968. -/
noncomputable def toExtraditionAct : Tree Ref := refs% "
15(1) | First | Sch1
15(2)(a) | 4 | 4
15(3)(a) | 4 | 4
15(4) | 4 | 4
15(5)(a) | 4 | 4
15(5)(b) | 4 | 4"

theorem toExtraditionAct_checked : Checked provisions ExtraditionAct.provisions toExtraditionAct .nil :=
  checked ExtraditionAct.sorted (by decide +kernel)

def counts : Counts := ⟨148, 135, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toArmsOffencesAct.size + toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct.size + toExplosiveSubstancesAct.size + toKidnappingAct.size + toMerchantShippingAct.size + toExtraditionAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toArmsOffencesAct_checked
#print axioms toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct_checked
#print axioms toExplosiveSubstancesAct_checked
#print axioms toKidnappingAct_checked
#print axioms toMerchantShippingAct_checked
#print axioms toExtraditionAct_checked

end Law.MaritimeOffencesAct
