import Law
import Tables.LandTitlesAct
import Tables.BoundariesAndSurveyMapsAct
import Tables.PlanningAct
import Tables.RegistrationOfDeedsAct
import Tables.LandTitlesStrataAct
import Tables.NationalLibraryBoardAct
import Tables.StateLandsAct
import Tables.ResidentialPropertyAct
import Tables.TrusteesAct
import Tables.ConveyancingAndLawOfPropertyAct
import Tables.PublicTrusteeAct
import Tables.EstateDutyAct
import Tables.HousingAndDevelopmentAct
import Tables.LandRevenueCollectionAct
import Tables.PropertyTaxAct
import Tables.BankingAct
import Tables.PublicUtilitiesAct
import Tables.SewerageAndDrainageAct
import Tables.StreetWorksAct
import Tables.InterpretationAct
/-! Land Titles Act 1993. 2020 Revised Edition. 325 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.LandTitlesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 103(1) | 103(1)
4(1) | 151 | 151
4(1)(b) | 28 | 28
4(1)(b) | 5 | 5
4(4) | 6(1) | 6(1)
7(1)(d) | (c) | 7(1)(c)
7(3)(a) | (1)(c) | 7(1)(c)
7(3)(b) | (d) | 7(1)(d)
7(3)(b) | (1) | 7(1)
8(2) | (1) | 8(1)
9(2) | (1) | 9(1)
9(4) | (1)(a) | 9(1)(a)
9(4) | (b) | 9(1)(b)
9(5) | (4) | 9(4)
12 | 9 | 9
13(1) | 9 | 9
13(1) | 9 | 9
13(2) | 9 | 9
13(3) | 27(5) | 27(5)
13(3) | (6) | 27(6)
13(3) | (2) | 13(2)
15(1) | 8(2) | 8(2)
15(1) | (3) | 8(3)
15(2) | 8(4) | 8(4)
16(2) | (1) | 16(1)
16(3) | (2) | 16(2)
17(1) | 9 | 9
17(1)(a) | 115 | 115
17(1)(a) | 119 | 119
17(1)(b) | 48 | 48
17(2) | 48(2) | 48(2)
17(3) | (1) | 17(1)
19(3) | 165 | 165
20(4) | (2) | 20(2)
20(6) | (5) | 20(5)
21(2) | (1) | 21(1)
21(3) | (2) | 21(2)
21(4) | (2) | 21(2)
22(1) | 1 | Part3Div1
22(2) | (1) | 22(1)
22(2) | (1) | 22(1)
22(3) | (4) | 22(4)
22(3) | (2) | 22(2)
22(4) | (3) | 22(3)
22(4) | (2) | 22(2)
24(3)(a) | (b) | 24(3)(b)
24A(2) | (1) | 24A(1)
25(3) | (2) | 25(2)
25(4) | (2) | 25(2)
25(5) | (2) | 25(2)
25(5) | 46 | 46
26(1) | 25 | 25
26(2) | (1) | 26(1)
26(3) | 155 | 155
27(2) | 46 | 46
27(2) | 115 | 115
27(3) | (1) | 27(1)
27(3) | 46 | 46
27(3A) | 115 | 115
27(3A) | 115(2)(b) | 115(2)(b)
27(4)(b) | (3) | 27(3)
27(5) | 46 | 46
29(7) | 43 | 43
30(5) | 165 | 165
32(2) | (1) | 32(1)
32(4)(a) | (1)(b) | 32(1)(b)
33(2) | (1) | 33(1)
34(1) | (4) | 34(4)
34(5) | (1) | 34(1)
34(5) | (6) | 34(6)
34(6) | (5) | 34(5)
37(3) | (4) | 37(4)
37(4) | (3) | 37(3)
37(8) | (1)(a) | 37(1)(a)
37(8) | (b) | 37(1)(b)
42(2) | (1) | 42(1)
42(2)(f) | 131 | 131
42(2)(g) | 106 | 106
42(3) | (2)(e) | 42(2)(e)
42(3)(b) | 43 | 43
43(2) | (1) | 43(1)
43(6) | (1) | 43(1)
43A(1) | 43(1) | 43(1)
43A(2) | (1) | 43A(1)
44(1)(b)(ii) | (2) | 44(2)
46(1)(d) | 98 | 98
46(1)(d) | 99 | 99
46(1)(d) | 101 | 101
46(1)(d) | 102 | 102
46(1)(d) | 104 | 104
46(1)(e) | 142 | 142
46(1)(f) | 159 | 159
46(1)(g) | 160 | 160
46(4) | (1) | 46(1)
47(2) | (1) | 47(1)
48(1) | (2) | 48(2)
48(1) | 27(6) | 27(6)
50 | 174(7) | 174(7)
50 | (8) | 174(8)
51A(4)(a) | 59 | 59
53(1) | (2) | 53(2)
53(4) | (3) | 53(3)
53(4)(b)(ii) | (1) | 53(1)
53(4)(b)(ii) | (2) | 53(2)
53(6) | (5) | 53(5)
54(2) | 54A | 54A
54A(2) | 165 | 165
54A(2) | (1) | 54A(1)
55(2) | (1) | 55(1)
56(1) | (2) | 56(2)
56(2)(c) | 16 | Part16
57(1) | (3) | 57(3)
57(1)(b) | 59 | 59
58(1) | (4) | 58(4)
58(2) | (1) | 58(1)
59(3)(a) | (2) | 59(2)
59(3)(b) | (2) | 59(2)
59(3A) | 16 | Part16
60A(4)(a) | (1) | 60A(1)
70 | 172 | 172
73(1) | 37 | 37
73(2)(c) | (a) | 73(2)(a)
73(2)(d) | (a) | 73(2)(a)
74(2)(b) | 68(4) | 68(4)
82 | 71 | 71
82 | 75 | 75
82 | 78 | 78
82 | 80 | 80
85(3) | (2) | 85(2)
85(4) | (1) | 85(1)
86(2) | 91 | 91
86(2) | 92 | 92
93(1)(d)(iii) | (a) | 93(1)(a)
95(2) | 115 | 115
97(4) | 54 | 54
97A(2) | (1) | 97A(1)
97A(3) | (1) | 97A(1)
97A(3) | 97(3) | 97(3)
97A(5) | 97 | 97
98(2) | (1) | 98(1)
98(5) | (4) | 98(4)
98(7) | 97(5) | 97(5)
98(7) | (6) | 97(6)
99(1) | (1A) | 99(1A)
99(1A) | (1) | 99(1)
99(2) | (1A) | 99(1A)
99(4) | (3) | 99(3)
99(5) | 97(5) | 97(5)
99(5) | (6) | 97(6)
100(1) | 98 | 98
100(1) | 99 | 99
101(3) | (2) | 101(2)
102(3) | (2) | 102(2)
103(1) | 1 | Sch:Part1
103(1) | 2 | Sch:Part2
103(1) | the Schedule | Sch
103(2) | (1) | 103(1)
105A(2) | (1) | 105A(1)
105A(3) | (1) | 105A(1)
105A(4) | (1) | 105A(1)
107(1) | 37 | 37
109(1) | 108 | 108
110(1) | (1A) | 110(1A)
110(1) | 37 | 37
110(1A) | (1) | 110(1)
111 | 115 | 115
115(4) | (2)(b) | 115(2)(b)
117(4) | (3) | 117(3)
119(1) | (2) | 119(2)
119(1) | (3) | 119(3)
119(3)(a) | 48 | 48
119(3)(a) | 117 | 117
119(3)(b) | 117 | 117
119(4) | 129(1) | 129(1)
120(3) | (1) | 120(1)
121(1)(a) | 120 | 120
121(1)(b) | 122 | 122
121(1)(b) | 122 | 122
121(3) | (2) | 121(2)
121(4) | 120(1) | 120(1)
121(6) | (1) | 121(1)
121(7) | (1)(a) | 121(1)(a)
121(8) | (7) | 121(7)
121(9) | (1)(b) | 121(1)(b)
121(9) | 116 | 116
121(9) | 117 | 117
121(10) | (3)(a) | 121(3)(a)
121(10) | (b) | 121(3)(b)
122(2) | (1) | 122(1)
122(5) | 116 | 116
122(5) | 117 | 117
123(1)(b)(ii) | (2) | 123(2)
126(1)(f) | (b) | 126(1)(b)
126(1)(f) | (c) | 126(1)(c)
126(1)(f) | (d) | 126(1)(d)
126(1)(f) | (e) | 126(1)(e)
126(2) | (1)(b) | 126(1)(b)
126(2) | (c) | 126(1)(c)
126(2) | (d) | 126(1)(d)
126(2) | (e) | 126(1)(e)
127(3) | (2) | 127(2)
127(4) | (2) | 127(2)
127(5) | (2) | 127(2)
127(5) | (3) | 127(3)
127(5) | (4) | 127(4)
128(1)(c) | (a) | 128(1)(a)
128(1)(c) | (b) | 128(1)(b)
128(1)(c) | (c) | 128(1)(c)
128(2) | (1) | 128(1)
128(3) | (1)(b) | 128(1)(b)
129(1)(d) | 145(3) | 145(3)
129(1)(g) | 134 | 134
129(1)(g) | 136 | 136
129(1)(h) | 43 | 43
129(1A)(a) | 143 | 143
129(1A)(b) | 144 | 144
129(1A)(g) | 141 | 141
129(2) | (1A) | 129(1A)
129(3) | (2) | 129(2)
129(3) | 107 | 107
129(3) | 110 | 110
129(3) | 114 | 114
129(4) | 69 | 69
129(4) | 69 | 69
132(2) | (1) | 132(1)
132(2) | 37 | 37
134(2) | (1) | 134(1)
137(2) | 132 | 132
140(5) | (1) | 140(1)
140(6) | (5) | 140(5)
140(7) | (5) | 140(5)
140(8) | (5) | 140(5)
140(9) | (5) | 140(5)
140(10) | (5) | 140(5)
141(1) | (2) | 141(2)
141(3) | (1) | 141(1)
141(3) | (2) | 141(2)
141(6) | (1) | 141(1)
141(8) | (7) | 141(7)
142(8) | 172 | 172
145(1) | (3) | 145(3)
145(3) | (1) | 145(1)
150(1) | 149 | 149
151(1)(a) | 155 | 155
155(1) | (3) | 155(3)
156(3) | (2) | 156(2)
156(5) | 155 | 155
158(1) | 155 | 155
158(2) | (1) | 158(1)
159(2) | (1) | 159(1)
159(5) | 158 | 158
159(7) | 43 | 43
159(9) | 158 | 158
160(1) | (2) | 160(2)
160(3) | (2) | 160(2)
160(3) | (1)(c) | 160(1)(c)
161(2) | (3) | 161(3)
163(3) | (2) | 163(2)
163(4) | 37 | 37
164(1) | (4) | 164(4)
164(4) | (1) | 164(1)
165(3) | (2) | 165(2)
166(2) | 47 | 47
169(2) | (1) | 169(1)
172(1) | (2) | 172(2)
174(9) | 87 | 87
174(10) | 5 | 5
175(2) | (1) | 175(1)
176 | 47 | 47"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Boundaries and Survey Maps Act 1998. -/
noncomputable def toBoundariesAndSurveyMapsAct : Tree Ref := refs% "
4(1)(b) | 3 | 3"

