import Law
/-! Road Vehicles (Special Powers) Act 1960. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.RoadVehiclesSpecialPowersAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (7 files). -/
def source : String := "4bf296d4fc6c9a978c47bc9ef572b565e32e161ebfad0ddeeef176e2bc7baf9d"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:1(a) Sch:1(b) Sch:1(c) Sch:1(d) Sch:1(e) Sch:1(f) Sch:1(g) Sch:1(h) Sch:1(i) Sch:1(j) Sch:1(k)
Sch:2 1 2 3 3(1) 3(2) 3(2)(a) 3(2)(b) 4 4(1) 4(1)(a) 4(1)(b) 4(1)(c) 4(2) 4(3) 4(4) 4(5) 4(6) 4(6)(a) 4(6)(b)
4(6)(c) 4(7) 5 5(1) 5(1)(a) 5(1)(b) 5(2) 5(2)(a) 5(2)(b) 5(3) 5(3)(a) 5(3)(b) 5(4) 6 6(1) 6(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.RoadVehiclesSpecialPowersAct
