/-!
# Careless tax returns can mean prison; filing nothing for years means fines

Provisions: Income Tax Act 1947, ss 94A(3) and 95(2).

Assumptions: maximum sentences are compared; the non-filer used no fraud or contrivance (s 96A) and has no
earlier conviction for the same year (s 94A(2)). Prison for not paying a fine is kept apart from prison
imposed as the sentence. Whole dollars and months.
-/
namespace B03_06

structure Maximum where
  penalty : Nat          -- fixed by reference to tax
  fine : Nat
  prison : Nat           -- months, imposed as the sentence itself

/-- s 95(2): double the tax undercharged, and a fine up to $5,000 or prison up to 3 years or both. -/
def carelessReturn (undercharged : Nat) : Maximum := ⟨2 * undercharged, 5000, 36⟩

/-- s 94A(3): double the tax assessed and a fine up to $5,000. Prison only in default of payment. -/
def noReturnTwoYears (assessed : Nat) : Maximum := ⟨2 * assessed, 5000, 0⟩

/-- s 94A(3)(b): prison in default of payment, months. -/
def noReturnDefaultPrison : Nat := 6

/-- However little tax the careless filer missed and however much the non-filer hid by silence, only the
careless filer can be sentenced to prison, for longer than the non-filer risks by refusing to pay. -/
theorem prison_ignores_the_tax_at_stake (undercharged assessed : Nat) :
    (noReturnTwoYears assessed).prison + noReturnDefaultPrison
      < (carelessReturn undercharged).prison := by
  simp [noReturnTwoYears, carelessReturn, noReturnDefaultPrison]

/-- When the non-filer had more tax at stake, the money and the prison terms point in opposite ways. -/
theorem money_and_prison_disagree (undercharged assessed : Nat) (h : undercharged < assessed) :
    (carelessReturn undercharged).penalty < (noReturnTwoYears assessed).penalty ∧
    (noReturnTwoYears assessed).prison < (carelessReturn undercharged).prison := by
  simp [noReturnTwoYears, carelessReturn]; omega

/-- Ben undercharges $100: $200, $5,000, 36 months. Carl files nothing on $20,000: $40,000, $5,000, none. -/
theorem example_ben_and_carl :
    carelessReturn 100 = ⟨200, 5000, 36⟩ ∧ noReturnTwoYears 20000 = ⟨40000, 5000, 0⟩ := by
  simp [noReturnTwoYears, carelessReturn]

#print axioms prison_ignores_the_tax_at_stake
#print axioms money_and_prison_disagree
#print axioms example_ben_and_carl
end B03_06
