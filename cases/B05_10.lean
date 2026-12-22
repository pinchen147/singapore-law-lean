/-!
As written, a pen mark can stop a banknote being legal tender, even for later holders.
Provisions: Currency Act 1967, s 13(2), (5), (6)(b).
Assumptions: a pen mark is a defacement "by writing"; the payee gave no notice under s 13(4); the note is
genuine; one note is offered for the debt.
-/
namespace B05_10

structure Note where
  face : Nat
  writtenMarks : Nat
  damagedBeyondWear : Bool
  holder : Nat

/-- Section 13(6)(b): impaired otherwise than by fair wear and tear, or defaced by writing any mark,
word, letter or figure, "whether the note has or has not been impaired". -/
def illegallyDealtWith (n : Note) : Bool := n.damagedBeyondWear || decide (0 < n.writtenMarks)

/-- Section 13(2): legal tender up to face value only if not illegally dealt with. -/
def legalTender (n : Note) : Nat := if illegallyDealtWith n then 0 else n.face

inductive Event where
  | writeMark
  | passTo (newHolder : Nat)

def step (n : Note) : Event → Note
  | .writeMark => { n with writtenMarks := n.writtenMarks + 1 }
  | .passTo h => { n with holder := h }

def run (n : Note) (es : List Event) : Note := es.foldl step n

theorem marks_never_fall (es : List Event) : ∀ n : Note, n.writtenMarks ≤ (run n es).writtenMarks := by
  induction es with
  | nil => intro n; exact Nat.le_refl _
  | cons e es ih =>
    intro n
    have h := ih (step n e)
    have h1 : n.writtenMarks ≤ (step n e).writtenMarks := by cases e <;> simp [step]
    exact Nat.le_trans h1 h

/-- Once anyone has written on the note, it is legal tender for nothing, whoever holds it later. -/
theorem marked_note_tender_for_nobody (n : Note) (later : List Event) :
    legalTender (run (step n .writeMark) later) = 0 := by
  have h := marks_never_fall later (step n .writeMark)
  have h2 : 0 < (run (step n .writeMark) later).writtenMarks := by
    simp only [step] at h ⊢; omega
  simp [legalTender, illegallyDealtWith, h2]

/-- An unmarked note with only fair wear is legal tender for its full face value. -/
theorem clean_note_full_value (n : Note) (hm : n.writtenMarks = 0) (hd : n.damagedBeyondWear = false) :
    legalTender n = n.face := by simp [legalTender, illegallyDealtWith, hm, hd]

/-- A $50 note, ticked by holder 1, then passed to holder 2: $0. Without the tick: $50. -/
theorem fifty_dollar_note :
    legalTender (run ⟨50, 0, false, 1⟩ [.writeMark, .passTo 2]) = 0 ∧
    legalTender (run ⟨50, 0, false, 1⟩ [.passTo 2]) = 50 := by decide

#print axioms marks_never_fall
#print axioms marked_note_tender_for_nobody
#print axioms clean_note_full_value
#print axioms fifty_dollar_note
end B05_10
