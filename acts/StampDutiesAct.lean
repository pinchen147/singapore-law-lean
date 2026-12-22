import Law
import Tables.StampDutiesAct
import Tables.LandAcquisitionAct
import Tables.HousingAndDevelopmentAct
import Tables.PlanningAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.BusinessNamesRegistrationAct
import Tables.CompaniesAct
import Tables.BusinessTrustsAct
import Tables.IncomeTaxAct
import Tables.AccountingStandardsAct
import Tables.BuildingControlAct
import Tables.LandTitlesStrataAct
import Tables.SecuritiesAndFuturesAct
import Tables.LimitationAct
import Tables.ElectronicTransactionsAct
import Tables.VariableCapitalCompaniesAct
import Tables.InlandRevenueAuthorityOfSingaporeAct
/-! Stamp Duties Act 1929. 2021 Revised Edition. 1102 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.StampDutiesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 4(1) | 4(1)
Sch1 | 15 | 15
Sch1 | 15A(1) | 15A(1)
Sch1 | 22A(1) | 22A(1)
Sch1 | 23 | 23
Sch1 | 23B | 23B
Sch1 | 23C | 23C
Sch1 | 60M(8) | 60M(8)
Sch1 | 78 | 78
Sch1:Art1 | 8 | Sch1:Art8
Sch1:Art3(b) | (a) | Sch1:Art3(a)
Sch1:Art3(ba) | (a) | Sch1:Art3(a)
Sch1:Art3(ba) | (bc) | Sch1:Art3(bc)
Sch1:Art3(bb) | (a) | Sch1:Art3(a)
Sch1:Art3(bb) | (bc) | Sch1:Art3(bc)
Sch1:Art3(bc) | (a) | Sch1:Art3(a)
Sch1:Art3(bc) | (ba) | Sch1:Art3(ba)
Sch1:Art3(bd) | (a) | Sch1:Art3(a)
Sch1:Art3(bd) | (bf) | Sch1:Art3(bf)
Sch1:Art3(be) | (a) | Sch1:Art3(a)
Sch1:Art3(be) | (bf) | Sch1:Art3(bf)
Sch1:Art3(bf) | (a) | Sch1:Art3(a)
Sch1:Art3(bf) | (ba) | Sch1:Art3(ba)
Sch1:Art3(bf) | (bb) | Sch1:Art3(bb)
Sch1:Art3(bf) | (be) | Sch1:Art3(be)
Sch1:Art3(bg) | (a) | Sch1:Art3(a)
Sch1:Art3(bg) | (bf) | Sch1:Art3(bf)
Sch1:Art3(bh) | (a) | Sch1:Art3(a)
Sch1:Art3(bh) | (bg) | Sch1:Art3(bg)
Sch1:Art3(g) | (a) | Sch1:Art3(a)
Sch1:Art3(g) | (c) | Sch1:Art3(c)
Sch1:Art3(h) | (a) | Sch1:Art3(a)
Sch1:Art3(h) | (c) | Sch1:Art3(c)
Sch1:Art3(i) | (a) | Sch1:Art3(a)
Sch1:Art3(i) | (c) | Sch1:Art3(c)
Sch1:Art3(1)(c) | 22A | 22A
Sch1:Art3(1)(a) | (bc) | Sch1:Art3(bc)
Sch1:Art3(1)(b) | (bf) | Sch1:Art3(bf)
Sch1:Art3(1)(b) | (bh) | Sch1:Art3(bh)
Sch1:Art3(1)(b)(ii) | 22A | 22A
Sch1:Art3(2)(b) | (bc) | Sch1:Art3(2)(bc)
Sch1:Art3(2)(bb) | (bf) | Sch1:Art3(bf)
Sch1:Art3(2)(bb) | (bh) | Sch1:Art3(bh)
Sch1:Art3(2)(c) | (d) | Sch1:Art3(2)(d)
Sch1:Art3(2A) | (a)(iii) | Sch1:Art3(a)(iii)
Sch1:Art3(2A) | (bd) | Sch1:Art3(bd)
Sch1:Art3(2A) | (be) | Sch1:Art3(be)
Sch1:Art3(2A) | (bg) | Sch1:Art3(bg)
Sch1:Art3(2A) | (2)(bb) | Sch1:Art3(2)(bb)
Sch1:Art3(2B) | (a)(iii) | Sch1:Art3(a)(iii)
Sch1:Art3(2B) | (bd) | Sch1:Art3(bd)
Sch1:Art3(2B) | (be) | Sch1:Art3(be)
Sch1:Art3(2B) | (bg) | Sch1:Art3(bg)
Sch1:Art3(2B) | (2)(bb) | Sch1:Art3(2)(bb)
Sch1:Art3(2B)(a) | 22A | 22A
Sch1:Art3(2C) | (2B) | Sch1:Art3(2B)
Sch1:Art3(2C) | 22A | 22A
Sch1:Art3(5)(d) | (bc) | Sch1:Art3(bc)
Sch1:Art3(5)(d) | (bf) | Sch1:Art3(bf)
Sch1:Art3(5)(d) | (bh) | Sch1:Art3(bh)
Sch1:Art3(5)(e) | (bc) | Sch1:Art3(bc)
Sch1:Art3(5)(e) | (bf) | Sch1:Art3(bf)
Sch1:Art3(5)(e) | (bh) | Sch1:Art3(bh)
Sch1:Art3(6) | (5) | Sch1:Art3(5)
Sch1:Art3(6) | (bc) | Sch1:Art3(bc)
Sch1:Art3(6)(b) | (i) | Sch1:Art3(bc)(i)
Sch1:Art3(6)(b) | (ii) | Sch1:Art3(bc)(ii)
Sch1:Art3(6)(b) | (iii) | Sch1:Art3(bc)(iii)
Sch1:Art3(6)(b) | (iv) | Sch1:Art3(bc)(iv)
Sch1:Art3(6)(b) | (v) | Sch1:Art3(bc)(v)
Sch1:Art3(6)(b) | (vi) | Sch1:Art3(bc)(vi)
Sch1:Art3(6)(b) | (bc) | Sch1:Art3(bc)
Sch1:Art3(6)(b) | (5)(b) | Sch1:Art3(5)(b)
Sch1:Art3(6)(b)(i) | (i) | Sch1:Art3(bc)(i)
Sch1:Art3(6)(b)(i) | (bc) | Sch1:Art3(bc)
Sch1:Art3(6)(b)(ii) | (ii) | Sch1:Art3(bc)(ii)
Sch1:Art3(6)(b)(ii) | (bc) | Sch1:Art3(bc)
Sch1:Art3(6)(b)(iii) | (iii) | Sch1:Art3(bc)(iii)
Sch1:Art3(6)(b)(iii) | (bc) | Sch1:Art3(bc)
Sch1:Art3(6)(b)(iv) | (iv) | Sch1:Art3(bc)(iv)
Sch1:Art3(6)(b)(iv) | (bc) | Sch1:Art3(bc)
Sch1:Art3(6)(b)(v) | (v) | Sch1:Art3(bc)(v)
Sch1:Art3(6)(b)(v) | (bc) | Sch1:Art3(bc)
Sch1:Art3(6)(b)(vi) | (vi) | Sch1:Art3(bc)(vi)
Sch1:Art3(6)(b)(vi) | (bc) | Sch1:Art3(bc)
Sch1:Art3(7) | (5) | Sch1:Art3(5)
Sch1:Art3(7) | (bf) | Sch1:Art3(bf)
Sch1:Art3(7)(b) | (i) | Sch1:Art3(bf)(i)
Sch1:Art3(7)(b) | (bf) | Sch1:Art3(bf)
Sch1:Art3(7)(b) | (5)(b) | Sch1:Art3(5)(b)
Sch1:Art3(7)(b)(i) | (i) | Sch1:Art3(bf)(i)
Sch1:Art3(7)(b)(i) | (bf) | Sch1:Art3(bf)
Sch1:Art3(7)(b)(ii) | (bf) | Sch1:Art3(bf)
Sch1:Art3(7)(b)(iii) | (bf) | Sch1:Art3(bf)
Sch1:Art3(7)(b)(iv) | (bf) | Sch1:Art3(bf)
Sch1:Art3(7)(b)(v) | (bf) | Sch1:Art3(bf)
Sch1:Art3(7)(b)(vi) | (bf) | Sch1:Art3(bf)
Sch1:Art3(7)(b)(vii) | (bf) | Sch1:Art3(bf)
Sch1:Art3(7)(b)(viii) | (bf) | Sch1:Art3(bf)
Sch1:Art3(7)(b)(ix) | (bf) | Sch1:Art3(bf)
Sch1:Art3(7AA) | (5) | Sch1:Art3(5)
Sch1:Art3(7AA) | (bh) | Sch1:Art3(bh)
Sch1:Art3(7AA)(a) | (i) | Sch1:Art3(bh)(i)
Sch1:Art3(7AA)(a) | (ii) | Sch1:Art3(bh)(ii)
Sch1:Art3(7AA)(a) | (iii) | Sch1:Art3(bh)(iii)
Sch1:Art3(7AA)(a) | (iv) | Sch1:Art3(bh)(iv)
Sch1:Art3(7AA)(a) | (bh) | Sch1:Art3(bh)
Sch1:Art3(7AA)(a) | (5)(b) | Sch1:Art3(5)(b)
Sch1:Art3(7AA)(a)(i) | (i) | Sch1:Art3(bh)(i)
Sch1:Art3(7AA)(a)(i) | (iv) | Sch1:Art3(bh)(iv)
Sch1:Art3(7AA)(a)(i) | (bh) | Sch1:Art3(bh)
Sch1:Art3(7AA)(a)(ii) | (ii) | Sch1:Art3(bh)(ii)
Sch1:Art3(7AA)(a)(ii) | (bh) | Sch1:Art3(bh)
Sch1:Art3(7AA)(a)(iii) | (iii) | Sch1:Art3(bh)(iii)
Sch1:Art3(7AA)(a)(iii) | (bh) | Sch1:Art3(bh)
Sch1:Art3(7AA)(a)(iv) | (bh) | Sch1:Art3(bh)
Sch1:Art3(7AA)(a)(v) | (bh) | Sch1:Art3(bh)
Sch1:Art3(7AA)(a)(vi) | (bh) | Sch1:Art3(bh)
Sch1:Art3(7AA)(a)(vii) | (bh) | Sch1:Art3(bh)
Sch1:Art3(7AA)(a)(viii) | (bh) | Sch1:Art3(bh)
Sch1:Art3(7AA)(a)(ix) | (bh) | Sch1:Art3(bh)
Sch1:Art3(7AA)(b) | (bh) | Sch1:Art3(bh)
Sch1:Art3(7AA)(b)(i) | (bh) | Sch1:Art3(bh)
Sch1:Art3(7AA)(b)(i) | (5)(b) | Sch1:Art3(5)(b)
Sch1:Art3(7AA)(b)(ii) | (bh) | Sch1:Art3(bh)
Sch1:Art3(7AA)(b)(ii) | (5)(b) | Sch1:Art3(5)(b)
Sch1:Art3(7A) | (5) | Sch1:Art3(5)
Sch1:Art3(7A) | (6) | Sch1:Art3(6)
Sch1:Art3(7A) | (7) | Sch1:Art3(7)
Sch1:Art3(7A) | (7AA) | Sch1:Art3(7AA)
Sch1:Art3(7A)(a) | (bc) | Sch1:Art3(bc)
Sch1:Art3(7A)(a)(iii) | (5)(b) | Sch1:Art3(5)(b)
Sch1:Art3(7A)(b) | (bf) | Sch1:Art3(bf)
Sch1:Art3(7A)(b) | (bh) | Sch1:Art3(bh)
Sch1:Art3(7A)(b) | (5)(b) | Sch1:Art3(5)(b)
Sch1:Art3A(1) | (a)(i) | Sch1:Art3A(1)(a)(i)
Sch1:Art3A(1) | (ii) | Sch1:Art3A(1)(a)(ii)
Sch1:Art3A(1) | (c)(i) | Sch1:Art3A(1)(c)(i)
Sch1:Art3A(1) | (ii) | Sch1:Art3A(1)(c)(ii)
Sch1:Art3A(1) | (c)(i) | Sch1:Art3A(1)(c)(i)
Sch1:Art3A(1) | (ii) | Sch1:Art3A(1)(c)(ii)
Sch1:Art3A(1) | (e) | Sch1:Art3A(1)(e)
Sch1:Art3A(1) | (f) | Sch1:Art3A(1)(f)
Sch1:Art3A(1) | (f) | Sch1:Art3A(1)(f)
Sch1:Art3A(1)(a) | (a) | 23(21)(a)
Sch1:Art3A(1)(a) | 23(21) | 23(21)
Sch1:Art3A(1)(c) | (b) | 23(21)(b)
Sch1:Art3A(1)(c) | 23(21) | 23(21)
Sch1:Art3A(1)(a)(ii) | (i) | Sch1:Art3A(1)(a)(i)
Sch1:Art3A(1)(b) | 23(8) | 23(8)
Sch1:Art3A(1)(d) | (a) | 23(21)(a)
Sch1:Art3A(1)(d) | 23(21) | 23(21)
Sch1:Art3A(1)(e) | (b)(i) | 23(21)(b)(i)
Sch1:Art3A(1)(e) | 23(21) | 23(21)
Sch1:Art3A(1)(f) | (b)(ii) | 23(21)(b)(ii)
Sch1:Art3A(1)(f) | 23(21) | 23(21)
Sch1:Art3A(1)(g) | 23(18) | 23(18)
Sch1:Art3A(2) | (a)(i) | Sch1:Art3A(2)(a)(i)
Sch1:Art3A(2) | (ii) | Sch1:Art3A(2)(a)(ii)
Sch1:Art3A(2) | (c)(i) | Sch1:Art3A(2)(c)(i)
Sch1:Art3A(2) | (ii) | Sch1:Art3A(2)(c)(ii)
Sch1:Art3A(2) | (c)(i) | Sch1:Art3A(2)(c)(i)
Sch1:Art3A(2) | (ii) | Sch1:Art3A(2)(c)(ii)
Sch1:Art3A(2) | (e) | Sch1:Art3A(2)(e)
Sch1:Art3A(2) | (f) | Sch1:Art3A(2)(f)
Sch1:Art3A(2) | (f) | Sch1:Art3A(2)(f)
Sch1:Art3A(2)(a) | (a) | 23(21)(a)
Sch1:Art3A(2)(a) | 23(21) | 23(21)
Sch1:Art3A(2)(c) | (b) | 23(21)(b)
Sch1:Art3A(2)(c) | 23(21) | 23(21)
Sch1:Art3A(2)(b)(i) | (a)(i) | Sch1:Art3A(2)(a)(i)
Sch1:Art3A(2)(b)(i)(C) | 23(18) | 23(18)
Sch1:Art3A(2)(b)(ii) | (a)(ii) | Sch1:Art3A(2)(a)(ii)
Sch1:Art3A(2)(b)(ii)(B) | (i) | Sch1:Art3A(2)(b)(i)
Sch1:Art3A(2)(b)(iii) | (a)(iii) | Sch1:Art3A(2)(a)(iii)
Sch1:Art3A(2)(c) | 23(8) | 23(8)
Sch1:Art3A(2)(e) | (a) | 23(21)(a)
Sch1:Art3A(2)(e) | 23(21) | 23(21)
Sch1:Art3A(2)(f) | (b)(i) | 23(21)(b)(i)
Sch1:Art3A(2)(f) | 23(21) | 23(21)
Sch1:Art3A(2)(g) | (b)(ii) | 23(21)(b)(ii)
Sch1:Art3A(2)(g) | 23(21) | 23(21)
Sch1:Art3A(2)(h) | 23(18) | 23(18)
Sch1:Art3A(2)(i) | 23(18) | 23(18)
Sch1:Art3A(2)(j)(iii) | (2A) | Sch1:Art3(2A)
Sch1:Art3A(2)(j)(iii) | (2B) | Sch1:Art3(2B)
Sch1:Art3A(2)(j)(iii) | (2C) | Sch1:Art3(2C)
Sch1:Art3A(2)(j)(iii) | 3 | Sch1:Art3
Sch1:Art8(1) | (a) | Sch1:Art8(a)
Sch1:Art8(1) | (aa) | Sch1:Art8(aa)
Sch1:Art8(3) | (a) | Sch1:Art8(a)
Sch1:Art9(3) | (a) | Sch1:Art9(a)
Sch3 | 23 | 23
Sch3 | 23B | 23B
Sch3 | 34(a) | 34(a)
Sch3 | 78 | 78
Sch3 | First | Sch1
Sch3 | 1 | Sch1:Art1
Sch3 | 3(a) | Sch1:Art3(a)
Sch3 | (h) | Sch1:Art3(h)
Sch3:(a) | 3(b) | Sch1:Art3(b)
Sch3:(b) | 3(b) | Sch1:Art3(b)
Sch3:(b) | (ba) | Sch1:Art3(ba)
Sch3:(b) | 3A | Sch1:Art3A
Sch3:(b) | First | Sch1
Sch3:(b) | 6 | Sch1:Art6
Sch3:(b) | 8 | Sch1:Art8
Sch3:(b) | 9 | Sch1:Art9
Sch4 | 37(3) | 37(3)
Sch4 | 78(1) | 78(1)
Sch4:1 | 15 | 15
Sch4:1 | 15 | 15
Sch4:2 | 15A | 15A
Sch4:2 | 15A | 15A
Sch4:3 | 23 | 23
Sch4:3 | 23B | 23B
Sch4:3 | 23 | 23
Sch5 | 37(7) | 37(7)
Sch5 | 78(1) | 78(1)
2(1)(b) | 6B(1) | 6B(1)
3(2) | (3) | 3(3)
3(2) | 40(3) | 40(3)
3(2) | 68(1) | 68(1)
4(1) | First | Sch1
5(3) | (2) | 5(2)
6B(1) | (2) | 6B(2)
6B(2)(a)(iii) | 59 | 59
6B(2)(b) | 37 | 37
6B(2)(b) | 38 | 38
6D(3) | (2) | 6D(2)
9(1)(b) | (a) | 9(1)(a)
9(2) | (1) | 9(1)
9(4) | (1) | 9(1)
9(5) | (1) | 9(1)
9(5) | 46 | 46
12(2) | (1) | 12(1)
15(1) | 3(a) | Sch1:Art3(a)
15(1) | (b) | Sch1:Art3(b)
15(1) | (ba) | Sch1:Art3(ba)
15(1) | (bb) | Sch1:Art3(bb)
15(1) | (c) | Sch1:Art3(c)
15(1) | 9(c) | Sch1:Art9(c)
15(1) | First | Sch1
15(2) | (1) | 15(1)
15(2) | 23 | 23
15(2) | (1)(c) | 15(1)(c)
15(3) | 3(a) | Sch1:Art3(a)
15(3) | (b) | Sch1:Art3(b)
15(3) | (ba) | Sch1:Art3(ba)
15(3) | (bb) | Sch1:Art3(bb)
15(3) | (c) | Sch1:Art3(c)
15(3) | 9(c) | Sch1:Art9(c)
15(3) | First | Sch1
15(4) | 3(bd) | Sch1:Art3(bd)
15(4) | (be) | Sch1:Art3(be)
15(4) | First | Sch1
15(5) | 3(bg) | Sch1:Art3(bg)
15(5) | First | Sch1
15(6)(b) | 37 | 37
15(6)(b) | 38 | 38
15(8) | (7) | 15(7)
15(9) | (7) | 15(7)
15(9) | (8) | 15(8)
15(11) | 50 | 50
15(11) | 70AA | 70AA
15(11) | (7) | 15(7)
15(11) | (9) | 15(9)
15A(1) | 3(c) | Sch1:Art3(c)
15A(1) | First | Sch1
15A(1) | (3) | 15A(3)
15A(2) | (1) | 15A(1)
15A(2) | 23 | 23
15A(3) | (1) | 15A(1)
15A(4) | (1) | 15A(1)
15A(4)(b) | 37 | 37
15A(4)(b) | 38 | 38
15A(5)(b)(ii) | (a) | 15A(5)(a)
15A(5)(c) | (a) | 15A(5)(a)
15A(5)(d) | (b) | 15A(5)(b)
15A(6) | (5) | 15A(5)
15A(6)(a) | (5)(a) | 15A(5)(a)
15A(6)(b) | (a) | 15A(6)(a)
15A(6)(b) | (5)(a) | 15A(5)(a)
15A(6)(c) | (5)(a) | 15A(5)(a)
15A(6)(c) | (b) | 15A(6)(b)
15A(6)(c) | (a) | 15A(6)(a)
15A(7)(a)(ii) | (b) | 15A(7)(b)
15A(7)(c) | (a) | 15A(7)(a)
15A(7)(d)(ii) | (a) | 15A(7)(a)
15A(7)(d)(ii) | (b) | 15A(7)(b)
15A(7)(e) | (d) | 15A(7)(d)
15A(8) | (7)(c) | 15A(7)(c)
15A(8) | (e) | 15A(7)(e)
15A(8)(a) | (7)(a) | 15A(7)(a)
15A(8)(a) | (b) | 15A(7)(b)
15A(8)(b) | (7)(c) | 15A(7)(c)
15A(8)(b) | (7)(b) | 15A(7)(b)
15A(8)(b) | (d) | 15A(7)(d)
15A(8)(b) | (7)(b) | 15A(7)(b)
15A(8)(b) | (a) | 15A(8)(a)
15A(8)(b) | (a) | 15A(8)(a)
15A(8)(b) | (7)(b) | 15A(7)(b)
15A(8)(c) | (7)(a) | 15A(7)(a)
15A(8)(c) | (b) | 15A(7)(b)
15A(8)(c) | (a) | 15A(8)(a)
15A(9) | (1) | 15A(1)
15A(9) | (10) | 15A(10)
15A(9) | (22) | 15A(22)
15A(10) | (11) | 15A(11)
15A(10)(a) | (5)(a) | 15A(5)(a)
15A(10)(a) | (b) | 15A(5)(b)
15A(10)(b) | (7)(a) | 15A(7)(a)
15A(10)(b) | (b) | 15A(7)(b)
15A(10)(b) | (d) | 15A(7)(d)
15A(11) | (10) | 15A(10)
15A(12) | (13) | 15A(13)
15A(12)(a) | (7)(a) | 15A(7)(a)
15A(12)(a) | (b) | 15A(7)(b)
15A(12)(a) | (d) | 15A(7)(d)
15A(12)(b) | (5)(a) | 15A(5)(a)
15A(12)(b) | (b) | 15A(5)(b)
15A(12)(b) | (7)(a) | 15A(7)(a)
15A(12)(b) | (b) | 15A(7)(b)
15A(13) | (12) | 15A(12)
15A(14) | (15) | 15A(15)
15A(14)(a) | (7)(a) | 15A(7)(a)
15A(14)(a) | (b) | 15A(7)(b)
15A(14)(b) | (5)(a) | 15A(5)(a)
15A(14)(b) | (b) | 15A(5)(b)
15A(14)(b) | (7)(a) | 15A(7)(a)
15A(14)(b) | (b) | 15A(7)(b)
15A(14)(b) | (d) | 15A(7)(d)
15A(15) | (14) | 15A(14)
15A(16) | (10) | 15A(10)
15A(16) | (6)(b) | 15A(6)(b)
15A(16) | (c) | 15A(6)(c)
15A(16) | (10) | 15A(10)
15A(16) | (10)(a) | 15A(10)(a)
15A(17) | (12) | 15A(12)
15A(17) | (8)(b) | 15A(8)(b)
15A(17) | (c) | 15A(8)(c)
15A(17) | (12) | 15A(12)
15A(17) | (12)(a) | 15A(12)(a)
15A(18) | (14) | 15A(14)
15A(18) | (8)(c) | 15A(8)(c)
15A(18) | (14) | 15A(14)
15A(18) | (14)(a) | 15A(14)(a)
15A(19) | (20) | 15A(20)
15A(19)(a) | (5)(a) | 15A(5)(a)
15A(19)(a) | (b) | 15A(5)(b)
15A(19)(b) | (7)(a) | 15A(7)(a)
15A(19)(b) | (b) | 15A(7)(b)
15A(19)(b) | (d) | 15A(7)(d)
15A(19)(c)(i)(A) | (5)(a) | 15A(5)(a)
15A(19)(c)(i)(B) | (5)(c) | 15A(5)(c)
15A(19)(c)(i)(B) | (A) | 15A(19)(c)(i)(A)
15A(19)(c)(i)(C) | (5)(b) | 15A(5)(b)
15A(19)(c)(i)(D) | (5)(d) | 15A(5)(d)
15A(19)(c)(i)(D) | (C) | 15A(19)(c)(i)(C)
15A(19)(d)(i)(A) | (7)(a) | 15A(7)(a)
15A(19)(d)(i)(B) | (7)(b) | 15A(7)(b)
15A(19)(d)(i)(C) | (7)(c) | 15A(7)(c)
15A(19)(d)(i)(C) | (A) | 15A(19)(d)(i)(A)
15A(19)(d)(i)(C) | (B) | 15A(19)(d)(i)(B)
15A(19)(d)(i)(D) | (7)(d) | 15A(7)(d)
15A(19)(d)(i)(E) | (7)(e) | 15A(7)(e)
15A(19)(d)(i)(E) | (D) | 15A(19)(d)(i)(D)
15A(19)(e)(i)(A) | (7)(a) | 15A(7)(a)
15A(19)(e)(i)(B) | (7)(b) | 15A(7)(b)
15A(19)(e)(i)(C) | (7)(c) | 15A(7)(c)
15A(19)(e)(i)(C) | (A) | 15A(19)(e)(i)(A)
15A(19)(e)(i)(C) | (B) | 15A(19)(e)(i)(B)
15A(20) | (19) | 15A(19)
15A(21) | (22) | 15A(22)
15A(21)(a) | (7)(a) | 15A(7)(a)
15A(21)(a) | (b) | 15A(7)(b)
15A(21)(b) | (7)(a) | 15A(7)(a)
15A(21)(c) | (5)(a) | 15A(5)(a)
15A(21)(c) | (b) | 15A(5)(b)
15A(21)(d)(i)(A) | (7)(a) | 15A(7)(a)
15A(21)(d)(i)(B) | (7)(b) | 15A(7)(b)
15A(21)(d)(i)(C) | (7)(c) | 15A(7)(c)
15A(21)(d)(i)(C) | (A) | 15A(21)(d)(i)(A)
15A(21)(d)(i)(C) | (B) | 15A(21)(d)(i)(B)
15A(21)(d)(i)(D) | (7)(d) | 15A(7)(d)
15A(21)(d)(i)(E) | (7)(e) | 15A(7)(e)
15A(21)(d)(i)(E) | (D) | 15A(21)(d)(i)(D)
15A(21)(e)(i)(A) | (7)(a) | 15A(7)(a)
15A(21)(e)(i)(B) | (7)(b) | 15A(7)(b)
15A(21)(e)(i)(C) | (7)(c) | 15A(7)(c)
15A(21)(e)(i)(C) | (A) | 15A(21)(e)(i)(A)
15A(21)(e)(i)(C) | (B) | 15A(21)(e)(i)(B)
15A(22) | (21) | 15A(21)
15A(23) | (10) | 15A(10)
15A(23) | (22) | 15A(22)
15A(23) | (35) | 15A(35)
15A(24) | (1) | 15A(1)
15A(25) | (1) | 15A(1)
15A(26) | 75 | 75
15A(26) | 75 | 75
15A(26)(a) | (6)(a) | 15A(6)(a)
15A(26)(a) | (8)(a) | 15A(8)(a)
15A(26)(a) | 75(1)(a) | 75(1)(a)
15A(26)(a)(ii) | (5)(a) | 15A(5)(a)
15A(26)(a)(ii) | (b) | 15A(5)(b)
15A(26)(a)(ii) | (7)(a) | 15A(7)(a)
15A(26)(a)(ii) | (b) | 15A(7)(b)
15A(26)(b) | (6)(b) | 15A(6)(b)
15A(26)(b) | (8)(b) | 15A(8)(b)
15A(26)(b) | 75(1)(a) | 75(1)(a)
15A(26)(b) | (6)(b) | 15A(6)(b)
15A(26)(b) | (8)(b) | 15A(8)(b)
15A(26)(c) | (6)(c) | 15A(6)(c)
15A(26)(c) | (8)(c) | 15A(8)(c)
15A(26)(c) | 75(1)(a) | 75(1)(a)
15A(27) | (6)(b) | 15A(6)(b)
15A(27) | (c) | 15A(6)(c)
15A(27) | (8)(b) | 15A(8)(b)
15A(27) | (c) | 15A(8)(c)
15A(27) | (29) | 15A(29)
15A(28)(b) | (35) | 15A(35)
15A(28)(c)(ii) | (30) | 15A(30)
15A(28)(d)(ii) | (30) | 15A(30)
15A(29) | (27) | 15A(27)
15A(30) | (28) | 15A(28)
15A(31) | (28) | 15A(28)
15A(32) | (27) | 15A(27)
15A(32) | (28) | 15A(28)
15A(32) | (27) | 15A(27)
15A(34) | 50 | 50
15A(34) | 70AA | 70AA
15A(34) | (27) | 15A(27)
15A(34) | (28) | 15A(28)
15A(34) | (32) | 15A(32)
15A(35)(a) | (6)(b) | 15A(6)(b)
15A(35)(a) | (c) | 15A(6)(c)
15A(35)(a) | (8)(b) | 15A(8)(b)
15A(35)(a) | (c) | 15A(8)(c)
15A(35)(a) | (9) | 15A(9)
15A(35)(a) | (10) | 15A(10)
15A(36) | (35)(b) | 15A(35)(b)
15A(36) | (7) | 15A(7)
15A(38)(b) | (a) | 15A(38)(a)
16(3) | (2) | 16(2)
16(4) | (3) | 16(3)
16(4)(b) | (a) | 16(4)(a)
16(6) | (5) | 16(5)
18(1) | 17 | 17
18(2) | (1) | 18(1)
18(3) | (1) | 18(1)
21(2) | (1) | 21(1)
21(2)(c) | (a) | 21(2)(a)
21(2)(d) | (b) | 21(2)(b)
21(2)(d) | (1) | 21(1)
21(3) | (2)(b) | 21(2)(b)
21(3) | 16(2) | 16(2)
21(4) | (1) | 21(1)
21(4) | 37 | 37
21(5) | (1) | 21(1)
21(5) | (4) | 21(4)
21(6) | (1) | 21(1)
21(7) | (6)(a) | 21(6)(a)
21(7) | (6) | 21(6)
21(7)(a) | (6) | 21(6)
22(2) | (1) | 22(1)
22(3) | (1) | 22(1)
22(3) | (2) | 22(2)
22(6) | (7) | 22(7)
22(7) | (6) | 22(6)
22(7)(a)(iii) | (6)(g) | 22(6)(g)
22A(1) | 22 | 22
22A(1) | First | Sch1
22A(1)(b) | 22A | 22A
22A(2) | (1) | 22A(1)
22A(3)(a) | 16 | 16
22A(3)(c) | (1) | 22A(1)
22A(4) | 22A | 22A
22A(4) | (1) | 22A(1)
22A(5) | (4) | 22A(4)
22A(6)(b) | (1) | 22A(1)
22A(7) | (6) | 22A(6)
22A(10) | (9)(a) | 22A(9)(a)
22A(10) | (b) | 22A(9)(b)
22A(11) | 22(3) | 22(3)
22A(12) | 22(5) | 22(5)
22A(13) | 22 | 22
22A(14) | (15) | 22A(15)
22A(14) | 22A | 22A
22A(15)(a) | 22A | 22A
22A(15)(a) | 22B | 22B
22A(15)(b)(i)(A) | 22A | 22A
22A(15)(b)(i)(B) | 22A | 22A
22A(15)(b)(ii) | 22A | 22A
22A(15)(f)(i) | 22A | 22A
22A(15)(f)(ii) | 22A | 22A
22A(16)(b) | 77 | 77
22B(1) | 22A | 22A
22B(1) | (2) | 22B(2)
22B(2) | 22A | 22A
22B(3)(a) | 22A | 22A
22B(3)(a)(ii) | 22A(15)(g) | 22A(15)(g)
22B(5)(b) | 22A | 22A
22B(6) | 22A | 22A
23(2)(b) | 23B | 23B
23(2)(b) | 23C | 23C
23(2)(b) | 3A | Sch1:Art3A
23(2)(b) | First | Sch1
23(2)(b) | 2A | Sch3:Art2A
23(2)(b) | Third | Sch3
23(3) | (4) | 23(4)
23(3)(d) | (8) | 23(8)
23(3)(d) | 23B | 23B
23(3)(d) | 23C | 23C
23(3)(d) | 3A | Sch1:Art3A
23(3)(d) | First | Sch1
23(3)(d) | 2A | Sch3:Art2A
23(3)(d) | Third | Sch3
23(4) | (3) | 23(3)
23(5)(b)(ii) | 23B | 23B
23(5)(b)(ii) | 23C | 23C
23(5)(b)(ii) | 3A | Sch1:Art3A
23(5)(b)(ii) | First | Sch1
23(5)(b)(ii) | 2A | Sch3:Art2A
23(5)(b)(ii) | Third | Sch3
23(6) | (7) | 23(7)
23(6)(c) | (8) | 23(8)
23(6)(c) | 23B | 23B
23(6)(c) | 23C | 23C
23(6)(c) | 3A | Sch1:Art3A
23(6)(c) | First | Sch1
23(6)(c) | 2A | Sch3:Art2A
23(6)(c) | Third | Sch3
23(7) | (6) | 23(6)
23(8) | (3)(d) | 23(3)(d)
23(8) | (6)(c) | 23(6)(c)
23(9) | 3(c) | Sch1:Art3(c)
23(9) | First | Sch1
23(10) | 3A | Sch1:Art3A
23(10) | First | Sch1
23(11) | 3A | Sch1:Art3A
23(11) | First | Sch1
23(11)(a) | 23 | 23
23(11)(b) | 23 | 23
23(12) | 3A | Sch1:Art3A
23(12) | First | Sch1
23(13) | 23A | 23A
23(13) | 23C | 23C
23(13) | 3A | Sch1:Art3A
23(13) | First | Sch1
23(13)(a) | 23 | 23
23(13)(b) | 23 | 23
23(13)(b) | 23 | 23
23(14) | (13)(b) | 23(13)(b)
23(15) | (13)(b) | 23(13)(b)
23(16) | (13) | 23(13)
23(16) | (14) | 23(14)
23(16) | (15) | 23(15)
23(16) | 23 | 23
23(17) | (14)(b) | 23(14)(b)
23(17) | (15)(b) | 23(15)(b)
23(17) | (16) | 23(16)
23(18) | (14)(b) | 23(14)(b)
23(18) | (15)(b) | 23(15)(b)
23(18) | (16) | 23(16)
23(18) | (17) | 23(17)
23(19) | (14)(b) | 23(14)(b)
23(19) | (15)(b) | 23(15)(b)
23(19) | (16) | 23(16)
23(19) | (17) | 23(17)
23(19) | (18) | 23(18)
23(19) | (18) | 23(18)
23(20) | 23A | 23A
23(20) | 3A | Sch1:Art3A
23(20) | First | Sch1
23(20)(d) | 23 | 23
23(21) | 23A | 23A
23(21) | 23D | 23D
23(21) | 3A | Sch1:Art3A
23(21) | First | Sch1
23(21) | 23A | 23A
23(21) | 23B | 23B
23(21) | 23C | 23C
23(21)(c) | 23 | 23
23(21)(b) | 23 | 23
23(21)(b) | 23D | 23D
23(21)(b) | 23A | 23A
23(21)(b) | 23B | 23B
23(21)(b) | 23C | 23C
23(21)(b) | (13)(a) | 23(13)(a)
23(21)(b) | (13)(b) | 23(13)(b)
23(21)(b)(i) | (16) | 23(16)
23(21)(c) | (i) | 23(21)(b)(i)
23(21)(c) | (ii) | 23(21)(b)(ii)
23(21)(c) | (b) | 23(21)(b)
23(22) | 23A | 23A
23(22) | 23C | 23C
23(22) | 3A | Sch1:Art3A
23(22) | First | Sch1
23(23) | (5) | 23(5)
23(23) | (6) | 23(6)
23(23) | (13)(b) | 23(13)(b)
23(23) | (14) | 23(14)
23(23) | (15) | 23(15)
23(23)(c) | (18) | 23(18)
23(23)(c) | (16) | 23(16)
23(23)(d) | 23 | 23
23A(1)(c) | 23 | 23
23A(2) | (1) | 23A(1)
23A(3)(c) | 23 | 23
23B(1) | 23 | 23
23B(1) | 23A | 23A
23B(1)(a) | 3A | Sch1:Art3A
23B(1)(a) | First | Sch1
23B(1)(a) | 2A | Sch3:Art2A
23B(1)(a) | Third | Sch3
23B(1)(b) | 3A | Sch1:Art3A
23B(1)(b) | First | Sch1
23B(1)(b) | 2A | Sch3:Art2A
23B(1)(b) | Third | Sch3
23B(1)(c) | 23 | 23
23B(1)(c) | 3A | Sch1:Art3A
23B(1)(c) | First | Sch1
23B(2) | 23 | 23
23B(2) | 23A | 23A
23B(2)(a) | 3A | Sch1:Art3A
23B(2)(a) | First | Sch1
23B(2)(a) | 2A | Sch3:Art2A
23B(2)(a) | Third | Sch3
23B(2)(b) | 3A | Sch1:Art3A
23B(2)(b) | First | Sch1
23B(2)(b) | 2A | Sch3:Art2A
23B(2)(b) | Third | Sch3
23B(2)(c) | 23 | 23
23B(2)(c) | 3A | Sch1:Art3A
23B(2)(c) | First | Sch1
23B(3) | (2) | 23B(2)
23C(1)(a) | (3) | 23C(3)
23C(1)(b) | 3(c) | Sch1:Art3(c)
23C(1)(b) | First | Sch1
23C(2) | (1) | 23C(1)
23C(2) | 3(c) | Sch1:Art3(c)
23C(2) | First | Sch1
23C(2)(b) | 23 | 23
23C(3) | (1) | 23C(1)
23C(3)(h) | (1)(a) | 23C(1)(a)
23C(4) | (2) | 23C(2)
23C(4) | 3(c) | Sch1:Art3(c)
23C(4) | First | Sch1
23C(4) | 31 | 31
23C(4) | 32A | 32A
23C(4) | 32C | 32C
23C(4) | 33 | 33
23C(5) | (1)(a) | 23C(1)(a)
23C(5) | (2) | 23C(2)
23C(6)(a) | (7) | 23C(7)
23C(6)(c) | 23 | 23
23C(7) | (6) | 23C(6)
23C(7)(b) | (6)(a) | 23C(6)(a)
23C(8) | (6) | 23C(6)
23C(9) | 23 | 23
23C(9) | 23A | 23A
23C(9) | 23B | 23B
23C(9) | 23 | 23
23C(9) | 23 | 23
23C(9) | 23 | 23
23C(10) | 23 | 23
23C(10) | (9) | 23C(9)
23C(10)(a) | 23 | 23
23C(10)(c) | 23 | 23
23C(12) | 23 | 23
23C(12)(a) | (1) | 23C(1)
23C(12)(b) | (2)(b) | 23C(2)(b)
23C(12)(c) | (a) | 23C(12)(a)
23D(1) | 23 | 23
23D(1) | 23C | 23C
23D(1) | (2) | 23D(2)
23D(2) | 23 | 23
23D(2) | 23C | 23C
23D(2) | 23 | 23
23D(3) | 23 | 23
23D(3)(a) | 23(8)(b) | 23(8)(b)
23D(3)(b) | 23(11) | 23(11)
23D(3)(b) | (13) | 23(13)
23D(3)(b) | (16) | 23(16)
23D(3)(c) | 23(21) | 23(21)
23D(3)(d) | 23C(6)(c) | 23C(6)(c)
23D(3)(e) | 23 | 23
23D(3)(e) | 23C | 23C
23D(3)(e) | 23 | 23
23D(3)(e) | 23A | 23A
23D(3)(e) | 23B | 23B
23D(3)(e) | 23C | 23C
23D(4) | 23 | 23
23D(4) | (3)(c) | 23D(3)(c)
23D(4)(b)(iii) | (i) | 23D(4)(b)(i)
23D(4)(b)(iii) | (ii) | 23D(4)(b)(ii)
23D(5) | 23 | 23
23D(5)(a) | (3)(c) | 23D(3)(c)
23D(6) | 23 | 23
23D(6) | 23 | 23
23D(6) | 23C | 23C
27(2) | (1) | 27(1)
32(1) | 32A | 32A
32(1) | 32B | 32B
32(1)(b) | 32A | 32A
32(1)(b) | 32B | 32B
32(1)(b) | 32A | 32A
32(1)(b) | 32B | 32B
32(2)(a) | (3) | 32(3)
32(3) | (2) | 32(2)
32(4) | (2)(b) | 32(2)(b)
32(5)(a)(ii) | (i) | 32(5)(a)(i)
32(5)(b)(ii) | (i) | 32(5)(b)(i)
32(5)(c)(ii) | (i) | 32(5)(c)(i)
32A(2)(b)(i)(B) | 32 | 32
32A(3) | (2) | 32A(2)
32A(4) | (6) | 32A(6)
32A(4) | (7) | 32A(7)
32A(5) | (2) | 32A(2)
32A(6) | (7) | 32A(7)
32A(6) | (4) | 32A(4)
32A(6)(a) | (2)(a) | 32A(2)(a)
32A(6)(b) | (2)(b) | 32A(2)(b)
32A(7) | (6) | 32A(6)
32A(7) | (4) | 32A(4)
32A(7) | (4) | 32A(4)
32A(7) | (6) | 32A(6)
32A(8) | 32(5) | 32(5)
32A(8) | 31(3) | 31(3)
32B(1) | (3) | 32B(3)
32B(1)(c) | (2) | 32B(2)
32B(2) | (1) | 32B(1)
32B(3) | (1) | 32B(1)
32B(4) | 32(5) | 32(5)
32C(2) | (1) | 32C(1)
33(1) | (2) | 33(2)
33(2) | (1) | 33(1)
33A(1) | (2) | 33A(2)
33B(2) | 33A | 33A
33C(1) | 39A | 39A
33C(1) | 33A | 33A
33C(1) | 40 | 40
33C(2) | (1) | 33C(1)
33C(3) | (2) | 33C(2)
33C(3) | (1) | 33C(1)
33C(3) | (2) | 33C(2)
33C(4) | 50 | 50
33C(4) | 70AA | 70AA
33C(4) | (2) | 33C(2)
33C(4) | (3) | 33C(3)
33C(5) | 33B(2) | 33B(2)
33C(5) | (3) | 33C(3)
33C(6) | 39A | 39A
33C(6) | 40 | 40
33C(6) | 33A | 33A
33C(6)(a) | (1) | 33C(1)
33C(6)(a) | (5) | 33C(5)
34(a) | Third | Sch3
36(a) | 34 | 34
36(e) | 34 | 34
37(2) | (1) | 37(1)
37(3) | (1) | 37(1)
37(3) | Fourth | Sch4
37(4) | (1) | 37(1)
37(5) | (1) | 37(1)
37(5) | (4) | 37(4)
37(7) | (1) | 37(1)
37(7) | Fifth | Sch5
38(1) | 37 | 37
38(1)(b) | 37 | 37
38(2) | (3) | 38(3)
38(2) | (1) | 38(1)
38(3) | 15A(1) | 15A(1)
39 | 37 | 37
39 | 38 | 38
39A(4) | (3) | 39A(3)
39A(7) | (6) | 39A(6)
39A(9) | (6) | 39A(6)
39A(9) | 33A | 33A
40(1) | 39A(5) | 39A(5)
40(2) | (1) | 40(1)
40(2) | 39A(5) | 39A(5)
40(4)(a) | 33A | 33A
40(4)(a) | 33A(1) | 33A(1)
40(4)(a) | 33A(5) | 33A(5)
40(7) | 33A(3) | 33A(3)
40(7) | 33B | 33B
41 | 40 | 40
46(1)(b) | (a) | 46(1)(a)
46(1)(c) | (a) | 46(1)(a)
46(3) | 6D(3) | 6D(3)
48 | 46 | 46
49 | 46 | 46
49 | 4 | Part4
51(2) | (1) | 51(1)
51(3) | (1) | 51(1)
52(2) | (1) | 52(1)
52(2) | 46 | 46
53(1) | 51 | 51
53(2) | 46 | 46
53(3) | 51 | 51
53(4) | 46 | 46
55(2) | (1) | 55(1)
57(1) | (2) | 57(2)
57(2) | (1) | 57(1)
58(2) | (1) | 58(1)
58(3) | (1) | 58(1)
59(1)(a) | 60A(1)(a) | 60A(1)(a)
59(1)(a) | (b) | 60A(1)(b)
59(1)(b) | 60A(2) | 60A(2)
60 | 60C | 60C
60A(3)(a) | (1) | 60A(1)
60A(3)(a) | 60I(1) | 60I(1)
60A(3)(a) | 60J(1) | 60J(1)
60A(3)(b) | (2) | 60A(2)
60A(3)(b) | 60I(2) | 60I(2)
60A(3)(b) | 60J(2) | 60J(2)
60B | 60C | 60C
60B | 60F | 60F
60B | 60H(2) | 60H(2)
60C(3) | (1) | 60C(1)
60C(3) | (2)(a) | 60C(2)(a)
60C(4) | (2)(b) | 60C(2)(b)
60C(5) | (3) | 60C(3)
60F(4) | 25(2) | 25(2)
60F(4) | (3) | 25(3)
60F(4) | 37 | 37
60F(5) | 38(1) | 38(1)
60F(5) | (4) | 38(4)
60F(6) | 51 | 51
60F(6) | 52(3) | 52(3)
60F(6) | 53 | 53
60G | 60B | 60B
60G | 60F | 60F
60G | 60H(1) | 60H(1)
60H(1)(b) | 60A(2) | 60A(2)
60I(4)(a) | (3)(a) | 60I(3)(a)
60I(4)(a) | (b) | 60I(3)(b)
60I(7) | (6) | 60I(6)
60I(7) | (6)(b) | 60I(6)(b)
60I(8) | (6) | 60I(6)
60I(8) | (7) | 60I(7)
60I(8) | 59(1) | 59(1)
60I(9) | (6) | 60I(6)
60J(4)(a) | (3)(a) | 60J(3)(a)
60J(4)(a) | (b) | 60J(3)(b)
60J(7) | (6) | 60J(6)
60J(7) | (6)(b) | 60J(6)(b)
60J(8) | (6) | 60J(6)
60J(8) | (7) | 60J(7)
60J(8) | 59(1) | 59(1)
60J(9) | (6) | 60J(6)
60K(1) | 22A | 22A
60K(2) | 22A | 22A
60K(3) | 22A | 22A
60K(3) | 22A(14) | 22A(14)
60K(4) | 22A(3)(c) | 22A(3)(c)
60K(5) | 22A(15) | 22A(15)
60L(1) | 23 | 23
60L(1) | 23A | 23A
60L(1) | 23B | 23B
60L(1) | 23C | 23C
60L(1) | 23D | 23D
60L(2) | (1)(a) | 60L(1)(a)
60L(2) | 23 | 23
60L(2) | 23A | 23A
60L(2) | 23B | 23B
60L(2) | 23C | 23C
60L(3) | (1)(b) | 60L(1)(b)
60L(3)(e) | 23C(1) | 23C(1)
60L(3)(e) | 23C(1) | 23C(1)
60L(3)(e) | (2) | 23C(2)
60L(3)(e) | (4) | 23C(4)
60L(3)(e) | (5) | 23C(5)
60L(3)(e)(vi) | 23C(1)(a) | 23C(1)(a)
60L(4) | 23 | 23
60L(4) | 23A | 23A
60L(4) | 23B | 23B
60L(4)(a) | 23(22)(a) | 23(22)(a)
60L(4)(c) | 23(11)(a) | 23(11)(a)
60L(4)(c) | (b) | 23(11)(b)
60L(4)(d) | 23(8) | 23(8)
60L(4)(e) | 23(12) | 23(12)
60L(4)(e) | (a) | 60L(4)(a)
60L(4)(e) | 23(12) | 23(12)
60L(4)(e) | 23 | 23
60L(4)(f) | 23A(3) | 23A(3)
60L(4)(f) | 23 | 23
60L(5) | 23(20)(d) | 23(20)(d)
60L(7) | 23C | 23C
60M(1) | 21(2) | 21(2)
60M(1) | (6) | 21(6)
60M(2) | 22(2) | 22(2)
60M(2) | 22(3) | 22(3)
60M(2) | (1) | 60M(1)
60M(2) | (1) | 60M(1)
60M(3) | 22(2) | 22(2)
60M(3) | 22(3) | 22(3)
60M(3) | (1) | 60M(1)
60M(3) | (1) | 60M(1)
60M(3) | (1) | 60M(1)
60M(3) | (1) | 60M(1)
60M(4) | 22(4) | 22(4)
60M(5) | 22(4) | 22(4)
60M(6) | 33 | 33
60M(7) | 70B | 70B
60M(8) | First | Sch1
62(a) | 5 | 5
62(d) | 32A(2) | 32A(2)
63(b) | 9(1) | 9(1)
63(c) | 9(1) | 9(1)
63(c)(i) | 9(1)(a) | 9(1)(a)
63(c)(iii) | 9(1) | 9(1)
65(2) | (3) | 65(3)
65(3) | (1) | 65(1)
65(4) | (2) | 65(2)
65(5) | (2) | 65(2)
66(2) | (1) | 66(1)
68A(2) | (1) | 68A(1)
68B(1) | (3) | 68B(3)
70(2) | (1) | 70(1)
70(4) | (1) | 70(1)
70(6) | (1) | 70(1)
70(6)(a) | (1) | 70(1)
70(6)(a)(i) | (1) | 70(1)
70(6)(a)(ii) | (b) | 70(6)(b)
70(6)(a)(ii) | (e) | 70(6)(e)
70(6)(a)(ii) | (1) | 70(1)
70(6)(b)(i) | (1) | 70(1)
70(6)(c) | (b) | 70(6)(b)
70(6)(c) | (a)(i) | 70(6)(a)(i)
70(6)(d) | (c) | 70(6)(c)
70(6)(d)(i) | (a)(ii) | 70(6)(a)(ii)
70(6)(d)(i) | (e) | 70(6)(e)
70(6)(e) | (b) | 70(6)(b)
70(8)(b) | (c) | 70(8)(c)
70(8)(c) | (b) | 70(8)(b)
70(8)(c) | (b) | 70(8)(b)
70(8)(c) | (a) | 70(8)(a)
70(9) | (8) | 70(8)
70(9)(a) | (8)(a) | 70(8)(a)
70(9)(b) | (8)(b) | 70(8)(b)
70C(4) | (3) | 70C(3)
70C(5) | (1) | 70C(1)
70C(5) | (4) | 70C(4)
70C(5) | (3) | 70C(3)
70C(6) | (1) | 70C(1)
70C(6) | (4) | 70C(4)
70C(8) | (4) | 70C(4)
70C(8) | (7) | 70C(7)
70C(8) | (1) | 70C(1)
70C(9)(b) | (1) | 70C(1)
71(2) | 23 | 23
71(3) | (2) | 71(2)
71(4) | (2) | 71(2)
73(2) | (1) | 73(1)
74(2) | (1) | 74(1)
74(2) | (6) | 74(6)
74(2)(a) | (8) | 74(8)
74(2)(b)(ii) | (8) | 74(8)
74(4) | (3) | 74(3)
74(5) | (1) | 74(1)
74(6) | (1) | 74(1)
74(6) | (2) | 74(2)
74(7) | (6) | 74(6)
74(7) | (5) | 74(5)
74(8) | (6) | 74(6)
74(9) | (8) | 74(8)
74(10) | (6) | 74(6)
74(10) | (9) | 74(9)
74(10) | (8) | 74(8)
74(10) | (9) | 74(9)
74(12) | 50 | 50
74(12) | 70AA | 70AA
74(12) | (6) | 74(6)
74(12) | (9) | 74(9)
74(12) | (10) | 74(10)
78(1) | First | Sch1
78(1) | Third | Sch3
78(1) | Fourth | Sch4
78(1) | Fifth | Sch5
78(2) | First | Sch1
78(2) | Third | Sch3
78(2) | 16 | 16
78(2) | 18 | 18
78(2) | 21 | 21
78(2) | 22 | 22
78(2) | 24 | 24
78(2) | 31 | 31
78(2) | 32A(4) | 32A(4)
78(2) | (7) | 32A(7)
78(2) | 32C | 32C
78(2) | 33 | 33
78(3) | (2) | 78(2)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
23(2)(b) | 2A | Sch3:Art2A | text lost by the parser
23(3)(d) | 2A | Sch3:Art2A | text lost by the parser
23(5)(b)(ii) | 2A | Sch3:Art2A | text lost by the parser
23(6)(c) | 2A | Sch3:Art2A | text lost by the parser
23B(1)(a) | 2A | Sch3:Art2A | text lost by the parser
23B(1)(b) | 2A | Sch3:Art2A | text lost by the parser
23B(2)(a) | 2A | Sch3:Art2A | text lost by the parser
23B(2)(b) | 2A | Sch3:Art2A | text lost by the parser
60B | 60H(2) | 60H(2) | spent"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Land Acquisition Act 1966. -/
noncomputable def toLandAcquisitionAct : Tree Ref := refs% "
Sch1:Art3(8) | 5 | 5"

