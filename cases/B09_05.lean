/-!
# A cracked phone screen can mean you failed to show your food licence

Provisions: Food Safety and Security Act 2025, ss 300(1), 300(3), 300(4).

Assume section 300 applies to the individual's digital licence. An officer entitled to ask
under section 300(1) requests it. The holder has no other way to show it without delay.
No general criminal defence applies. The model assumes no start date for hawker licensing.
-/
namespace B09_05

/-- What happens when the holder is asked for a digital licence. -/
structure Check where
  licenceValid : Bool
  deviceProduced : Bool  -- device presented without delay with this digital licence on screen
  screenReadable : Bool     -- s 300(4)(a): the officer can read the display despite any damage
  compliesWithReasonableRequests : Bool  -- s 300(4)(b), to facilitate reading, copying or scanning
  doesNotRefuseReasonableRefreshDirection : Bool -- s 300(4)(c)

/-- s 300(3) and (4): the digital licence counts as shown. -/
def Shown (c : Check) : Prop :=
  c.deviceProduced = true ∧ c.screenReadable = true ∧
  c.compliesWithReasonableRequests = true ∧ c.doesNotRefuseReasonableRefreshDirection = true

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

/-- A refusal alone defeats an otherwise proper display under section 300(4)(c). -/
theorem refusal_defeats_display (v : Bool) :
    Offence ⟨v, true, true, true, false⟩ := by
  simp [Offence, Shown]

#print axioms refusal_defeats_display
#print axioms unreadable_screen_is_always_an_offence
#print axioms for_the_cooperative_only_the_screen_matters
end B09_05
