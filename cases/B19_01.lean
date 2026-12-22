/-!
# A baby born abroad can miss citizenship by descent because both parents are Singaporean

Provisions: Constitution, Art 122(1)(b), (2) and (3); Third Schedule, para 15(1).

Assumptions: born abroad after the 2004 amendment started; Art 124 (later registration at the
Government's discretion) is left out; not adopted.
-/
namespace B19_01

inductive Status where
  | foreigner | birth | descent | registration | naturalisation
  deriving DecidableEq

structure Parent where
  status : Status
  /-- meets the residence test of Art 122(3) -/
  resided : Bool

structure Baby where
  mother : Parent
  father : Parent
  legitimate : Bool
  /-- birth registered in time, Art 122(2)(a) -/
  registered : Bool
  /-- the birth country gives citizenship because of birth there -/
  soil : Bool

/-- Third Schedule para 15(1): for an illegitimate person, "father" is read as the mother. -/
def fatherInLaw (b : Baby) : Parent := if b.legitimate then b.father else b.mother

/-- Art 122(1)(b): a citizen by birth, registration or descent. -/
def Passes (p : Parent) : Prop :=
  p.status = .birth ∨ p.status = .registration ∨ p.status = .descent

/-- Art 122(3): a parent who is a citizen by descent must meet the residence test. -/
def ResidenceOk (p : Parent) : Prop := p.status = .descent → p.resided = true

/-- Citizen by descent under Art 122(1) to (3). -/
def Citizen (b : Baby) : Prop :=
  (Passes (fatherInLaw b) ∨ Passes b.mother) ∧
  b.registered = true ∧
  (((fatherInLaw b).status = .registration ∨ b.mother.status = .registration) → b.soil = false) ∧
  ResidenceOk (fatherInLaw b) ∧ ResidenceOk b.mother

instance (b : Baby) : Decidable (Citizen b) := by
  unfold Citizen Passes ResidenceOk; infer_instance

theorem foreign_husband_no_bar (b : Baby) (hm : b.mother.status = .birth)
    (hf : b.father.status = .foreigner) (hr : b.registered = true) : Citizen b := by
  cases hl : b.legitimate <;> simp [Citizen, Passes, ResidenceOk, fatherInLaw, hm, hf, hr, hl]

theorem registered_husband_bars (b : Baby) (hl : b.legitimate = true)
    (hf : b.father.status = .registration) (hs : b.soil = true) : ¬ Citizen b := by
  simp [Citizen, fatherInLaw, hl, hf, hs]

theorem unmarried_no_bar (b : Baby) (hl : b.legitimate = false)
    (hm : b.mother.status = .birth) (hr : b.registered = true) : Citizen b := by
  simp [Citizen, Passes, ResidenceOk, fatherInLaw, hl, hm, hr]

/-- Father becoming a citizen by registration never helps the child of a born-citizen mother. -/
theorem fathers_registration_never_helps (b : Baby) (p : Parent) (hm : b.mother.status = .birth)
    (hp : p.status = .foreigner) (h : Citizen { b with father := ⟨.registration, true⟩ }) :
    Citizen { b with father := p } :=
  foreign_husband_no_bar _ hm hp h.2.1

def born : Parent := ⟨.birth, true⟩
def reg : Parent := ⟨.registration, true⟩
def foreign : Parent := ⟨.foreigner, false⟩

theorem example_families :
    Citizen ⟨born, foreign, true, true, true⟩ ∧ ¬ Citizen ⟨born, reg, true, true, true⟩ ∧
    Citizen ⟨born, reg, false, true, true⟩ ∧ Citizen ⟨born, reg, true, true, false⟩ := by decide

#print axioms foreign_husband_no_bar
#print axioms registered_husband_bars
#print axioms unmarried_no_bar
#print axioms fathers_registration_never_helps
#print axioms example_families
end B19_01
