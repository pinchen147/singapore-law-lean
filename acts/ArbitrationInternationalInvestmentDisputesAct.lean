import Law
import Tables.ArbitrationInternationalInvestmentDisputesAct
/-! Arbitration (International Investment Disputes) Act 1968. 2020 Revised Edition. 84 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ArbitrationInternationalInvestmentDisputesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2(1) | 2(1)
Sch | 10 | 10
Sch:Art6(1)(g) | (a) | Sch:Art6(1)(a)
Sch:Art6(1)(g) | (b) | Sch:Art6(1)(b)
Sch:Art6(1)(g) | (c) | Sch:Art6(1)(c)
Sch:Art6(1)(g) | (f) | Sch:Art6(1)(f)
Sch:Art21 | (3) | Sch:Art52(3)
Sch:Art21 | 52 | Sch:Art52
Sch:Art22 | 21 | Sch:Art21
Sch:Art24(3) | (3) | Sch:Art52(3)
Sch:Art24(3) | 52 | Sch:Art52
Sch:Art25(2)(a) | (3) | Sch:Art28(3)
Sch:Art25(2)(a) | 28 | Sch:Art28
Sch:Art25(2)(a) | (3) | Sch:Art36(3)
Sch:Art25(2)(a) | 36 | Sch:Art36
Sch:Art25(4) | (1) | Sch:Art25(1)
Sch:Art27(2) | (1) | Sch:Art27(1)
Sch:Art29(1) | 28 | Sch:Art28
Sch:Art30 | (3) | Sch:Art28(3)
Sch:Art30 | 28 | Sch:Art28
Sch:Art31(1) | 30 | Sch:Art30
Sch:Art31(2) | (1) | Sch:Art14(1)
Sch:Art31(2) | 14 | Sch:Art14
Sch:Art37(1) | 36 | Sch:Art36
Sch:Art38 | (3) | Sch:Art36(3)
Sch:Art38 | 36 | Sch:Art36
Sch:Art40(1) | 38 | Sch:Art38
Sch:Art40(2) | (1) | Sch:Art14(1)
Sch:Art40(2) | 14 | Sch:Art14
Sch:Art42(3) | (1) | Sch:Art42(1)
Sch:Art42(3) | (2) | Sch:Art42(2)
Sch:Art49(2) | (2) | Sch:Art51(2)
Sch:Art49(2) | 51 | Sch:Art51
Sch:Art49(2) | (2) | Sch:Art52(2)
Sch:Art49(2) | 52 | Sch:Art52
Sch:Art50(2) | 2 | 2
Sch:Art51(3) | 2 | 2
Sch:Art52(3) | (1) | Sch:Art52(1)
Sch:Art52(4) | 41 | Sch:Art41
Sch:Art52(4) | VI | Sch:ChapVI
Sch:Art52(4) | VII | Sch:ChapVII
Sch:Art52(6) | 2 | 2
Sch:Art53(2) | 50 | Sch:Art50
Sch:Art53(2) | 51 | Sch:Art51
Sch:Art53(2) | 52 | Sch:Art52
Sch:Art55 | 54 | Sch:Art54
Sch:Art56(1) | 2 | 2
Sch:Art56(1) | III | Sch:ChapIII
Sch:Art56(1) | 2 | 2
Sch:Art56(1) | IV | Sch:ChapIV
Sch:Art57 | (1) | Sch:Art14(1)
Sch:Art57 | 14 | Sch:Art14
Sch:Art57 | 2 | 2
Sch:Art57 | IV | Sch:ChapIV
Sch:Art58 | 2 | 2
Sch:Art58 | III | Sch:ChapIII
Sch:Art58 | 2 | 2
Sch:Art58 | IV | Sch:ChapIV
Sch:Art60(2) | (1) | Sch:Art60(1)
Sch:Art72 | 70 | Sch:Art70
Sch:Art72 | 71 | Sch:Art71
Sch:Art75(a) | 67 | Sch:Art67
Sch:Art75(b) | 73 | Sch:Art73
Sch:Art75(c) | 68 | Sch:Art68
Sch:Art75(d) | 70 | Sch:Art70
Sch:Art75(e) | 66 | Sch:Art66
Sch:Art75(f) | 71 | Sch:Art71
2(1) | the Schedule | Sch
3 | 4 | 4
3 | 5 | 5
5 | 4 | 4
7 | 17 | Sch:Art17
9(1) | 18 | Sch:Art18
9(1) | 19 | Sch:Art19
9(1) | 20 | Sch:Art20
9(1) | 21(a) | Sch:Art21(a)
9(1) | 22 | Sch:Art22
9(1) | 21(a) | Sch:Art21(a)
9(2) | 24(1) | Sch:Art24(1)
9(3) | 20 | Sch:Art20
9(3) | 21(a) | Sch:Art21(a)
10 | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch:Art22 | (b) | treatyNumbering
Sch:Art74 | 102 | unclearAct"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨252, 82, 0, 0, 2⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.ArbitrationInternationalInvestmentDisputesAct
