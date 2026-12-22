/-!
# Injured workers, CPF and the bank can outrank each other in a circle

Provisions: Insolvency, Restructuring and Dissolution Act 2018, s 203(1), (4) and (6).

Assumptions: ordinary winding up; no work injury insurance contract (s 203(10)(a)(ii)) and no mere
reconstruction (s 203(10)(a)(i)); the bank's charge is valid and was created as a floating charge, so
the bank is paid from the charged assets before every debt that s 203(6) does not lift above it.
-/
namespace B11_01

/-- The nine preferential classes of s 203(1)(a) to (i), in order. -/
inductive Pref | a | b | c | d | e | f | g | h | i
  deriving DecidableEq

/-- s 203(4): the classes rank in the order in which they are written. -/
def rank : Pref → Nat
  | .a => 1 | .b => 2 | .c => 3 | .d => 4 | .e => 5 | .f => 6 | .g => 7 | .h => 8 | .i => 9

/-- s 203(6): the classes named there, which are lifted above a floating charge. -/
def lifted : List Pref := [.a, .b, .c, .d, .e, .g, .h]

/-- A claimant: a preferential class, or the holder of the floating charge. -/
inductive Claimant | pref (p : Pref) | bank

/-- Who is paid before whom. `Before L x y` takes the list `L` of classes lifted above the charge. -/
def Before (L : List Pref) : Claimant → Claimant → Prop
  | .pref p, .pref q => rank p < rank q
  | .pref p, .bank => p ∈ L
  | .bank, .pref q => q ∉ L
  | .bank, .bank => False

/-- Injury compensation (f) comes before CPF (g), CPF before the bank, the bank before (f). -/
theorem circle :
    Before lifted (.pref .f) (.pref .g) ∧ Before lifted (.pref .g) .bank ∧
    Before lifted .bank (.pref .f) := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [Before, rank, lifted]

/-- So no single order of payment respects all three rules. -/
theorem no_single_ranking :
    ¬ ∃ r : Claimant → Nat, ∀ x y, Before lifted x y → r x < r y := by
  intro ⟨r, h⟩
  have h1 := h _ _ circle.1
  have h2 := h _ _ circle.2.1
  have h3 := h _ _ circle.2.2
  omega

/-- Adding (f) to the s 203(6) list would remove the circle. -/
theorem adding_f_repairs :
    ∃ r : Claimant → Nat, ∀ x y, Before (.f :: lifted) x y → r x < r y := by
  refine ⟨fun x => match x with | .pref .i => 10 | .pref p => rank p | .bank => 9, ?_⟩
  intro x y h
  cases x with
  | pref p => cases y with
    | pref q => cases p <;> cases q <;> simp_all [Before, rank]
    | bank => cases p <;> simp_all [Before, rank, lifted]
  | bank => cases y with
    | pref q => cases q <;> simp_all [Before, lifted]
    | bank => exact h.elim

/-- Payments to the injured worker, CPF and the bank. -/
structure Paid where
  worker : Nat
  cpf : Nat
  bank : Nat
  deriving DecidableEq

/-- Free assets go to (f) then (g); charged assets then meet what is left of (g), then the bank, and
anything over returns to the worker. No other claims. -/
def payOut (free charged worker cpf bank : Nat) : Paid :=
  let w1 := min worker free
  let c1 := min cpf (free - w1)
  let c2 := min (cpf - c1) charged
  let b := min bank (charged - c2)
  ⟨w1 + min (worker - w1) (charged - c2 - b), c1 + c2, b⟩

/-- With no free assets and a bank owed at least the charged assets, the worker gets nothing, while
CPF is paid as far as the charged assets go. -/
theorem worker_gets_nothing (charged worker cpf bank : Nat) (h : charged ≤ bank) :
    (payOut 0 charged worker cpf bank).worker = 0 ∧
    (payOut 0 charged worker cpf bank).cpf = min cpf charged := by
  simp only [payOut]
  omega

/-- $100,000 charged; injury $50,000, CPF $50,000, bank $100,000. Then the same with free assets. -/
theorem example_100k :
    payOut 0 100000 50000 50000 100000 = ⟨0, 50000, 50000⟩ ∧
    payOut 100000 0 50000 50000 0 = ⟨50000, 50000, 0⟩ := by decide

#print axioms circle
#print axioms no_single_ranking
#print axioms adding_f_repairs
#print axioms worker_gets_nothing
#print axioms example_100k

end B11_01
