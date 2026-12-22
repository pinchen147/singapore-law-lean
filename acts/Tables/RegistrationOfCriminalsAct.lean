import Law
/-! Registration of Criminals Act 1949. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.RegistrationOfCriminalsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (36 files). -/
def source : String := "911cf38394406a596a5e73c3da7a87a34a0beaae61fd80a343575196ccc97ac5"

noncomputable def provisions : Table := table% "
Sch1 Sch1:Part1 Sch1:Part1A Sch1:Part1B Sch1:Part2 Sch1:Part3 Sch1:Part4 Sch1:Part5 Sch2 Sch2:Part1
Sch2:Part1A Sch2:Part2 Sch3 Sch3:Part1 Sch3:Part1A Sch3:Part1B Sch3:Part2 1 2 2(a) 2(b) 2(c) 2(ca) 2(d) 2(e) 3
3(1) 3(2) 4 4(1) 4(1)(a) 4(1)(b) 4(1)(c) 4(1)(d) 4(2) 5 5(1) 5(2) 5(3) 6 6(a) 6(b) 6(c) 7 7(1) 7(1)(a) 7(1)(b)
7(1)(c) 7(2) 7(3) 7A 7A(1) 7A(1)(a) 7A(1)(b) 7A(2) 7A(3) 7B 7B(1) 7B(2) 7B(3) 7B(4) 7B(4)(a) 7B(4)(b) 7B(4)(c)
7B(4)(d) 7C 7C(a) 7C(b) 7C(b)(i) 7C(b)(ii) 7C(c) 7C(c)(i) 7C(c)(ii) 7C(d) 7C(e) 7C(f) 7C(g) 7D 7D(1) 7D(2)
7D(3) 7D(3)(a) 7D(3)(b) 7D(4) 7D(4)(a) 7D(4)(b) 7D(4)(c) 7D(5) 7D(6) 7DA 7DA(1) 7DA(2) 7DA(2)(a) 7DA(2)(b)
7DA(2)(c) 7E 7E(1) 7E(1)(a) 7E(1)(b) 7E(1)(c) 7E(2) 7E(2)(a) 7E(2)(b) 7E(2)(c) 7E(2)(d) 7E(3) 7F 7F(1)
7F(1)(a) 7F(1)(b) 7F(2) 8 8(a) 8(a)(i) 8(a)(ii) 8(aa) 8(b) 8(c) 9 9(a) 9(b) 9(b)(i) 9(b)(ii) 9(c) 10 10(a)
10(b) 11 11(1) 11(2) 11(2)(a) 11(2)(b) 11(3) 11(4) 12 12(1) 12(1)(a) 12(1)(b) 12(1)(c) 12(1)(d) 12(2) 13 13(1)
13(1)(a) 13(1)(b) 13(2) 13(2)(a) 13(2)(b) 13A 13A(1) 13A(1)(a) 13A(1)(b) 13A(1)(c) 13A(1)(d) 13A(2) 13A(3)
13A(3)(a) 13A(3)(b) 13A(3)(c) 13A(4) 13B 13B(1) 13B(1)(a) 13B(1)(a)(i) 13B(1)(a)(ii) 13B(1)(b) 13B(1)(c)
13B(2) 13C 13C(1) 13C(2) 13C(3) 13C(3)(a) 13C(3)(b) 13C(3)(c) 13D 13D(1) 13D(1)(a) 13D(1)(b) 13D(2) 13D(3) 13E
13E(1) 13E(1)(a) 13E(1)(b) 13E(1)(c) 13E(2) 13E(3) 13E(4) 13E(5) 13E(5)(a) 13E(5)(b) 13F 13F(1) 13F(2)
13F(2)(a) 13F(2)(aa) 13F(2)(aa)(i) 13F(2)(aa)(ii) 13F(2)(aa)(iii) 13F(2)(b) 13F(2)(c) 13F(2)(d) 13G 13G(a)
13G(b) 13G(c) 13G(d) 13G(e) 13G(f) 13H 13H(a) 13H(b) 13I 13I(1) 13I(1)(a) 13I(1)(a)(i) 13I(1)(a)(ii)
13I(1)(a)(iii) 13I(1)(b) 13I(1)(c) 13I(1)(c)(i) 13I(1)(c)(ii) 13I(1)(c)(iii) 13I(1)(d) 13I(2) 13I(2)(a)
13I(2)(a)(i) 13I(2)(a)(ii) 13I(2)(b) 13I(3) 13I(4) 13I(5) 13I(6) 13I(6)(a) 13I(6)(b) 13I(6)(b)(i)
13I(6)(b)(ii) 13I(6)(b)(iii) 13I(6)(b)(iv) 13I(6)(c) 13I(6)(d) 14 14(1) 14(1)(a) 14(1)(b) 14(1)(c) 14(1)(d)
14(2) 14(3) 14A 14A(1) 14A(2) 15 16 Part1 Part1A Part1B Part2 Part3 Part4 Part5 Part2A"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.RegistrationOfCriminalsAct
