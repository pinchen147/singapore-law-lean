// Daily-life filters for the index of Acts. An Act can sit under several topics.
// Matching is on the Act's folder name, on whole words, so add words here when an Act is misfiled.
const RULES = {
  tax: /\b(tax|taxes|taxation|duty|duties|customs|levy|stamp|gst|revenue|economic-expansion|tariff)\b/,
  cpf: /\b(provident-fund|pensions?|savings|medishield|careshield|retirement|silver-support|central-provident|pioneer-generation|baby-bonus|endowment\w*|child-development-co-savings|supplementary-retirement|insurance|deposit-insurance)\b/,
  housing: /\b(housing|land|strata|property|building|buildings|residential|estates?|tenan\w*|planning|town-councils?|conveyancing|homes?|rent|condominium|hdb|estate-agents|lift\w*|executive-condominium\w*)\b/,
  driving: /\b(road|roads|motor|vehicles?|traffic|parking|street-works|transport|bus|taxi|point-to-point|active-mobility|expressway|rapid-transit\w*|highway\w*)\b/,
  work: /\b(employment|employ\w*|work|workplace|workers?|labour|trade-unions?|industrial-relations|wages?|skills\w*|workforce|foreign-manpower|retirement-and-re-employment|professional\w*|industrial-disputes|trade-disputes)\b/,
  family: /\b(women\w*|children|child|marriage\w*|family|adoption\w*|guardianship|maintenance|maternity|parents?|legitimacy|intestate|inheritance|wills|probate|births|baby|infants?|matrimonial|muslim|vulnerable-adults|mental-capacity|voluntary-sterilisation|human-cloning|assisted|age-of-majority|early-childhood\w*|preschool\w*|education)\b/,
  crime: /\b(penal|criminal\w*|crimes?|police|prisons?|drugs?|corruption|offen\w+|terroris[mt]\w*|arms|weapons?|explosives?|gambling|casino|vandalism|harassment|kidnapping|hijacking|trafficking|misuse\w*|moneylenders|scams?|probation\w*|homes-and-hostels|public-order|sedition|computer-misuse|gunpowder|punishment|extradition|coroners|hostage\w*|piracy|remote-gambling|organised-crime|common-gaming-houses|private-lotteries)\b/,
  business: /\b(compan(y|ies)|partnerships?|business\w*|insolvency|bankruptcy|competition|consumer|trade|trademarks?|patents?|copyright|designs|goods|contracts?|bank\w*|securities|payment\w*|finance|accountants?|accounting|co-operative|hire-purchase|moneylenders|franchise|hotels?|sale|variable-capital|trust|commodity|electronic-transactions|corporate|auctioneers\w*|pawnbrokers|exchange|bills-of-exchange|commercial|retail)\b/,
};
// Folder names that match a rule above by accident.
const NOT = {
  housing: /^(home-|intellectual-property|estate-duty|land-transport)/,
  family: /^(building-|maintenance-of-religious|human-cloning|medical-therapy)/,
  crime: /^(sale-of-drugs|maritime-offences)/,
  cpf: /^(community-care|hindu|marine-insurance|parliamentary)/,
  business: /^(asian-|education-service|goods-and-services|minister-for|sale-of-drugs|statutory-bodies|trade-(disputes|unions))/,
};
export const TOPICS = [...Object.keys(RULES), 'other'];
export function topicsOf(id) {
  const hit = Object.keys(RULES).filter((k) => RULES[k].test(id) && !NOT[k]?.test(id));
  return hit.length ? hit : ['other'];
}
