/-!
# Merchant bank depositors are ranked against a repealed list

Provisions: Banking Act 1970, ss 61(2) and 62B(2); Companies Act 1967, s 328 (repealed);
Insolvency, Restructuring and Dissolution Act 2018 (IRDA), s 203(1)(a) to (i); Interpretation Act
1965, s 15(2)(a).

Assumptions
* Section 203(1) of the IRDA is the re-enactment of old s 328(1).
* "Literal" means reading s 328(1) as it is printed today, that is, "[Repealed]".
* No contrary intention displaces Interpretation Act s 15(2)(a) on the corrected reading.
-/
namespace R2_05

/-- Unsecured debts: one of the nine classes in IRDA s 203(1), or an ordinary debt. -/
inductive Debt
  | preferential (cls : Fin 9)
  | ordinary

/-- The two lists of preferential debts that the Banking Act points to. -/
inductive Source
  | companiesAct328
  | irda203

/-- Whether a debt is "specified in" the list, taking the printed text as it stands. -/
def SpecifiedIn : Source → Debt → Prop
  | .companiesAct328, _ => False
  | .irda203, .preferential _ => True
  | .irda203, .ordinary => False

/-- Interpretation Act s 15(2)(a): a reference to the repealed section means the re-enacted one. -/
def redirect : Source → Source
  | .companiesAct328 => .irda203
  | .irda203 => .irda203

/-- Depositors beat every unsecured debt other than those specified in the cited list. -/
def DepositorsBeat (cited : Source) (d : Debt) : Prop := ¬ SpecifiedIn cited d

/-- Read literally, merchant bank depositors come before every unsecured debt, wages included. -/
theorem literal_nothing_outranks_depositors (d : Debt) : DepositorsBeat .companiesAct328 d :=
  id

/-- For an ordinary bank, all nine preferential classes come before depositors. -/
theorem bank_preferential_first (c : Fin 9) : ¬ DepositorsBeat .irda203 (.preferential c) :=
  fun h => h trivial

/-- With the Interpretation Act, merchant banks and banks give the same answer for every debt. -/
theorem redirected_same_as_bank (d : Debt) :
    DepositorsBeat (redirect .companiesAct328) d ↔ DepositorsBeat .irda203 d := Iff.rfl

#print axioms literal_nothing_outranks_depositors
#print axioms bank_preferential_first
#print axioms redirected_same_as_bank
end R2_05
