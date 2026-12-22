import Law
/-! Probate and Administration Act 1934. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ProbateAndAdministrationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (73 files). -/
def source : String := "77cea906328328222c63ba7a47c34408784d8df15c7e64f5a5fc2cdb6f7a8288"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:2 Sch2 Sch2:1 Sch2:2 Sch2:3 Sch2:4 Sch2:5 Sch2:6 Sch2:7 Sch2:8 Sch2:8(a) Sch2:8(b) Sch3 1 2 3
3(1) 3(2) 3(2)(a) 3(2)(b) 4 4(1) 4(2) 4(3) 5 5(1) 5(2) 6 6(1) 6(2) 6(3) 6(4) 6(5) 6(6) 7 7(1) 7(2) 8 8(1) 8(2)
8(3) 9 9(a) 9(b) 10 11 12 12(1) 12(2) 13 13(1) 13(1)(a) 13(1)(b) 13(1)(c) 13(1)(d) 13(1)(e) 13(2) 13(2)(a)
13(2)(b) 13(2)(c) 13(2)(d) 13(2)(e) 14 15 16 17 18 18(1) 18(2) 18(3) 18(4) 18(4)(a) 18(4)(b) 18(4)(c) 18(4)(d)
18(4)(d)(i) 18(4)(d)(ii) 18(5) 19 20 21 21(1) 21(2) 21(3) 22 22(1) 22(2) 23 24 25 25(1) 25(2) 26 26(1) 26(2)
27 28 28(1) 28(2) 29 29(1) 29(2) 29(3) 29(4) 29(5) 29(6) 29(7) 29(8) 29(8)(a) 29(8)(b) 30 31 32 33 33(1) 33(2)
35 35(1) 35(2) 35(2)(a) 35(2)(b) 35(3) 37 37(1) 37(2) 37(2)(a) 37(2)(b) 37(3) 37(4) 38 38(1) 38(2) 38(3) 39 40
41 42 43 43(1) 43(2) 44 46 47 47(1) 47(1)(a) 47(1)(b) 47(2) 47(3) 47(4) 47(5) 47(5)(a) 47(5)(b) 48 49 49(1)
49(2) 50 50(1) 50(2) 51 52 54 55 55(1) 55(1)(a) 55(1)(b) 55(1)(c) 55(1)(d) 55(1)(e) 55(1)(f) 55(2) 56 56(1)
56(2) 57 57(1) 57(2) 57(3) 57(4) 58 58(1) 58(2) 58(3) 58(3)(a) 58(3)(b) 58(4) 59 59(1) 59(1)(a) 59(1)(b)
59(1)(b)(i) 59(1)(b)(ii) 59(1)(b)(iii) 59(2) 60 61 61(1) 61(2) 62 62(1) 62(2) 62(2)(a) 62(2)(b) 62(3) 62(4)
62(5) 63 63(1) 63(2) 63(3) 63(3)(a) 63(3)(b) 64 64(1) 64(2) 64(3) 64(3)(a) 64(3)(b) 65 65(1) 65(2) 66 66(1)
66(2) 67 67(1) 67(2) 68 68(1) 68(1)(a) 68(1)(b) 68(1)(c) 68(2) 69 70 70(a) 70(b) 70(c) 70(d) Part1 Part2 Part3
Part4 Part5 Part6 Part7 Part8 Part9 Part10 Part11"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
34 36 45 53"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.ProbateAndAdministrationAct
