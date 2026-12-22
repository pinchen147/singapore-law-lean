import Law
/-! Singapore Institute of Technology Act 2014. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SingaporeInstituteOfTechnologyAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (11 files). -/
def source : String := "f35d2edc887698a058cfb276a04470a510d61ccddde879436a6524ecabdc438a"

noncomputable def provisions : Table := table% "
1 2 3 4 4(1) 4(2) 4(3) 5 5(1) 5(2) 6 6(1) 6(2) 7 7(1) 7(1)(a) 7(1)(b) 7(1)(c) 7(1)(d) 7(1)(e) 7(2) 7(3) 8 8(1)
8(2) 9 9(1) 9(2) 9(2)(a) 9(2)(b) 9(3) 9(4) 10 10(1) 10(2) 11 11(1) 11(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SingaporeInstituteOfTechnologyAct
