import Law
/-! Human Organ Transplant Act 1987. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.HumanOrganTransplantAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (34 files). -/
def source : String := "489f2e7fe1cb83b04ce1a0289c9c673eac8ce8075a3ec9dc0cf5d6ffca4ea67c"

noncomputable def provisions : Table := table% "
Sch1 Sch1:(1) Sch1:(2) Sch1:(3) Sch1:(4) Sch2 Sch2:(1) Sch2:(2) 1 2 2(a) 2(b) 3 4 4(1) 4(2) 4(2)(a) 4(2)(b)
4(2)(c) 4(2)(d) 4(3) 4(3)(a) 4(3)(b) 5 5(1) 5(2) 5(3) 5(4) 6 6(1) 6(2) 6(3) 7 8 8(1) 8(2) 9 9(1) 9(2) 9(3) 10
10(1) 10(2) 11 11(a) 11(b) 12 13 13(1) 13(2) 13(3) 13(3)(a) 13(3)(b) 13(3)(c) 13(3)(d) 13(3)(e) 13(4) 13(4)(a)
13(4)(b) 13(4)(c) 13(4)(c)(i) 13(4)(c)(ii) 13(4)(c)(iii) 13(5) 13(6) 13(7) 13(8) 13(8)(a) 13(8)(b) 14 14(1)
14(2) 14(3) 15 15(1) 15(1)(a) 15(1)(b) 15(2) 15(2)(a) 15(2)(b) 15(2)(c) 15(2)(c)(i) 15(2)(c)(ii) 15(3) 15(4)
16 16(1) 16(2) 16(2)(a) 16(2)(b) 16(3) 16(4) 16(5) 17 17(1) 17(1)(a) 17(1)(b) 17(1)(c) 17(2) 17(2)(a) 17(2)(b)
17(3) 17(4) 18 18(1) 18(2) 18(3) 19 20 20(1) 20(2) 20(2)(a) 20(2)(b) 20(3) 21 21(1) 21(1)(a) 21(1)(b) 21(1)(c)
21(1)(d) 21(1)(e) 21(1)(f) 21(1)(g) 21(1)(h) 21(2) 21(3) 21(3)(a) 21(3)(b) 21(3)(c) 21(4) 22 22(1) 22(1)(a)
22(1)(b) 22(2) 22(3) 22(3)(a) 22(3)(b) 22(4) 23 23(1) 23(1)(a) 23(1)(b) 23(2) 23(3) 23(4) 23(5) 23(6) 23(7) 24
24(1) 24(1)(a) 24(1)(b) 24(1)(b)(i) 24(1)(b)(ii) 24(2) 24(3) 24(3)(a) 24(3)(b) 25 25(a) 25(b) 25(c) 26 26(a)
26(b) 26(c) 26(d) 27 27(1) 27(2) 28 28(1) 28(1)(a) 28(1)(b) 28(1)(c) 28(2) 28(2)(a) 28(2)(b) 28(2)(c) 28(2)(d)
28(2)(e) 28(2)(f) 28(3) 29 29(1) 29(1)(a) 29(1)(b) 29(2) 29(3) 29(3)(a) 29(3)(b) 29(4) 29(4)(a) 29(4)(b) 29(5)
29(5)(a) 29(5)(b) 29(6) 30 30(1) 30(2) 31 31(1) 31(2) 32 32(1) 32(2) 32(2)(a) 32(2)(b) 32(2)(c) 32(2)(d) Part1
Part2 Part3 Part4 Part4A Part4B Part5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.HumanOrganTransplantAct
