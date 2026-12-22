import Law
import Tables.ProtectionFromScamsAct2025
import Tables.PenalCode
import Tables.BankingAct
import Tables.PoliceForceAct
/-! Protection from Scams Act 2025. Act 1 of 2025. 33 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ProtectionFromScamsAct2025

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 10 | 10
2(d) | 3 | 3
2(d) | the Schedule | Sch
2(b) | (a) | 2(a)
3(b) | (a) | 3(a)
4(2) | (1) | 4(1)
5(6) | (5) | 5(5)
6(2) | (1) | 6(1)
6(3) | (2) | 6(2)
7(3) | (2) | 7(2)
7(7) | (5) | 7(5)
8(1) | 7 | 7
8(2) | (1) | 8(1)
8(2) | 7 | 7
9(2) | (1) | 9(1)
10 | the Schedule | Sch
11(2) | (1) | 11(1)
11(2)(a) | 4(1) | 4(1)
11(2)(a) | 5 | 5
11(2)(f) | 7 | 7"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
Sch:1 | 416A | 416A
Sch:1 | 417 | 417
Sch:1 | 418 | 418
Sch:1 | 419 | 419
Sch:1 | 420 | 420
Sch:1 | 420A | 420A
Sch:1 | 424A | 424A
Sch:1 | 424B | 424B"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toPenalCodeMissing : Tree Ref := refs% "
Sch:1 | 424B | 424B | added later"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode toPenalCodeMissing :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Banking Act 1970. -/
noncomputable def toBankingAct : Tree Ref := refs% "
2 | 2(1) | 2(1)"

theorem toBankingAct_checked : Checked provisions BankingAct.provisions toBankingAct .nil :=
  checked BankingAct.sorted (by decide +kernel)

/-- To Police Force Act 2004. -/
noncomputable def toPoliceForceAct : Tree Ref := refs% "
2(b) | 6(1) | 6(1)
2(b) | 2(1) | 2(1)
2(b) | 64(1) | 64(1)"

theorem toPoliceForceAct_checked : Checked provisions PoliceForceAct.provisions toPoliceForceAct .nil :=
  checked PoliceForceAct.sorted (by decide +kernel)

def counts : Counts := ⟨88, 33, 1, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPenalCode.size + toBankingAct.size + toPoliceForceAct.size, toPenalCodeMissing.size, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPenalCode_checked
#print axioms toBankingAct_checked
#print axioms toPoliceForceAct_checked

end Law.ProtectionFromScamsAct2025
