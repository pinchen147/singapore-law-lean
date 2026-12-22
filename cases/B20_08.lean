/-!
# Hang up on an emergency line and the law presumes you meant to annoy

Miscellaneous Offences (Public Order and Nuisance) Act 1906, s 14A(1) to (4).

Assumptions: the number called has been declared an emergency telephone number; the evidence on intent
proves it, disproves it, or settles nothing. Maximum prison terms are in years.
-/
namespace B20_08

/-- What the evidence settles about intent to annoy, abuse, threaten or harass. -/
inductive Evidence where
  | provesIntent | provesNoIntent | settlesNothing
deriving DecidableEq

/-- What the caller does once the call is answered. -/
inductive Conduct where
  | speaks | silentOrHangsUp | obscene
deriving DecidableEq

/-- s 14A(4)(b): a caller who "refuses to speak or immediately hangs up" is presumed to intend to annoy
"until the contrary is proved". Any other caller's intent must be proved. -/
def intentFound : Conduct → Evidence → Bool
  | .silentOrHangsUp, e => decide (e ≠ .provesNoIntent)
  | _, e => decide (e = .provesIntent)

/-- Highest prison term: s 14A(1) one year, s 14A(2) three, or two and five by public telephone, s 14A(3).
Zero means no offence under s 14A. -/
def maxYears (publicPhone : Bool) (c : Conduct) (e : Evidence) : Nat :=
  max (if c = .obscene then (if publicPhone then 5 else 3) else 0)
      (if intentFound c e then (if publicPhone then 2 else 1) else 0)

/-- With nothing settled about intent, the silent caller is exposed to prison and the speaker is not. -/
theorem silence_worse_than_speaking (p : Bool) :
    maxYears p .speaks .settlesNothing = 0 ∧ 0 < maxYears p .silentOrHangsUp .settlesNothing := by
  cases p <;> decide

/-- A silent caller escapes only by proving there was no intent. -/
theorem silent_caller_escapes_iff (p : Bool) (e : Evidence) :
    maxYears p .silentOrHangsUp e = 0 ↔ e = .provesNoIntent := by
  cases p <;> cases e <;> decide

/-- On the same phone, an obscene call always carries more than a call proved to be a threat. -/
theorem obscene_outranks_threat (p : Bool) (e : Evidence) :
    maxYears p .speaks .provesIntent < maxYears p .obscene e := by
  cases p <;> cases e <;> decide

/-- Hanging up: 1 year, or 2 by public phone. A threat: 1 year. An obscene remark: 3 years, or 5. -/
theorem example_terms :
    maxYears false .silentOrHangsUp .settlesNothing = 1 ∧
    maxYears true .silentOrHangsUp .settlesNothing = 2 ∧
    maxYears false .speaks .provesIntent = 1 ∧
    maxYears false .obscene .settlesNothing = 3 ∧
    maxYears true .obscene .settlesNothing = 5 := by decide

#print axioms silence_worse_than_speaking
#print axioms silent_caller_escapes_iff
#print axioms obscene_outranks_threat
#print axioms example_terms
end B20_08
