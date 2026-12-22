/-!
# The safety examiner who fakes a report has the lowest ceiling

Provisions: Active Mobility Act 2017, s 35B(4) (designated examiner), s 23H(2) (competency certificate),
s 35(2)(a) (altering a device so that it breaks the rules).

Assumptions: all are individuals; only these three offences are compared, not s 57 or the Penal Code.
Statutory maximums in dollars and months.
-/
namespace B22_05

inductive Wrong where
  /-- signs a report on a device never examined -/
  | fakeReport
  /-- alters a rider's certificate to deceive -/
  | fakeCertificate
  /-- alters a device to be non-compliant -/
  | alterDevice
deriving DecidableEq

/-- (fine, months). The flag is "repeat offender"; s 23H has no higher tier. -/
def ceiling : Wrong → Bool → Nat × Nat
  | .fakeReport, false => (1000, 3)
  | .fakeReport, true => (2000, 6)
  | .fakeCertificate, _ => (5000, 12)
  | .alterDevice, false => (20000, 24)
  | .alterDevice, true => (40000, 48)

/-- Even a repeat-offending examiner faces less than anyone else does the first time, in fine and in jail. -/
theorem examiner_always_lowest (w : Wrong) (examinerRepeat otherRepeat : Bool) (h : w ≠ .fakeReport) :
    (ceiling .fakeReport examinerRepeat).1 < (ceiling w otherRepeat).1 ∧
    (ceiling .fakeReport examinerRepeat).2 < (ceiling w otherRepeat).2 := by
  cases w <;> cases examinerRepeat <;> cases otherRepeat <;> first | exact absurd rfl h | decide

/-- First offence: one fifth of the rider's fine and one twentieth of the mechanic's. -/
theorem example_numbers :
    5 * (ceiling .fakeReport false).1 = (ceiling .fakeCertificate false).1 ∧
    20 * (ceiling .fakeReport false).1 = (ceiling .alterDevice false).1 := by decide

#print axioms examiner_always_lowest
#print axioms example_numbers
end B22_05
