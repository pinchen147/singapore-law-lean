/-!
# A fine one dollar higher can stop a criminal record clearing itself

Provisions: Registration of Criminals Act 1949, s 7B(2), (4) (spent after a 5-year crime-free period),
s 7C(b) (jail over 3 months or a fine over $2,000), s 7C(f) (more than one conviction).

Assumptions: a registrable crime outside the Third Schedule; none of the other bars in s 7C applies; no community
sentence (s 7DA). A record is a list of convictions; fines are in dollars, jail in months.
-/
namespace B21_12

structure Conviction where
  fine : Nat
  jail : Nat

/-- s 7C(b) and (f): the bars that depend on the sentence and on the number of convictions. -/
def disqualified (record : List Conviction) : Prop :=
  record.length > 1 ∨ ∃ c ∈ record, c.fine > 2000 ∨ c.jail > 3

/-- s 7B(2): the record clears by itself after 5 crime-free years, unless disqualified. -/
def clearsItself (record : List Conviction) (crimeFreeYears : Nat) : Prop :=
  crimeFreeYears ≥ 5 ∧ ¬ disqualified record

theorem single_fine_clears_exactly_up_to_2000 (fine years : Nat) (h : years ≥ 5) :
    clearsItself [⟨fine, 0⟩] years ↔ fine ≤ 2000 := by
  simp [clearsItself, disqualified, h]

theorem over_2000_never_clears (fine jail years : Nat) (h : fine > 2000) :
    ¬ clearsItself [⟨fine, jail⟩] years := by
  simp [clearsItself, disqualified, h]

theorem two_convictions_never_clear (a b : Conviction) (rest : List Conviction) (years : Nat) :
    ¬ clearsItself (a :: b :: rest) years := by
  simp [clearsItself, disqualified]

/-- $2,000 clears after 5 years; $2,001 has not cleared after 50; nor have two $500 fines from one visit. -/
theorem example_shoplifters :
    clearsItself [⟨2000, 0⟩] 5 ∧ ¬ clearsItself [⟨2001, 0⟩] 50 ∧ ¬ clearsItself [⟨500, 0⟩, ⟨500, 0⟩] 50 :=
  ⟨(single_fine_clears_exactly_up_to_2000 2000 5 (by decide)).2 (by decide),
   over_2000_never_clears 2001 0 50 (by decide), two_convictions_never_clear _ _ [] 50⟩

#print axioms single_fine_clears_exactly_up_to_2000
#print axioms over_2000_never_clears
#print axioms two_convictions_never_clear
#print axioms example_shoplifters
end B21_12
