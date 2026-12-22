/-!
# One Act: set your dog on someone, $1,000 maximum; let a fierce dog loose, $5,000

Miscellaneous Offences (Public Order and Nuisance) Act 1906, ss 9, 10(1), 11(1)(g).

Assumptions: only fines in this Act are compared; Penal Code offences are left out. Whole dollars.
-/
namespace B20_04

/-- What happened with the dog. -/
structure Incident where
  /-- the dog is ferocious -/
  ferocious : Bool
  /-- it has no muzzle -/
  unmuzzled : Bool
  /-- the person suffers it to be at large -/
  atLarge : Bool
  /-- and does so negligently -/
  negligent : Bool
  /-- the person sets it on or urges it to attack, worry or frighten someone -/
  setOn : Bool
  /-- the accused owns the dog and it injures a person -/
  ownDogInjures : Bool

/-- s 9: "negligently suffers to be at large any ferocious dog without a muzzle". -/
def s9 (i : Incident) : Bool := i.negligent && i.atLarge && i.ferocious && i.unmuzzled
/-- s 10(1): owner of a dog which causes injury to any person. -/
def s10 (i : Incident) : Bool := i.ownDogInjures
/-- s 11(1)(g), dog limbs: unmuzzled ferocious dog at large, or setting a dog on a person. -/
def s11g (i : Incident) : Bool := (i.atLarge && i.ferocious && i.unmuzzled) || i.setOn

/-- The highest fine open to the court under these sections. -/
def topFine (i : Incident) : Nat :=
  max (if s9 i then 5000 else 0) (max (if s10 i then 5000 else 0) (if s11g i then 1000 else 0))

/-- Setting a dog on someone, with no injury and no careless release, tops out at $1,000. -/
theorem setting_on_tops_at_1000 (i : Incident) (h : i.setOn = true) (hn : i.negligent = false)
    (hi : i.ownDogInjures = false) : topFine i = 1000 := by
  simp [topFine, s9, s10, s11g, h, hn, hi]

/-- Every careless release of an unmuzzled ferocious dog is exposed to $5,000. -/
theorem careless_tops_at_5000 (i : Incident) (h : s9 i = true) : topFine i = 5000 := by
  unfold topFine; rw [h]; cases s10 i <;> cases s11g i <;> decide

/-- Every s 9 offence is also a s 11(1)(g) offence, so one act has two different maximum fines. -/
theorem s9_always_also_s11 (i : Incident) (h : s9 i = true) : s11g i = true := by
  simp only [s9, Bool.and_eq_true] at h
  simp [s11g, h.1.1.2, h.1.2, h.2]

/-- The forgetful owner against the owner who orders an attack: $5,000 against $1,000. -/
theorem example_two_owners :
    topFine ⟨true, true, true, true, false, false⟩ = 5000 ∧
    topFine ⟨true, true, false, false, true, false⟩ = 1000 := by decide

#print axioms setting_on_tops_at_1000
#print axioms careless_tops_at_5000
#print axioms s9_always_also_s11
#print axioms example_two_owners
end B20_04
