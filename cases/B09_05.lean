/-!
# A cracked phone screen can mean you failed to show your food licence

Provisions: Food Safety and Security Act 2025, ss 300(1), 300(3), 300(4).

Assumptions: the case arises on or after 28 November 2025, when these sections started; the licence is in digital form; an authorised officer asked for it; the
holder has no other way to show it without delay; no general criminal defence applies.
-/
namespace B09_05

/-- What happens when the holder is asked for a digital licence. -/
structure Check where
  licenceValid : Bool
  deviceProduced : Bool
  screenReadable : Bool     -- s 300(4)(a): not cracked, dimmed, dirty or otherwise faulty
  helpsReadOrScan : Bool    -- s 300(4)(b)
  refreshesOnRequest : Bool -- s 300(4)(c)

/-- s 300(3) and (4): the digital licence counts as shown. -/
def Shown (c : Check) : Prop :=
  c.deviceProduced = true ∧ c.screenReadable = true ∧
  c.helpsReadOrScan = true ∧ c.refreshesOnRequest = true

/-- s 300(1): failing to show the licence without delay. -/
def Offence (c : Check) : Prop := ¬ Shown c

/-- With an unreadable screen it is an offence, however valid the licence and helpful the holder. -/
theorem unreadable_screen_is_always_an_offence (c : Check) (h : c.screenReadable = false) :
    Offence c := by
  rintro ⟨_, h2, _⟩
  rw [h] at h2
  cases h2

/-- For a fully cooperative holder, the state of the screen decides everything. -/
theorem for_the_cooperative_only_the_screen_matters (v r : Bool) :
    Offence ⟨v, true, r, true, true⟩ ↔ r = false := by
  cases r <;> simp [Offence, Shown]

#print axioms unreadable_screen_is_always_an_offence
#print axioms for_the_cooperative_only_the_screen_matters
end B09_05