theorem toBoundariesAndSurveyMapsAct_checked : Checked provisions BoundariesAndSurveyMapsAct.provisions toBoundariesAndSurveyMapsAct .nil :=
  checked BoundariesAndSurveyMapsAct.sorted (by decide +kernel)

/-- To Planning Act 1998. -/
noncomputable def toPlanningAct : Tree Ref := refs% "
4(1)(b) | 5 | 5
4(5) | 21(6) | 21(6)
4(6) | 21(6) | 21(6)
98(8) | 12(3) | 12(3)
165(4)(aa) | 4(2)(a) | 4(2)(a)
165(4)(aa) | (b) | 4(2)(b)"

theorem toPlanningAct_checked : Checked provisions PlanningAct.provisions toPlanningAct .nil :=
  checked PlanningAct.sorted (by decide +kernel)

/-- To Registration of Deeds Act 1988. -/
noncomputable def toRegistrationOfDeedsAct : Tree Ref := refs% "
21(6) | 7(2) | 7(2)
21(6) | (3) | 7(3)"

theorem toRegistrationOfDeedsAct_checked : Checked provisions RegistrationOfDeedsAct.provisions toRegistrationOfDeedsAct .nil :=
  checked RegistrationOfDeedsAct.sorted (by decide +kernel)

/-- To Land Titles (Strata) Act 1967. -/
noncomputable def toLandTitlesStrataAct : Tree Ref := refs% "
24A(8)(c) | 3 | 3
129(1)(k) | 84E | 84E
129(1)(l) | 5A | Part5A
129(1)(m) | 5A | Part5A
129(1)(n) | 31(3) | 31(3)"

