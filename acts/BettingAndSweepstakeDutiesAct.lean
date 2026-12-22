import Law
import Tables.BettingAndSweepstakeDutiesAct
import Tables.RemoteGamblingAct
import Tables.BettingAct
import Tables.CommonGamingHousesAct
/-! Betting and Sweepstake Duties Act 1950. 2020 Revised Edition. 19 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.BettingAndSweepstakeDutiesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3(3) | 4 | 4
6(1) | 3 | 3
6(1) | 4 | 4
6(2) | (1)(b) | 6(1)(b)
6(3) | (1)(b) | 6(1)(b)
7 | 3(1) | 3(1)
7 | (2) | 3(2)
7 | 4(1) | 4(1)
9 | 3(2) | 3(2)
10(1) | 6(2) | 6(2)
10(1) | 6 | 6
10(2) | 6 | 6
11(1)(a) | 10(1) | 10(1)
11(1)(b) | 10(2) | 10(2)
12(1) | (3) | 12(3)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Remote Gambling Act 2014. -/
noncomputable def toRemoteGamblingAct : Tree Ref := refs% "
2 | 10 | 10
2 | 11 | 11"

theorem toRemoteGamblingAct_checked : Checked provisions RemoteGamblingAct.provisions toRemoteGamblingAct .nil :=
  checked RemoteGamblingAct.sorted (by decide +kernel)

/-- To Betting Act 1960. -/
noncomputable def toBettingAct : Tree Ref := refs% "
2 | 22(1) | 22(1)"

theorem toBettingAct_checked : Checked provisions BettingAct.provisions toBettingAct .nil :=
  checked BettingAct.sorted (by decide +kernel)

/-- To Common Gaming Houses Act 1961. -/
noncomputable def toCommonGamingHousesAct : Tree Ref := refs% "
2 | 24(1) | 24(1)"

theorem toCommonGamingHousesAct_checked : Checked provisions CommonGamingHousesAct.provisions toCommonGamingHousesAct .nil :=
  checked CommonGamingHousesAct.sorted (by decide +kernel)

def counts : Counts := ⟨48, 19, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toRemoteGamblingAct.size + toBettingAct.size + toCommonGamingHousesAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toRemoteGamblingAct_checked
#print axioms toBettingAct_checked
#print axioms toCommonGamingHousesAct_checked

end Law.BettingAndSweepstakeDutiesAct
