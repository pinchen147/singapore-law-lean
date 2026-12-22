import Law
/-! Departmental Titles (Alteration) Act 1950. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.DepartmentalTitlesAlterationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (4 files). -/
def source : String := "67da4b2776de24ec82a33f7ddfe7d33b651f5d9a683e1846e0cc827f834719e1"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:2 Sch:3 Sch:4 Sch:5 Sch:6 Sch:7 Sch:8 Sch:9 Sch:10 Sch:11 Sch:12 Sch:13 Sch:14 Sch:15 Sch:16
Sch:17 Sch:18 Sch:19 Sch:20 Sch:21 Sch:22 Sch:23 Sch:24 Sch:25 Sch:26 Sch:27 Sch:28 Sch:29 Sch:30 Sch:31
Sch:32 Sch:33 Sch:34 Sch:35 Sch:36 Sch:37 Sch:38 Sch:39 Sch:40 Sch:41 Sch:42 Sch:43 Sch:44 Sch:45 Sch:46
Sch:47 Sch:48 Sch:49 Sch:50 Sch:51 Sch:52 Sch:53 Sch:54 Sch:55 Sch:56 Sch:57 Sch:58 Sch:59 Sch:60 Sch:61
Sch:62 Sch:63 Sch:64 Sch:65 Sch:66 Sch:67 Sch:68 Sch:69 Sch:70 Sch:71 Sch:72 Sch:73 Sch:74 Sch:75 Sch:76
Sch:77 Sch:78 Sch:79 Sch:80 Sch:81 Sch:82 Sch:83 Sch:84 Sch:85 Sch:86 Sch:87 Sch:88 Sch:89 Sch:90 Sch:91
Sch:92 Sch:93 Sch:94 Sch:95 Sch:96 Sch:97 Sch:98 Sch:99 Sch:100 Sch:101 Sch:102 Sch:103 Sch:104 Sch:105
Sch:106 Sch:107 Sch:108 Sch:109 1 2 3 3(1) 3(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.DepartmentalTitlesAlterationAct
