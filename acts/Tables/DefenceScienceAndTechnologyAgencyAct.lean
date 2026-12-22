import Law
/-! Defence Science and Technology Agency Act 2000. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.DefenceScienceAndTechnologyAgencyAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (36 files). -/
def source : String := "2345893b063e39e4bd244cce273a8f81226ad90acfd75b79efc4c4520e237011"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:1(1) Sch1:1(2) Sch1:2 Sch1:3 Sch1:4 Sch1:5 Sch1:6 Sch1:7 Sch1:8 Sch1:8(a) Sch1:8(b) Sch1:8(c)
Sch1:8(d) Sch1:9 Sch1:10 Sch1:10(a) Sch1:10(b) Sch1:10(c) Sch1:10(d) Sch1:11 Sch1:12 Sch1:12(1) Sch1:12(2)
Sch1:12(3) Sch1:12(4) Sch1:12(5) Sch1:12(6) Sch2 Sch2:1 Sch2:3 Sch2:4 Sch2:5 Sch2:6 Sch2:6(1) Sch2:6(1)(a)
Sch2:6(1)(b) Sch2:6(1)(c) Sch2:6(1)(d) Sch2:6(2) Sch2:6(3) Sch2:7 Sch2:7(1) Sch2:7(2) Sch2:7(3) Sch2:8 Sch2:9
Sch2:10 Sch2:10(1) Sch2:10(2) 1 2 2(a) 2(b) 2(c) 2(d) 2(e) 2(f) 2(g) 2(h) 3 3(a) 3(b) 3(c) 4 4(1) 4(2) 5 5(1)
5(2) 5(2)(a) 5(2)(b) 5(3) 6 6(1) 6(2) 6(2)(a) 6(2)(b) 6(2)(c) 6(2)(d) 6(2)(e) 6(2)(f) 6(2)(g) 6(2)(h) 6(2)(i)
6(2)(j) 6(2)(k) 6(2)(l) 6(3) 6(4) 7 7(1) 7(1)(a) 7(1)(b) 7(1)(c) 7(1)(d) 7(1)(e) 7(1)(f) 7(1)(g) 7(1)(h)
7(1)(i) 7(1)(j) 7(1)(k) 7(1)(l) 7(1)(m) 7(2) 7(3) 8 8(1) 8(2) 9 9(1) 9(2) 9(3) 10 10(1) 10(2) 10(2)(a)
10(2)(b) 11 11(1) 11(2) 11(3) 11(4) 11(5) 11(6) 12 14 14(a) 14(b) 14(c) 14(d) 14(e) 14(f) 14(g) 15 15(1)
15(1)(a) 15(1)(b) 15(1)(c) 15(1)(d) 15(1)(e) 15(1)(f) 15(1)(g) 15(1)(h) 15(1)(i) 15(1)(j) 15(1)(k) 15(2) 16
16(1) 16(2) 17 17(1) 17(2) 17(3) 18 19 20 20A 20A(a) 20A(b) 21 22 22(1) 22(2) 22(3) 23 23(1) 23(1)(a) 23(1)(b)
23(1)(c) 23(2) 23(3) 23(4) 24 24(1) 24(2) 24(3) 24(4) 24(5) 25 26 27 27(a) 27(b) 28 28(1) 28(1)(a) 28(1)(b)
28(2) 29 30 31 31(1) 31(2) 32 32(1) 32(2) 32(3) 32(4) 33 33(1) 33(2) 33(2)(a) 33(2)(b) 33(2)(c) Part1 Part2
Part3 Part4 Part5 Part6 Part7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
13 Sch2:2"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.DefenceScienceAndTechnologyAgencyAct
