import Law
import Tables.ConveyancingAndLawOfPropertyAct
import Tables.StateLandsAct
import Tables.SupremeCourtOfJudicatureAct
/-! Conveyancing and Law of Property Act 1886. 2020 Revised Edition. 74 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ConveyancingAndLawOfPropertyAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 31(1) | 31(1)
Sch | 32(1) | 32(1)
Sch | (3) | 32(3)
Sch | (4) | 32(4)
Sch | 34 | 34
8(2) | 48 | 48
8(3) | 48 | 48
18(3) | (1) | 18(1)
18(3) | (2) | 18(2)
18A(3)(a) | (2) | 18A(2)
18A(4) | (3) | 18A(3)
18A(5) | (6) | 18A(6)
18A(5)(b) | (4) | 18A(4)
18A(6) | (2) | 18A(2)
18A(7)(b) | (4) | 18A(4)
18A(8) | (4) | 18A(4)
18A(8) | (7) | 18A(7)
18A(9) | (4) | 18A(4)
31(1) | 1 | Sch:Part1
31(1) | the Schedule | Sch
32(1) | 2 | Sch:Part2
32(1) | the Schedule | Sch
32(3) | 2 | Sch:Part2
32(3) | the Schedule | Sch
32(4) | 2 | Sch:Part2
32(4) | the Schedule | Sch
34 | 3 | Sch:Part3
34 | the Schedule | Sch
34A(2) | (1) | 34A(1)
34A(3) | (1) | 34A(1)
34B(2) | (1) | 34B(1)
34B(3) | (1) | 34B(1)
34B(4) | (1) | 34B(1)
34B(5) | (1) | 34B(1)
40(2) | (1) | 40(1)
41(1) | (2) | 41(2)
41(1) | (8) | 41(8)
41(8)(b) | (4) | 41(4)
41(8)(b) | (5) | 41(5)
48(1)(c) | (a) | 48(1)(a)
48(1)(c) | (b) | 48(1)(b)
48(10) | (2) | 48(2)
48(10) | (3) | 48(3)
48(10) | (4) | 48(4)
48(10) | (5) | 48(5)
48(10) | (6) | 48(6)
48(10) | (8) | 48(8)
48(10) | (9) | 48(9)
48(10) | (1) | 48(1)
48(11) | 8 | 8
66A(2) | (1) | 66A(1)
66A(4) | (3) | 66A(3)
66A(6) | (3) | 66A(3)
73D(2) | (1) | 73D(1)
73D(2)(c) | (b) | 73D(2)(b)
73D(2)(c) | (3) | 73D(3)
73D(2)(d) | (c) | 73D(2)(c)
73D(6) | (5) | 73D(5)
73E(2) | (1) | 73E(1)
73E(2)(g) | (e) | 73E(2)(e)
73E(2)(j) | (h) | 73E(2)(h)
73E(3) | (1) | 73E(1)
73E(3) | (2) | 73E(2)
73E(3)(b) | (2)(e) | 73E(2)(e)
73E(5) | (3) | 73E(3)
73E(5) | (4) | 73E(4)
73E(6) | (3) | 73E(3)
73E(7) | 73D | 73D"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To State Lands Act 1920. -/
noncomputable def toStateLandsAct : Tree Ref := refs% "
34B(5) | 10 | 10"

theorem toStateLandsAct_checked : Checked provisions StateLandsAct.provisions toStateLandsAct .nil :=
  checked StateLandsAct.sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
74(7) | 80 | 80"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
3(13) | (14) | unreadable
9(12) | (13) | unreadable
18(6) | (7) | unreadable
18(6)(d) | (8) | unreadable"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨534, 70, 0, 0, 4⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toStateLandsAct.size + toSupremeCourtOfJudicatureAct.size, 0, 0, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toStateLandsAct_checked
#print axioms toSupremeCourtOfJudicatureAct_checked

end Law.ConveyancingAndLawOfPropertyAct
