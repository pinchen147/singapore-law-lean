import Law
/-! Holidays Act 1998. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.HolidaysAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (10 files). -/
def source : String := "03d4527b893954ab89951f418807880e8111384e275826a78eac1ec60386e6cb"

noncomputable def provisions : Table := table% "
Sch 1 2 2(a) 2(b) 3 4 4(1) 4(2) 5 5(1) 5(2) 6 7 8 9"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.HolidaysAct
