/-!
# As written, selling a foreign worker lunch is presumed an illegal job kickback

Provisions: Employment of Foreign Manpower Act 1990, s 22A(3) (presumption and its five exceptions).

Assumptions: the payer is a "foreign employee" under the Act and "any sum" is read literally. The
presumption is only a starting point: the receiver may prove the contrary.
-/
namespace B14_03

/-- Why the money was really paid. The first five are paragraphs (a) to (e) of s 22A(3). -/
inductive Reason where
  | employerCost        -- (a)
  | prescribedRecovery  -- (b)
  | employmentActDeduction -- (c)
  | contractDeduction   -- (d)
  | agencyFee           -- (e)
  | meal
  | rent
  | jobKickback
deriving DecidableEq

/-- The five exceptions listed in s 22A(3)(a) to (e). -/
def listed : List Reason :=
  [.employerCost, .prescribedRecovery, .employmentActDeduction, .contractDeduction, .agencyFee]

structure Payment where
  payerIsForeignEmployee : Bool
  cents : Nat
  reason : Reason

/-- s 22A(3): any sum received from a foreign employee, not being one of the listed items. -/
def Presumed (p : Payment) : Prop :=
  p.payerIsForeignEmployee = true ∧ p.cents > 0 ∧ p.reason ∉ listed

/-- s 22A(3) "until the contrary is proved": treated as a kickback unless rebutted. -/
def TreatedAsKickback (p : Payment) (contraryProved : Bool) : Prop :=
  Presumed p ∧ contraryProved = false

/-- A meal of any price sold to a foreign employee starts out presumed to be a kickback. -/
theorem every_meal_presumed (c : Nat) (h : c > 0) : Presumed ⟨true, c, .meal⟩ := by
  have a : Reason.meal ∉ listed := by decide
  exact ⟨rfl, h, a⟩

/-- The presumption cannot tell a meal from a real kickback of the same amount. -/
theorem meal_same_as_kickback (w : Bool) (c : Nat) :
    Presumed ⟨w, c, .meal⟩ ↔ Presumed ⟨w, c, .jobKickback⟩ := by
  have a : Reason.meal ∉ listed := by decide
  have b : Reason.jobKickback ∉ listed := by decide
  simp only [Presumed]
  exact ⟨fun h => ⟨h.1, h.2.1, b⟩, fun h => ⟨h.1, h.2.1, a⟩⟩

/-- The same sale to anyone who is not a foreign employee is never presumed. -/
theorem other_customers_never (c : Nat) (r : Reason) : ¬ Presumed ⟨false, c, r⟩ := by
  simp [Presumed]

/-- Proving the innocent reason always ends it. -/
theorem proof_rebuts (p : Payment) : ¬ TreatedAsKickback p true := by
  simp [TreatedAsKickback]

#print axioms every_meal_presumed
#print axioms meal_same_as_kickback
#print axioms other_customers_never
#print axioms proof_rebuts
end B14_03
