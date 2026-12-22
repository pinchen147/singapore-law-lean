/-!
# Lorry hits a bus shelter: up to two years' jail. Carelessly bruises someone: one

Provisions: Road Traffic Act 1961, s 65A(1) and (2); s 65(7)(b), (8)(a) and (8)(b) as replaced by Act 2 of 2025, s 5.

Assumptions: the driver is not also convicted of drink or drug driving; "hurt" means hurt that is not grievous;
the general defence of accident (Penal Code, s 80) is left out.
Jail is in months, fines in whole dollars.
-/
namespace B28_05

inductive History | first | repeated

structure Limit where
  months : Nat
  fine : Nat

/-- s 65A(1): heavy vehicle or bus collides with any building or structure, including a bus shelter. -/
def structureLimit : History → Limit
  | .first => ⟨24, 5000⟩
  | .repeated => ⟨60, 10000⟩

/-- s 65(8)(a) and (b): careless driving that hurts a person. -/
def hurtLimit : History → Limit
  | .first => ⟨12, 2500⟩
  | .repeated => ⟨24, 5000⟩

/-- s 65(7)(b): careless driving that causes grievous hurt, repeat offender. -/
def grievousRepeat : Limit := ⟨48, 10000⟩

/-- Both provisions allow a fine, or jail, or both, up to the limit. -/
def allowed (l : Limit) (months fine : Nat) : Prop := months ≤ l.months ∧ fine ≤ l.fine

theorem shelter_allows_every_hurt_sentence (h : History) (months fine : Nat)
    (a : allowed (hurtLimit h) months fine) : allowed (structureLimit h) months fine := by
  obtain ⟨x, y⟩ := a
  cases h <;> simp only [hurtLimit] at x y <;> constructor <;> simp only [structureLimit] <;> omega

theorem shelter_is_at_least_double (h : History) :
    (structureLimit h).months ≥ 2 * (hurtLimit h).months ∧ (structureLimit h).fine = 2 * (hurtLimit h).fine := by
  cases h <;> decide

theorem repeat_shelter_beats_grievous_hurt :
    (structureLimit .repeated).months = grievousRepeat.months + 12 ∧
    (structureLimit .repeated).fine = grievousRepeat.fine := by decide

#print axioms shelter_allows_every_hurt_sentence
#print axioms shelter_is_at_least_double
#print axioms repeat_shelter_beats_grievous_hurt
end B28_05
