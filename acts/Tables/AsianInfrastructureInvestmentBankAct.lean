import Law
/-! Asian Infrastructure Investment Bank Act 2015. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.AsianInfrastructureInvestmentBankAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (10 files). -/
def source : String := "238a6e1950e467dca6eb6896d440ff258fff012b84a4b4f40ba43bfacd06d1c9"

noncomputable def provisions : Table := table% "
Sch Sch:ChapIX Sch:Art44 Sch:Art44(1) Sch:Art44(2) Sch:Art45 Sch:Art45(i) Sch:Art45(ii) Sch:Art45(iii)
Sch:Art45(iv) Sch:Art46 Sch:Art46(1) Sch:Art46(2) Sch:Art46(3) Sch:Art47 Sch:Art47(1) Sch:Art47(2) Sch:Art48
Sch:Art49 Sch:Art50 Sch:Art50(i) Sch:Art50(ii) Sch:Art50(iii) Sch:Art51 Sch:Art51(1) Sch:Art51(2) Sch:Art51(3)
Sch:Art51(3)(i) Sch:Art51(3)(ii) Sch:Art51(4) Sch:Art51(4)(i) Sch:Art51(4)(ii) Sch:Art52 Sch:Art52(1) 1 2 3
3(a) 3(b) 4 4(1) 4(1)(a) 4(1)(b) 4(1)(c) 4(2) 5 5(1) 5(1)(a) 5(1)(b) 5(1)(c) 5(1)(d) 5(2) 6 7 7(1) 7(2)
7(2)(a) 7(2)(b) 7(2)(c) 7(3) 8 9 9(1) 9(2) ChapIX"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.AsianInfrastructureInvestmentBankAct
