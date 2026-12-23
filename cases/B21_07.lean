/-!
# As written, pirates who endanger a life must get death; some murderers may be spared

Provisions: Penal Code 1871, s 130B(2) (piracy), s 300 and s 302 (murder), s 307(1) (attempted murder).

Assumptions: an offender whom the Criminal Procedure Code, ss 314 and 315 (under 18, pregnant), does not spare; "piracy" is piracy by the law of nations.
Only death and jail under the cited sections are modelled. Fines (including the possible s 307(1) fine),
caning, special sentencing regimes and separate arms offences are outside the comparison.
Positive rational years allow terms shorter than a year without imposing a one-year minimum.
-/
namespace B21_07

inductive Sentence where
  | death
  | life
  | years (n : Rat)

/-- The four limbs of s 300. -/
inductive Murder where
  | a | b | c | d
  deriving DecidableEq

inductive Crime where
  /-- piracy, and whether murder was done or tried, or any act likely to endanger life was done -/
  | piracy (murderOrAttempt endangersLife : Bool)
  | murder (limb : Murder)
  /-- attempted murder on land with nobody hurt -/
  | attemptNoHurt

/-- The sentences a court may pass. -/
def allowed : Crime → Sentence → Prop
  | .piracy m e, .death => m = true ∨ e = true
  | .piracy m e, .life => m = false ∧ e = false
  | .piracy _ _, .years _ => False
  | .murder _, .death => True
  | .murder limb, .life => limb ≠ .a
  | .murder _, .years _ => False
  | .attemptNoHurt, .years n => 0 < n ∧ n ≤ 15
  | .attemptNoHurt, _ => False

theorem endangering_pirate_must_die (m : Bool) (s : Sentence) (h : allowed (.piracy m true) s) :
    s = .death := by
  cases s <;> simp_all [allowed]

theorem three_kinds_of_murder_may_be_spared (limb : Murder) :
    allowed (.murder limb) .life ↔ limb = .b ∨ limb = .c ∨ limb = .d := by
  cases limb <;> simp [allowed]

theorem failed_murder_on_land_never_hangs (s : Sentence) (h : allowed .attemptNoHurt s) :
    ∃ n, s = .years n ∧ 0 < n ∧ n ≤ 15 := by
  cases s with
  | years n => exact ⟨n, rfl, h⟩
  | death => exact absurd h id
  | life => exact absurd h id

#print axioms endangering_pirate_must_die
#print axioms three_kinds_of_murder_may_be_spared
#print axioms failed_murder_on_land_never_hangs
end B21_07