theorem toLandAcquisitionAct_checked : Checked provisions LandAcquisitionAct.provisions toLandAcquisitionAct .nil :=
  checked LandAcquisitionAct.sorted (by decide +kernel)

/-- To Housing and Development Act 1959. -/
noncomputable def toHousingAndDevelopmentAct : Tree Ref := refs% "
Sch5:1(a) | 4 | Part4
Sch5:1(b) | 4B | Part4B
Sch5:1(b) | 4 | Part4"

theorem toHousingAndDevelopmentAct_checked : Checked provisions HousingAndDevelopmentAct.provisions toHousingAndDevelopmentAct .nil :=
  checked HousingAndDevelopmentAct.sorted (by decide +kernel)

/-- To Planning Act 1998. -/
noncomputable def toPlanningAct : Tree Ref := refs% "
2(1)(c) | 2 | 2
22A(15)(g)(i) | 14(4) | 14(4)
22A(15)(g)(ii) | 21(6) | 21(6)
23D(4)(b)(i) | 14(4) | 14(4)
23D(4)(b)(ii) | 21(6) | 21(6)"

theorem toPlanningAct_checked : Checked provisions PlanningAct.provisions toPlanningAct .nil :=
  checked PlanningAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
15(1)(c) | 26 | 26
15(3) | 27 | 27
15(4)(c) | 26 | 26
15(4)(d) | 27 | 27
15(5)(c) | 26 | 26
15(5)(d) | 27 | 27
31(1) | 26 | 26
31(2) | 27 | 27"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Business Names Registration Act 2014. -/
noncomputable def toBusinessNamesRegistrationAct : Tree Ref := refs% "
15(12)(d) | 2(1) | 2(1)
31(3)(b) | 2(1) | 2(1)"

