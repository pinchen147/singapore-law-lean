import Law
/-! Payroll Tax Act 1965. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.PayrollTaxAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (13 files). -/
def source : String := "27c29bcd2e0b3f971aea02c79aeb40e990425d88c78718162795424c84dfc4c8"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:2 Sch:3 Sch:4 Sch:5 1 2 3 3(1) 3(2) 3(3) 4 5 6 6(1) 6(2) 7 7(a) 7(b) 7(c) 7(d) 8 8(1) 8(2) 9 10
10(1) 10(2) 10(3) 10(4) 11 11(1) 11(1)(a) 11(1)(b) 11(1)(c) 11(1)(d) 11(1)(e) 11(1)(f) 11(1)(g) 11(1)(h)
11(1)(i) 11(1)(j) 11(2) 11(2)(a) 11(2)(b) 11(3) 11(4) 12 12(1) 12(2) 12(3) 12(4) 12(5) 12(5)(a) 12(5)(b) 12(6)
12(7) 12(8) Part1 Part2 Part3"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.PayrollTaxAct
