import Law
import Tables.ArmsOffencesAct
import Tables.PenalCode
import Tables.KidnappingAct
import Tables.VandalismAct
/-! Arms Offences Act 1973. 2020 Revised Edition. 57 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ArmsOffencesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 3(3) | 3(3)
Sch | (4) | 3(4)
Sch | 4A | 4A
Sch | 8 | 8
Sch | 12 | 12
2 | the Schedule | Sch
3(1) | (4) | 3(4)
3(2) | (4) | 3(4)
3(4) | (1) | 3(1)
3(4) | (2) | 3(2)
5 | 4A | 4A
10 | 3 | 3
12 | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
Sch:1 | 143 | 143
Sch:1 | 145 | 145
Sch:2 | 147 | 147
Sch:2 | 148 | 148
Sch:2 | 152 | 152
Sch:3 | 302 | 302
Sch:3 | 304 | 304
Sch:3 | 307 | 307
Sch:3 | 324 | 324
Sch:3 | 327 | 327
Sch:3 | 329 | 329
Sch:3 | 333 | 333
Sch:3 | 356 | 356
Sch:3 | 357 | 357
Sch:3 | 506 | 506
Sch:4 | 361 | 361
Sch:4 | 363 | 363
Sch:4 | 367 | 367
Sch:5 | 384 | 384
Sch:5 | 389 | 389
Sch:6 | 442 | 442
Sch:6 | 448 | 448
Sch:6 | 453 | 453
Sch:6 | 458A | 458A
Sch:6 | 459 | 459
Sch:6 | 460 | 460
Sch:7 | 392 | 392
Sch:7 | 397 | 397
Sch:7 | 399 | 399
Sch:7 | 402 | 402
Sch:8 | 224 | 224
Sch:8 | 225 | 225
Sch:10 | 435 | 435
Sch:10 | 436 | 436
Sch:10 | 438 | 438
Sch:10 | 440 | 440
4(1) | 4 | Chap4
4(1) | 95 | 95
4A | 4 | Chap4
4A | 95 | 95"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Kidnapping Act 1961. -/
noncomputable def toKidnappingAct : Tree Ref := refs% "
Sch:4 | 3 | 3
Sch:4 | 5 | 5"

theorem toKidnappingAct_checked : Checked provisions KidnappingAct.provisions toKidnappingAct .nil :=
  checked KidnappingAct.sorted (by decide +kernel)

/-- To Vandalism Act 1966. -/
noncomputable def toVandalismAct : Tree Ref := refs% "
Sch:9 | 3 | 3"

theorem toVandalismAct_checked : Checked provisions VandalismAct.provisions toVandalismAct .nil :=
  checked VandalismAct.sorted (by decide +kernel)

def counts : Counts := ⟨40, 57, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPenalCode.size + toKidnappingAct.size + toVandalismAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPenalCode_checked
#print axioms toKidnappingAct_checked
#print axioms toVandalismAct_checked

end Law.ArmsOffencesAct
