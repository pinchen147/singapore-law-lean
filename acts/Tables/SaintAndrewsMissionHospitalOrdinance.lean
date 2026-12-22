import Law
/-! Saint Andrew’s Mission Hospital Ordinance 1934. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SaintAndrewsMissionHospitalOrdinance

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (38 files). -/
def source : String := "22aa1ff0ee59b6d69328923ad999480ac191488f2a8ec9aa7490e5bafd8ced8c"

noncomputable def provisions : Table := table% "
Sch1 Sch1:(1) Sch1:(2) Sch2 Sch2:1 Sch2:2 Sch2:3 Sch2:4 Sch2:5 Sch2:6 Sch2:7 Sch2:8 Sch2:9 Sch2:10 Sch2:11
Sch2:12 Sch2:13 Sch2:14 Sch2:15 Sch2:16 Sch2:17 Sch2:18 Sch2:19 Sch2:20 Sch2:21 Sch2:22 Sch2:23 Sch2:24
Sch2:25 Sch2:26 1 2 3 4 5 5(a) 5(b) 5(c) 5(d) 5(e) 5(f) 5(g) 5(h) 5(i) 5(j) 6 7 7(1) 7(1)(a) 7(1)(b) 7(1)(c)
7(2) 7(3) 7(4) 8 8(1) 8(2) 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 31(a) 31(b)
31(c) 31(d) 31(e) 31(f) 31(g) 31(h) 32 33 34 35 36"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SaintAndrewsMissionHospitalOrdinance
