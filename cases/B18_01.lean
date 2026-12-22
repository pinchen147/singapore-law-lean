/-!
# Until July 2025, one gun in three pieces could count as three

Provisions: Arms Offences Act 1973 (2020 Revised Edition), ss 2 ("arm"), 3(1), 6(1), 6(2).

Assumptions: possession is unlawful and no exemption applies; no earlier scheduled offence; an
assembled gun is counted as one arm and each loose component part as one arm; the presumption of
trafficking is not rebutted. This is history: the Guns, Explosives and Weapons
Control Act 2021 replaced these rules on 1 July 2025.
-/
namespace B18_01

/-- s 2: "any firearm ... and any component part thereof". -/
inductive Item where
  | assembledGun
  | componentPart
  | somethingElse
  deriving DecidableEq

/-- s 2: is this item an "arm"? -/
def isArm : Item → Bool
  | .assembledGun => true
  | .componentPart => true
  | .somethingElse => false

def arms (held : List Item) : Nat := (held.filter isArm).length

/-- s 6(2): unlawful possession of more than 2 arms is presumed to be trafficking. -/
def PresumedTrafficking (held : List Item) : Prop := 2 < arms held

instance (h : List Item) : Decidable (PresumedTrafficking h) := by
  unfold PresumedTrafficking; infer_instance

theorem arms_of_parts (n : Nat) : arms (List.replicate n .componentPart) = n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    unfold arms at ih ⊢
    rw [List.replicate_succ, List.filter_cons_of_pos (by rfl), List.length_cons, ih]

/-- One gun taken apart into `n` loose parts triggers the presumption exactly when n is 3 or more. -/
theorem one_gun_in_pieces (n : Nat) :
    PresumedTrafficking (List.replicate n .componentPart) ↔ 3 ≤ n := by
  unfold PresumedTrafficking
  rw [arms_of_parts]
  omega

/-- Two whole pistols are not enough; one pistol in three pieces is. -/
theorem two_pistols_less_than_one_in_pieces :
    ¬ PresumedTrafficking [.assembledGun, .assembledGun] ∧
    PresumedTrafficking [.componentPart, .componentPart, .componentPart] := by
  decide

#print axioms one_gun_in_pieces
#print axioms two_pistols_less_than_one_in_pieces
end B18_01
