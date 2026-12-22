/-!
# Saying an investment is "not capital protected" looks like using a banned phrase

Provisions: Securities and Futures Act 2001, s 309C(1) and (2), s 333(1).

Assumptions
* "Use the term" includes using it in a negative sentence.
* No exemption has been given under s 337.
* The words are in a prospectus or description of a capital markets product on offer.
* A text is a list of words; only the two English terms are modelled, not derivatives or
  translations.
-/
namespace B08_06

/-- The phrase `a b` occurs as two consecutive words. -/
def hasPhrase (a b : String) : List String → Bool
  | x :: y :: rest => (x == a && y == b) || hasPhrase a b (y :: rest)
  | _ => false

/-- s 309C(1): the text uses "capital protected" or "principal protected". -/
def usesTerm (text : List String) : Bool :=
  hasPhrase "capital" "protected" text || hasPhrase "principal" "protected" text

/-- s 309C(2), doubled for a corporation by s 333(1). The truth of the text is an input, and the
section never looks at it. -/
def maxFine (isCorporation : Bool) (text : List String) (_isTrue : Bool) : Nat :=
  if usesTerm text then (if isCorporation then 100000 else 50000) else 0

theorem hasPhrase_prefix (a b : String) (before text : List String)
    (h : hasPhrase a b text = true) : hasPhrase a b (before ++ text) = true := by
  induction before with
  | nil => exact h
  | cons w ws ih =>
    cases hc : ws ++ text with
    | nil => rw [hc] at ih; simp [hasPhrase] at ih
    | cons y rest => rw [hc] at ih; simp [hasPhrase, hc, ih]

/-- Whatever words go in front, "not", "never" or a whole warning, the offence remains. -/
theorem no_preface_helps (before text : List String) (h : usesTerm text = true) :
    usesTerm (before ++ text) = true := by
  unfold usesTerm at *
  rcases Bool.or_eq_true _ _ |>.mp h with h | h
  · simp [hasPhrase_prefix _ _ before text h]
  · simp [hasPhrase_prefix _ _ before text h]

/-- A company's honest warning: up to $100,000. -/
theorem example_warning :
    maxFine true ["this", "fund", "is", "not", "capital", "protected"] true = 100000 := by decide

/-- The same warning in other words: no offence under this section. -/
theorem example_other_words :
    maxFine true ["you", "may", "lose", "all", "your", "money"] true = 0 := by decide

#print axioms no_preface_helps
#print axioms example_warning
#print axioms example_other_words
end B08_06
