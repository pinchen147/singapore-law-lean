/-!
# One lie about being a public accountant can carry up to 12 months or 6

Provisions: Accountants Act 2004, ss 56(1)(b), 56(6), 58(c), 58(e).

Assumptions: an individual with no exemption under s 56(5); a false representation of being a public
accountant is also a holding out as one; only this Act is compared. Fines in dollars, jail in months.
-/
namespace B09_09

inductive Act
  | saysIsPublicAccountant
  | forgesCertificate
  deriving DecidableEq

structure Offender where
  registered : Bool
  act : Act
  earlierConviction : Bool

structure Maximum where
  fine : Nat
  months : Nat
  deriving DecidableEq

/-- s 56(1)(b) and (6): an unregistered person holding himself or herself out. -/
def section56 (o : Offender) : Option Maximum :=
  if o.registered = false ∧ o.act = .saysIsPublicAccountant then
    some (if o.earlierConviction then ⟨10000, 24⟩ else ⟨5000, 12⟩)
  else none

/-- s 58(c) and (e): forging the certificate, or the false representation. One tier only. -/
def section58 (o : Offender) : Option Maximum :=
  if o.act = .forgesCertificate ∨ (o.registered = false ∧ o.act = .saysIsPublicAccountant) then
    some ⟨5000, 6⟩
  else none

/-- Every such lie by an unregistered person falls under both sections, and s 56 allows at least
twice the jail. -/
theorem one_lie_two_maximums (o : Offender) (h : o.registered = false)
    (hs : o.act = .saysIsPublicAccountant) :
    ∃ a b, section56 o = some a ∧ section58 o = some b ∧ 2 * b.months ≤ a.months := by
  cases hc : o.earlierConviction
  · exact ⟨⟨5000, 12⟩, ⟨5000, 6⟩, by simp [section56, h, hs, hc], by simp [section58, h, hs], by decide⟩
  · exact ⟨⟨10000, 24⟩, ⟨5000, 6⟩, by simp [section56, h, hs, hc], by simp [section58, h, hs], by decide⟩

/-- Anyone who forges the certificate faces at most half the jail of anyone who only says it. -/
theorem forging_risks_at_most_half_the_jail (f t : Offender) (m n : Maximum)
    (hf : f.act = .forgesCertificate) (h1 : section58 f = some m) (h2 : section56 t = some n) :
    2 * m.months ≤ n.months := by
  simp only [section58, hf, true_or, ite_true] at h1
  unfold section56 at h2
  split at h2
  · split at h2 <;> cases h1 <;> cases h2 <;> decide
  · cases h2

#print axioms one_lie_two_maximums
#print axioms forging_risks_at_most_half_the_jail
end B09_09
