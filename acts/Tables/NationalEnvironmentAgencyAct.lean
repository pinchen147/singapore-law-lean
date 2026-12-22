import Law
/-! National Environment Agency Act 2002. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.NationalEnvironmentAgencyAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (53 files). -/
def source : String := "48e934ea027b2ac9b441bdd3e44a08c0f686d19e15384fc5e8b93f745e26b0bf"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:1(a) Sch:1(b) 1 2 2(a) 2(b) 2(c) 3 3(a) 3(b) 3(c) 4 4(1) 4(2) 4(3) 4(3)(a) 4(3)(b) 4(4) 4(5) 5
5(1) 5(1)(a) 5(1)(b) 5(1)(c) 5(2) 6 7 7(1) 7(2) 7(3) 7(4) 7(5) 8 9 9(1) 9(1)(a) 9(1)(b) 9(2) 9(3) 9(4) 9(5)
9(6) 9(7) 11 11(1) 11(1)(a) 11(1)(b) 11(1)(c) 11(1)(d) 11(1)(e) 11(1)(f) 11(1)(g) 11(1)(h) 11(1)(i) 11(1)(j)
11(1)(k) 11(1)(l) 11(1)(m) 11(1)(n) 11(1)(o) 11(1)(p) 11(1)(q) 11(1)(r) 11(1)(s) 11(1)(t) 11(1)(u) 11(1)(v)
11(1)(w) 11(2) 11(3) 12 12(a) 12(b) 12(c) 12(d) 12(e) 12(f) 12(g) 12(h) 12(i) 12(j) 12(k) 12(l) 12(m) 13 14
14(1) 14(2) 15 15(1) 15(2) 16 16(1) 16(2) 16(2)(a) 16(2)(b) 16(3) 16A 16A(1) 16A(2) 16A(3) 16A(4) 16A(5) 17
17(1) 17(2) 17(2)(a) 17(2)(b) 17(3) 19 20 20(1) 20(2) 20(3) 20(4) 21 22 23 23(1) 23(2) 23(2)(a) 23(2)(b)
23(2)(c) 23(3) 23(3)(a) 23(3)(b) 23(4) 24 25 25(1) 25(2) 26 27 32 32(1) 32(2) 32(3) 32(4) 32(5) 32(5)(a)
32(5)(b) 33 33(1) 33(2) 33(3) 34 34(1) 34(2) 34(3) 34(4) 34(5) 35 36 37 37(1) 37(2) 37(3) 37(4) 38 38A 38A(1)
38A(2) 38A(3) 38A(4) 38A(5) 40 40(1) 40(2) 41 41(1) 41(2) 41(3) 41(4) 42 42(1) 42(1)(a) 42(1)(a)(i)
42(1)(a)(ii) 42(1)(a)(ii)(A) 42(1)(a)(ii)(B) 42(1)(a)(iii) 42(1)(b) 42(2) 42(2)(a) 42(2)(b) 42(2)(c) 42(3)
42(3)(a) 42(3)(b) 42A 42A(1) 42A(2) 42A(3) 42A(4) 42A(4)(a) 42A(4)(b) 42A(4)(c) 42A(5) 42A(5)(a) 42A(5)(b)
42A(6) 42A(6)(a) 42A(6)(b) 42A(7) 43 43(1) 43(1)(a) 43(1)(b) 43(2) 43(3) 43(3)(a) 43(3)(b) 43(4) 43(4)(a)
43(4)(b) 43(5) 43(5)(a) 43(5)(b) 44 45 45(1) 45(2) 45(3) 45(3)(a) 45(3)(b) 45(4) 46 46(1) 46(2) 46(3) 46(4) 47
47(1) 47(1)(a) 47(1)(b) 47(2) 48 48(1) 48(1)(a) 48(1)(b) 48(1)(b)(i) 48(1)(i) 48(1)(b)(ii) 48(1)(ii) 48(1)(c)
48(2) 49 49(a) 49(b) 49(c) Part1 Part2 Part3 Part4 Part5 Part6 Part7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
10 18 28 29 30 31 39"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.NationalEnvironmentAgencyAct