theorem toBusinessNamesRegistrationAct_checked : Checked provisions BusinessNamesRegistrationAct.provisions toBusinessNamesRegistrationAct .nil :=
  checked BusinessNamesRegistrationAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
15(12)(d) | 4(1) | 4(1)
15A(37)(c) | 5 | 5
31(3)(b) | 4(1) | 4(1)
32C(1) | 215A | 215A
32C(1) | 215H | 215H
32C(2) | 215F | 215F
33(2) | 215D | 215D"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Business Trusts Act 2004. -/
noncomputable def toBusinessTrustsAct : Tree Ref := refs% "
15(12)(d) | 2 | 2"

theorem toBusinessTrustsAct_checked : Checked provisions BusinessTrustsAct.provisions toBusinessTrustsAct .nil :=
  checked BusinessTrustsAct.sorted (by decide +kernel)

/-- To Income Tax Act 1947. -/
noncomputable def toIncomeTaxAct : Tree Ref := refs% "
15A(6)(c) | 37O | 37O
15A(6)(c) | 37O | 37O
15A(8)(c) | 37O | 37O
15A(8)(c) | 37O | 37O
15A(26)(c) | 37O(6) | 37O(6)
15A(37)(c) | 2(1) | 2(1)"

theorem toIncomeTaxAct_checked : Checked provisions IncomeTaxAct.provisions toIncomeTaxAct .nil :=
  checked IncomeTaxAct.sorted (by decide +kernel)

