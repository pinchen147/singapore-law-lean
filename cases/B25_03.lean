/-!
# Under a 1947 Act, failing to report a fatal fumigation accident can mean a fine of up to $200

Provisions: Hydrogen Cyanide (Fumigation) Act 1947, ss 2(4), 3(1), 3(2), 4(e); Coroners Act 2010, s 5(2).

Assumptions: apart from the police duty, only the 1947 Act is applied; one accident and one conviction per comparison.
The operator knows of the accidental death in Singapore, is not exempt and fails without reasonable excuse to
report it to police as soon as reasonably practicable. The regulation example concerns indoor fumigation.
For the daily fine, the document was required by the court holding
a formal investigation, any witness expenses were tendered, and there was no reasonable excuse. Whole dollars.
-/
namespace B25_03

/-- Section 3: maximum fine for not reporting an accident that killed or injured people. -/
def maxFineUnreported (deaths injuries : Nat) : Nat :=
  if 0 < deaths + injuries then 200 else 0

/-- Section 4(e): up to $100 for every day the document is not produced. -/
def maxFineDocument (days : Nat) : Nat := 100 * days

/-- Section 2(4): maximum fine for breaking a safety regulation. -/
def maxFineRegulation : Nat := 500

/-- Coroners Act s 5(2): maximum fine for not reporting an accidental death to the police (prison is also possible). -/
def maxFinePolice (deaths : Nat) : Nat := if 0 < deaths then 1500 else 0

/-- However many people died, the maximum for hiding the accident is the same as for one injury. -/
theorem deaths_do_not_matter (deaths injuries : Nat) (h : 0 < deaths) :
    maxFineUnreported deaths injuries = maxFineUnreported 0 1 := by
  unfold maxFineUnreported; split <;> simp <;> omega

/-- Withholding a document carries the higher maximum exactly from the third day. -/
theorem document_worse_from_day_three (deaths days : Nat) (h : 0 < deaths) :
    maxFineUnreported deaths 0 < maxFineDocument days ↔ 3 ≤ days := by
  unfold maxFineUnreported maxFineDocument; split <;> omega

/-- Whenever someone died, the separate duty to tell the police carries the higher maximum fine. -/
theorem police_duty_heavier (deaths injuries : Nat) (h : 0 < deaths) :
    maxFineUnreported deaths injuries < maxFinePolice deaths := by
  simp only [maxFinePolice, h, ite_true]
  unfold maxFineUnreported; split <;> omega

/-- Three deaths hidden: $200. Three days of withheld paper: $300. Thirty days: $3,000. A broken regulation: $500. -/
theorem example_figures :
    maxFineUnreported 3 0 = 200 ∧ maxFineDocument 3 = 300 ∧ maxFineDocument 30 = 3000 ∧
    maxFineRegulation = 500 := by decide

#print axioms deaths_do_not_matter
#print axioms document_worse_from_day_three
#print axioms police_duty_heavier
#print axioms example_figures

end B25_03
