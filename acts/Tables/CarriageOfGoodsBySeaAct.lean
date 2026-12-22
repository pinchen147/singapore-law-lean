import Law
/-! Carriage of Goods by Sea Act 1972. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.CarriageOfGoodsBySeaAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (7 files). -/
def source : String := "4349e4f718063ab815663ac12f50291877bb7e5b1d54d3e773137c691ec5b59f"

noncomputable def provisions : Table := table% "
Sch Sch:ArtI Sch:ArtI(a) Sch:ArtI(b) Sch:ArtI(c) Sch:ArtI(d) Sch:ArtI(e) Sch:ArtII Sch:ArtIII Sch:ArtIII(1)
Sch:ArtIII(1)(a) Sch:ArtIII(1)(b) Sch:ArtIII(1)(c) Sch:ArtIII(2) Sch:ArtIII(3) Sch:ArtIII(3)(a)
Sch:ArtIII(3)(b) Sch:ArtIII(3)(c) Sch:ArtIII(4) Sch:ArtIII(5) Sch:ArtIII(6) Sch:ArtIII(7) Sch:ArtIII(8)
Sch:ArtIV Sch:ArtIV(1) Sch:ArtIV(2) Sch:ArtIV(2)(a) Sch:ArtIV(2)(b) Sch:ArtIV(2)(c) Sch:ArtIV(2)(d)
Sch:ArtIV(2)(e) Sch:ArtIV(2)(f) Sch:ArtIV(2)(g) Sch:ArtIV(2)(h) Sch:ArtIV(2)(i) Sch:ArtIV(2)(j)
Sch:ArtIV(2)(k) Sch:ArtIV(2)(l) Sch:ArtIV(2)(m) Sch:ArtIV(2)(n) Sch:ArtIV(2)(o) Sch:ArtIV(2)(p)
Sch:ArtIV(2)(q) Sch:ArtIV(3) Sch:ArtIV(4) Sch:ArtIV(5) Sch:ArtIV(5)(a) Sch:ArtIV(5)(b) Sch:ArtIV(5)(c)
Sch:ArtIV(5)(d) Sch:ArtIV(5)(e) Sch:ArtIV(5)(f) Sch:ArtIV(5)(g) Sch:ArtIV(5)(h) Sch:ArtIV(6) Sch:ArtV
Sch:ArtVI Sch:ArtVII Sch:ArtVIII Sch:ArtIX Sch:ArtX Sch:ArtX(a) Sch:ArtX(b) Sch:ArtX(c) 1 2 3 3(1) 3(2) 3(3)
3(4) 3(4)(a) 3(4)(b) 3(5) 3(5)(a) 3(5)(b) 3(5)(b)(i) 3(5)(b)(ii) 3(6) 3(7) 3(8) 4 5 6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.CarriageOfGoodsBySeaAct