/-- To Accounting Standards Act 2007. -/
noncomputable def toAccountingStandardsAct : Tree Ref := refs% "
15A(37)(c) | 3 | Part3"

theorem toAccountingStandardsAct_checked : Checked provisions AccountingStandardsAct.provisions toAccountingStandardsAct .nil :=
  checked AccountingStandardsAct.sorted (by decide +kernel)

/-- To Building Control Act 1989. -/
noncomputable def toBuildingControlAct : Tree Ref := refs% "
22(6)(f) | 24 | 24"

theorem toBuildingControlAct_checked : Checked provisions BuildingControlAct.provisions toBuildingControlAct .nil :=
  checked BuildingControlAct.sorted (by decide +kernel)

/-- To Land Titles (Strata) Act 1967. -/
noncomputable def toLandTitlesStrataAct : Tree Ref := refs% "
22(6)(g) | 84A | 84A
22(6)(g) | 84D | 84D
22(6)(g) | 84E | 84E
22(6)(g) | 84FA | 84FA
36(i) | 125 | 125
36(i) | 126 | 126"

theorem toLandTitlesStrataAct_checked : Checked provisions LandTitlesStrataAct.provisions toLandTitlesStrataAct .nil :=
  checked LandTitlesStrataAct.sorted (by decide +kernel)

