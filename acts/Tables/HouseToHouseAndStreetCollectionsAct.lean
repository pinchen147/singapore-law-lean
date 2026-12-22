import Law
/-! House to House and Street Collections Act 1947. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.HouseToHouseAndStreetCollectionsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (10 files). -/
def source : String := "fb5c82b817c45905536333d86047aad7b6d6e62f61985daef4455321dc2e5c94"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 3 3(1) 3(2) 3(3) 4 4(1) 4(2) 4(3) 4(4) 4(4)(a) 4(4)(b) 4(4)(c) 4(4)(d) 4(4)(e) 4(4)(f) 4(4)(g)
4(5) 4(6) 4(7) 4(8) 5 5(1) 5(2) 5(2)(a) 5(2)(b) 5(2)(c) 5(2)(d) 5(2)(e) 5(2)(f) 5(2)(g) 5(2)(h) 5(3) 5(4) 6
6(1) 6(1)(a) 6(1)(b) 6(2) 7 8 8(1) 8(2) 9 9(1) 9(2) 10"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.HouseToHouseAndStreetCollectionsAct
