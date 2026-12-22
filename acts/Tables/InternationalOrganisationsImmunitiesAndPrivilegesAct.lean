import Law
/-! International Organisations (Immunities and Privileges) Act 1948. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.InternationalOrganisationsImmunitiesAndPrivilegesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (8 files). -/
def source : String := "1035865c9186aa44e5a25bece8a7a7a4bc89f986e7a6d7dced1ba3d128abc45b"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:2 Sch2 Sch2:Part1 Sch2:Part2 Sch2:Part3 Sch2:Part4 Sch2:1 Sch2:2 Sch2:3 Sch2:4 Sch2:5 Sch2:6
1 2 2(1) 2(1)(a) 2(1)(b) 2(2) 2(2)(a) 2(2)(b) 2(2)(b)(i) 2(2)(b)(ii) 2(2)(b)(iii) 2(2)(c) 2(3) 2(3)(a) 2(3)(b)
2(3)(c) 2(4) 3 3(1) 3(1)(a) 3(1)(b) 3(2) 4 4(a) 4(b) 5 6 Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.InternationalOrganisationsImmunitiesAndPrivilegesAct