/-- To Securities and Futures Act 2001. -/
noncomputable def toSecuritiesAndFuturesAct : Tree Ref := refs% "
31(3)(b) | 81SH | 81SH
32C(3)(b) | 81SH | 81SH"

theorem toSecuritiesAndFuturesAct_checked : Checked provisions SecuritiesAndFuturesAct.provisions toSecuritiesAndFuturesAct .nil :=
  checked SecuritiesAndFuturesAct.sorted (by decide +kernel)

/-- To Limitation Act 1959. -/
noncomputable def toLimitationAct : Tree Ref := refs% "
50(5) | 6(4) | 6(4)"

theorem toLimitationAct_checked : Checked provisions LimitationAct.provisions toLimitationAct .nil :=
  checked LimitationAct.sorted (by decide +kernel)

/-- To Electronic Transactions Act 2010. -/
noncomputable def toElectronicTransactionsAct : Tree Ref := refs% "
59(1) | 2(1) | 2(1)"

theorem toElectronicTransactionsAct_checked : Checked provisions ElectronicTransactionsAct.provisions toElectronicTransactionsAct .nil :=
  checked ElectronicTransactionsAct.sorted (by decide +kernel)

/-- To Variable Capital Companies Act 2018. -/
noncomputable def toVariableCapitalCompaniesAct : Tree Ref := refs% "
60I(4)(b) | 29 | 29
60J(4)(b) | 29 | 29
60N(b) | 29 | 29"