theorem toLandTitlesStrataAct_checked : Checked provisions LandTitlesStrataAct.provisions toLandTitlesStrataAct .nil :=
  checked LandTitlesStrataAct.sorted (by decide +kernel)

/-- To National Library Board Act 1995. -/
noncomputable def toNationalLibraryBoardAct : Tree Ref := refs% "
44(2) | 17 | 17"

theorem toNationalLibraryBoardAct_checked : Checked provisions NationalLibraryBoardAct.provisions toNationalLibraryBoardAct .nil :=
  checked NationalLibraryBoardAct.sorted (by decide +kernel)

/-- To State Lands Act 1920. -/
noncomputable def toStateLandsAct : Tree Ref := refs% "
46(1)(d) | 10 | 10
97(1) | 10 | 10"

theorem toStateLandsAct_checked : Checked provisions StateLandsAct.provisions toStateLandsAct .nil :=
  checked StateLandsAct.sorted (by decide +kernel)

/-- To Residential Property Act 1976. -/
noncomputable def toResidentialPropertyAct : Tree Ref := refs% "
46(1)(i) | 24 | 24
115(1)(i) | 19 | 19
115A | 25 | 25
115A | 25A | 25A
115A | 25 | 25
160(1)(c) | 24 | 24"

theorem toResidentialPropertyAct_checked : Checked provisions ResidentialPropertyAct.provisions toResidentialPropertyAct .nil :=
  checked ResidentialPropertyAct.sorted (by decide +kernel)

