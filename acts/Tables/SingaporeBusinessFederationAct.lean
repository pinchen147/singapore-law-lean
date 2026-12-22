import Law
/-! Singapore Business Federation Act 2001. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SingaporeBusinessFederationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (14 files). -/
def source : String := "9619aea8a081d24be40ee3836718c6dd37748cd812fd51d3bf36f66a068dceeb"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:2 Sch:3 1 2 3 3(a) 3(b) 4 4(1) 4(1)(a) 4(1)(b) 4(2) 5 5(1) 5(1)(a) 5(1)(b) 5(2) 5(2)(a) 5(2)(b)
6 6(1) 6(2) 6(3) 6(4) 7 7(1) 7(1)(a) 7(1)(b) 7(1)(c) 7(2) 7(2)(a) 7(2)(b) 7(2)(c) 7(2)(d) 7(2)(e) 8 8(1)
8(1)(a) 8(1)(b) 8(1)(c) 8(2) 8(3) 8(4) 8(5) 9 9(1) 9(2) 9(2)(a) 9(2)(b) 9(3) 9(3)(a) 9(3)(b) 9(3)(c) 10 10(1)
10(2) 11 11(1) 11(2) 12 12(1) 12(1)(a) 12(1)(b) 12(2) 12(2)(a) 12(2)(b) 12(2)(c) 12(2)(d) 12(3) 12(4) 13"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SingaporeBusinessFederationAct
