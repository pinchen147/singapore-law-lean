/-!
# Read literally, a pawnshop that pays a loan by bank transfer commits an offence

Provisions: Pawnbrokers Act 2015, s 72(2); Currency Act 1967, s 13(1), (2) and (3).

Assumptions: "legal tender" has its Currency Act meaning; no waiver under s 43 or s 46; notes and coins
are undamaged and still current. Amounts in cents.
-/
namespace B06_10

/-- One part of a payout. -/
inductive Part where
  | notes (cents : Nat)
  | coins (face count : Nat)
  | bankTransfer (cents : Nat)

def value : Part → Nat
  | .notes c => c
  | .coins f n => f * n
  | .bankTransfer c => c

/-- Currency Act s 13: notes for any amount; coins up to 20 times their face value; nothing else. -/
def isLegalTender : Part → Bool
  | .notes _ => true
  | .coins f n => decide (f * n ≤ 20 * f)
  | .bankTransfer _ => false

def total (ps : List Part) : Nat := (ps.map value).sum

/-- Pawnbrokers Act s 72(2): an advance in any manner other than legal tender is an offence. -/
def Offence (ps : List Part) : Prop := ∃ p ∈ ps, isLegalTender p = false

/-- A payout with any bank transfer in it, of any size, is an offence. -/
theorem any_transfer_is_offence (ps : List Part) (c : Nat) (h : Part.bankTransfer c ∈ ps) :
    Offence ps := ⟨_, h, rfl⟩

/-- For every loan amount there is a lawful way to pay it (notes) and an unlawful one (transfer). -/
theorem same_amount_two_results (c : Nat) :
    (total [.notes c] = c ∧ ¬ Offence [.notes c]) ∧
    (total [.bankTransfer c] = c ∧ Offence [.bankTransfer c]) := by
  refine ⟨⟨by simp [total, value], ?_⟩, by simp [total, value], .bankTransfer c, by simp, rfl⟩
  rintro ⟨p, hp, h⟩
  simp at hp; subst hp; exact Bool.noConfusion h

/-- Coins stop being legal tender at the 21st coin, whatever the denomination. -/
theorem twenty_coin_limit (f n : Nat) (hf : 0 < f) : isLegalTender (.coins f n) = true ↔ n ≤ 20 := by
  simp only [isLegalTender, decide_eq_true_eq]
  rw [Nat.mul_comm f n]
  exact Nat.mul_le_mul_right_iff hf

#print axioms any_transfer_is_offence
#print axioms same_amount_two_results
#print axioms twenty_coin_limit
end B06_10
