import Law
import Tables.MetricationAct
/-! Metrication Act 1970. 2020 Revised Edition. 20 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MetricationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2(1)(a) | 2(1)(a)
Sch1 | 3(2)(a) | 3(2)(a)
Sch1 | 6 | 6
Sch2 | 2(1)(a) | 2(1)(a)
Sch2 | 3(2)(b) | 3(2)(b)
Sch2 | 6 | 6
Sch3 | 5 | 5
Sch3 | 6 | 6
Sch4 | 2(1)(b) | 2(1)(b)
Sch4 | 3(2)(c) | 3(2)(c)
Sch4 | 6 | 6
2(1)(a) | First | Sch1
2(1)(a) | Second | Sch2
2(1)(b) | Fourth | Sch4
3(2)(a) | First | Sch1
3(2)(b) | Second | Sch2
3(2)(c) | Fourth | Sch4
4(2) | (1) | 4(1)
5(b) | Third | Sch3
7(1) | 4 | 4"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨28, 20, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.MetricationAct
