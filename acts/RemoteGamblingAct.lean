import Law
import Tables.RemoteGamblingAct
import Tables.InfoCommunicationsMediaDevelopmentAuthorityAct
import Tables.TelecommunicationsAct
import Tables.LimitedLiabilityPartnershipsAct
/-! Remote Gambling Act 2014. 2020 Revised Edition. 208 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.RemoteGamblingAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 32 | 32
2 | 26(1) | 26(1)
3(2) | (1) | 3(1)
5(6) | (4) | 5(4)
5(6) | (5) | 5(5)
5(7) | 9(1) | 9(1)
5(7) | (2) | 9(2)
5(8)(b) | (a) | 5(8)(a)
5(10) | (9)(c) | 5(9)(c)
6(5) | (1)(d) | 6(1)(d)
8(1)(b)(ii) | 40 | 40
8(1)(b)(ii) | 10 | 10
8(1)(b)(ii) | 11 | 11
8(2) | (1) | 8(1)
8(2)(b) | (1) | 8(1)
8(3) | (1) | 8(1)
9(1)(e) | (a) | 9(1)(a)
9(1)(e) | (b) | 9(1)(b)
9(1)(e) | (c) | 9(1)(c)
9(1)(e) | (d) | 9(1)(d)
9(1)(e) | 8 | 8
9(2)(e) | (a) | 9(2)(a)
9(2)(e) | (b) | 9(2)(b)
9(2)(e) | (c) | 9(2)(c)
9(2)(e) | (d) | 9(2)(d)
9(3) | (1) | 9(1)
9(3) | 8 | 8
9(4) | (1) | 9(1)
9(4) | (2) | 9(2)
9(4) | (1) | 9(1)
9(4) | (2) | 9(2)
9(5) | (1) | 9(1)
9(5) | (2) | 9(2)
9(6) | (1) | 9(1)
9(6) | (2) | 9(2)
10(2) | (1) | 10(1)
10(3) | (2) | 10(2)
10(4) | (3)(e) | 10(3)(e)
10(5) | (1) | 10(1)
11(2) | (1) | 11(1)
11(3) | (1) | 11(1)
12(1)(h) | (a) | 12(1)(a)
12(1)(h) | (b) | 12(1)(b)
12(1)(h) | (c) | 12(1)(c)
12(1)(h) | (d) | 12(1)(d)
12(1)(h) | (e) | 12(1)(e)
12(1)(h) | (f) | 12(1)(f)
12(1)(h) | (g) | 12(1)(g)
12(2) | (1) | 12(1)
12(2)(a) | (1)(a) | 12(1)(a)
12(2)(a) | (b) | 12(1)(b)
12(2)(a) | (c) | 12(1)(c)
12(2)(a) | (d) | 12(1)(d)
12(2)(a) | (e) | 12(1)(e)
12(2)(a) | (f) | 12(1)(f)
12(2)(a) | (g) | 12(1)(g)
12(2)(a) | (h) | 12(1)(h)
12(3) | (1) | 12(1)
12(4) | (1) | 12(1)
13(2) | (1) | 13(1)
13(3) | (1) | 13(1)
13(4) | (1) | 13(1)
13(5) | (1) | 13(1)
14 | 12(1) | 12(1)
14 | 13(1) | 13(1)
15(4) | 2 | Part2
16(1) | 15(1) | 15(1)
16(2) | 15(1) | 15(1)
16(3) | 15(1) | 15(1)
17(3) | 2 | Part2
18 | 17(1) | 17(1)
19 | 20(1) | 20(1)
19(c)(ii) | 21(1)(b) | 21(1)(b)
19(c)(ii) | (3) | 21(3)
19(c)(ii) | 8 | 8
19(c)(ii) | 9 | 9
19(c)(ii) | 10 | 10
19(c)(ii) | 11 | 11
20(1)(a) | 10 | 10
20(1)(a) | 11 | 11
20(1)(b) | 8 | 8
20(1)(c) | 13 | 13
20(1)(d) | 15 | 15
20(1)(e) | 17 | 17
20(1)(e) | (2) | 20(2)
20(2)(a)(i) | 8 | 8
20(2)(a)(i) | 9 | 9
20(2)(a)(i) | 10 | 10
20(2)(a)(i) | 11 | 11
20(2)(a)(i) | 13 | 13
20(2)(a)(ii) | 15 | 15
20(2)(a)(ii) | 17 | 17
20(2)(b) | 8 | 8
20(2)(b) | 9 | 9
20(2)(b) | 10 | 10
20(2)(b) | 11 | 11
20(2)(b) | 13 | 13
20(3) | (2) | 20(2)
20(4) | (1)(c) | 20(1)(c)
20(4) | (d) | 20(1)(d)
20(4) | (e) | 20(1)(e)
20(4)(a)(i) | 13 | 13
20(4)(a)(ii) | 15 | 15
20(4)(a)(iii) | 17 | 17
20(4)(b) | (a) | 20(4)(a)
20(4)(b) | (a)(i) | 20(4)(a)(i)
20(4)(b) | (ii) | 20(4)(a)(ii)
20(4)(b) | (iii) | 20(4)(a)(iii)
21(1) | (4) | 21(4)
21(3) | (1)(a) | 21(1)(a)
21(4) | (1) | 21(1)
21(4)(a) | 8 | 8
21(4)(a) | 9 | 9
21(4)(a) | 10 | 10
21(4)(a) | 11 | 11
21(4)(a) | 17 | 17
21(5) | (4) | 21(4)
22(1) | 20(1) | 20(1)
22(1) | 21(1)(a) | 21(1)(a)
22(1) | 21(1)(b) | 21(1)(b)
22(1)(b) | 21(2)(a) | 21(2)(a)
22(1)(b) | (b) | 21(2)(b)
22(1)(b) | (c) | 21(2)(c)
22(2) | (1)(a) | 22(1)(a)
22(2) | (b) | 22(1)(b)
22(4) | (5) | 22(5)
22(4) | (2)(b) | 22(2)(b)
22(5) | (4) | 22(4)
22(5) | 20(2) | 20(2)
22(5) | 21(4) | 21(4)
22(6)(c)(i) | 10 | 10
22(6)(c)(i) | 11 | 11
22(6)(c)(ii) | 8 | 8
22(6)(c)(iii) | 13 | 13
22(6)(c)(iv) | 15 | 15
22(6)(c)(v) | 17 | 17
22(7) | (4) | 22(4)
22(7) | (6) | 22(6)
22(7) | (1) | 22(1)
22(8) | (4) | 22(4)
22(8) | (6) | 22(6)
22(8) | (1) | 22(1)
22(9) | (4) | 22(4)
22(9) | (6) | 22(6)
22(9) | (1) | 22(1)
23(1) | 22 | 22
23(1)(c) | 22(7) | 22(7)
23(1)(c) | (8) | 22(8)
23(1)(c) | (9) | 22(9)
23(3)(a) | (2) | 23(2)
23(3)(b) | 22 | 22
23(5) | (4) | 23(4)
24(1) | 23 | 23
24(2) | (1) | 24(1)
26(4) | (3) | 26(3)
28(4) | (3)(b) | 28(3)(b)
28(5)(a) | (4)(a) | 28(4)(a)
28(5)(b) | (4)(b) | 28(4)(b)
28(5)(c) | (3)(b) | 28(3)(b)
28(5)(c) | (3) | 28(3)
29(2) | (1) | 29(1)
29(4) | (1) | 29(1)
30(1) | (2) | 30(2)
30(1)(b) | 29 | 29
30(1)(b) | 30(2)(d) | 30(2)(d)
30(2) | (1) | 30(1)
30(2)(c)(i) | (1)(a) | 30(1)(a)
30(2)(c)(i) | (b) | 30(1)(b)
30(3) | (7) | 30(7)
30(3) | (8) | 30(8)
30(4) | (3)(c) | 30(3)(c)
30(5) | (4) | 30(4)
30(7) | (6) | 30(6)
30(8) | (4) | 30(4)
30(8) | (7) | 30(7)
30(10) | (4) | 30(4)
30(10) | (7) | 30(7)
31(1) | (2) | 31(2)
31(1)(a) | 23 | 23
31(1)(b) | 24(1) | 24(1)
31(1)(c) | 5 | Part5
31(1)(c) | 23 | 23
31(1)(c) | 24(1) | 24(1)
31(1)(c) | 5 | Part5
31(2) | (1) | 31(1)
33(1) | 5 | Part5
33(1)(d)(i) | 30 | 30
33(1)(d)(ii) | 30 | 30
33(4) | (1)(c) | 33(1)(c)
33(5)(a) | (1) | 33(1)
34(1)(b) | 5 | Part5
34(1)(b) | 30 | 30
34(2) | (1) | 34(1)
34(2)(d) | (c) | 34(2)(c)
34(3) | (1) | 34(1)
34(3) | (2) | 34(2)
34(3) | 33(1)(b) | 33(1)(b)
34(4) | (3) | 34(3)
34(4) | (2) | 34(2)
34(4) | 33(1)(b) | 33(1)(b)
35(2) | (1) | 35(1)
35(6) | 41 | 41
37 | 8 | 8
38(5) | (1) | 38(1)
39(b) | 24(3)(b) | 24(3)(b)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Info-Communications Media Development Authority Act 2016. -/
noncomputable def toInfoCommunicationsMediaDevelopmentAuthorityAct : Tree Ref := refs% "
2(b) | 3 | 3"

theorem toInfoCommunicationsMediaDevelopmentAuthorityAct_checked : Checked provisions InfoCommunicationsMediaDevelopmentAuthorityAct.provisions toInfoCommunicationsMediaDevelopmentAuthorityAct .nil :=
  checked InfoCommunicationsMediaDevelopmentAuthorityAct.sorted (by decide +kernel)

/-- To Telecommunications Act 1999. -/
noncomputable def toTelecommunicationsAct : Tree Ref := refs% "
19(a) | 5 | 5"

theorem toTelecommunicationsAct_checked : Checked provisions TelecommunicationsAct.provisions toTelecommunicationsAct .nil :=
  checked TelecommunicationsAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
35(5) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

def counts : Counts := ⟨512, 208, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInfoCommunicationsMediaDevelopmentAuthorityAct.size + toTelecommunicationsAct.size + toLimitedLiabilityPartnershipsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInfoCommunicationsMediaDevelopmentAuthorityAct_checked
#print axioms toTelecommunicationsAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.RemoteGamblingAct
