import Law
/-! Hostage-Taking Act 2010. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.HostageTakingAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (14 files). -/
def source : String := "ec9eaeba47a1268cab306992767cf488fab58c33cd54959f5ef57c1223846e5a"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(1)(d) 3(2) 4 5 5(1) 5(1)(a) 5(1)(b) 5(2) 5(3) 6 6(1) 6(2) 6(3)
7 7(1) 7(1)(a) 7(1)(b) 7(2) 7(3) 7(4) 7(5) 8 8(1) 8(1)(a) 8(1)(b) 8(1)(c) 8(1)(d) 8(1)(e) 8(1)(f) 8(2) 8(3)
8(4) 8(5) 8(6) 9 10 10(1) 10(1)(a) 10(1)(b) 10(2) 10(3) 10(3)(a) 10(3)(b) 11 11(1) 11(1)(a) 11(1)(b) 11(2)
11(3) 11(3)(a) 11(3)(b) 11(4) 11(5) 11(5)(a) 11(5)(b) 11(6) 11(6)(a) 11(6)(b) 11(7) 12 13 13(1) 13(2) 14 14(1)
14(2) 14(3) 14(4) 14(5) 14(5)(a) 14(5)(b) 14(6) 14(6)(a) 14(6)(b) 14(7) 14(7)(a) 14(7)(b) 14(8) 14(8)(a)
14(8)(b)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.HostageTakingAct
