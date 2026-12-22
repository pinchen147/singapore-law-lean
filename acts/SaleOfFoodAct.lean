import Law
import Tables.SaleOfFoodAct
import Tables.InfectiousDiseasesAct
import Tables.EnvironmentalPublicHealthAct
/-! Sale of Food Act 1973. 2020 Revised Edition. 124 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SaleOfFoodAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(c) | (a) | 2(a)
2(c) | (b) | 2(b)
2(c) | 3(3) | 3(3)
2(c) | 3(2) | 3(2)
2(c) | 3(1) | 3(1)
2(c) | 2A | 2A
2(c) | 2B | 2B
2(b) | 56 | 56
2(c) | 4 | Part4
2(c) | 2F | 2F
2(a)(ii) | (i) | 2(a)(i)
2(d) | 2A | Part2A
2(e) | 2E | 2E
2(e) | 2C | 2C
2(e) | 2D | 2D
2A(1)(b) | (a) | 2A(1)(a)
2A(1)(c) | (a) | 2A(1)(a)
2A(2) | (1) | 2A(1)
2A(4) | (1) | 2A(1)
2C(3) | (1)(a) | 2C(1)(a)
2E(2) | (1) | 2E(1)
2F(2) | (1) | 2F(1)
2F(3) | (2)(c) | 2F(2)(c)
4(4) | (1)(e) | 4(1)(e)
4(4) | 53 | 53
5(1) | (6) | 5(6)
5(2) | (1) | 5(1)
5(6) | (1) | 5(1)
10(1) | 53 | 53
10(3) | (2) | 10(2)
10B(9) | (5) | 10B(5)
10C(1)(b) | 44 | 44
10C(2)(a) | (1) | 10C(1)
10C(3) | (1) | 10C(1)
10C(4)(a) | (1) | 10C(1)
10C(4)(b) | (2)(a) | 10C(2)(a)
10C(4)(c) | (2)(b) | 10C(2)(b)
10C(4)(c) | (2)(b) | 10C(2)(b)
10D(1) | 10A | 10A
10D(2) | (1) | 10D(1)
10D(2)(d) | (a) | 10D(2)(a)
10D(2)(d) | (b) | 10D(2)(b)
10D(2)(d) | (c) | 10D(2)(c)
10E(1) | (2) | 10E(2)
10E(3)(a) | (4) | 10E(4)
10E(5) | (4) | 10E(4)
10E(5)(f) | (2) | 10E(2)
10F(1) | (2) | 10F(2)
10F(1) | 10A | 10A
10F(2)(e) | (a) | 10F(2)(a)
10F(2)(e) | (d) | 10F(2)(d)
10F(2)(f) | 10G | 10G
10F(6) | 10I | 10I
10G(1) | (2) | 10G(2)
10G(1) | 10A | 10A
10G(1)(a) | 10E | 10E
10G(1)(b) | 10F | 10F
10H(1) | 10A | 10A
10I(5)(b) | (4) | 10I(4)
10I(6) | (5) | 10I(5)
10I(7) | (5)(a) | 10I(5)(a)
10J(1) | 10A | 10A
10K(2) | (1) | 10K(1)
10K(3) | 10C(1)(c) | 10C(1)(c)
10K(4) | (3) | 10K(3)
15(3) | (2) | 15(2)
16(2) | 20 | 20
16(2) | (1) | 16(1)
16A(1)(i) | (g) | 16A(1)(g)
16A(1)(i) | (h) | 16A(1)(h)
16A(2)(b) | (1) | 16A(1)
16A(3) | 20 | 20
16A(3) | (2) | 16A(2)
16A(4) | 20 | 20
16A(4) | (2) | 16A(2)
16A(4) | (1)(b) | 16A(1)(b)
16A(5) | (4) | 16A(4)
16A(5)(a) | (1)(b) | 16A(1)(b)
16A(5)(b) | (1)(b) | 16A(1)(b)
16A(6) | 32 | 32
16A(6) | 20 | 20
16A(6) | (2) | 16A(2)
16A(7) | (6) | 16A(6)
22(6)(c) | (1) | 22(1)
22(6)(c) | (2) | 22(2)
22(6)(c) | (3) | 22(3)
22(6)(d) | (5) | 22(5)
24(2) | (1) | 24(1)
24(2) | (1) | 24(1)
24(2) | 53 | 53
24(4) | (2) | 24(2)
24(5) | (1) | 24(1)
24(6) | (2) | 24(2)
24(7) | (6) | 24(6)
24(7)(a) | (1) | 24(1)
33(1) | 3 | Part3
34(3) | (2) | 34(2)
38 | 46 | 46
38 | 50 | 50
40(2) | (1) | 40(1)
40(3) | (2) | 40(2)
40(4) | 32 | 32
40(4) | (3) | 40(3)
40(4) | (2) | 40(2)
40(5) | (4) | 40(4)
40(5)(a) | (3) | 40(3)
40(5)(b) | (3) | 40(3)
41(3) | (1) | 41(1)
41(3) | (2) | 41(2)
45(1) | 10J | 10J
45(1) | 46(14) | 46(14)
46(12)(d) | (a) | 46(12)(a)
46(12)(d) | (c) | 46(12)(c)
46(15) | (14) | 46(14)
56(5) | (4) | 56(4)
56(5) | (4) | 56(4)
56(5) | (6) | 56(6)
56(6) | (4) | 56(4)
56(10) | (9) | 56(9)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Infectious Diseases Act 1976. -/
noncomputable def toInfectiousDiseasesAct : Tree Ref := refs% "
2(a) | First | Sch1
2(a) | Second | Sch2"

theorem toInfectiousDiseasesAct_checked : Checked provisions InfectiousDiseasesAct.provisions toInfectiousDiseasesAct .nil :=
  checked InfectiousDiseasesAct.sorted (by decide +kernel)

/-- To Environmental Public Health Act 1987. -/
noncomputable def toEnvironmentalPublicHealthAct : Tree Ref := refs% "
2(e) | First | Sch1
2F(1)(a) | First | Sch1
2F(1)(b) | First | Sch1"

theorem toEnvironmentalPublicHealthAct_checked : Checked provisions EnvironmentalPublicHealthAct.provisions toEnvironmentalPublicHealthAct .nil :=
  checked EnvironmentalPublicHealthAct.sorted (by decide +kernel)

def counts : Counts := ⟨629, 124, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInfectiousDiseasesAct.size + toEnvironmentalPublicHealthAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInfectiousDiseasesAct_checked
#print axioms toEnvironmentalPublicHealthAct_checked

end Law.SaleOfFoodAct
