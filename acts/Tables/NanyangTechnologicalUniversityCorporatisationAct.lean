import Law
/-! Nanyang Technological University (Corporatisation) Act 2005. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.NanyangTechnologicalUniversityCorporatisationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (20 files). -/
def source : String := "a7b73bfc85aaa1f1de50fce2733011553672d02ab48010e0a3905663507828d2"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:1(a) Sch:1(b) Sch:1(c) Sch:2 Sch:2(a) Sch:2(b) Sch:2(c) Sch:3 Sch:4 1 2 2(1) 2(2) 2(2)(a)
2(2)(b) 3 4 4(1) 4(2) 4(3) 5 5(1) 5(2) 6 6(1) 6(2) 7 7(1) 7(1)(a) 7(1)(b) 7(1)(c) 7(1)(d) 7(1)(e) 7(2) 7(3) 8
8(1) 8(2) 9 9(1) 9(2) 9(2)(a) 9(2)(b) 9(3) 9(4) 10 10(1) 10(2) 11 11(1) 11(2) 12 12(1) 12(2) 12(3) 12(4) 12(5)
12(6) 12(7) 12(7)(a) 12(7)(b) 13 13(1) 13(2) 14 14(1) 14(2) 15 16 16(1) 16(1)(a) 16(1)(b) 16(2) 16(3) 17 18 19
Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.NanyangTechnologicalUniversityCorporatisationAct
