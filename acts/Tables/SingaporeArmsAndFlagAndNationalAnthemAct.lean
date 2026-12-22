import Law
/-! Singapore Arms and Flag and National Anthem Act 1959. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SingaporeArmsAndFlagAndNationalAnthemAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (2 files). -/
def source : String := "7cca5999bc3c0059a6987d798649f99aa7ee651a524d92bb025b01d9a958befe"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 2(c)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SingaporeArmsAndFlagAndNationalAnthemAct
