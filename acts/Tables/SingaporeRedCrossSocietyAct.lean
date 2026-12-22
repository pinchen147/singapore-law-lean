import Law
/-! Singapore Red Cross Society Act 1973. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SingaporeRedCrossSocietyAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (12 files). -/
def source : String := "cd076b65553103d9634f2b188c4485592f830ecbb3a0ef45adf828d626d5f509"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(3) 4 5 5(a) 5(b) 6 7 7(1) 7(2) 8 8(1) 8(2) 8(3) 9 9(1) 9(1)(a) 9(1)(b) 9(1)(c) 9(1)(d)
9(1)(e) 9(1)(f) 9(2) 9(2)(a) 9(2)(b) 9(2)(c) 9(2)(d) 9(2)(e) 9(2)(f) 9(2)(g) 10 10(1) 10(1)(a) 10(1)(b) 10(2)
11 11(a) 11(b) 11(c) 12"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SingaporeRedCrossSocietyAct
