/-!
# As written, a bank director's spouse, parents and children count as 'directors' too

Banking Act 1970, Fifth Schedule, para 1 (opening words and "director"), and s 28(1) and (7).

Assumptions: para 1 is taken at face value, so its meaning of "director" applies in s 28. `Family x y`
means x is the spouse, parent or child of y. `oneStep` stops at relatives of real board members.
`Literal` feeds the defined word back into its own definition. A court may accept neither for s 28.
-/
namespace B04_03

variable {P : Type}

/-- Para 1, read once: board members and their spouses, parents and children. -/
def oneStep (board : P → Prop) (Family : P → P → Prop) (x : P) : Prop :=
  board x ∨ ∃ y, board y ∧ Family x y

/-- Para 1, read literally: "director" includes the relative of a "director", the same word again. -/
inductive Literal (board : P → Prop) (Family : P → P → Prop) : P → Prop
  | member {x : P} : board x → Literal board Family x
  | relative {x y : P} : Literal board Family y → Family x y → Literal board Family x

/-- A chain of family links of the given length from x to y. -/
inductive Chain (Family : P → P → Prop) : Nat → P → P → Prop
  | here (x : P) : Chain Family 0 x x
  | step {n : Nat} {x y z : P} : Family x y → Chain Family n y z → Chain Family (n + 1) x z

/-- s 28(1) and (7): a director with a non-trivial interest who does not declare it commits an offence. -/
def offence (director interested declared : P → Prop) (x : P) : Prop :=
  director x ∧ interested x ∧ ¬ declared x

/-- On either reading a relative of a board member who has an undeclared interest commits the offence. -/
theorem relative_commits_offence (board interested declared : P → Prop) (Family : P → P → Prop)
    (x y : P) (hy : board y) (f : Family x y) (hi : interested x) (hd : ¬ declared x) :
    offence (oneStep board Family) interested declared x ∧
    offence (Literal board Family) interested declared x :=
  ⟨⟨Or.inr ⟨y, hy, f⟩, hi, hd⟩, ⟨.relative (.member hy) f, hi, hd⟩⟩

/-- On the literal reading the "directors" are exactly the people joined to a board member by a chain
of family links of any length. -/
theorem literal_iff_chain (board : P → Prop) (Family : P → P → Prop) (x : P) :
    Literal board Family x ↔ ∃ n y, board y ∧ Chain Family n x y := by
  constructor
  · intro h
    induction h with
    | member hb => exact ⟨0, _, hb, .here _⟩
    | relative _ f ih =>
      obtain ⟨n, z, hz, c⟩ := ih
      exact ⟨n + 1, z, hz, .step f c⟩
  · intro ⟨n, y, hy, c⟩
    induction c with
    | here _ => exact .member hy
    | step f _ ih => exact .relative (ih hy) f

/-- Four people: Mei sits on the board; then her son, his wife and his wife's mother. -/
inductive Person | mei | son | sonsWife | wifesMother

/-- The three family links in the example. -/
inductive Link : Person → Person → Prop
  | child : Link .son .mei
  | spouse : Link .sonsWife .son
  | parent : Link .wifesMother .sonsWife

/-- The son's mother-in-law is a "director" on the literal reading but not when para 1 is read once. -/
theorem example_mother_in_law :
    Literal (· = Person.mei) Link .wifesMother ∧ ¬ oneStep (· = Person.mei) Link .wifesMother := by
  refine ⟨.relative (.relative (.relative (.member rfl) .child) .spouse) .parent, ?_⟩
  rintro (h | ⟨y, hy, f⟩)
  · cases h
  · subst hy
    cases f

#print axioms relative_commits_offence
#print axioms literal_iff_chain
#print axioms example_mother_in_law

end B04_03
