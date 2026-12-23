# Translation style

Use the words in `glossary.json`. If a term is missing, add it there first.

## Tone

Write the way a newspaper explains a rule: short sentences, everyday words, one idea each. Say what happens to a person, then name the law. Use "may" for what a court can do and "must" for a duty. Never make a finding sound stronger than the English. Keep the difference between "Lean proved this follows from the words" and "the law is wrong".

## Numbers, money, dates, punctuation

| | zh-hans | zh-hant | ms | ta |
|---|---|---|---|---|
| Money | 9150元, 10万元 | 9,150新元 | $9,150 | $9,150 |
| Percent | 15% | 15% | 15% | 15% |
| Date | 2021年12月31日 | 2021年12月31日 | 31 Disember 2021 | 31 டிசம்பர் 2021 |
| Section | 第13条第(6)款 | 第13條第(6)款 | seksyen 13(6) | பிரிவு 13(6) |
| Quotes | “ ”, inner ‘ ’ | 「 」, inner 『 』 | “ ”, inner ‘ ’ | “ ”, inner ‘ ’ |
| Act title | 《1947年所得税法令》 | 《1947年所得稅法令》 | Akta Cukai Pendapatan 1947 | வருமான வரிச் சட்டம் 1947 |

- Use Western digits everywhere. All amounts are Singapore dollars. Say so once on a page: 新元, dolar Singapura, சிங்கப்பூர் வெள்ளி.
- Chinese: full-width ，。：；（）, but half-width brackets inside a section number. No space between Chinese and digits.
- Malay: lower case in running text (cukai pendapatan), capitals for names and Act titles. Use Singapore words, not Malaysian agency names.
- Tamil: Tamil script only, except for names listed below. Join case endings to a number or English name with a hyphen ($4,500-க்கும்).

## Traditional Chinese

Keep the Singapore term in Traditional characters. If Taiwan or Hong Kong readers would misread it, add a short gloss at first use, taken from the note: 組屋（新加坡的公共住宅）, 擁車證（買車前須投得的十年期許可）. Do not swap in a local legal term: 條例 is an Act in Hong Kong but regulations here. Check automatic conversion by eye; 准证 must become 准證, not 準證.

## What stays in English

- Quotes from an Act, always. Put a plain explanation next to the quote, not a translation in quotation marks.
- The English Act title, in brackets after the translated title at first use.
- Lean, theorem names (`B01_01`), file names, and abbreviations people know: HDB, CPF, COE, GST.

## Where the words come from

- `official`: found in a Singapore government or court source. Most are from Government Terms Translated (translatedterms.gov.sg). It has no page per term, so the link is to its search page.
- `common`: ordinary usage. The source is a news page, or `none` if we did not find one.
- `our translation`: ours. No native speaker has checked it.

`confidence` is the weakest of zh-hans, ms and ta. `confidence_by_language` gives each one. Every zh-hant entry is our conversion of the Simplified term, so it is always `our translation`. An official source can still be old or odd; the notes say where we chose differently.

## Worked example

Based on finding B01-01. It shows style; use the verified finding for the final figures.

**en** A non-resident employee who works in Singapore for up to 60 days in a year pays no tax on that pay. One more day, and all of it is taxed at 15%. At $1,000 a day, the 61st day costs $9,150 in tax. Lean proved this follows from the words of the Income Tax Act 1947, including section 13(6), under the assumptions listed.

**zh-hans** 非纳税居民员工一年内在新加坡工作不超过60天，这笔工资不用缴税。多做一天，全部工资都要按15%缴税。以日薪1000元计算，做到第61天，就要缴9150元的税。Lean已证明：在所列假设下，这个结果可以从《1947年所得税法令》（Income Tax Act 1947）的文字推出，包括第13条第(6)款。

**zh-hant** 非納稅居民員工一年內在新加坡工作不超過60天，這筆工資不用繳稅。多做一天，全部工資都要按15%繳稅。以日薪1,000新元計算，做到第61天，就要繳9,150新元的稅。Lean已證明：在所列假設下，這個結果可以從《1947年所得稅法令》（Income Tax Act 1947）的文字推出，包括第13條第(6)款。

**ms** Pekerja bukan pemastautin cukai yang bekerja di Singapura tidak lebih daripada 60 hari dalam setahun tidak perlu membayar cukai atas gaji itu. Jika dia bekerja sehari lagi, seluruh gaji itu dikenakan cukai 15%. Dengan gaji $1,000 sehari, hari ke-61 membawa cukai $9,150. Lean membuktikan bahawa hasil ini mengikut kata-kata Akta Cukai Pendapatan 1947 (Income Tax Act 1947), termasuk seksyen 13(6), berdasarkan andaian yang disenaraikan.

**ta** வரி நோக்கத்திற்கான சிங்கப்பூர்வாசி அல்லாத ஊழியர், ஓர் ஆண்டில் 60 நாள்கள் வரை சிங்கப்பூரில் வேலை செய்தால், அந்தச் சம்பளத்திற்கு வரி இல்லை. இன்னும் ஒரு நாள் வேலை செய்தால், முழுச் சம்பளத்திற்கும் 15% வரி விதிக்கப்படும். ஒரு நாள் சம்பளம் $1,000 என்றால், 61ஆம் நாளில் வரி $9,150 ஆகிறது. பட்டியலிடப்பட்ட அனுமானங்களின்கீழ், பிரிவு 13(6) உட்பட வருமான வரிச் சட்டம் 1947 (Income Tax Act 1947) சொற்களிலிருந்தே இந்த முடிவு கிடைக்கிறது என்று Lean நிரூபித்துள்ளது.

## Every line must make sense to a stranger

The owner on "One more tonne, and tax applies from the first.": "this sentence absolutely means nothing."

- Say who does what, and what then happens: "A factory that emits under 25,000 tonnes of carbon a year pays no carbon tax. At 25,000, it pays for every tonne."
- Name the thing: tonnes of carbon, income tax, a postal licence. Never "the first", "the excuse", "the line" or "either way" without saying what it refers to.
- Write whole sentences with a verb. A clever short line that needs the picture to explain it fails.
- Test: read it aloud, alone, to someone who has not seen the page. If they ask "what?", rewrite it.
- Name the place and the person. Write "in Singapore", not "here", and say who the rule is about.
