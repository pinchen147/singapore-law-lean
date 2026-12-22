import Law
/-! Diplomatic and Consular Officers (Oaths and Fees) Act 1968. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.DiplomaticAndConsularOfficersOathsAndFeesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (11 files). -/
def source : String := "7f947f62933cef921981c5233c443df4d2ebcffc2f828f07c5b67a1996be9b4e"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(2) 3(3) 3(4) 4 4(a) 4(b) 5 6 6(1) 6(2) 7 7(a) 7(b) 7(c) 8 9 10 11"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.DiplomaticAndConsularOfficersOathsAndFeesAct
