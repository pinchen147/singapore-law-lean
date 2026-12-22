/-!
Marry the person on your CPF nomination and the wedding cancels the nomination.
Provisions: Central Provident Fund Act 1953, s 25(1), (2)(a), (5)(a) (the no-nomination rule was moved to
s 25A(1)(a) by Act 39 of 2021); Intestate Succession Act 1967, s 7, rules 4 and 5.
Assumptions: the member is not a Muslim, has no children, has a living parent, and each nomination names
one person for the whole balance. Money is in cents; an odd cent goes to the parents.
-/
namespace B05_04

inductive Person where
  | partner | parents
deriving DecidableEq

inductive Event where
  | nominate (p : Person)
  | marryPartner

structure State where
  nominee : Option Person
  married : Bool

/-- Section 25(1): a nomination names who receives the money.
Section 25(5)(a): any nomination is revoked by the member's marriage. -/
def step (s : State) : Event → State
  | .nominate p => { s with nominee := some p }
  | .marryPartner => { nominee := none, married := true }

def run (s : State) (es : List Event) : State := es.foldl step s

/-- Who receives how much on death. With no nominee, intestacy applies:
rule 4 (spouse one-half, parents one-half) or, if unmarried, rule 5 (parents take all). -/
def payout (s : State) (balance : Nat) (who : Person) : Nat :=
  match s.nominee with
  | some n => if who = n then balance else 0
  | none =>
    if s.married then
      (match who with
       | .partner => balance / 2
       | .parents => balance - balance / 2)
    else
      (match who with
       | .partner => 0
       | .parents => balance)

/-- Whatever happened before, right after the wedding no nomination stands. -/
theorem wedding_wipes_every_nomination (s : State) (es : List Event) :
    (run s (es ++ [.marryPartner])).nominee = none := by
  simp [run, List.foldl_append, step]

/-- For every history and every balance above zero, a partner nominated for everything
gets strictly less once the member marries that very partner. -/
theorem marrying_the_nominee_costs_the_nominee (s : State) (es : List Event) (b : Nat) (hb : 0 < b) :
    payout (run s (es ++ [.nominate .partner, .marryPartner])) b .partner <
      payout (run s (es ++ [.nominate .partner])) b .partner := by
  simp [run, List.foldl_append, step, payout]; omega

/-- The same two steps in the other order leave the partner with everything. -/
theorem nominating_after_the_wedding_restores_all (s : State) (es : List Event) (b : Nat) :
    payout (run s (es ++ [.marryPartner, .nominate .partner])) b .partner = b := by
  simp [run, List.foldl_append, step, payout]

/-- $200,000 (in cents): all of it before the wedding, $100,000 after. -/
theorem example_200000 :
    payout (run ⟨none, false⟩ [.nominate .partner]) 20000000 .partner = 20000000 ∧
    payout (run ⟨none, false⟩ [.nominate .partner, .marryPartner]) 20000000 .partner = 10000000 := by
  decide

#print axioms wedding_wipes_every_nomination
#print axioms marrying_the_nominee_costs_the_nominee
#print axioms nominating_after_the_wedding_restores_all
#print axioms example_200000
end B05_04
