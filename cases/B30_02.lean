/-!
Compare two alternative insults under the Maintenance of Racial Harmony Act 2025,
s 40(2), and the Maintenance of Religious Harmony Act 1990, s 17F(2) and (4).
Only the insult branches are compared. No defence applies in either case.
-/
namespace B30_02

structure Speech where
  targetInSingapore : Bool
  insultsPersonOnRace : Bool
  knowsRaceInsultLikely : Bool
  knowinglyActs : Bool
  insultsTargetsReligion : Bool
  targetDistinguishedByReligion : Bool
  knowsReligiousInsultLikely : Bool
  leader : Bool
  threatensPublicPeace : Bool
  threatensPublicOrder : Bool

def racialOffence (s : Speech) : Prop :=
  s.targetInSingapore = true ∧ s.insultsPersonOnRace = true ∧
    s.knowsRaceInsultLikely = true

def religiousInsult (s : Speech) : Prop :=
  s.targetInSingapore = true ∧ s.knowinglyActs = true ∧
    s.insultsTargetsReligion = true ∧ s.targetDistinguishedByReligion = true ∧
    s.knowsReligiousInsultLikely = true

def religiousOffence (s : Speech) : Prop :=
  religiousInsult s ∧ (s.leader = true ∨ s.threatensPublicPeace = true ∨
    s.threatensPublicOrder = true)

/-- The alternative remarks match on actual insult and knowledge of likely insult. -/
def matched (s : Speech) : Prop :=
  s.insultsPersonOnRace = s.insultsTargetsReligion ∧
  s.knowsRaceInsultLikely = s.knowsReligiousInsultLikely

theorem religion_implies_race (s : Speech) (m : matched s)
    (h : religiousOffence s) : racialOffence s := by
  obtain ⟨⟨target, _, insult, _, knowledge⟩, _⟩ := h
  exact ⟨target, m.1.trans insult, m.2.trans knowledge⟩

theorem differ_iff (s : Speech) (m : matched s) (base : religiousInsult s) :
    (racialOffence s ∧ ¬ religiousOffence s) ↔
    (s.leader = false ∧ s.threatensPublicPeace = false ∧ s.threatensPublicOrder = false) := by
  have race : racialOffence s :=
    ⟨base.1, m.1.trans base.2.2.1, m.2.trans base.2.2.2.2⟩
  simp [race, religiousOffence, base]

def busStop : Speech where
  targetInSingapore := true
  insultsPersonOnRace := true
  knowsRaceInsultLikely := true
  knowinglyActs := true
  insultsTargetsReligion := true
  targetDistinguishedByReligion := true
  knowsReligiousInsultLikely := true
  leader := false
  threatensPublicPeace := false
  threatensPublicOrder := false

theorem bus_stop : racialOffence busStop ∧ ¬ religiousOffence busStop := by
  apply (differ_iff busStop (by simp [matched, busStop]) (by simp [religiousInsult, busStop])).mpr
  simp [busStop]

#print axioms religion_implies_race
#print axioms differ_iff
#print axioms bus_stop
end B30_02
