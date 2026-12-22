import Law
/-! Mutual Assistance in Criminal Matters Act 2000. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.MutualAssistanceInCriminalMattersAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (51 files). -/
def source : String := "62d4e919478281b129971a80ef9f247a117d6602bba25cad422356bdf64e6207"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:2 Sch1:3 Sch1:4 Sch1:5 Sch1:6 Sch1:7 Sch1:8 Sch1:9 Sch1:10 Sch1:11 Sch1:12 Sch1:13 Sch1:14
Sch2 Sch2:1 Sch2:2 Sch2:3 Sch2:4 Sch2:5 Sch2:6 Sch2:7 Sch2:8 Sch2:9 Sch2:10 Sch2:11 Sch2:12 Sch2:13 Sch2:14
Sch2:15 Sch2:16 Sch2:17 Sch2:18 Sch2:19 Sch2:20 Sch2:21 Sch2:22 Sch2:23 Sch2:24 Sch2:25 Sch2:26 Sch2:27
Sch2:28 Sch2:29 Sch2:30 Sch2:31 Sch2:32 Sch2:33 Sch2:34 Sch2:35 Sch2:36 Sch2:37 Sch2:38 Sch2:39 Sch2:40
Sch2:40(a) Sch2:40(b) Sch2:40(c) Sch2:40(d) Sch2:40(e) Sch2:40(f) Sch2:41 Sch2:42 Sch2:43 Sch2:44 Sch2:45
Sch2:46 Sch2:47 Sch2:48 Sch2:49 Sch2:50 Sch2:51 Sch2:52 Sch2:53 Sch2:54 Sch2:55 Sch2:56 Sch2:57 Sch2:58
Sch2:59 Sch2:60 Sch2:61 Sch2:61(4) Sch2:62 Sch2:63 Sch2:63A Sch2:63B Sch2:63C Sch2:64 Sch2:65 Sch2:66 Sch2:67
Sch2:68 Sch2:69 Sch2:70 Sch2:71 Sch2:72 Sch2:73 Sch2:74 Sch2:75 Sch2:76 Sch2:77 Sch2:78 Sch2:79 Sch2:80
Sch2:81 Sch2:82 Sch2:83 Sch2:84 Sch2:85 Sch2:86 Sch2:87 Sch2:88 Sch2:89 Sch2:90 Sch2:91 Sch2:92 Sch2:93
Sch2:94 Sch2:95 Sch2:96 Sch2:97 Sch2:98 Sch2:99 Sch2:100 Sch2:101 Sch2:102 Sch2:103 Sch2:104 Sch2:105 Sch2:106
Sch2:107 Sch2:108 Sch2:109 Sch2:110 Sch2:111 Sch2:112 Sch2:113 Sch2:114 Sch2:115 Sch2:116 Sch2:117 Sch2:118
Sch2:119 Sch2:120 Sch2:121 Sch2:122 Sch2:123 Sch2:124 Sch2:125 Sch2:126 Sch2:127 Sch2:128 Sch2:129 Sch2:130
Sch2:131 Sch2:132 Sch2:133 Sch2:134 Sch2:135 Sch2:136 Sch2:137 Sch2:138 Sch2:139 Sch2:140 Sch2:141 Sch2:142
Sch2:143 Sch2:144 Sch2:145 Sch2:146 Sch2:147 Sch2:148 Sch2:149 Sch2:150 Sch2:151 Sch2:152 Sch2:153 Sch2:154
Sch2:155 Sch2:156 Sch2:157 Sch2:158 Sch2:159 Sch2:160 Sch2:161 Sch2:162 Sch2:163 Sch2:164 Sch2:165 Sch2:166
Sch2:167 Sch2:168 Sch2:169 Sch2:170 Sch2:170(a) Sch2:170(b) Sch2:171 Sch2:172 Sch2:173 Sch2:174 Sch2:175
Sch2:176 Sch2:177 Sch2:178 Sch2:179 Sch2:180 Sch2:181 Sch2:182 Sch2:183 Sch2:184 Sch2:185 Sch2:186 Sch2:187
Sch2:188 Sch2:189 Sch2:190 Sch2:191 Sch2:192 Sch2:193 Sch2:194 Sch2:195 Sch2:196 Sch2:197 Sch2:198 Sch2:199
Sch2:200 Sch2:201 Sch2:202 Sch2:203 Sch2:204 Sch2:205 Sch2:206 Sch2:207 Sch2:208 Sch2:209 Sch2:210 Sch2:211
Sch2:212 Sch2:213 Sch2:214 Sch2:215 Sch2:216 Sch2:217 Sch2:218 Sch2:219 Sch2:220 Sch2:221 Sch2:222 Sch2:223
Sch2:224 Sch2:225 Sch2:226 Sch2:227 Sch2:228 Sch2:229 Sch2:230 Sch2:231 Sch2:232 Sch2:233 Sch2:234 Sch2:235
Sch2:236 Sch2:237 Sch2:238 Sch2:239 Sch2:240 Sch2:241 Sch2:242 Sch2:243 Sch2:244 Sch2:245 Sch2:246 Sch2:247
Sch2:248 Sch2:249 Sch2:250 Sch2:251 Sch2:252 Sch2:253 Sch2:254 Sch2:255 Sch2:256 Sch2:257 Sch2:258 Sch2:259
Sch2:260 Sch2:261 Sch2:262 Sch2:263 Sch2:264 Sch2:265 Sch2:266 Sch2:267 Sch2:268 Sch2:269 Sch2:270 Sch2:271
Sch2:272 Sch2:273 Sch2:274 Sch2:275 Sch2:276 Sch2:277 Sch2:278 Sch2:279 Sch2:280 Sch2:281 Sch2:282 Sch2:283
Sch2:284 Sch2:285 Sch2:286 Sch2:287 Sch2:288 Sch2:289 Sch2:290 Sch2:291 Sch2:292 Sch2:293 Sch2:294 Sch2:295
Sch2:296 Sch2:297 Sch2:298 Sch2:299 Sch2:300 Sch2:301 Sch2:302 Sch2:303 Sch2:304 Sch2:305 Sch2:306 Sch2:307
Sch2:308 Sch2:309 Sch2:310 Sch2:311 Sch2:312 Sch2:313 Sch2:314 Sch2:315 Sch2:316 Sch2:317 Sch2:318 Sch2:319
Sch2:320 Sch2:321 Sch2:322 Sch2:323 Sch2:324 Sch2:325 Sch2:326 Sch2:327 Sch2:328 Sch2:329 Sch2:330 Sch2:331
Sch2:332 Sch2:333 Sch2:334 Sch2:335 Sch2:336 Sch2:337 Sch2:338 Sch2:339 Sch2:340 Sch2:341 Sch2:342 Sch2:343
Sch2:344 Sch2:345 Sch2:346 Sch2:347 Sch2:348 Sch2:349 Sch2:350 Sch2:351 Sch2:352 Sch2:353 Sch2:354 Sch2:355
Sch2:356 Sch2:357 Sch2:358 Sch2:359 Sch2:360 Sch2:361 Sch2:362 Sch2:363 Sch2:364 Sch2:365 Sch2:366 Sch2:367
Sch2:368 Sch2:369 Sch2:370 Sch2:371 Sch2:372 Sch2:373 Sch2:374 Sch2:375 Sch2:376 Sch2:377 Sch2:378 Sch2:379
Sch2:380 Sch2:381 Sch2:382 Sch2:383 Sch2:384 Sch2:385 Sch2:386 Sch2:387 Sch2:388 Sch2:389 Sch2:390 Sch2:391
Sch2:392 Sch2:393 Sch2:394 Sch2:395 Sch2:396 Sch2:397 Sch2:398 Sch2:399 Sch2:400 Sch2:401 Sch2:402 Sch2:403
Sch2:404 Sch2:405 Sch2:406 Sch2:407 Sch2:408 Sch2:409 Sch2:410 Sch2:411 Sch2:412 Sch2:413 Sch2:414 Sch2:415
Sch2:416 Sch2:417 Sch2:418 Sch2:419 Sch2:420 Sch2:421 Sch2:422 Sch2:423 Sch2:424 Sch2:425 Sch2:426 Sch2:427
Sch2:428 Sch2:429 Sch2:430 Sch2:431 Sch2:432 Sch2:433 Sch2:434 Sch2:435 Sch2:436 Sch2:437 Sch2:438 Sch2:439
Sch2:440 Sch2:441 Sch2:442 Sch2:443 Sch2:444 Sch2:445 Sch2:446 Sch2:447 Sch2:448 Sch2:449 Sch2:450 Sch2:451
Sch2:452 Sch2:453 Sch2:454 Sch2:455 Sch2:456 Sch2:457 Sch2:458 Sch2:459 Sch2:460 Sch2:461 Sch2:462 Sch2:463
Sch2:464 Sch2:465 Sch2:466 Sch2:467 Sch2:468 Sch2:469 Sch2:470 Sch2:471 Sch2:472 Sch2:473 Sch2:474 Sch2:475
Sch2:476 Sch2:477 Sch2:478 Sch2:479 Sch2:480 Sch2:481 Sch2:482 Sch2:483 Sch2:484 Sch2:485 Sch2:486 Sch2:487
Sch2:488 Sch2:489 Sch2:490 Sch2:491 Sch2:492 Sch2:493 Sch2:494 Sch2:495 Sch2:496 Sch2:497 Sch2:498 Sch2:499
Sch2:499(a) Sch2:499(b) Sch2:499(c) Sch2:499(d) Sch2:499(e) Sch2:499(f) Sch2:499(g) Sch2:500 Sch2:500(a)
Sch2:500(b) Sch2:500(c) Sch2:500(d) Sch2:500(e) Sch2:500(f) Sch2:501 Sch2:502 Sch2:503 Sch2:504 Sch2:505
Sch2:506 Sch2:507 Sch2:508 Sch2:509 Sch2:510 Sch2:511 Sch2:512 Sch2:513 Sch2:514 Sch2:515 Sch2:516 Sch2:517
Sch2:518 Sch2:519 Sch2:520 Sch2:521 Sch2:522 Sch2:523 Sch2:524 Sch2:525 Sch2:526 Sch2:527 Sch2:528 Sch2:529
Sch2:530 Sch2:531 Sch2:532 Sch2:533 Sch2:534 Sch2:535 Sch2:536 Sch2:537 Sch2:538 Sch2:539 Sch2:540 Sch2:541
Sch2:542 Sch2:543 Sch2:544 Sch2:545 Sch2:546 Sch2:547 Sch2:548 Sch2:549 Sch2:550 Sch2:551 Sch2:552 Sch2:553
Sch2:554 Sch2:555 Sch2:556 Sch3 Sch3:Part1 Sch3:Part2 Sch3:Part3 Sch3:1 Sch3:1(1) Sch3:1(1)(a) Sch3:1(1)(b)
Sch3:1(2) Sch3:1(3) Sch3:1(3)(a) Sch3:1(3)(b) Sch3:1(3)(c) Sch3:1(3)(d) Sch3:1(4) Sch3:1(4)(a) Sch3:1(4)(b)
Sch3:1(4)(c) Sch3:1(4)(d) Sch3:1(4)(e) Sch3:1(4)(f) Sch3:1(5) Sch3:2 Sch3:3 Sch3:3(1) Sch3:3(1)(a)
Sch3:3(1)(a)(i) Sch3:3(1)(i) Sch3:3(1)(a)(ii) Sch3:3(1)(ii) Sch3:3(1)(b) Sch3:3(2) Sch3:3(2)(a) Sch3:3(2)(b)
Sch3:3(3) Sch3:3(3)(a) Sch3:3(3)(b) Sch3:3(4) Sch3:4 Sch3:4(1) Sch3:4(1)(a) Sch3:4(1)(b) Sch3:4(2)
Sch3:4(2)(a) Sch3:4(2)(b) Sch3:4(3) Sch3:4(3)(a) Sch3:4(3)(b) Sch3:4(3)(b)(i) Sch3:4(3)(b)(ii) Sch3:4(3)(c)
Sch3:4(3)(d) Sch3:5 Sch3:5(1) Sch3:5(2) Sch3:5(3) Sch3:6 Sch3:6(1) Sch3:6(1)(a) Sch3:6(1)(b) Sch3:6(1)(c)
Sch3:6(2) Sch3:6(3) Sch3:6(4) Sch3:7 Sch3:7(1) Sch3:7(2) Sch3:7(2)(a) Sch3:7(2)(b) Sch3:7(3) Sch3:7(4)
Sch3:7(4)(a) Sch3:7(4)(b) Sch3:7(4)(c) Sch3:7(5) Sch3:7(6) Sch3:7(7) Sch3:7(7)(a) Sch3:7(7)(b) Sch3:7(8)
Sch3:7(9) Sch3:7(10) Sch3:8 Sch3:8(1) Sch3:8(1)(a) Sch3:8(1)(b) Sch3:8(2) Sch3:8(3) Sch3:8(3)(a) Sch3:8(3)(b)
Sch3:8(4) Sch3:8(4)(a) Sch3:8(4)(a)(i) Sch3:8(4)(a)(ii) Sch3:8(4)(b) Sch3:8(5) Sch3:8(5)(a) Sch3:8(5)(b)
Sch3:8(5)(b)(i) Sch3:8(5)(b)(ii) Sch3:8(5)(b)(iii) Sch3:8(5)(b)(iv) Sch3:8(6) Sch3:8(7) Sch3:8(8) Sch3:9
Sch3:9(1) Sch3:9(2) Sch3:9(3) Sch3:9(4) Sch3:10 Sch3:10(1) Sch3:10(2) Sch3:10(3) Sch3:10(4) Sch3:10(4)(a)
Sch3:10(4)(b) Sch3:10(5) Sch3:10(6) Sch3:10(7) Sch3:10(8) Sch3:10(9) Sch3:11 Sch3:11(1) Sch3:11(1)(a)
Sch3:11(1)(b) Sch3:11(1)(c) Sch3:11(2) Sch3:11(2)(a) Sch3:11(2)(b) Sch3:11(3) Sch3:12 Sch3:12(1) Sch3:12(2)
Sch3:12(3) Sch3:12(4) Sch3:12(5) Sch3:12(6) Sch3:13 Sch3:13(1) Sch3:13(1)(a) Sch3:13(1)(b) Sch3:13(2)
Sch3:13(2)(a) Sch3:13(2)(b) Sch3:13(2)(c) Sch3:13(3) Sch3:13(4) Sch3:13(4)(a) Sch3:13(4)(b) Sch3:13(5)
Sch3:13(5)(a) Sch3:13(5)(b) Sch3:13(6) Sch3:14 Sch3:14(1) Sch3:14(1)(a) Sch3:14(1)(b) Sch3:14(2) Sch3:14(2)(a)
Sch3:14(2)(b) Sch3:14(3) Sch3:14(4) Sch3:14(5) Sch3:14(5)(a) Sch3:14(5)(b) Sch3:14(5)(c) Sch3:15 Sch3:16
Sch3:16(1) Sch3:16(1)(a) Sch3:16(1)(b) Sch3:16(1)(c) Sch3:16(1)(c)(i) Sch3:16(1)(c)(ii) Sch3:16(1)(d)
Sch3:16(1)(e) Sch3:16(2) Sch3:16(3) Sch3:17 Sch3:17(1) Sch3:17(2) Sch3:17(2)(a) Sch3:17(2)(b) Sch3:17(2)(c)
Sch3:17(3) Sch3:17(4) Sch3:17(5) Sch3:17(5)(a) Sch3:17(5)(b) Sch3:17(5)(c) Sch3:17(6) Sch3:17(6)(a)
Sch3:17(6)(b) Sch3:17(7) Sch3:17(7)(a) Sch3:17(7)(b) Sch3:17(8) Sch3:17(9) Sch3:17(10) Sch3:18 Sch3:18(1)
Sch3:18(2) Sch3:18(3) Sch3:19 Sch3:19(1) Sch3:19(2) Sch3:20 Sch3:21 Sch3:21(1) Sch3:21(1)(a) Sch3:21(1)(b)
Sch3:21(1)(c) Sch3:21(1)(c)(i) Sch3:21(1)(c)(ii) Sch3:21(2) Sch3:21(3) 1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c)
2(1)(d) 2(1)(e) 2(1)(f) 2(1)(a)(i) 2(1)(a)(ii) 2(2) 2(2)(a) 2(2)(a)(i) 2(2)(a)(ii) 2(2)(b) 2(3) 2(4) 2(4)(a)
2(4)(b) 2A 2A(1) 2A(1)(a) 2A(1)(b) 2A(1)(c) 2A(1)(c)(i) 2A(1)(c)(ii) 2A(1)(c)(iii) 2A(1)(d) 2A(1)(e) 2A(2)
2A(2)(a) 2A(2)(b) 2A(2)(c) 3 3(a) 3(b) 3(c) 3(d) 3(e) 3(f) 3(g) 4 4(1) 4(2) 5 6 7 8 8(1) 8(1)(a) 8(1)(b) 8(2)
8(2)(a) 8(2)(b) 8(3) 8(4) 8(4)(a) 8(4)(b) 9 9(1) 9(1)(a) 9(1)(b) 9(2) 9(2)(a) 9(2)(b) 9(2)(c) 10 11 11(1)
11(1)(a) 11(1)(b) 11(1)(c) 11(2) 11(2)(a) 11(2)(b) 11(2)(b)(i) 11(2)(b)(ii) 11(3) 12 12(a) 12(b) 12(c) 12(d)
12(d)(i) 12(d)(ii) 13 13(1) 13(1)(a) 13(1)(b) 13(2) 13(2)(a) 13(2)(b) 13(3) 13(3)(a) 13(3)(b) 13(4) 13(5) 14
14(a) 14(b) 15 16 16(1) 16(1)(a) 16(1)(b) 16(2) 16(3) 17 17(1) 17(2) 17(3) 18 19 19(1) 19(2) 19(2)(a) 19(2)(b)
19(2)(c) 19(2)(c)(i) 19(2)(c)(ii) 19(2)(c)(iii) 19(2)(c)(iii)(A) 19(2)(c)(iii)(B) 19(2)(c)(iv) 19(2)(c)(v)
19(2)(c)(vi) 19(2)(c)(vii) 19(2)(c)(viii) 19(2)(c)(ix) 19(2)(c)(x) 19(2)(c)(xi) 20 20(1) 20(1)(a) 20(1)(b)
20(1)(c) 20(1)(d) 20(1)(e) 20(1)(e)(i) 20(1)(e)(ii) 20(1)(f) 20(1)(g) 20(1)(h) 20(1)(i) 20(1)(j) 20(1)(k)
20(2) 20(2)(a) 20(2)(b) 20(2)(c) 20(2)(d) 20(3) 20(4) 20(5) 20(5)(a) 20(5)(b) 21 21(1) 21(2) 21(2)(a) 21(2)(b)
21(2)(c) 21(3) 21(4) 21(5) 21(6) 21(7) 21(8) 21(9) 22 22(1) 22(2) 22(3) 22(3)(a) 22(3)(b) 22(4) 22(4)(a)
22(4)(b) 22(4)(b)(i) 22(4)(b)(ii) 22(4)(c) 22(5) 22(6) 22(7) 22(8) 23 23(1) 23(2) 23(2)(a) 23(2)(b) 23(3)
23(3)(a) 23(3)(b) 23(4) 23(4)(a) 23(4)(b) 23(5) 23(6) 23(7) 23(7)(a) 23(7)(b) 23(8) 23(8)(a) 23(8)(b) 23(8)(c)
23(8)(d) 24 24(1) 24(1)(a) 24(1)(b) 24(2) 25 25(a) 25(b) 25(b)(i) 25(b)(ii) 26 26(1) 26(2) 26(2)(a) 26(2)(b)
26(2)(c) 26(2)(d) 26(2)(d)(i) 26(2)(d)(ii) 26(2)(e) 26(3) 26(3)(a) 26(3)(a)(i) 26(3)(a)(ii) 26(3)(a)(iii)
26(3)(a)(iv) 26(3)(a)(v) 26(3)(b) 26(3)(c) 26(3)(d) 26(4) 27 27(1) 27(2) 27(3) 27(3)(a) 27(3)(b) 28 28(1)
28(2) 28(3) 29 29(1) 29(1)(a) 29(1)(b) 29(2) 29(2)(a) 29(2)(b) 29(3) 30 30(1) 30(2) 30(2)(a) 30(2)(b) 30(2)(c)
30(3) 30(3)(a) 30(3)(b) 30(4) 30(5) 30(6) 31 31(1) 31(1)(a) 31(1)(b) 31(2) 32 32(1) 32(1)(a) 32(1)(b) 32(1)(c)
32(1)(d) 32(1)(e) 32(1)(e)(i) 32(1)(e)(i)(A) 32(1)(e)(i)(B) 32(1)(e)(ii) 32(1)(e)(ii)(A) 32(1)(e)(ii)(B) 32(2)
32(3) 32(4) 33 33(1) 33(2) 33(2)(a) 33(2)(b) 33(3) 33(4) 34 34(1) 34(1)(a) 34(1)(b) 34(2) 34(2)(a) 34(2)(b)
34(2)(b)(i) 34(2)(b)(ii) 34(2)(c) 34(3) 35 35(1) 35(2) 35(3) 35(4) 36 36(1) 36(1)(a) 36(1)(b) 36(2) 37 37(1)
37(2) 37(2)(a) 37(2)(b) 37(2)(b)(i) 37(2)(b)(ii) 37(3) 37(4) 37(5) 38 38(1) 38(2) 38(2)(a) 38(2)(b) 38(2)(c)
38(2)(d) 38(3) 38(3)(a) 38(3)(a)(i) 38(3)(a)(ii) 38(3)(b) 38(3)(b)(i) 38(3)(b)(ii) 38(4) 38(4)(a) 38(4)(b) 39
40 41 41(1) 41(2) 41(2)(a) 41(2)(b) 41(2)(c) 41(2)(c)(i) 41(2)(c)(ii) 41(2)(c)(iii) 41(2)(c)(iv) 41(3)
41(3)(a) 41(3)(b) 41(4) 41(5) 42 42(1) 42(2) 42(2)(a) 42(2)(b) 42(2)(b)(i) 42(2)(b)(ii) 42(3) 43 44 44(1)
44(2) 44(2)(a) 44(2)(b) 45 45(1) 45(2) 45(2)(a) 45(2)(b) 45(2)(c) 45(2)(d) 46 47 Part1 Part2 Part3 Part2Div1
Part2Div2 Part2Div3 Part2Div4 Part2Div5 Part2Div6 Part3Div1 Part3Div2 Part3Div3 Part3Div4 Part3Div5 Part3Div6
Part3Div7 Part3Div8 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.MutualAssistanceInCriminalMattersAct