/-- To Trustees Act 1967. -/
noncomputable def toTrusteesAct : Tree Ref := refs% "
47(4) | 15(2) | 15(2)
47(4) | (3) | 15(3)
137(1) | 51 | 51"

theorem toTrusteesAct_checked : Checked provisions TrusteesAct.provisions toTrusteesAct .nil :=
  checked TrusteesAct.sorted (by decide +kernel)

/-- To Conveyancing and Law of Property Act 1886. -/
noncomputable def toConveyancingAndLawOfPropertyAct : Tree Ref := refs% "
60(3) | 72 | 72
69(1) | 4 | Part4
69(2) | 31 | 31
77(1) | 22 | 22
86(2) | 3 | Part3
93(4) | 10 | 10
104(1) | 2 | 2
147(2) | 48 | 48
147(3)(a) | 48 | 48
147(3)(b) | 48 | 48"

theorem toConveyancingAndLawOfPropertyAct_checked : Checked provisions ConveyancingAndLawOfPropertyAct.provisions toConveyancingAndLawOfPropertyAct .nil :=
  checked ConveyancingAndLawOfPropertyAct.sorted (by decide +kernel)

/-- To Public Trustee Act 1915. -/
noncomputable def toPublicTrusteeAct : Tree Ref := refs% "
107(3) | 6 | 6"

theorem toPublicTrusteeAct_checked : Checked provisions PublicTrusteeAct.provisions toPublicTrusteeAct .nil :=
  checked PublicTrusteeAct.sorted (by decide +kernel)

/-- To Estate Duty Act 1929. -/
noncomputable def toEstateDutyAct : Tree Ref := refs% "
114(4) | 29 | 29"

theorem toEstateDutyAct_checked : Checked provisions EstateDutyAct.provisions toEstateDutyAct .nil :=
  checked EstateDutyAct.sorted (by decide +kernel)

/-- To Housing and Development Act 1959. -/
noncomputable def toHousingAndDevelopmentAct : Tree Ref := refs% "
129(1)(c) | 81 | 81"

theorem toHousingAndDevelopmentAct_checked : Checked provisions HousingAndDevelopmentAct.provisions toHousingAndDevelopmentAct .nil :=
  checked HousingAndDevelopmentAct.sorted (by decide +kernel)

