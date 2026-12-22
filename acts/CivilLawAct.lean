import Law
import Tables.CivilLawAct
import Tables.LimitedPartnershipsAct
import Tables.CommonGamingHousesAct
import Tables.BettingAct
import Tables.RemoteGamblingAct
import Tables.PrivateLotteriesAct
import Tables.ContributoryNegligenceAndPersonalInjuriesAct
/-! Civil Law Act 1909. 2020 Revised Edition. 130 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CivilLawAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 36 | 36
Sch:1 | 35 | 35
4(4) | (3) | 4(3)
4(4) | (3) | 4(3)
5(3) | (1) | 5(1)
5(3) | (2) | 5(2)
5(3A) | (1) | 5(1)
5(3A) | (2) | 5(2)
5(3B) | (3A)(a) | 5(3A)(a)
5(3C) | (3A)(a) | 5(3A)(a)
5(3D) | (3A)(b) | 5(3A)(b)
5(3DA) | (3A)(ba) | 5(3A)(ba)
5(3E) | (3A) | 5(3A)
5(3E)(c) | (a) | 5(3E)(a)
5(3E)(c) | (b) | 5(3E)(b)
5(5) | (4) | 5(4)
5(6) | (1) | 5(1)
5(6) | (2) | 5(2)
5A(2) | 5B | 5B
5B(3) | (8) | 5B(8)
5B(4)(b) | (3) | 5B(3)
5B(5) | (4) | 5B(4)
5B(7) | (4) | 5B(4)
5B(9) | (8) | 5B(8)
5B(10) | (4) | 5B(4)
5B(10) | (4) | 5B(4)
9(2) | (1) | 9(1)
9(3)(b) | (a) | 9(1)(a)
9(3)(b) | (b) | 9(1)(b)
9(3)(b) | (1) | 9(1)
9(3)(c) | (a) | 9(1)(a)
9(3)(c) | (b) | 9(1)(b)
9(3)(c) | (1) | 9(1)
10(2) | (1) | 10(1)
10(3) | (1) | 10(1)
10(5) | 20 | 20
10(5) | (1) | 10(1)
11(2) | (1) | 11(1)
15(1) | (2) | 15(2)
15(1) | (5) | 15(5)
15(2) | (1) | 15(1)
15(3) | (1) | 15(1)
16(1) | (3) | 16(3)
16(1) | 15 | 15
16(2) | (3) | 16(3)
16(3)(c) | 15 | 15
19(1) | 15 | 15
19(1) | 16 | 16
19(1) | 17 | 17
19(1) | 18 | 18
19(2) | 15 | 15
19(2) | 16 | 16
19(2) | 17 | 17
19(2) | 18 | 18
19(3) | 15 | 15
19(3) | 16 | 16
19(3) | 17 | 17
19(3) | 18 | 18
19(3)(a) | 20 | 20
19(3)(b) | 15(5) | 15(5)
19(4) | 15 | 15
19(4) | 16 | 16
19(4) | 17 | 17
19(4) | 18 | 18
19(5) | 15 | 15
19(6) | 15 | 15
19(6) | 15 | 15
19(6) | 16 | 16
19(6) | 17 | 17
19(6) | 18 | 18
19(6) | 15 | 15
19(6) | 16 | 16
19(6) | 17 | 17
19(6) | 18 | 18
19(6)(b) | 15 | 15
19(6)(b) | 16 | 16
19(6)(b) | 17 | 17
19(6)(b) | 18 | 18
19(6)(b) | 15 | 15
19(6)(b) | 16 | 16
19(6)(b) | 17 | 17
19(6)(b) | 18 | 18
20(2) | 21(2) | 21(2)
20(2) | 21 | 21
20(2) | 22 | 22
20(9) | (8) | 20(8)
20(9)(b) | (a) | 20(9)(a)
20(10) | (9)(a) | 20(9)(a)
21(1) | 20 | 20
21(2)(b) | (a) | 21(2)(a)
21(2)(c) | (a) | 21(2)(a)
21(2)(c) | (b) | 21(2)(b)
21(2)(d) | (a) | 21(2)(a)
21(2)(d) | (b) | 21(2)(b)
21(2)(d) | (c) | 21(2)(c)
21(4) | (6) | 21(6)
21(6) | (4) | 21(4)
22(1) | 20 | 20
22(1A) | (1) | 22(1)
22(2) | (1) | 22(1)
22(3) | 20 | 20
22(3A) | 20 | 20
25(2) | (1) | 25(1)
27(2) | (1) | 27(1)
27(3) | (1) | 27(1)
27(4) | (3) | 27(3)
27(5) | (3) | 27(3)
31(2) | (4) | 31(4)
31(3) | (2) | 31(2)
31(3) | (4) | 31(4)
31(4) | (2) | 31(2)
31(4) | (3) | 31(3)
33(1) | 32 | 32
35(2) | (1) | 35(1)
35(3) | (1) | 35(1)
35(4) | (1) | 35(1)
35(5) | (1) | 35(1)
36(1)(a) | the Schedule | Sch
36(2) | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Limited Partnerships Act 2008. -/
noncomputable def toLimitedPartnershipsAct : Tree Ref := refs% "
Sch:5(b) | 39(2) | 39(2)"

