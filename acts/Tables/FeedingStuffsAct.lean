import Law
/-! Feeding Stuffs Act 1965. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.FeedingStuffsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (12 files). -/
def source : String := "d1e3f392b6a0cf465831fce81853405c957f4947c0a8c102d2fe373888dbf28a"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(3) 3(4) 3(5) 4 4(1) 4(2) 4(3) 4(4) 4(5) 5 6 7 7(a) 7(b) 8 8(1) 8(1)(a) 8(1)(b) 8(2) 8(2)(a)
8(2)(b) 8(2)(c) 8(2)(d) 8(3) 8(3)(a) 8(3)(b) 8(4) 8A 8A(1) 8A(1)(a) 8A(1)(a)(i) 8A(1)(a)(ii) 8A(1)(b) 8A(2)
8A(3) 8A(3)(a) 8A(3)(b) 8A(3)(c) 8A(3)(d) 8A(4) 9 10 10(1) 10(2) 10(3) 10(4) 10(5) 10(5)(a) 10(5)(b) 10(6)
10(6)(a) 10(6)(b) 11 11(1) 11(2) 11(2)(a) 11(2)(b) 11(2)(c) 11(2)(d) 11(2)(e) 11(2)(f) 11(3) 11(3)(a) 11(3)(b)
11(3)(c) 11(4) 11(5)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.FeedingStuffsAct
