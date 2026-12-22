"""Why a cited provision is absent. Only `fault` is called broken.

Rules decide the groups whose text shows the reason. Every other case was read against the Acts and is listed
in REVIEWED; one that is neither is `unreviewed`, never a fault. Agrees with findings/R1 and R2.verified.json."""
import re
REASONS={
 'fault':'Fault: nothing in the text we hold explains it',
 'old law on purpose':'The Act means the old text, as it stood before repeal or change',
 'spent':'The provision had done its work and was removed as spent',
 'not started':'Passed by Parliament but not in force on 31 December 2021',
 'renumbered':'Old number: the law revision renumbered or relettered the provision',
 'text being amended':'The words are being amended, so the target is meant to change or be added',
 'added later':'The target was added or changed after 31 December 2021, the date of our text',
 'text lost by the parser':'The target is printed, but was lost or garbled when the PDF was read',
 'misread by the checker':'The words point somewhere else, or the target is there under another name; our reading is at fault',
 'unreviewed':'Not yet looked into'}
O,N,S,L,M,R,F='old law on purpose','not started','spent','text lost by the parser','misread by the checker','renumbered','fault'
# (Act, pattern on "place>target Act>target", reason, note). First match wins.
REVIEWED=[(a,re.compile(p),r,n) for a,p,r,n in [
 # faults
 ('securities-and-futures-act',r'^270\(2\)>.*>268\(1\)',F,'Section 268(1) was deleted in 2016; finding R1-07'),
 ('payment-services-act',r'^75\(2\)>',F,'Section 94 has no subsection (4); finding R1-08'),
 ('banking-act',r'^62B\(2\)>',F,'Repealed on 30 July 2020; sister Acts were updated; finding R2-05'),
 ('coroners-act',r'>66$',F,'Section 66 was repealed by Act 19 of 2019'),
 ('singapore-land-authority-act',r'^Sch3:[45]>',F,'The Schedule still lists repealed sections'),
 ('terrorism-suppression-of-financing-act',r'>4\(b\)$',F,'Section 4 was split into subsections; now section 4(1)(b)'),
 ('sale-of-goods-act',r'>Sch:[78]$',F,'The paragraph was deleted by Act 43 of 1996'),
 ('income-tax-act',r'>19A\(13B\)$',F,'Subsection (13B) was deleted by Act 32 of 2019'),
 ('immigration-act',r'^Sch>',F,'The heading of the Schedule cites section 2(1); section 2 has no subsections'),
 ('multinational-enterprise-minimum-tax-act-2024',r'^Sch1>.*>25\(7\)$',F,'The heading of the Schedule cites section 25(7); section 25 ends at (6)'),
 ('online-safety-relief-and-accountability-act-2025',r'^96\(1\)>',F,'Section 96 ends at subsection (4)'),
 ('health-information-act-2026',r'^34\(2\)\(d\)>',F,'Approval is in section 18(1)(d); section 18(1)(a) ends at (iii)'),
 # not started
 ('constitution-of-the-republic-of-singapore',r'>5[ABC]\b',N,'Act 28 of 2016, section 3; finding R2-02'),
 ('personal-data-protection-act',r'>(?:Part6B|26H|Sch12)',N,'Act 40 of 2020, section 14; finding R1-04'),
 ('maritime-and-port-authority-of-singapore-act',r'>89[AC]',N,'Act 40 of 2017, section 9; finding R1-05'),
 ('penal-code',r'>424B',N,'Act 15 of 2019, section 139; finding R1-06'),
 ('building-maintenance-and-strata-management-act',r'>38\(3\)\([de]\)',N,'Act 35 of 2017, section 27; put right by Act 15 of 2026; finding R1-02'),
 ('protection-from-harassment-act',r'>19A$',N,'Act 17 of 2019, section 25; finding R1-10'),
 ('public-service-commission-and-legal-service-commission-act',r'>111AA$',N,'Act 33 of 2021, section 12 repeals this section, but had not started'),
 ('cross-border-railways-act',r'^39\(3\)>',N,'Act 40 of 2018, section 467: the paragraph that updates it had not started'),
 # renumbered by the law revision
 ('air-navigation-act',r'>17A\(8\)',R,'Now section 64(8); finding R1-09'),
 ('passports-act',r'>8\(1\)\(b\)',R,'The letters were dropped; finding R2-07'),
 ('registration-of-criminals-act',r'^7DA\(2\)>',R,'Now section 49(1) of the Children and Young Persons Act 1993'),
 ('limited-liability-partnerships-act',r'>11\(3\)$',R,'Section 11(3) of the Act as passed in 2005'),
 # spent
 ('property-tax-act',r'>8\(3\)',S,'Section 8 is printed as omitted; finding R1-11'),
 ('amusement-rides-safety-act',r'>75$',S,'A grace period from 2011; finding R2-11'),
 ('commodity-trading-act',r'>66$',S,'Transitional licences ended in 2020; finding R2-10'),
 ('securities-and-futures-act',r'^4B>',S,'Transitional licences ended in 2020; finding R2-10'),
 ('agency-for-science-technology-and-research-act',r'>27$',S,'The closing transitional sections about the 2008 transfer are no longer printed'),
 # the old text on purpose
 ('boundaries-and-survey-maps-act',r'.',O,'"then in force"'),
 ('carbon-pricing-act',r'.',O,'Plans and reports made before 2019'),
 ('accounting-standards-act',r'.',O,'"in force ... immediately before 1 November 2007"'),
 ('goods-and-services-tax-act',r'^12A',O,'"that repealed section 12"'),
 ('insolvency-restructuring-and-dissolution-act',r'^526.*>companies-act>',O,'Cases begun before 30 July 2020'),
 ('singapore-food-agency-act',r'>sale-of-food-act>',O,'"continues to apply ... as if section 64(1)(n) had not been enacted"'),
 ('gambling-control-act-2022',r'.',O,'"that repealed Act"'),
 ('social-residential-homes-act-2025',r'.',O,'"the old CYPAct"'),
 ('registration-of-criminals-act',r'^Sch',O,'A list of offences under earlier editions'),
 ('financial-services-and-markets-act-2022',r'^219',O,'The Monetary Authority of Singapore Act 1970 "as in force immediately before"'),
 ('.*',r'>penal-code>364A$',O,'"as in force before 21 November 2010"'),
 ('(?:point-to-point|shared-mobility).*',r'>(?:road-traffic|parking-places)-act>',O,'Licences and appeals from before the new Act'),
 ('(?:point-to-point|shared-mobility|insolvency|singapore-food).*',r'^(?:Sch|526|70).*>(?:63|67|51|53|451|64)\b',S,'The repealing section is printed as omitted, having had its effect'),
 # text lost
 ('misuse-of-drugs-act',r'.',L,'The Second Schedule and paragraph 1 of the Third are not in our copy as printed'),
 ('central-provident-fund-act',r'^Sch1',L,'The start of the First Schedule is lost'),
 ('architects-act',r'>7B\(2\)$',L,'Section 17B(2) in the 2005 Act; a digit may be lost in our copy; finding R2-09'),
 ('architects-act',r'>19\(1\)$',L,'Our copy prints the letter l for the digit 1'),
 ('singapore-armed-forces-act',r'>89\(l\)',L,'Our copy prints the letter l for the digit 1'),
 # misread
 ('small-motorised-vehicles-safety-act',r'^29','text being amended',''),
 ('veterinary-practice-act-2026',r'^89','text being amended',''),
 ('skills-and-workforce-development-agency-act-2026',r'^79','text being amended',''),
 ('maintenance-of-racial-harmony-act-2025',r'.','text being amended',''),
 ('financial-services-and-markets-act-2022',r'^(?:193|202)',M,'Belongs to another Act or a table'),
 ('financial-services-and-markets-act-2022',r'^203',M,'Printed as "3." in the Article'),
 ('stamp-duties-act',r'Sch3:Art2A$',L,'Article 2A is printed in the table of the Third Schedule, which the PDF reader ran together'),
 ('banking-act|biological-agents-and-toxins-act|carriage-by-air-act|child-development-co-savings-act|companies-act|constitution-of-the-republic-of-singapore|endangered-species-import-and-export-act|income-tax-act|inquiries-act|insolvency-restructuring-and-dissolution-act|land-transport-authority-of-singapore-act|medical-registration-act|national-environment-agency-act|organised-crime-act|parliamentary-elections-act|penal-code|police-force-act|republic-of-singapore-independence-act|trustees-act|variable-capital-companies-act|platform-workers-act-2024|multinational-enterprise-minimum-tax-act-2024',r'^(?!Sch1>.*25\(7\))',M,''),
]]
def reason(act,at,target_act,key,why):
    """(reason, note)"""
    if why.startswith('saved: '): return O,why[7:].capitalize()+'; finding R1-03' if act=='variable-capital-companies-act' else why[7:].capitalize()
    if why.startswith('omitted here as spent'): return S,''
    if why.startswith(('target added','target may be newer')): return 'added later',''
    if why.startswith('text being amended'): return 'text being amended',''
    if why.startswith('start of this Schedule lost'): return L,''
    s=f'{at}>{target_act}>{key}'
    for a,p,r,n in REVIEWED:
        if re.fullmatch(a,act) and p.search(s): return r,n
    if why.startswith('cited for things done'): return O,'Things done before a stated date'
    return 'unreviewed',''
