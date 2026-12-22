import Law
import Tables.IntoxicatingSubstancesAct
import Tables.PrisonsAct
import Tables.MisuseOfDrugsAct
import Tables.SingaporeArmedForcesAct
import Tables.PoliceForceAct
import Tables.RegistrationOfCriminalsAct
import Tables.CriminalLawTemporaryProvisionsAct
/-! Intoxicating Substances Act 1987. 2020 Revised Edition. 113 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.IntoxicatingSubstancesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 14 | 14
Sch | 15 | 15
2 | 18 | 18
2 | the Schedule | Sch
2 | 20 | 20
2 | 16 | 16
2 | 16 | 16
3(2) | (1) | 3(1)
4(1) | 3(1) | 3(1)
4(2) | (1) | 4(1)
6(1) | (3) | 6(3)
7(2) | (1) | 7(1)
10(2) | (1) | 10(1)
12(2) | (1) | 12(1)
13(2) | (1) | 13(1)
13(3) | (1) | 13(1)
13(4) | (3) | 13(3)
13(5) | 3 | 3
13(6) | (5) | 13(5)
13(7) | (1) | 13(1)
13(8) | (7) | 13(7)
14 | 13 | 13
14(b) | the Schedule | Sch
14(b) | the Schedule | Sch
15(1)(b) | the Schedule | Sch
15(2) | (1) | 15(1)
16(1) | 13 | 13
16(1) | 3 | 3
16(2)(a) | 3(2) | 3(2)
16(2)(b) | 21 | 21
16(3) | (2)(a) | 16(2)(a)
16(4) | (1) | 16(1)
16(4) | (2) | 16(2)
16(5) | (4) | 16(4)
17(1) | 7 | 7
17(1) | 3 | 3
17(1) | 13 | 13
17(3) | (2) | 17(2)
17(4) | (2) | 17(2)
17(6) | (1) | 17(1)
17(7) | 16 | 16
17(7) | (1) | 17(1)
19(1)(a) | (b) | 19(1)(b)
19(2) | (1)(b) | 19(1)(b)
19(4) | (1)(b) | 19(1)(b)
21(2) | 17 | 17
22(2) | (1) | 22(1)
22(3) | (1) | 22(1)
24(4) | (1) | 24(1)
24(5) | (1) | 24(1)
24(6) | (1) | 24(1)
24(6) | (2) | 24(2)
25(2) | 23 | 23
25(3) | (1) | 25(1)
25(3) | 24 | 24
25(4) | (1) | 25(1)
26A(1)(d) | (2) | 26A(2)
26A(1)(d) | (3) | 26A(3)
26A(2) | (3) | 26A(3)
26A(2) | 26B | 26B
26A(3) | (2) | 26A(2)
26B(1) | (2) | 26B(2)
26B(1)(c) | 26C(1) | 26C(1)
26B(2) | (1) | 26B(1)
26B(2)(a) | 3(2) | 3(2)
26B(2)(a) | 4(2) | 4(2)
26B(2)(a) | 13(3) | 13(3)
26B(2)(b) | 16(1) | 16(1)
26B(2)(b) | (2) | 16(2)
26B(2)(c) | 17(1) | 17(1)
26B(3) | (2) | 26B(2)
26B(3)(a) | (1) | 26B(1)
26B(3)(b) | (1) | 26B(1)
26B(3)(c) | (5) | 26B(5)
26B(3)(c) | 26C(1) | 26C(1)
26B(4) | (2) | 26B(2)
26B(4) | (3) | 26B(3)
26B(5)(b) | 26A(2) | 26A(2)
26C(1) | 26B(1)(c) | 26B(1)(c)
26C(2) | (1) | 26C(1)
26D(1)(a) | 26B | 26B
26D(1)(b) | 26B | 26B
26D(2) | (1) | 26D(1)
26D(3) | (2)(d) | 26D(2)(d)
26D(3)(a) | (1)(a) | 26D(1)(a)
26D(3)(b) | (1)(b) | 26D(1)(b)
26D(3)(c) | (1) | 26D(1)
27(1) | 28 | 28
27(1) | 35 | 35
27(1) | 37 | 37
27(3) | 28 | 28
27(3) | 35 | 35
27(3) | 37 | 37
27(3) | (1) | 27(1)
27(3) | 28 | 28
27(3) | 35 | 35
27(3) | 37 | 37
30(3) | (1) | 30(1)
30(3) | (2) | 30(2)
31(2) | (1) | 31(1)
36(2) | (1) | 36(1)
43(2) | (1) | 43(1)
43(2)(b) | 3 | 3"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Prisons Act 1933. -/
noncomputable def toPrisonsAct : Tree Ref := refs% "
2 | 20 | 20"

