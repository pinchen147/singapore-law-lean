/-!
# An electric bicycle is defined as a kind of bicycle "propelled solely by human power"

Provisions: Active Mobility Act 2017, s 2(1): "bicycle" (d), "power-assisted bicycle" (a), (b), "personal
mobility device" (a), (b).

Assumptions: the defined word "bicycle" carries its defined meaning inside the other definition, and the words
"unless the context otherwise requires" are not used; a vehicle built with a motor that drives it is not built
to be propelled solely by human power; the vehicle is not one of the other excluded kinds, such as a motor car.
-/
namespace B22_11

structure Vehicle where
  /-- two wheels in line, handlebars and pedals: "bicycle" (a) to (c) -/
  bicycleShape : Bool
  /-- built with a motor that can drive it -/
  builtWithMotor : Bool
  /-- has a motor now, whether or not built with it -/
  motorNow : Bool
  /-- built to carry people only -/
  forPeople : Bool

/-- "bicycle": the shape, and (d) "built to be propelled solely by human power". -/
def bicycle (v : Vehicle) : Bool := v.bicycleShape && !v.builtWithMotor

/-- "power-assisted bicycle": "a bicycle that" has a motor which may propel it. -/
def powerAssisted (v : Vehicle) : Bool := bicycle v && v.motorNow

/-- "personal mobility device": carries people, by motor or muscle, and is not a bicycle or a PAB. -/
def personalMobilityDevice (v : Vehicle) : Bool := v.forPeople && !bicycle v && !powerAssisted v

/-- No vehicle built with its motor is a power-assisted bicycle. -/
theorem no_factory_built_pab (v : Vehicle) (h : v.builtWithMotor = true) : powerAssisted v = false := by
  simp [powerAssisted, bicycle, h]

/-- On the same strict reading it falls into the personal mobility device class instead. -/
theorem factory_ebike_is_a_pmd (v : Vehicle) (h : v.builtWithMotor = true) (hp : v.forPeople = true) :
    personalMobilityDevice v = true := by
  simp [personalMobilityDevice, powerAssisted, bicycle, h, hp]

/-- Only a pedal bicycle fitted with a motor afterwards passes. -/
theorem only_converted_bikes_pass (v : Vehicle) (h : powerAssisted v = true) :
    v.builtWithMotor = false ∧ v.motorNow = true := by
  simp [powerAssisted, bicycle] at h
  exact ⟨h.1.2, h.2⟩

#print axioms no_factory_built_pab
#print axioms factory_ebike_is_a_pmd
#print axioms only_converted_bikes_pass
end B22_11
