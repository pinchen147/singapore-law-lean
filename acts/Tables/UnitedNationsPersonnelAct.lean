import Law
/-! United Nations Personnel Act 2011. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.UnitedNationsPersonnelAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (16 files). -/
def source : String := "4237879bc083b131ceb3febb648609e1ed9c7c55b0d8285cdd7a88843b907d41"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:2 Sch1:3 Sch1:4 Sch1:5 Sch1:6 Sch1:7 Sch1:8 Sch1:9 Sch1:10 Sch1:11 Sch1:12 Sch1:13 Sch1:14
Sch1:15 Sch1:16 Sch1:17 Sch1:18 Sch1:19 Sch1:20 Sch1:21 Sch1:22 Sch1:23 Sch1:24 Sch1:25 Sch1:26 Sch1:27
Sch1:28 Sch1:29 Sch1:30 Sch1:31 Sch2 Sch2:1 Sch2:5 Sch2:7 Sch2:10 1 2 2(1) 2(1)(a) 2(1)(b) 2(2) 2(2)(a)
2(2)(b) 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(1)(d) 3(1)(e) 3(2) 3(2)(a) 3(2)(b) 3(2)(c) 3(2)(c)(i) 3(2)(c)(ii)
3(3) 3(3)(a) 3(3)(b) 3(3)(c) 3(3)(c)(i) 3(3)(c)(ii) 3(4) 3(4)(a) 3(4)(b) 3(4)(c) 3(5) 3(5)(a) 3(5)(b) 4 4(1)
4(1)(a) 4(1)(b) 4(2) 5 5(1) 5(1)(a) 5(1)(a)(i) 5(1)(a)(ii) 5(1)(b) 5(1)(c) 5(2) 6 6(1) 6(1)(a) 6(1)(b)
6(1)(b)(i) 6(1)(b)(ii) 6(1)(c) 6(1)(d) 6(2) 6(3) 7 7(a) 7(b) 7(b)(i) 7(b)(ii) 8 8(1) 8(2) 8(3) 8(4) 8(4)(a)
8(4)(b) 9 9(1) 9(1)(a) 9(1)(b) 9(2) 9(3) 9(4) 9(4)(a) 9(4)(b) 9(4)(c) 9(4)(d) 10 10(1) 10(2) 10(2)(a) 10(2)(b)
10(2)(c) 10(2)(d) 10(3) 10(3)(a) 10(3)(b) 10(3)(c) 10(3)(d) 10(4) 10(4)(a) 10(4)(b) 11 11(1) 11(2) 11(3) 11(4)
11(5) 11(6) 11(6)(a) 11(6)(b) 11(7) 11(8) 11(8)(a) 11(8)(a)(i) 11(8)(a)(ii) 11(8)(b) 11(9) 11(9)(a) 11(9)(b)
12 12(1) 12(2) 12(3) 12(4) 12(5) 12(5)(a) 12(5)(b) 12(6) 12(7) 12(7)(a) 12(7)(a)(i) 12(7)(a)(ii) 12(7)(b)
12(8) 12(8)(a) 12(8)(b) 13 14"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.UnitedNationsPersonnelAct
