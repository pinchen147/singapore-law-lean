import Law
/-! Workforce Singapore Agency Act 2003. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.WorkforceSingaporeAgencyAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (52 files). -/
def source : String := "ed5ffc7c08c453212df2342c99cb04423bd89d831737050b2a9ad11bc9694ccf"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:1(b) Sch:2 Sch:2(b) Sch:2(c) 1 2 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(2) 3(3) 4 4(1) 4(2) 4(3) 4(4)
4(5) 5 5(1) 5(2) 5(3) 6 7 7(1) 7(2) 7(3) 7(4) 7(5) 7A 7A(1) 7A(1)(a) 7A(1)(b) 7A(2) 7A(2)(a) 7A(2)(b) 7A(2)(c)
7A(3) 7A(3)(a) 7A(3)(b) 8 9 9(1) 9(2) 9(3) 9(4) 9(5) 9(6) 9(7) 11 11(1) 11(1)(a) 11(1)(b) 11(1)(b)(i)
11(1)(b)(ii) 11(1)(b)(iii) 11(1)(c) 11(1)(d) 11(1)(e) 11(1)(f) 11(1)(g) 11(1)(h) 11(1)(i) 11(1)(j) 11(1)(k)
11(1)(l) 11(2) 11(2)(a) 11(2)(b) 11(3) 12 12(a) 12(a)(i) 12(a)(ii) 12(a)(iii) 12(a)(iv) 12(b) 12(c) 12(d)
12(e) 12(f) 12(g) 12(h) 12(i) 12(j) 12(k) 12(l) 12(m) 12(n) 12(o) 12(p) 12(q) 12(r) 12(s) 12(t) 12(u) 12(v)
12(w) 13 14 14(1) 14(2) 15 15(1) 15(2) 16 16(1) 16(2) 16(2)(a) 16(2)(b) 16(3) 17 17(1) 17(2) 19 20 20(1) 20(2)
20(3) 20(4) 21 22 23 23(a) 23(b) 23(c) 24 24(a) 24(b) 25 25(1) 25(2) 26 27 32 32(1) 32(1)(a) 32(1)(b) 32(1)(c)
32(2) 32(3) 32(4) 32(5) 32(5)(a) 32(5)(b) 33 33(1) 33(2) 33(3) 34 34(1) 34(2) 34(3) 34(4) 34(5) 35 36 37 37(1)
37(2) 37(3) 37(4) 38 40 40(1) 40(2) 41 41(1) 41(1)(a) 41(1)(b) 41(2) 41(2)(a) 41(2)(b) 41(2)(c) 41(2)(d)
41(2)(e) 41(2)(e)(i) 41(2)(e)(ii) 41(2)(e)(iii) 41(3) 41(3)(a) 41(3)(b) 41(3)(c) 42 43 43(1) 43(1)(a) 43(1)(b)
43(1)(c) 43(2) 44 44(1) 44(1)(a) 44(1)(b) 44(2) 45 45(1) 45(1)(a) 45(1)(b) 45(2) 45(2)(a) 45(2)(a)(i)
45(2)(a)(ii) 45(2)(b) 45(2)(b)(i) 45(2)(b)(ii) 45(2)(b)(iii) 45(3) 45(4) 45(4)(a) 45(4)(b) 45(5) 45(6)
45(6)(a) 45(6)(b) 45A 45A(1) 45A(1)(a) 45A(1)(b) 45A(2) 45A(2)(a) 45A(2)(a)(i) 45A(2)(a)(ii) 45A(2)(a)(iii)
45A(2)(b) 45A(2)(b)(i) 45A(2)(b)(ii) 45A(2)(b)(iii) 45A(3) 45A(4) 45A(4)(a) 45A(4)(b) 45A(5) 45A(6) 45A(6)(a)
45A(6)(b) 46 47 47(1) 47(2) 47(3) 47(3)(a) 47(3)(b) 47(4) 48 48(1) 48(1)(a) 48(1)(b) 48(2) 48(3) 48(4) 49
49(1) 49(1)(a) 49(1)(b) 49(1)(c) 49(1)(c)(i) 49(1)(i) 49(1)(c)(ii) 49(1)(ii) 49(1)(d) 49(2) Part1 Part2 Part3
Part4 Part5 Part6 Part7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
10 18 28 29 30 31 39"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.WorkforceSingaporeAgencyAct
