import Law
/-! Central Sikh Gurdwara Board Act 1981. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.CentralSikhGurdwaraBoardAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (18 files). -/
def source : String := "1f77db38d839cf1087fd0332c5e2cdcd13f24c8f41ae624e204e2f74c3256147"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 2(3) 3 3(1) 3(2) 3(3) 3(4) 4 4(1) 4(2) 5 6 7 7(1) 7(2) 8 8(1) 8(2) 9 10 10(1) 10(2) 11 11(a)
11(b) 11(c) 12 12(a) 12(b) 12(c) 12(d) 13 13(1) 13(2) 14 14(1) 14(2) 15 16 16(a) 16(b) 16(c) 16(d) 16(e) 16(f)
16(g) 16(h) 16(i) 16(j) 16(k) 16(l) 16(m) 16(n) 17 18"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.CentralSikhGurdwaraBoardAct
