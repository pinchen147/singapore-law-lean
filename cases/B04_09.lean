/-!
# A 2024 tax law forfeits "the aforesaid sum" but never names one

Multinational Enterprise (Minimum Tax) Act 2024, s 63(1) to (6). Compare Income Tax Act 1947,
s 93A(5) and (7), where the same sentence follows a $250 deposit.

Assumptions: "aforesaid" points back to something earlier in the same section, and it needs a "sum"
or a dollar figure there. The word lists are the full text of each subsection in lower case with
punctuation removed.
-/
namespace B04_09

/-- The words of s 63(1). -/
def s63_1 : List String :=
  [ "1", "if", "a", "chargeable", "entity", "alleges", "that", "any", "payment", "of", "mtt",
    "or", "dtt", "is", "excessive", "by", "reason", "of", "some", "error", "or", "mistake", "in",
    "a", "return", "made", "under", "this", "act", "it", "may", "at", "any", "time", "not",
    "later", "than", "a", "in", "the", "case", "of", "mtt", "31", "december", "of", "the", "5th",
    "year", "after", "the", "year", "in", "which", "the", "due", "date", "mentioned", "in",
    "section", "41", "3", "a", "or", "b", "whichever", "is", "applicable", "falls", "and", "b",
    "in", "the", "case", "of", "dtt", "31", "december", "of", "the", "5th", "year", "after",
    "the", "financial", "year", "to", "which", "the", "dtt", "relates", "make", "a", "written",
    "application", "to", "the", "comptroller", "for", "relief"]

/-- The words of s 63(2). -/
def s63_2 : List String :=
  [ "2", "an", "application", "under", "subsection", "1", "may", "be", "made", "on", "behalf",
    "of", "the", "entity", "by", "another", "entity", "authorised", "by", "the", "firstmentioned",
    "entity"]

/-- The words of s 63(3). -/
def s63_3 : List String :=
  [ "3", "on", "receiving", "the", "application", "the", "comptroller", "must", "inquire", "into",
    "the", "matter", "and", "must", "subject", "to", "this", "section", "give", "by", "way", "of",
    "repayment", "of", "mtt", "or", "dtt", "or", "an", "amendment", "to", "an", "assessment",
    "such", "relief", "in", "respect", "of", "the", "error", "or", "mistake", "as", "appears",
    "to", "the", "comptroller", "to", "be", "reasonable", "and", "just"]

/-- The words of s 63(4). -/
def s63_4 : List String :=
  [ "4", "no", "relief", "by", "way", "of", "repayment", "or", "amendment", "to", "an",
    "assessment", "may", "be", "given", "under", "this", "section", "when", "the", "return",
    "was", "in", "fact", "made", "on", "the", "basis", "of", "or", "in", "accordance", "with",
    "the", "prevailing", "interpretation", "of", "the", "globe", "rules", "at", "the", "time",
    "when", "the", "return", "was", "made"]

/-- The words of s 63(5). -/
def s63_5 : List String :=
  [ "5", "section", "54", "applies", "in", "respect", "of", "an", "appeal", "against", "a",
    "determination", "of", "the", "comptroller", "under", "this", "section"]

/-- s 63(6), the subsection that forfeits "the aforesaid sum". -/
def s63_6 : List String :=
  [ "6", "the", "board", "of", "review", "may", "if", "in", "its", "opinion", "the", "appeal",
    "was", "vexatious", "or", "frivolous", "order", "that", "the", "whole", "or", "any", "part",
    "of", "the", "aforesaid", "sum", "be", "forfeited", "and", "awarded", "to", "the",
    "comptroller", "as", "costs"]

/-- Income Tax Act 1947, s 93A(5), the deposit in the older law. -/
def ita93A_5 : List String :=
  [ "5", "section", "79", "applies", "in", "respect", "of", "an", "appeal", "against", "a",
    "determination", "of", "the", "comptroller", "under", "this", "section", "except", "that",
    "no", "such", "appeal", "may", "be", "entertained", "until", "the", "sum", "of", "$250",
    "has", "been", "deposited", "with", "the", "secretary", "to", "the", "board", "of", "review"]

/-- Everything in s 63 before subsection (6). -/
def earlier : List String := s63_1 ++ s63_2 ++ s63_3 ++ s63_4 ++ s63_5

/-- s 63(6) uses the word "sum", but no earlier subsection of s 63 does. -/
theorem no_earlier_sum : "sum" ∈ s63_6 ∧ "aforesaid" ∈ s63_6 ∧ "sum" ∉ earlier := by decide

/-- No earlier subsection mentions a deposit either. -/
theorem no_earlier_deposit : "deposited" ∉ earlier ∧ "deposit" ∉ earlier := by decide

/-- In the Income Tax Act the sentence works: s 93A(5) names a sum of $250. -/
theorem older_law_names_it : "sum" ∈ ita93A_5 ∧ "$250" ∈ ita93A_5 := by decide

#print axioms no_earlier_sum
#print axioms no_earlier_deposit
#print axioms older_law_names_it

end B04_09
