/-!
# On hiring and firing, 1% of a newspaper company's shares outvotes the other 99%

Provisions: Newspaper and Printing Presses Act 1974, s 10(4), (10), (11).

Assumptions: all shares have equal value, so 1% of the capital is 1% of the shares; an ordinary share has one vote;
all management shares vote the same way. `m` is management shares and `o` is ordinary shares.
-/
namespace B27_02

/-- Section 10(4): management shares are 1% or more of the issued capital. -/
def Compliant (m o : Nat) : Prop := 0 < m ∧ m + o ≤ 100 * m

inductive Resolution
  | directorOrStaff -- appointing or dismissing a director or any member of the staff
  | other

/-- Section 10(11): 200 votes a share on appointments and dismissals, otherwise the same as an ordinary share. -/
def votesPerManagementShare : Resolution → Nat
  | .directorOrStaff => 200
  | .other => 1

def managementVotes (r : Resolution) (m : Nat) : Nat := votesPerManagementShare r * m

/-- Management shares outvote ordinary shares on appointing or dismissing directors or staff. -/
theorem management_always_wins (m o : Nat) (h : Compliant m o) :
    o < managementVotes .directorOrStaff m := by
  unfold Compliant at h; simp only [managementVotes, votesPerManagementShare]; omega

/-- On those resolutions management shares carry more than two-thirds of the votes. -/
theorem always_over_two_thirds (m o : Nat) (h : Compliant m o) :
    2 * (managementVotes .directorOrStaff m + o) < 3 * managementVotes .directorOrStaff m := by
  unfold Compliant at h; simp only [managementVotes, votesPerManagementShare]; omega

/-- The exact break-even: management wins when it holds more than 1 share in 201. -/
theorem break_even (m o : Nat) :
    o < managementVotes .directorOrStaff m ↔ m + o < 201 * m := by
  simp only [managementVotes, votesPerManagementShare]; omega

/-- With 1 management share and 99 ordinary: 200 votes to 99 on appointments or dismissals, 1 vote to 99 on anything else. -/
theorem hundred_shares : Compliant 1 99 ∧ managementVotes .directorOrStaff 1 = 200 ∧
    managementVotes .other 1 = 1 := by
  unfold Compliant; decide

#print axioms management_always_wins
#print axioms always_over_two_thirds
#print axioms break_even
#print axioms hundred_shares

end B27_02
