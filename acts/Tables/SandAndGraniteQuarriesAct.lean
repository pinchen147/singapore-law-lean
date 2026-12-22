import Law
/-! Sand and Granite Quarries Act 1970. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SandAndGraniteQuarriesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (24 files). -/
def source : String := "d214fe91beaf3792ba1782d7e09be7307822ecd1127cf98a61485c92dcc2a389"

noncomputable def provisions : Table := table% "
1 2 3 4 4(1) 4(2) 4(3) 4(3)(a) 4(3)(b) 5 5(1) 5(2) 5(3) 5(4) 5(5) 5(6) 5(7) 5(8) 6 7 7(1) 7(2) 7(2)(a) 7(2)(b)
8 8(a) 8(b) 8(c) 9 9(1) 9(2) 9(3) 9(3)(a) 9(3)(b) 10 10(1) 10(2) 10(3) 11 11(1) 11(2) 12 13 13(1) 13(1)(a)
13(1)(b) 13(1)(b)(i) 13(1)(b)(ii) 13(1)(b)(iii) 13(2) 14 15 16 17 17(1) 17(2) 18 19 20 20(1) 20(2) 20(3) 21 22
22(1) 22(2) 22(3) 23 24 24(1) 24(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SandAndGraniteQuarriesAct
