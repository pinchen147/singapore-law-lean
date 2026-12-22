/-!
# Trawl-net fishing normally means jail; killing fish with poison can end in a fine

Provisions: Fisheries Act 1966, ss 10(1), 12(1) and (2) and 13(1);
Criminal Procedure Code 2010, s 303A(2) and (3).

Assumptions
* Only Fisheries Act offences are compared, on a first conviction, and no probation is ordered
  (Probation of Offenders Act 1951, s 5(1), allows it for some offenders aged 16 to 20).
* The poison is used without a licence. Section 13 also names explosives, but another Act adds jail for those.
* A month is counted as 30 days and a year as 365; the results do not depend on this.
-/
namespace B24_11

/-- A sentence: fine in dollars, jail in days. -/
structure Sentence where
  fine : Nat
  jailDays : Nat

/-- s 12(2) with CPC s 303A: at least 3 months and at most 3 years, or in exceptional circumstances
less than 3 months, but still "the same type of punishment", that is some jail. -/
def trawlAllows (exceptional : Bool) (s : Sentence) : Prop :=
  s.fine = 0 ∧ s.jailDays ≤ 1095 ∧ (if exceptional then 0 < s.jailDays ∧ s.jailDays < 90
    else 90 ≤ s.jailDays)

/-- s 13(1): a fine of up to $10,000, jail of up to 12 months, or both. -/
def poisonAllows (s : Sentence) : Prop :=
  s.fine ≤ 10000 ∧ s.jailDays ≤ 365 ∧ (0 < s.fine ∨ 0 < s.jailDays)

/-- Every trawl-net sentence includes jail, even in exceptional circumstances. -/
theorem trawl_always_jail (e : Bool) (s : Sentence) (h : trawlAllows e s) : 0 < s.jailDays := by
  obtain ⟨-, -, h3⟩ := h
  cases e <;> simp at h3 <;> omega

/-- Any fine from $1 to $10,000 with no jail is open for poison and never for the net. -/
theorem fine_only_for_poison (x : Nat) (h1 : 1 ≤ x) (h2 : x ≤ 10000) (e : Bool) :
    poisonAllows ⟨x, 0⟩ ∧ ¬ trawlAllows e ⟨x, 0⟩ :=
  ⟨⟨h2, by simp, Or.inl h1⟩, fun h => absurd (trawl_always_jail e _ h) (by simp)⟩

#print axioms trawl_always_jail
#print axioms fine_only_for_poison
end B24_11
