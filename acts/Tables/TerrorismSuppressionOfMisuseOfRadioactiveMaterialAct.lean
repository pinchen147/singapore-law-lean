import Law
/-! Terrorism (Suppression of Misuse of Radioactive Material) Act 2017. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.TerrorismSuppressionOfMisuseOfRadioactiveMaterialAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (14 files). -/
def source : String := "8c0aae7d464829f391cba9fbdd6111611e50d10915c578eedb72a5547a87759d"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 2(b)(i) 2(b)(ii) 2(c) 2(d) 2(e) 2(i) 2(ii) 3 3(a) 3(b) 4 4(a) 4(b) 4(b)(i) 4(b)(ii) 5 5(a) 5(b)
5(b)(i) 5(b)(ii) 6 6(1) 6(1)(a) 6(1)(b) 6(1)(b)(i) 6(1)(b)(ii) 6(1)(b)(iii) 6(2) 6(2)(a) 6(2)(b) 7 7(1)
7(1)(a) 7(1)(b) 7(1)(b)(i) 7(1)(i) 7(1)(b)(ii) 7(1)(ii) 7(1)(b)(iii) 7(1)(iii) 7(2) 7(2)(a) 7(2)(b) 8 9 9(a)
9(a)(i) 9(a)(ii) 9(b) 10 11 12 12(1) 12(2) 13 13(1) 13(2) 13(3) 13(3)(a) 13(3)(b) 13(4) 13(5) 13(5)(a)
13(5)(b) 13(6) 13(7) 13(7)(a) 13(7)(b) 13(7)(c) 13(8) 13(8)(a) 13(8)(b) 14"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.TerrorismSuppressionOfMisuseOfRadioactiveMaterialAct
