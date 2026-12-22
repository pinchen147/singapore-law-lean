import Law
/-! Asian Development Bank Act 1966. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.AsianDevelopmentBankAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (12 files). -/
def source : String := "39de620b80b9448056a3e5eda96c64b148ab5e74f9a18372e25f703f9c4455b2"

noncomputable def provisions : Table := table% "
Sch Sch:ChapVIII Sch:Art48 Sch:Art49 Sch:Art49(i) Sch:Art49(ii) Sch:Art49(iii) Sch:Art50 Sch:Art50(1)
Sch:Art50(2) Sch:Art50(3) Sch:Art51 Sch:Art52 Sch:Art53 Sch:Art54 Sch:Art55 Sch:Art55(i) Sch:Art55(ii)
Sch:Art55(iii) Sch:Art56 Sch:Art56(1) Sch:Art56(2) Sch:Art56(3) Sch:Art56(3)(i) Sch:Art56(3)(ii) Sch:Art56(4)
Sch:Art56(4)(i) Sch:Art56(4)(ii) Sch:Art58 1 2 3 4 4(a) 4(b) 4(c) 5 5(1) 5(1)(a) 5(1)(b) 5(1)(c) 5(1)(d)
5(1)(e) 5(2) 6 7 8 9 9(1) 9(1)(a) 9(1)(b) 9(1)(c) 9(2) 10 11 11(1) 11(2) ChapVIII"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.AsianDevelopmentBankAct
