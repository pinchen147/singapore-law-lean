import Law
import Tables.LimitationAct
import Tables.CivilLawAct
/-! Limitation Act 1959. 2020 Revised Edition. 56 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.LimitationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(6) | 3 | Part3
5 | 3 | Part3
6(5) | (4) | 6(4)
6(7) | 22 | 22
6(7) | 32 | 32
6A(1) | (3) | 6A(3)
6A(2) | (3) | 6A(3)
6A(2) | (5) | 6A(5)
6A(4) | (3) | 6A(3)
6A(5) | (3) | 6A(3)
6A(6) | 24 | 24
6A(6) | 29 | 29
6A(6) | 3 | Part3
6A(6) | 4 | Part4
6A(6) | 33 | 33
7(2) | (1) | 7(1)
9(2) | 11(2) | 11(2)
12(1) | 22(1) | 22(1)
14(2) | (1) | 14(1)
15(4)(b) | 13(4) | 13(4)
18 | 12 | 12
21(3) | (1) | 21(1)
21(5) | (1) | 21(1)
21(5) | (4) | 21(4)
21(7) | (6) | 21(6)
22(2) | (1) | 22(1)
22(3) | (2) | 22(2)
23 | 22(1) | 22(1)
24(1)(b) | 24A(2) | 24A(2)
24(1)(c) | 6(4) | 6(4)
24(1)(c) | 8 | 8
24(2) | 29 | 29
24(2) | (1) | 24(1)
24(3) | (1) | 24(1)
24(5) | (4) | 24(4)
24A(2)(b) | (a) | 24A(2)(a)
24A(3) | (2) | 24A(2)
24A(3)(b) | (a) | 24A(3)(a)
24A(4) | (2) | 24A(2)
24A(4) | (3) | 24A(3)
24A(5) | (2) | 24A(2)
24A(5) | (3) | 24A(3)
24A(7) | (6) | 24A(6)
24B(1) | 24A | 24A
24B(2) | (1) | 24B(1)
24B(3) | (1) | 24B(1)
24C(1) | 24A | 24A
24C(2) | (1) | 24C(1)
24C(2) | 24A | 24A
24C(2) | 24B | 24B
26(3) | (2) | 26(2)
27(1) | 26 | 26
27(2) | 26 | 26
33(1) | 3 | 3"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Civil Law Act 1909. -/
noncomputable def toCivilLawAct : Tree Ref := refs% "
2(2) | 36(1)(b) | 36(1)(b)
6A(1) | 15 | 15"

theorem toCivilLawAct_checked : Checked provisions CivilLawAct.provisions toCivilLawAct .nil :=
  checked CivilLawAct.sorted (by decide +kernel)

def counts : Counts := ⟨189, 56, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCivilLawAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCivilLawAct_checked

end Law.LimitationAct
