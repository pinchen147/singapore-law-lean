import Law
import Tables.InternationallyProtectedPersonsAct
import Tables.CorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct
import Tables.ExplosiveSubstancesAct
import Tables.HostageTakingAct
import Tables.KidnappingAct
import Tables.PenalCode
import Tables.MutualAssistanceInCriminalMattersAct
import Tables.ExtraditionAct
/-! Internationally Protected Persons Act 2008. 2020 Revised Edition. 111 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.InternationallyProtectedPersonsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 4(1)(b) | 4(1)(b)
Sch1 | 6(1)(a) | 6(1)(a)
Sch1 | 7(a) | 7(a)
Sch1 | 9(4)(a) | 9(4)(a)
Sch1 | 10(3)(a) | 10(3)(a)
Sch1 | 13 | 13
Sch2 | 5(1)(c) | 5(1)(c)
Sch2 | 6(1)(b) | 6(1)(b)
Sch2 | 7(b) | 7(b)
Sch2 | 9(4)(b) | 9(4)(b)
Sch2 | 10(3)(b) | 10(3)(b)
Sch2 | 13 | 13
2 | 3 | 3
2(a) | 4 | 4
2(a) | 5 | 5
2(a) | 6 | 6
2(b) | 4 | 4
2(b) | 5 | 5
3(1)(b) | (a) | 3(1)(a)
3(1)(d) | (c) | 3(1)(c)
4(1)(b) | First | Sch1
5(1)(c) | Second | Sch2
6(1)(a) | First | Sch1
6(1)(a) | 4 | 4
6(1)(b) | Second | Sch2
6(1)(b) | 5 | 5
6(2) | (1)(d) | 6(1)(d)
7(a) | First | Sch1
7(a) | 4 | 4
7(b) | Second | Sch2
7(b) | 5 | 5
8(1) | 4 | 4
8(2) | 5 | 5
8(3) | 6 | 6
8(4) | 7 | 7
9(4)(a) | First | Sch1
9(4)(b) | Second | Sch2
9(4)(c) | 4 | 4
9(4)(c) | 5 | 5
9(4)(d) | (a) | 9(4)(a)
9(4)(d) | (b) | 9(4)(b)
9(4)(d) | (c) | 9(4)(c)
10(2) | (1) | 10(1)
10(2)(c) | (1) | 10(1)
10(3)(a) | First | Sch1
10(3)(b) | Second | Sch2
10(3)(c) | (a) | 10(3)(a)
10(3)(c) | (b) | 10(3)(b)
11(3) | (4) | 11(4)
11(4) | (3) | 11(3)
11(5) | (4) | 11(4)
11(6)(b) | (b) | 11(6)(b)
11(7) | (6) | 11(6)
13 | First | Sch1
13 | Second | Sch2"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Corrosive and Explosive Substances and Offensive Weapons Act 1958. -/
noncomputable def toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct : Tree Ref := refs% "
Sch1:1 | 4 | 4"

theorem toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct_checked : Checked provisions CorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct.provisions toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct .nil :=
  checked CorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct.sorted (by decide +kernel)

/-- To Explosive Substances Act 1924. -/
noncomputable def toExplosiveSubstancesAct : Tree Ref := refs% "
Sch1:2 | 3 | 3
Sch1:3 | 4 | 4
Sch2:1 | 3 | 3
Sch2:2 | 4 | 4"

theorem toExplosiveSubstancesAct_checked : Checked provisions ExplosiveSubstancesAct.provisions toExplosiveSubstancesAct .nil :=
  checked ExplosiveSubstancesAct.sorted (by decide +kernel)

/-- To Hostage-Taking Act 2010. -/
noncomputable def toHostageTakingAct : Tree Ref := refs% "
Sch1:3A | 3 | 3"

theorem toHostageTakingAct_checked : Checked provisions HostageTakingAct.provisions toHostageTakingAct .nil :=
  checked HostageTakingAct.sorted (by decide +kernel)

/-- To Kidnapping Act 1961. -/
noncomputable def toKidnappingAct : Tree Ref := refs% "
Sch1:4 | 3 | 3"

theorem toKidnappingAct_checked : Checked provisions KidnappingAct.provisions toKidnappingAct .nil :=
  checked KidnappingAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
Sch1:5 | 302 | 302
Sch1:6 | 304 | 304
Sch1:7 | 325 | 325
Sch1:8 | 326 | 326
Sch1:9 | 327 | 327
Sch1:10 | 328 | 328
Sch1:11 | 329 | 329
Sch1:12 | 330 | 330
Sch1:13 | 331 | 331
Sch1:13A | 342 | 342
Sch1:16 | 346 | 346
Sch1:17 | 347 | 347
Sch1:18 | 348 | 348
Sch1:19 | 354A | 354A
Sch1:20 | 356 | 356
Sch1:21 | 357 | 357
Sch1:22 | 363 | 363
Sch1:23 | 363A | 363A
Sch1:24 | 364 | 364
Sch1:26 | 365 | 365
Sch1:27 | 366 | 366
Sch1:28 | 367 | 367
Sch1:29 | 368 | 368
Sch1:30 | 375 | 375
Sch1:31 | 376 | 376
Sch1:32 | 376A | 376A
Sch2:3 | 426 | 426
Sch2:4 | 427 | 427
Sch2:6 | 435 | 435
Sch2:7 | 436 | 436
Sch2:8 | 437 | 437
Sch2:9 | 438 | 438
Sch2:9 | 437 | 437
Sch2:10 | 439 | 439
Sch2:11 | 440 | 440"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Mutual Assistance in Criminal Matters Act 2000. -/
noncomputable def toMutualAssistanceInCriminalMattersAct : Tree Ref := refs% "
10(1) | 3 | Part3
10(2)(c) | 20(3) | 20(3)
10(2)(d) | 2(1) | 2(1)"

theorem toMutualAssistanceInCriminalMattersAct_checked : Checked provisions MutualAssistanceInCriminalMattersAct.provisions toMutualAssistanceInCriminalMattersAct .nil :=
  checked MutualAssistanceInCriminalMattersAct.sorted (by decide +kernel)

/-- To Extradition Act 1968. -/
noncomputable def toExtraditionAct : Tree Ref := refs% "
11(1) | 3 | Part3
11(1) | 4 | Part4
11(3) | 4 | 4
11(5) | 4 | 4
11(6)(b) | 4 | 4
11(7) | 4 | 4
11(8)(a)(ii) | 4 | 4"

theorem toExtraditionAct_checked : Checked provisions ExtraditionAct.provisions toExtraditionAct .nil :=
  checked ExtraditionAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch1:14 | 343 | earlierVersion
Sch1:15 | 344 | earlierVersion
Sch1:25 | 364A | earlierVersion
Sch2:5 | 430A | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨139, 107, 0, 4, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct.size + toExplosiveSubstancesAct.size + toHostageTakingAct.size + toKidnappingAct.size + toPenalCode.size + toMutualAssistanceInCriminalMattersAct.size + toExtraditionAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct_checked
#print axioms toExplosiveSubstancesAct_checked
#print axioms toHostageTakingAct_checked
#print axioms toKidnappingAct_checked
#print axioms toPenalCode_checked
#print axioms toMutualAssistanceInCriminalMattersAct_checked
#print axioms toExtraditionAct_checked

end Law.InternationallyProtectedPersonsAct
