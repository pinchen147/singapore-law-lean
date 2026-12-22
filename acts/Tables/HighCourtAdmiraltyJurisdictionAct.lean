import Law
/-! High Court (Admiralty Jurisdiction) Act 1961. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.HighCourtAdmiraltyJurisdictionAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (8 files). -/
def source : String := "7fb5d37b9a0e8ab39c016e74a7a439c2df0f1af20435da53bdea2e122b1b7bde"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(1)(d) 3(1)(e) 3(1)(f) 3(1)(g) 3(1)(h) 3(1)(i) 3(1)(i)(i) 3(1)(i)(ii)
3(1)(ii) 3(1)(i)(iii) 3(1)(iii) 3(1)(j) 3(1)(k) 3(1)(l) 3(1)(m) 3(1)(n) 3(1)(o) 3(1)(p) 3(1)(q) 3(1)(r) 3(2)
3(3) 3(3)(a) 3(3)(b) 3(3A) 3(4) 3(4)(a) 3(4)(b) 3(4)(c) 3(5) 3(6) 4 4(1) 4(2) 4(3) 4(4) 4(4)(a) 4(4)(b)
4(4)(c) 4(4)(d) 4(5) 4(6) 4(7) 4(8) 5 5(1) 5(1)(a) 5(1)(b) 5(1)(c) 5(2) 5(3) 5(4) 5(5) 5(6) 5(7) 5(8) 6 7 7(1)
7(2) 8 8(1) 8(2) 8(2)(a) 8(2)(b) 8(2)(c)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.HighCourtAdmiraltyJurisdictionAct
