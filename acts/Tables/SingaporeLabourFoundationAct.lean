import Law
/-! Singapore Labour Foundation Act 1977. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SingaporeLabourFoundationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (26 files). -/
def source : String := "7c1fdc7877d07bb553d29eae2c56a97dd73fb84b81c26760d266fb6abc377287"

noncomputable def provisions : Table := table% "
1 2 3 3(a) 3(b) 3(c) 3(d) 3(e) 4 4(a) 4(b) 4(c) 4(c)(i) 4(c)(ii) 4(c)(iii) 4(d) 4(e) 4(f) 4(g) 5 5(a) 5(b)
5(c) 5(d) 5(e) 5(f) 5(g) 5(h) 5(i) 6 6(1) 6(2) 6(3) 6(4) 6(5) 6(5)(a) 6(5)(b) 6(5)(c) 6(5)(d) 6(5)(e) 6(5)(f)
6(5)(g) 7 7(1) 7(1)(a) 7(1)(b) 7(1)(c) 7(2) 7(3) 7(4) 8 9 10 10(1) 10(2) 10(3) 10(4) 10(5) 10(6) 11 12 12(1)
12(2) 12(2)(a) 12(2)(b) 12(2)(c) 12(2)(d) 12(2)(e) 13 13(1) 13(2) 13(3) 14 14(1) 14(2) 15 16 16(1) 16(2) 16(3)
16(4) 16(5) 17 18 18(1) 18(2) 18(2)(a) 18(2)(b) 18(2)(c) 19 19(1) 19(2) 19(2)(a) 19(2)(b) 19(2)(c) 19(2)(d)
19A 20 21 22 23 24 24(1) 24(2) 25 25(1) 25(2) Part1 Part2 Part3"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SingaporeLabourFoundationAct