theorem toVariableCapitalCompaniesAct_checked : Checked provisions VariableCapitalCompaniesAct.provisions toVariableCapitalCompaniesAct .nil :=
  checked VariableCapitalCompaniesAct.sorted (by decide +kernel)

/-- To Inland Revenue Authority of Singapore Act 1992. -/
noncomputable def toInlandRevenueAuthorityOfSingaporeAct : Tree Ref := refs% "
70(8)(c) | 9(3) | 9(3)"

theorem toInlandRevenueAuthorityOfSingaporeAct_checked : Checked provisions InlandRevenueAuthorityOfSingaporeAct.provisions toInlandRevenueAuthorityOfSingaporeAct .nil :=
  checked InlandRevenueAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch1:Art3(1)(c) | 8(1)(a) | subsidiary
Sch1:Art3(1)(c) | Order 2010 | subsidiary
Sch1:Art3(1)(b)(ii) | 8(1)(b) | subsidiary
Sch1:Art3(1)(b)(ii) | Order 2010 | subsidiary
Sch1:Art3(2B)(a) | the Schedule | subsidiary
Sch1:Art3(2B)(a) | Order 2010 | subsidiary
Sch1:Art3(2C) | 6 | subsidiary
Sch1:Art3(2C) | Order 2010 | subsidiary
6B(1) | 6B | earlierVersion
74(4) | (3) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch1:Art3(7)(b) | (ii) | treatyNumbering
Sch1:Art3(7)(b) | (iii) | treatyNumbering
Sch1:Art3(7)(b) | (iv) | treatyNumbering
Sch1:Art3(7)(b) | (v) | treatyNumbering
Sch1:Art3(7)(b) | (vi) | treatyNumbering
Sch1:Art3(7)(b) | (vii) | treatyNumbering
Sch1:Art3(7)(b) | (viii) | treatyNumbering
Sch1:Art3(7)(b) | (ix) | treatyNumbering
Sch1:Art3(7)(b) | (x) | treatyNumbering
Sch1:Art3(7)(b)(ii) | (ii) | treatyNumbering
Sch1:Art3(7)(b)(iii) | (iii) | treatyNumbering
Sch1:Art3(7)(b)(iv) | (iv) | treatyNumbering
Sch1:Art3(7)(b)(iv) | (v) | treatyNumbering
Sch1:Art3(7)(b)(v) | (vi) | treatyNumbering
Sch1:Art3(7)(b)(vi) | (vii) | treatyNumbering
Sch1:Art3(7)(b)(vii) | (viii) | treatyNumbering
Sch1:Art3(7)(b)(viii) | (ix) | treatyNumbering
Sch1:Art3(7)(b)(ix) | (x) | treatyNumbering
Sch1:Art3(7AA)(a) | (v) | treatyNumbering
Sch1:Art3(7AA)(a) | (vi) | treatyNumbering
Sch1:Art3(7AA)(a) | (vii) | treatyNumbering
Sch1:Art3(7AA)(a) | (viii) | treatyNumbering
Sch1:Art3(7AA)(a) | (x) | treatyNumbering
Sch1:Art3(7AA)(a) | (xi) | treatyNumbering
Sch1:Art3(7AA)(a) | (xii) | treatyNumbering
Sch1:Art3(7AA)(a) | (xiv) | treatyNumbering
Sch1:Art3(7AA)(a) | (xv) | treatyNumbering
Sch1:Art3(7AA)(a) | (xvi) | treatyNumbering
Sch1:Art3(7AA)(a) | (xvii) | treatyNumbering
Sch1:Art3(7AA)(a) | (xviii) | treatyNumbering
Sch1:Art3(7AA)(a) | (xix) | treatyNumbering
Sch1:Art3(7AA)(a)(i) | (xiv) | treatyNumbering
Sch1:Art3(7AA)(a)(ii) | (vi) | treatyNumbering
Sch1:Art3(7AA)(a)(iii) | (vii) | treatyNumbering
Sch1:Art3(7AA)(a)(iii) | (viii) | treatyNumbering
Sch1:Art3(7AA)(a)(iv) | (v) | treatyNumbering
Sch1:Art3(7AA)(a)(iv) | (xv) | treatyNumbering
Sch1:Art3(7AA)(a)(v) | (x) | treatyNumbering
Sch1:Art3(7AA)(a)(v) | (xi) | treatyNumbering
Sch1:Art3(7AA)(a)(v) | (xii) | treatyNumbering
Sch1:Art3(7AA)(a)(vi) | (xvi) | treatyNumbering
Sch1:Art3(7AA)(a)(vii) | (xvii) | treatyNumbering
Sch1:Art3(7AA)(a)(viii) | (xviii) | treatyNumbering
Sch1:Art3(7AA)(a)(ix) | (xix) | treatyNumbering
Sch1:Art3(7AA)(b) | (ix) | treatyNumbering
Sch1:Art3(7AA)(b) | (xiii) | treatyNumbering
Sch1:Art3(7AA)(b)(i) | (ix) | treatyNumbering
Sch1:Art3(7AA)(b)(ii) | (xiii) | treatyNumbering
60M(2) | (c) | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨1584, 1043, 9, 10, 49⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toLandAcquisitionAct.size + toHousingAndDevelopmentAct.size + toPlanningAct.size + toLimitedLiabilityPartnershipsAct.size + toBusinessNamesRegistrationAct.size + toCompaniesAct.size + toBusinessTrustsAct.size + toIncomeTaxAct.size + toAccountingStandardsAct.size + toBuildingControlAct.size + toLandTitlesStrataAct.size + toSecuritiesAndFuturesAct.size + toLimitationAct.size + toElectronicTransactionsAct.size + toVariableCapitalCompaniesAct.size + toInlandRevenueAuthorityOfSingaporeAct.size, ownMissing.size, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toLandAcquisitionAct_checked
#print axioms toHousingAndDevelopmentAct_checked
#print axioms toPlanningAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toBusinessNamesRegistrationAct_checked
#print axioms toCompaniesAct_checked
#print axioms toBusinessTrustsAct_checked
#print axioms toIncomeTaxAct_checked
#print axioms toAccountingStandardsAct_checked
#print axioms toBuildingControlAct_checked
#print axioms toLandTitlesStrataAct_checked
#print axioms toSecuritiesAndFuturesAct_checked
#print axioms toLimitationAct_checked
#print axioms toElectronicTransactionsAct_checked
#print axioms toVariableCapitalCompaniesAct_checked
#print axioms toInlandRevenueAuthorityOfSingaporeAct_checked

end Law.StampDutiesAct
