import Law
/-! Attorney-General (Additional Functions) Act 2014. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.AttorneyGeneralAdditionalFunctionsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (7 files). -/
def source : String := "cfe03aa7d53ae966b2fb9a252996424ad642d90b70bf01a19486d5e8f3165b64"

noncomputable def provisions : Table := table% "
Sch Sch:1 1 2 2(a) 2(b) 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(1)(d) 3(1)(e) 3(1)(f) 3(2) 4 4(1) 4(1)(a) 4(1)(b)
4(1)(c) 4(1)(d) 4(2) 5 6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.AttorneyGeneralAdditionalFunctionsAct
