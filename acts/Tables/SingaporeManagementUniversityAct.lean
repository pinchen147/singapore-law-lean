import Law
/-! Singapore Management University Act 2000. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SingaporeManagementUniversityAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (11 files). -/
def source : String := "0f049fc853cbcd9d63b9054eee190dfbabf86b59130c5d4c4ce1a1044f526cac"

noncomputable def provisions : Table := table% "
1 2 3 3A 3A(1) 3A(2) 3A(3) 3B 3B(1) 3B(2) 4 4(1) 4(2) 5 5(1) 5(1)(a) 5(1)(b) 5(1)(c) 5(1)(d) 5(1)(e) 5(2) 5(3)
6 6(1) 6(2) 7 7(1) 7(2) 7(2)(a) 7(2)(b) 7(3) 7(4) 8 8(1) 8(2) 9 9(1) 9(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SingaporeManagementUniversityAct
