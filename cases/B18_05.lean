/-!
# Luring an adult unmarried Muslim woman from her guardian: up to 3 years' jail

Provisions: Administration of Muslim Law Act 1966, ss 2 ("wali"), 95(1)(c), 96(4), 129, 133, 135.

Assumptions: the accused is a Muslim (s 129); the woman is to be married and is in the keeping of her
wali; "woman" has no upper age limit. Terms in months.
-/
namespace B18_05

structure Facts where
  accusedMuslim : Bool
  unmarried : Bool
  inKeepingOfWali : Bool
  takenOrEnticed : Bool
  waliConsents : Bool
  age : Nat
  womanAgrees : Bool
  waliRefusalUnsatisfactory : Bool  -- the Kadi's view, s 95(1)(c)(ii)
  deriving DecidableEq

/-- s 135 read with s 129. -/
def Offence (f : Facts) : Prop :=
  f.accusedMuslim = true ∧ f.unmarried = true ∧ f.inKeepingOfWali = true ∧
  f.takenOrEnticed = true ∧ f.waliConsents = false

/-- ss 95(1)(c)(ii), 96(4): a Kadi may marry her although the wali refuses. -/
def KadiMayMarryWithoutWali (f : Facts) : Prop :=
  f.unmarried = true ∧ 18 ≤ f.age ∧ f.waliConsents = false ∧ f.waliRefusalUnsatisfactory = true

instance (f : Facts) : Decidable (Offence f) := by unfold Offence; infer_instance
instance (f : Facts) : Decidable (KadiMayMarryWithoutWali f) := by
  unfold KadiMayMarryWithoutWali; infer_instance

/-- Neither her age nor her own wish changes the answer. -/
theorem age_and_her_wish_do_not_matter (f : Facts) (age : Nat) (agrees : Bool) :
    Offence { f with age := age, womanAgrees := agrees } ↔ Offence f := Iff.rfl

/-- At every adult age there is a case where a Kadi may marry her over the wali's refusal, yet
persuading her to leave the wali's keeping is an offence. -/
theorem lawful_to_marry_criminal_to_leave (age : Nat) (h : 18 ≤ age) :
    ∃ f : Facts, f.age = age ∧ f.womanAgrees = true ∧ KadiMayMarryWithoutWali f ∧ Offence f :=
  ⟨⟨true, true, true, true, false, age, true, true⟩, rfl, rfl, ⟨rfl, h, rfl, rfl⟩,
    ⟨rfl, rfl, rfl, rfl, rfl⟩⟩

/-- Aisha, aged 30, leaves willingly: still an offence. -/
theorem aisha : Offence ⟨true, true, true, true, false, 30, true, false⟩ := by decide

#print axioms age_and_her_wish_do_not_matter
#print axioms lawful_to_marry_criminal_to_leave
#print axioms aisha
end B18_05
