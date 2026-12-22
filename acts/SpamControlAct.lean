import Law
import Tables.SpamControlAct
import Tables.InfoCommunicationsMediaDevelopmentAuthorityAct
/-! Spam Control Act 2007. 2020 Revised Edition. 77 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SpamControlAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 7(3) | 7(3)
Sch1 | 17 | 17
Sch1:2 | 1 | Sch1:1
Sch2 | 11 | 11
Sch2 | 17 | 17
Sch2:2(1) | (2) | Sch2:2(2)
Sch2:2(1) | (3) | Sch2:2(3)
Sch2:2(4) | (1)(b) | Sch2:2(1)(b)
Sch2:2(5) | (1) | Sch2:2(1)
Sch2:2(5) | (2) | Sch2:2(2)
Sch2:2(5) | (3) | Sch2:2(3)
Sch2:2(6) | (1) | Sch2:2(1)
Sch2:2(6) | (2) | Sch2:2(2)
Sch2:2(6) | (3) | Sch2:2(3)
Sch2:2(9) | (1) | Sch2:2(1)
Sch2:2(9) | (7) | Sch2:2(7)
Sch2:3(1) | (3) | Sch2:3(3)
Sch2:3(2) | (1) | Sch2:3(1)
Sch2:3(3) | (1) | Sch2:3(1)
3(2) | (d) | 3(1)(d)
3(2) | (l) | 3(1)(l)
3(2) | (1) | 3(1)
3(3)(a) | (f) | 3(1)(f)
3(3)(a) | (i) | 3(1)(i)
3(3)(a) | (1) | 3(1)
3(3)(b) | (l) | 3(1)(l)
3(3)(b) | (1) | 3(1)
3(3)(c) | (m) | 3(1)(m)
3(3)(c) | (n) | 3(1)(n)
3(3)(c) | (o) | 3(1)(o)
3(3)(c) | (1) | 3(1)
3(4) | (5) | 3(5)
3(5) | (4) | 3(4)
4(1) | (3) | 4(3)
4(2) | (1) | 4(1)
4A(b) | (b) | 4A(b)
5(2) | (1) | 5(1)
5(3) | (1) | 5(1)
6(2) | (1)(a) | 6(1)(a)
6(2) | (b) | 6(1)(b)
6(2) | (c) | 6(1)(c)
7(2) | (1) | 7(1)
7(3) | (1) | 7(1)
7(3) | First | Sch1
8(1) | (2) | 8(2)
11 | Second | Sch2
12(1)(a) | 9 | 9
12(1)(a) | 11 | 11
12(1)(b) | 9 | 9
12(1)(b) | 11 | 11
12(1)(c) | 9 | 9
12(1)(c) | 11 | 11
12(1)(d) | 9 | 9
12(1)(d) | 11 | 11
12(2) | (1) | 12(1)
12(2) | 9 | 9
13(1) | 9 | 9
13(1) | 11 | 11
13(1)(b) | 12(1) | 12(1)
14(1) | 13(1) | 13(1)
14(1)(c) | (3) | 14(3)
14(2) | (b) | 14(1)(b)
14(2) | (c) | 14(1)(c)
14(2) | (1) | 14(1)
14(3) | 13(1) | 13(1)
14(3)(a) | 13(1) | 13(1)
14(3)(b)(i) | 13(1) | 13(1)
14(4) | (3)(b) | 14(3)(b)
14(4)(a) | 9 | 9
14(4)(a) | 11 | 11
14(4)(a) | 12(1) | 12(1)
14(4)(b) | 13(1) | 13(1)
14(5) | 13(1) | 13(1)
15 | 14 | 14
16(2) | (1) | 16(1)
17(2) | (1) | 17(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Info-Communications Media Development Authority Act 2016. -/
noncomputable def toInfoCommunicationsMediaDevelopmentAuthorityAct : Tree Ref := refs% "
2(b) | 3 | 3"

theorem toInfoCommunicationsMediaDevelopmentAuthorityAct_checked : Checked provisions InfoCommunicationsMediaDevelopmentAuthorityAct.provisions toInfoCommunicationsMediaDevelopmentAuthorityAct .nil :=
  checked InfoCommunicationsMediaDevelopmentAuthorityAct.sorted (by decide +kernel)

def counts : Counts := ⟨158, 77, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInfoCommunicationsMediaDevelopmentAuthorityAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInfoCommunicationsMediaDevelopmentAuthorityAct_checked

end Law.SpamControlAct
