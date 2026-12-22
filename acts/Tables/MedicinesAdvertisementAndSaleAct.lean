import Law
/-! Medicines (Advertisement and Sale) Act 1955. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.MedicinesAdvertisementAndSaleAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (10 files). -/
def source : String := "db1dc761ec04e459489f29e4c6ab3ebacd7d936290e648f08a921de39867478c"

noncomputable def provisions : Table := table% "
Sch Sch:1 1 2 2(a) 2(b) 2(c) 3 3(1) 3(2) 3(2)(a) 3(2)(b) 3(2)(c) 3(2)(d) 3(2)(e) 3(2)(f) 3(2)(g) 3(3) 4 5 6
6(1) 6(1)(a) 6(1)(b) 6(2) 6(2)(a) 6(2)(a)(i) 6(2)(a)(ii) 6(2)(b) 6(3) 6(3)(a) 6(3)(b) 6(3)(b)(i) 6(3)(b)(ii)
6(3)(b)(iii) 6(3)(b)(iv) 6(3)(b)(v) 6(4) 7 7(1) 7(1)(a) 7(1)(b) 7(1)(c) 7(1)(d) 7(2) 7(2)(a) 7(2)(a)(i)
7(2)(a)(ii) 7(2)(a)(iii) 7(2)(b) 7(2)(b)(i) 7(2)(b)(ii) 7(2)(c) 7(3) 7(3)(a) 7(3)(b) 7(4) 7(4)(a) 7(4)(b) 8 9"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.MedicinesAdvertisementAndSaleAct