/-- To Land Revenue Collection Act 1940. -/
noncomputable def toLandRevenueCollectionAct : Tree Ref := refs% "
144(1)(a) | 2 | Part2
144(4) | 14(1) | 14(1)
144(4) | (2) | 14(2)
144(4) | (4) | 14(4)"

theorem toLandRevenueCollectionAct_checked : Checked provisions LandRevenueCollectionAct.provisions toLandRevenueCollectionAct .nil :=
  checked LandRevenueCollectionAct.sorted (by decide +kernel)

/-- To Property Tax Act 1960. -/
noncomputable def toPropertyTaxAct : Tree Ref := refs% "
144(1)(b) | 39 | 39"

theorem toPropertyTaxAct_checked : Checked provisions PropertyTaxAct.provisions toPropertyTaxAct .nil :=
  checked PropertyTaxAct.sorted (by decide +kernel)

/-- To Banking Act 1970. -/
noncomputable def toBankingAct : Tree Ref := refs% "
145(3) | 14A | 14A
145(3) | Second | Sch2"

theorem toBankingAct_checked : Checked provisions BankingAct.provisions toBankingAct .nil :=
  checked BankingAct.sorted (by decide +kernel)

/-- To Public Utilities Act 2001. -/
noncomputable def toPublicUtilitiesAct : Tree Ref := refs% "
173 | 6 | 6
173 | Second | Sch2"

theorem toPublicUtilitiesAct_checked : Checked provisions PublicUtilitiesAct.provisions toPublicUtilitiesAct .nil :=
  checked PublicUtilitiesAct.sorted (by decide +kernel)

/-- To Sewerage and Drainage Act 1999. -/
noncomputable def toSewerageAndDrainageAct : Tree Ref := refs% "
173 | 4 | 4"

theorem toSewerageAndDrainageAct_checked : Checked provisions SewerageAndDrainageAct.provisions toSewerageAndDrainageAct .nil :=
  checked SewerageAndDrainageAct.sorted (by decide +kernel)

/-- To Street Works Act 1995. -/
noncomputable def toStreetWorksAct : Tree Ref := refs% "
173 | 27 | 27
173 | 28 | 28
173 | 29 | 29
173 | 32 | 32"

theorem toStreetWorksAct_checked : Checked provisions StreetWorksAct.provisions toStreetWorksAct .nil :=
  checked StreetWorksAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
174(12) | 16 | 16"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
175(1) | XI | earlierLaw
176 | 15 | amendingAct"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨1257, 323, 0, 2, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toBoundariesAndSurveyMapsAct.size + toPlanningAct.size + toRegistrationOfDeedsAct.size + toLandTitlesStrataAct.size + toNationalLibraryBoardAct.size + toStateLandsAct.size + toResidentialPropertyAct.size + toTrusteesAct.size + toConveyancingAndLawOfPropertyAct.size + toPublicTrusteeAct.size + toEstateDutyAct.size + toHousingAndDevelopmentAct.size + toLandRevenueCollectionAct.size + toPropertyTaxAct.size + toBankingAct.size + toPublicUtilitiesAct.size + toSewerageAndDrainageAct.size + toStreetWorksAct.size + toInterpretationAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toBoundariesAndSurveyMapsAct_checked
#print axioms toPlanningAct_checked
#print axioms toRegistrationOfDeedsAct_checked
#print axioms toLandTitlesStrataAct_checked
#print axioms toNationalLibraryBoardAct_checked
#print axioms toStateLandsAct_checked
#print axioms toResidentialPropertyAct_checked
#print axioms toTrusteesAct_checked
#print axioms toConveyancingAndLawOfPropertyAct_checked
#print axioms toPublicTrusteeAct_checked
#print axioms toEstateDutyAct_checked
#print axioms toHousingAndDevelopmentAct_checked
#print axioms toLandRevenueCollectionAct_checked
#print axioms toPropertyTaxAct_checked
#print axioms toBankingAct_checked
#print axioms toPublicUtilitiesAct_checked
#print axioms toSewerageAndDrainageAct_checked
#print axioms toStreetWorksAct_checked
#print axioms toInterpretationAct_checked

end Law.LandTitlesAct