theorem toPrisonsAct_checked : Checked provisions PrisonsAct.provisions toPrisonsAct .nil :=
  checked PrisonsAct.sorted (by decide +kernel)

/-- To Misuse of Drugs Act 1973. -/
noncomputable def toMisuseOfDrugsAct : Tree Ref := refs% "
2 | 3(1) | 3(1)
2 | 3 | 3
26D(2)(c)(ii) | 40D | 40D"

theorem toMisuseOfDrugsAct_checked : Checked provisions MisuseOfDrugsAct.provisions toMisuseOfDrugsAct .nil :=
  checked MisuseOfDrugsAct.sorted (by decide +kernel)

/-- To Singapore Armed Forces Act 1972. -/
noncomputable def toSingaporeArmedForcesAct : Tree Ref := refs% "
2 | 2(1) | 2(1)"

theorem toSingaporeArmedForcesAct_checked : Checked provisions SingaporeArmedForcesAct.provisions toSingaporeArmedForcesAct .nil :=
  checked SingaporeArmedForcesAct.sorted (by decide +kernel)

/-- To Police Force Act 2004. -/
noncomputable def toPoliceForceAct : Tree Ref := refs% "
2 | 8 | Part8"

theorem toPoliceForceAct_checked : Checked provisions PoliceForceAct.provisions toPoliceForceAct .nil :=
  checked PoliceForceAct.sorted (by decide +kernel)

/-- To Registration of Criminals Act 1949. -/
noncomputable def toRegistrationOfCriminalsAct : Tree Ref := refs% "
26D(2)(b) | 4 | 4
26D(2)(b) | 13F | 13F"

theorem toRegistrationOfCriminalsAct_checked : Checked provisions RegistrationOfCriminalsAct.provisions toRegistrationOfCriminalsAct .nil :=
  checked RegistrationOfCriminalsAct.sorted (by decide +kernel)

/-- To Criminal Law (Temporary Provisions) Act 1955. -/
noncomputable def toCriminalLawTemporaryProvisionsAct : Tree Ref := refs% "
26D(2)(c)(i) | 27C | 27C"

theorem toCriminalLawTemporaryProvisionsAct_checked : Checked provisions CriminalLawTemporaryProvisionsAct.provisions toCriminalLawTemporaryProvisionsAct .nil :=
  checked CriminalLawTemporaryProvisionsAct.sorted (by decide +kernel)

def counts : Counts := ⟨278, 113, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPrisonsAct.size + toMisuseOfDrugsAct.size + toSingaporeArmedForcesAct.size + toPoliceForceAct.size + toRegistrationOfCriminalsAct.size + toCriminalLawTemporaryProvisionsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPrisonsAct_checked
#print axioms toMisuseOfDrugsAct_checked
#print axioms toSingaporeArmedForcesAct_checked
#print axioms toPoliceForceAct_checked
#print axioms toRegistrationOfCriminalsAct_checked
#print axioms toCriminalLawTemporaryProvisionsAct_checked

end Law.IntoxicatingSubstancesAct
