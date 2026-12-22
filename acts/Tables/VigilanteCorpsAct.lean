import Law
/-! Vigilante Corps Act 1967. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.VigilanteCorpsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (33 files). -/
def source : String := "341b3367b575ee7e90c19ddd886df5af366ea2cd9361e138e4033feecedbebad"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:2 Sch:3 Sch:4 Sch:5 Sch:6 Sch:7 Sch:8 Sch:9 Sch:10 Sch:11 Sch:12 Sch:13 Sch:14 Sch:15 Sch:16
Sch:17 Sch:18 Sch:19 Sch:20 Sch:21 Sch:22 Sch:23 Sch:24 Sch:25 Sch:26 Sch:27 1 2 3 4 4(a) 4(b) 5 5(a) 5(b) 6 7
7(1) 7(2) 8 9 10 10(1) 10(2) 10(3) 11 11(1) 11(2) 12 12(1) 12(2) 13 13(1) 13(2) 13(3) 14 14(1) 14(2) 15 16
16(1) 16(1)(a) 16(1)(b) 16(1)(c) 16(1)(d) 16(1)(e) 16(1)(f) 16(1)(g) 16(2) 16(3) 16(4) 17 17(1) 17(2) 17(3) 18
18(a) 18(b) 18(c) 19 20 21 21(1) 21(2) 22 23 24 24(1) 24(2) 24(3) 24(4) 25 25(1) 25(2) 26 26(1) 26(2) 26(3) 27
27(1) 27(2) 27(3) 28 29 29(1) 29(1)(a) 29(1)(a)(i) 29(1)(a)(ii) 29(1)(a)(iii) 29(1)(a)(iv) 29(1)(b) 29(1)(c)
29(1)(d) 29(2) 30 30(1) 30(2) 30(2)(a) 30(2)(b) 30(2)(c) 30(2)(d) 31 31(1) 31(2) 31(2)(a) 31(2)(b) 31(2)(c)
31(2)(d) 31(2)(e) 31(2)(f) 31(2)(g) 31(2)(h) 31(2)(i) 31(2)(j) 31(2)(k) 31(2)(l) 32 32(1) 32(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.VigilanteCorpsAct
