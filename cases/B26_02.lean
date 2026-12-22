/-!
# Hiring a 15-year-old sailor: half the maximum fine of giving a 16-year-old night work

Merchant Shipping (Maritime Labour Convention) Act 2014, ss 2(1), 5, 18, 19.

Assumptions: a ship and a seafarer covered by the Act; no approval for night work under s 18(2);
only maximum fines under this Act are compared; one charge under each section breached. Whole dollars.
-/
namespace B26_02

/-- What the person is made to do on board. -/
structure Job where
  age : Nat
  night : Bool      -- work between 9 p.m. and 6 a.m., s 18(4)
  hazardous : Bool  -- work listed in s 19(3), such as entry into boilers

/-- s 2(1): a "young seafarer" is 16 or above and below 18. -/
def young (age : Nat) : Prop := 16 ≤ age ∧ age < 18
instance (a : Nat) : Decidable (young a) := by unfold young; infer_instance

/-- s 5(2): employing a person below 16. -/
def fine5 (j : Job) : Nat := if j.age < 16 then 5000 else 0
/-- s 18(3): night work by a young seafarer. -/
def fine18 (j : Job) : Nat := if young j.age ∧ j.night = true then 10000 else 0
/-- s 19(2): hazardous work by a young seafarer. -/
def fine19 (j : Job) : Nat := if young j.age ∧ j.hazardous = true then 10000 else 0
/-- Highest total of fines across the three sections. -/
def total (j : Job) : Nat := fine5 j + fine18 j + fine19 j

/-- Below 16, the hour and the danger of the work add nothing: the total is always $5,000. -/
theorem under16_flat (j : Job) (h : j.age < 16) : total j = 5000 := by
  have hy : ¬ young j.age := by unfold young; omega
  simp [total, fine5, fine18, fine19, h, hy]

/-- No one is protected both by the minimum age rule and by the night or hazardous work rules. -/
theorem no_overlap (j : Job) (h : 0 < fine5 j) : fine18 j = 0 ∧ fine19 j = 0 := by
  have h16 : j.age < 16 := by
    unfold fine5 at h
    split at h
    · assumption
    · omega
  have hy : ¬ young j.age := by unfold young; omega
  simp [fine18, fine19, hy]

/-- For any child under 16 and any 16 or 17-year-old in the same night job, the child's case is
capped at no more than half. -/
theorem child_at_most_half (c y : Job) (hc : c.age < 16) (hy : young y.age) (hn : y.night = true) :
    2 * total c ≤ total y := by
  rw [under16_flat c hc]
  simp only [total, fine18, hy, hn, and_self, ite_true]
  omega

/-- Boiler work at 2 a.m.: $5,000 at age 15, $20,000 at age 16. -/
theorem example_boiler : total ⟨15, true, true⟩ = 5000 ∧ total ⟨16, true, true⟩ = 20000 := by decide

#print axioms under16_flat
#print axioms no_overlap
#print axioms child_at_most_half
#print axioms example_boiler
end B26_02