theorem toLimitedPartnershipsAct_checked : Checked provisions LimitedPartnershipsAct.provisions toLimitedPartnershipsAct .nil :=
  checked LimitedPartnershipsAct.sorted (by decide +kernel)

/-- To Common Gaming Houses Act 1961. -/
noncomputable def toCommonGamingHousesAct : Tree Ref := refs% "
5(3A)(a) | 24 | 24
5(3B) | 24 | 24"

theorem toCommonGamingHousesAct_checked : Checked provisions CommonGamingHousesAct.provisions toCommonGamingHousesAct .nil :=
  checked CommonGamingHousesAct.sorted (by decide +kernel)

/-- To Betting Act 1960. -/
noncomputable def toBettingAct : Tree Ref := refs% "
5(3A)(b) | 22 | 22
5(3D) | 22 | 22"

theorem toBettingAct_checked : Checked provisions BettingAct.provisions toBettingAct .nil :=
  checked BettingAct.sorted (by decide +kernel)

/-- To Remote Gambling Act 2014. -/
noncomputable def toRemoteGamblingAct : Tree Ref := refs% "
5(3A)(ba)(ii) | 40 | 40
5(3A)(ba)(ii) | 10 | 10
5(3A)(ba)(ii) | 11 | 11
5(3DA) | 40 | 40"

theorem toRemoteGamblingAct_checked : Checked provisions RemoteGamblingAct.provisions toRemoteGamblingAct .nil :=
  checked RemoteGamblingAct.sorted (by decide +kernel)

/-- To Private Lotteries Act 2011. -/
noncomputable def toPrivateLotteriesAct : Tree Ref := refs% "
5(3A)(d) | 8 | 8"

theorem toPrivateLotteriesAct_checked : Checked provisions PrivateLotteriesAct.provisions toPrivateLotteriesAct .nil :=
  checked PrivateLotteriesAct.sorted (by decide +kernel)

/-- To Contributory Negligence and Personal Injuries Act 1953. -/
noncomputable def toContributoryNegligenceAndPersonalInjuriesAct : Tree Ref := refs% "
16(3)(b) | 3 | 3"

theorem toContributoryNegligenceAndPersonalInjuriesAct_checked : Checked provisions ContributoryNegligenceAndPersonalInjuriesAct.provisions toContributoryNegligenceAndPersonalInjuriesAct .nil :=
  checked ContributoryNegligenceAndPersonalInjuriesAct.sorted (by decide +kernel)

def counts : Counts := ⟨332, 130, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toLimitedPartnershipsAct.size + toCommonGamingHousesAct.size + toBettingAct.size + toRemoteGamblingAct.size + toPrivateLotteriesAct.size + toContributoryNegligenceAndPersonalInjuriesAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toLimitedPartnershipsAct_checked
#print axioms toCommonGamingHousesAct_checked
#print axioms toBettingAct_checked
#print axioms toRemoteGamblingAct_checked
#print axioms toPrivateLotteriesAct_checked
#print axioms toContributoryNegligenceAndPersonalInjuriesAct_checked

end Law.CivilLawAct
