import Law
/-! Sale of Commercial Properties Act 1979. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SaleOfCommercialPropertiesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (12 files). -/
def source : String := "65b221e832987ff78522534aed47aa4bdd4d1c2ce34d6bca128056c848264a4a"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(2)(a) 3(2)(b) 3(3) 4 5 5(1) 5(2) 6 7 7(1) 7(2) 8 8(1) 8(1)(a) 8(1)(b) 8(1)(c) 8(1)(d)
8(1)(e) 8(1)(f) 8(2) 8(3) 8(4) 8(5) 9 10 10(1) 10(2) 10(2)(a) 10(2)(b) 10(2)(c) 10(2)(c)(i) 10(2)(c)(ii)
10(2)(c)(iii) 10(2)(c)(iv) 10(2)(ca) 10(2)(d) 10(2)(e) 10(3) 10(3)(a) 10(3)(b) 10(4) 11 11(1) 11(1)(a)
11(1)(b) 11(2) 12"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SaleOfCommercialPropertiesAct
