import Law
import Tables.ExchangesDemutualisationAndMergerAct
import Tables.MonetaryAuthorityOfSingaporeAct
import Tables.SecuritiesAndFuturesAct
import Tables.CompaniesAct
import Tables.TrusteesAct
/-! Exchanges (Demutualisation and Merger) Act 1999. 2020 Revised Edition. 48 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ExchangesDemutualisationAndMergerAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 3(2)(b) | 3(2)(b)
2 | 3(1) | 3(1)
2 | 3(2)(a) | 3(2)(a)
4(5) | (1) | 4(1)
4(5) | (2) | 4(2)
4(5) | (3) | 4(3)
5(1) | 4(1) | 4(1)
5(2) | 4(2) | 4(2)
5(3) | 4(3) | 4(3)
5(4) | 4 | 4
5(5)(b) | 4 | 4
7(1) | (2) | 7(2)
7(2) | (1) | 7(1)
8(3) | (1) | 8(1)
8(3) | (2) | 8(2)
8(4) | (1) | 8(1)
8(4) | (2) | 8(2)
9 | 6 | 6
9 | 8 | 8
10(1) | 8(2) | 8(2)
10(2) | (1) | 10(1)
11(1) | 8(1) | 8(1)
11(1)(c) | (a) | 11(1)(a)
11(1)(c) | (b) | 11(1)(b)
11(2)(a) | 8(1) | 8(1)
12(2) | (1) | 12(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Monetary Authority of Singapore Act 1970. -/
noncomputable def toMonetaryAuthorityOfSingaporeAct : Tree Ref := refs% "
2 | 3 | 3
2 | 5 | Part5"

theorem toMonetaryAuthorityOfSingaporeAct_checked : Checked provisions MonetaryAuthorityOfSingaporeAct.provisions toMonetaryAuthorityOfSingaporeAct .nil :=
  checked MonetaryAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Securities and Futures Act 2001. -/
noncomputable def toSecuritiesAndFuturesAct : Tree Ref := refs% "
8(3) | 2 | Part13Div1Sub2
8(3) | 1 | Part13Div1
8(3) | 13 | Part13
11(1) | 139 | 139
11(1) | 140 | 140
11(1) | 139(2) | 139(2)
11(1)(c) | 139 | 139
11(1)(c) | 140 | 140"

theorem toSecuritiesAndFuturesAct_checked : Checked provisions SecuritiesAndFuturesAct.provisions toSecuritiesAndFuturesAct .nil :=
  checked SecuritiesAndFuturesAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
8(4) | 76 | 76
9 | 59 | 59
11(1)(b) | 6 | 6"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Trustees Act 1967. -/
noncomputable def toTrusteesAct : Tree Ref := refs% "
12(1) | 1(1)(b) | Sch1:1(1)(b)
12(1) | (c) | Sch1:1(c)
12(1) | (d) | Sch1:1(d)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toTrusteesActMissing : Tree Ref := refs% "
12(1) | 1(1)(b) | Sch1:1(1)(b) | old law on purpose"

theorem toTrusteesAct_checked : Checked provisions TrusteesAct.provisions toTrusteesAct toTrusteesActMissing :=
  checked TrusteesAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
4(5) | 73 | earlierVersion
12(1) | IV | earlierVersion
12(1) | First | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
12(1)(a) | 1(1)(b) | noSchedule
12(1)(b) | 1(1)(c) | noSchedule
12(1)(c) | 1(1)(d) | noSchedule"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨63, 42, 1, 3, 3⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toMonetaryAuthorityOfSingaporeAct.size + toSecuritiesAndFuturesAct.size + toCompaniesAct.size + toTrusteesAct.size, toTrusteesActMissing.size, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toMonetaryAuthorityOfSingaporeAct_checked
#print axioms toSecuritiesAndFuturesAct_checked
#print axioms toCompaniesAct_checked
#print axioms toTrusteesAct_checked

end Law.ExchangesDemutualisationAndMergerAct
