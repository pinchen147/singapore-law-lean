import Law
/-! Hijacking of Aircraft and Protection of Aircraft and International Airports Act 1978. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.HijackingOfAircraftAndProtectionOfAircraftAndInternationalAirportsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (11 files). -/
def source : String := "62896f28161102c7855573f4fba27457f765b7487501a3a455e3aec01fd57ce5"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(a)(i) 2(1)(a)(ii) 2(1)(a)(iii) 2(1)(a)(iv) 2(1)(b) 2(2) 2(2)(a) 2(2)(b) 3 3(1) 3(2)
3(2)(a) 3(2)(b) 3(2)(c) 3(3) 4 5 5(1) 5(1)(a) 5(1)(b) 5(2) 5(3) 5(3)(a) 5(3)(b) 5(4) 5(5) 5(5)(a) 5(5)(b) 6
6(1) 6(2) 6(3) 6(4) 6(4)(a) 6(4)(b) 6(5) 6(5)(a) 6(5)(b) 6(5)(c) 6(5)(d) 6(6) 6(7) 7 7(1) 7(1)(a) 7(1)(b) 7(2)
7(2)(a) 7(2)(a)(i) 7(2)(a)(ii) 7(2)(b) 7(3) 7(4) 7(4)(a) 7(4)(b) 8 8(a) 8(b) 8(c) 8(d) 9 10 10(1) 10(2)
10(2)(a) 10(2)(b) 10(2)(c) 10(2)(d) 11 11(1) 11(2) 11(2)(a) 11(2)(b) 11(3) 11(4) 11(4)(a) 11(4)(b) 11(5)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.HijackingOfAircraftAndProtectionOfAircraftAndInternationalAirportsAct
