// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

import 'package:fiber_app/src/values/kit_common/language/tagged_language.dart';
import 'package:fiber_app/src/values/money/currency/currency_locale.dart';

/// A currency in use today, one value for each ISO 4217 code that a region
/// uses as legal tender, with the number of decimals its prices show.
///
/// Use it wherever a price or an amount needs its currency: a typo in a code
/// does not compile, and each value knows how many decimals to show.
///
/// ```dart
/// Currency.eur.code;          // EUR
/// Currency.jpy.digits;        // 0
/// Currency.ofRegion('CH');    // Currency.chf
/// Currency.ofCode('usd');     // Currency.usd
/// Currency.current;           // the currency of the user, Currency.eur in France
/// Currency.languageOf(Language.frCH); // Currency.chf
/// ```
enum Currency {
  /// The United Arab Emirates Dirham (AED), 2 decimals.
  aed(code: 'AED', digits: 2),

  /// The Afghan Afghani (AFN), 0 decimals.
  afn(code: 'AFN', digits: 0),

  /// The Albanian Lek (ALL), 0 decimals.
  all(code: 'ALL', digits: 0),

  /// The Armenian Dram (AMD), 2 decimals.
  amd(code: 'AMD', digits: 2),

  /// The Angolan Kwanza (AOA), 2 decimals.
  aoa(code: 'AOA', digits: 2),

  /// The Argentine Peso (ARS), 2 decimals.
  ars(code: 'ARS', digits: 2),

  /// The Australian Dollar (AUD), 2 decimals.
  aud(code: 'AUD', digits: 2),

  /// The Aruban Florin (AWG), 2 decimals.
  awg(code: 'AWG', digits: 2),

  /// The Azerbaijani Manat (AZN), 2 decimals.
  azn(code: 'AZN', digits: 2),

  /// The Bosnia-Herzegovina Convertible Mark (BAM), 2 decimals.
  bam(code: 'BAM', digits: 2),

  /// The Barbadian Dollar (BBD), 2 decimals.
  bbd(code: 'BBD', digits: 2),

  /// The Bangladeshi Taka (BDT), 2 decimals.
  bdt(code: 'BDT', digits: 2),

  /// The Bahraini Dinar (BHD), 3 decimals.
  bhd(code: 'BHD', digits: 3),

  /// The Burundian Franc (BIF), 0 decimals.
  bif(code: 'BIF', digits: 0),

  /// The Bermudan Dollar (BMD), 2 decimals.
  bmd(code: 'BMD', digits: 2),

  /// The Brunei Dollar (BND), 2 decimals.
  bnd(code: 'BND', digits: 2),

  /// The Bolivian Boliviano (BOB), 2 decimals.
  bob(code: 'BOB', digits: 2),

  /// The Brazilian Real (BRL), 2 decimals.
  brl(code: 'BRL', digits: 2),

  /// The Bahamian Dollar (BSD), 2 decimals.
  bsd(code: 'BSD', digits: 2),

  /// The Bhutanese Ngultrum (BTN), 2 decimals.
  btn(code: 'BTN', digits: 2),

  /// The Botswanan Pula (BWP), 2 decimals.
  bwp(code: 'BWP', digits: 2),

  /// The Belarusian Ruble (BYN), 2 decimals.
  byn(code: 'BYN', digits: 2),

  /// The Belize Dollar (BZD), 2 decimals.
  bzd(code: 'BZD', digits: 2),

  /// The Canadian Dollar (CAD), 2 decimals.
  cad(code: 'CAD', digits: 2),

  /// The Congolese Franc (CDF), 2 decimals.
  cdf(code: 'CDF', digits: 2),

  /// The Swiss Franc (CHF), 2 decimals.
  chf(code: 'CHF', digits: 2),

  /// The Chilean Peso (CLP), 0 decimals.
  clp(code: 'CLP', digits: 0),

  /// The Chinese Yuan (CNY), 2 decimals.
  cny(code: 'CNY', digits: 2),

  /// The Colombian Peso (COP), 0 decimals.
  cop(code: 'COP', digits: 0),

  /// The Costa Rican Colón (CRC), 2 decimals.
  crc(code: 'CRC', digits: 2),

  /// The Cuban Peso (CUP), 2 decimals.
  cup(code: 'CUP', digits: 2),

  /// The Cape Verdean Escudo (CVE), 2 decimals.
  cve(code: 'CVE', digits: 2),

  /// The Czech Koruna (CZK), 2 decimals.
  czk(code: 'CZK', digits: 2),

  /// The Djiboutian Franc (DJF), 0 decimals.
  djf(code: 'DJF', digits: 0),

  /// The Danish Krone (DKK), 2 decimals.
  dkk(code: 'DKK', digits: 2),

  /// The Dominican Peso (DOP), 2 decimals.
  dop(code: 'DOP', digits: 2),

  /// The Algerian Dinar (DZD), 2 decimals.
  dzd(code: 'DZD', digits: 2),

  /// The Egyptian Pound (EGP), 2 decimals.
  egp(code: 'EGP', digits: 2),

  /// The Eritrean Nakfa (ERN), 2 decimals.
  ern(code: 'ERN', digits: 2),

  /// The Ethiopian Birr (ETB), 2 decimals.
  etb(code: 'ETB', digits: 2),

  /// The Euro (EUR), 2 decimals.
  eur(code: 'EUR', digits: 2),

  /// The Fijian Dollar (FJD), 2 decimals.
  fjd(code: 'FJD', digits: 2),

  /// The Falkland Islands Pound (FKP), 2 decimals.
  fkp(code: 'FKP', digits: 2),

  /// The British Pound (GBP), 2 decimals.
  gbp(code: 'GBP', digits: 2),

  /// The Georgian Lari (GEL), 2 decimals.
  gel(code: 'GEL', digits: 2),

  /// The Ghanaian Cedi (GHS), 2 decimals.
  ghs(code: 'GHS', digits: 2),

  /// The Gibraltar Pound (GIP), 2 decimals.
  gip(code: 'GIP', digits: 2),

  /// The Gambian Dalasi (GMD), 2 decimals.
  gmd(code: 'GMD', digits: 2),

  /// The Guinean Franc (GNF), 0 decimals.
  gnf(code: 'GNF', digits: 0),

  /// The Guatemalan Quetzal (GTQ), 2 decimals.
  gtq(code: 'GTQ', digits: 2),

  /// The Guyanaese Dollar (GYD), 2 decimals.
  gyd(code: 'GYD', digits: 2),

  /// The Hong Kong Dollar (HKD), 2 decimals.
  hkd(code: 'HKD', digits: 2),

  /// The Honduran Lempira (HNL), 2 decimals.
  hnl(code: 'HNL', digits: 2),

  /// The Haitian Gourde (HTG), 2 decimals.
  htg(code: 'HTG', digits: 2),

  /// The Hungarian Forint (HUF), 0 decimals.
  huf(code: 'HUF', digits: 0),

  /// The Indonesian Rupiah (IDR), 0 decimals.
  idr(code: 'IDR', digits: 0),

  /// The Israeli New Shekel (ILS), 2 decimals.
  ils(code: 'ILS', digits: 2),

  /// The Indian Rupee (INR), 2 decimals.
  inr(code: 'INR', digits: 2),

  /// The Iraqi Dinar (IQD), 0 decimals.
  iqd(code: 'IQD', digits: 0),

  /// The Iranian Rial (IRR), 0 decimals.
  irr(code: 'IRR', digits: 0),

  /// The Icelandic Króna (ISK), 0 decimals.
  isk(code: 'ISK', digits: 0),

  /// The Jamaican Dollar (JMD), 2 decimals.
  jmd(code: 'JMD', digits: 2),

  /// The Jordanian Dinar (JOD), 3 decimals.
  jod(code: 'JOD', digits: 3),

  /// The Japanese Yen (JPY), 0 decimals.
  jpy(code: 'JPY', digits: 0),

  /// The Kenyan Shilling (KES), 2 decimals.
  kes(code: 'KES', digits: 2),

  /// The Kyrgyz Som (KGS), 2 decimals.
  kgs(code: 'KGS', digits: 2),

  /// The Cambodian Riel (KHR), 2 decimals.
  khr(code: 'KHR', digits: 2),

  /// The Comorian Franc (KMF), 0 decimals.
  kmf(code: 'KMF', digits: 0),

  /// The North Korean Won (KPW), 0 decimals.
  kpw(code: 'KPW', digits: 0),

  /// The South Korean Won (KRW), 0 decimals.
  krw(code: 'KRW', digits: 0),

  /// The Kuwaiti Dinar (KWD), 3 decimals.
  kwd(code: 'KWD', digits: 3),

  /// The Cayman Islands Dollar (KYD), 2 decimals.
  kyd(code: 'KYD', digits: 2),

  /// The Kazakhstani Tenge (KZT), 2 decimals.
  kzt(code: 'KZT', digits: 2),

  /// The Laotian Kip (LAK), 0 decimals.
  lak(code: 'LAK', digits: 0),

  /// The Lebanese Pound (LBP), 0 decimals.
  lbp(code: 'LBP', digits: 0),

  /// The Sri Lankan Rupee (LKR), 2 decimals.
  lkr(code: 'LKR', digits: 2),

  /// The Liberian Dollar (LRD), 2 decimals.
  lrd(code: 'LRD', digits: 2),

  /// The Lesotho Loti (LSL), 2 decimals.
  lsl(code: 'LSL', digits: 2),

  /// The Libyan Dinar (LYD), 3 decimals.
  lyd(code: 'LYD', digits: 3),

  /// The Moroccan Dirham (MAD), 2 decimals.
  mad(code: 'MAD', digits: 2),

  /// The Moldovan Leu (MDL), 2 decimals.
  mdl(code: 'MDL', digits: 2),

  /// The Malagasy Ariary (MGA), 0 decimals.
  mga(code: 'MGA', digits: 0),

  /// The Macedonian Denar (MKD), 2 decimals.
  mkd(code: 'MKD', digits: 2),

  /// The Myanmar Kyat (MMK), 0 decimals.
  mmk(code: 'MMK', digits: 0),

  /// The Mongolian Tugrik (MNT), 2 decimals.
  mnt(code: 'MNT', digits: 2),

  /// The Macanese Pataca (MOP), 2 decimals.
  mop(code: 'MOP', digits: 2),

  /// The Mauritanian Ouguiya (MRU), 2 decimals.
  mru(code: 'MRU', digits: 2),

  /// The Mauritian Rupee (MUR), 2 decimals.
  mur(code: 'MUR', digits: 2),

  /// The Maldivian Rufiyaa (MVR), 2 decimals.
  mvr(code: 'MVR', digits: 2),

  /// The Malawian Kwacha (MWK), 2 decimals.
  mwk(code: 'MWK', digits: 2),

  /// The Mexican Peso (MXN), 2 decimals.
  mxn(code: 'MXN', digits: 2),

  /// The Malaysian Ringgit (MYR), 2 decimals.
  myr(code: 'MYR', digits: 2),

  /// The Mozambican Metical (MZN), 2 decimals.
  mzn(code: 'MZN', digits: 2),

  /// The Namibian Dollar (NAD), 2 decimals.
  nad(code: 'NAD', digits: 2),

  /// The Nigerian Naira (NGN), 2 decimals.
  ngn(code: 'NGN', digits: 2),

  /// The Nicaraguan Córdoba (NIO), 2 decimals.
  nio(code: 'NIO', digits: 2),

  /// The Norwegian Krone (NOK), 2 decimals.
  nok(code: 'NOK', digits: 2),

  /// The Nepalese Rupee (NPR), 2 decimals.
  npr(code: 'NPR', digits: 2),

  /// The New Zealand Dollar (NZD), 2 decimals.
  nzd(code: 'NZD', digits: 2),

  /// The Omani Rial (OMR), 3 decimals.
  omr(code: 'OMR', digits: 3),

  /// The Panamanian Balboa (PAB), 2 decimals.
  pab(code: 'PAB', digits: 2),

  /// The Peruvian Sol (PEN), 2 decimals.
  pen(code: 'PEN', digits: 2),

  /// The Papua New Guinean Kina (PGK), 2 decimals.
  pgk(code: 'PGK', digits: 2),

  /// The Philippine Peso (PHP), 2 decimals.
  php(code: 'PHP', digits: 2),

  /// The Pakistani Rupee (PKR), 2 decimals.
  pkr(code: 'PKR', digits: 2),

  /// The Polish Zloty (PLN), 2 decimals.
  pln(code: 'PLN', digits: 2),

  /// The Paraguayan Guarani (PYG), 0 decimals.
  pyg(code: 'PYG', digits: 0),

  /// The Qatari Riyal (QAR), 2 decimals.
  qar(code: 'QAR', digits: 2),

  /// The Romanian Leu (RON), 2 decimals.
  ron(code: 'RON', digits: 2),

  /// The Serbian Dinar (RSD), 2 decimals.
  rsd(code: 'RSD', digits: 2),

  /// The Russian Ruble (RUB), 2 decimals.
  rub(code: 'RUB', digits: 2),

  /// The Rwandan Franc (RWF), 0 decimals.
  rwf(code: 'RWF', digits: 0),

  /// The Saudi Riyal (SAR), 2 decimals.
  sar(code: 'SAR', digits: 2),

  /// The Solomon Islands Dollar (SBD), 2 decimals.
  sbd(code: 'SBD', digits: 2),

  /// The Seychellois Rupee (SCR), 2 decimals.
  scr(code: 'SCR', digits: 2),

  /// The Sudanese Pound (SDG), 2 decimals.
  sdg(code: 'SDG', digits: 2),

  /// The Swedish Krona (SEK), 2 decimals.
  sek(code: 'SEK', digits: 2),

  /// The Singapore Dollar (SGD), 2 decimals.
  sgd(code: 'SGD', digits: 2),

  /// The St. Helena Pound (SHP), 2 decimals.
  shp(code: 'SHP', digits: 2),

  /// The Sierra Leonean Leone (SLE), 2 decimals.
  sle(code: 'SLE', digits: 2),

  /// The Somali Shilling (SOS), 0 decimals.
  sos(code: 'SOS', digits: 0),

  /// The Surinamese Dollar (SRD), 2 decimals.
  srd(code: 'SRD', digits: 2),

  /// The South Sudanese Pound (SSP), 2 decimals.
  ssp(code: 'SSP', digits: 2),

  /// The São Tomé & Príncipe Dobra (STN), 2 decimals.
  stn(code: 'STN', digits: 2),

  /// The Syrian Pound (SYP), 0 decimals.
  syp(code: 'SYP', digits: 0),

  /// The Swazi Lilangeni (SZL), 2 decimals.
  szl(code: 'SZL', digits: 2),

  /// The Thai Baht (THB), 2 decimals.
  thb(code: 'THB', digits: 2),

  /// The Tajikistani Somoni (TJS), 2 decimals.
  tjs(code: 'TJS', digits: 2),

  /// The Turkmenistani Manat (TMT), 2 decimals.
  tmt(code: 'TMT', digits: 2),

  /// The Tunisian Dinar (TND), 3 decimals.
  tnd(code: 'TND', digits: 3),

  /// The Tongan Paʻanga (TOP), 2 decimals.
  top(code: 'TOP', digits: 2),

  /// The Turkish Lira (TRY), 2 decimals.
  tryLira(code: 'TRY', digits: 2),

  /// The Trinidad & Tobago Dollar (TTD), 2 decimals.
  ttd(code: 'TTD', digits: 2),

  /// The New Taiwan Dollar (TWD), 2 decimals.
  twd(code: 'TWD', digits: 2),

  /// The Tanzanian Shilling (TZS), 2 decimals.
  tzs(code: 'TZS', digits: 2),

  /// The Ukrainian Hryvnia (UAH), 2 decimals.
  uah(code: 'UAH', digits: 2),

  /// The Ugandan Shilling (UGX), 0 decimals.
  ugx(code: 'UGX', digits: 0),

  /// The US Dollar (USD), 2 decimals.
  usd(code: 'USD', digits: 2),

  /// The Uruguayan Peso (UYU), 2 decimals.
  uyu(code: 'UYU', digits: 2),

  /// The Uzbekistani Som (UZS), 2 decimals.
  uzs(code: 'UZS', digits: 2),

  /// The Venezuelan Bolívar (VES), 2 decimals.
  ves(code: 'VES', digits: 2),

  /// The Vietnamese Dong (VND), 0 decimals.
  vnd(code: 'VND', digits: 0),

  /// The Vanuatu Vatu (VUV), 0 decimals.
  vuv(code: 'VUV', digits: 0),

  /// The Samoan Tala (WST), 2 decimals.
  wst(code: 'WST', digits: 2),

  /// The Central African CFA Franc (XAF), 0 decimals.
  xaf(code: 'XAF', digits: 0),

  /// The East Caribbean Dollar (XCD), 2 decimals.
  xcd(code: 'XCD', digits: 2),

  /// The Caribbean guilder (XCG), 2 decimals.
  xcg(code: 'XCG', digits: 2),

  /// The West African CFA Franc (XOF), 0 decimals.
  xof(code: 'XOF', digits: 0),

  /// The CFP Franc (XPF), 0 decimals.
  xpf(code: 'XPF', digits: 0),

  /// The Yemeni Rial (YER), 0 decimals.
  yer(code: 'YER', digits: 0),

  /// The South African Rand (ZAR), 2 decimals.
  zar(code: 'ZAR', digits: 2),

  /// The Zambian Kwacha (ZMW), 2 decimals.
  zmw(code: 'ZMW', digits: 2),

  /// The Zimbabwean Gold (ZWG), 2 decimals.
  zwg(code: 'ZWG', digits: 2);

  const Currency({required this.code, required this.digits});

  /// The ISO 4217 code: `EUR`, `USD`.
  final String code;

  /// The number of decimals a price in this currency shows: 2 for the euro, 0 for the yen.
  final int digits;

  /// The currency of [region], an ISO 3166 code such as `FR` or `br`, `null` for a region
  /// with no currency of its own.
  static Currency? ofRegion(String region) =>
      _regionCurrencies[region.toUpperCase()];

  /// The currency of the ISO 4217 [code], in any case, `null` when no region uses it today.
  static Currency? ofCode(String code) => _byCode[code.toUpperCase()];

  /// Every currency by its ISO 4217 code.
  static final Map<String, Currency> _byCode = {
    for (final currency in values) currency.code: currency,
  };

  /// The currency of the user: the one of the region of the device, such as
  /// the Swiss franc in Switzerland, else the one of the country of the
  /// language of the app, else the euro.
  ///
  /// The region comes first, since a French user who reads the app in
  /// English still pays in euros. Use it as the currency of the prices a
  /// screen asks the user to type, or of a total with no currency of its own:
  ///
  /// ```dart
  /// final total = Money.parse(text: input, currency: Currency.current);
  /// ```
  ///
  /// The `S.delegate` of strings ties it to the region of the device and
  /// the language of the app, and the `runApp` of fiber_app to the locale of
  /// the device until then. Without either, it reads the locale of the
  /// system.
  static Currency get current =>
      ofRegion(CurrencyLocale.region() ?? '') ??
      _ofTag(CurrencyLocale.language());

  /// The currency of the country of [language], whatever the device says:
  /// the euro for `fr`, the Swiss franc for `fr-CH`, the dollar for `en`.
  ///
  /// A language without a country takes its most likely one, `FR` for `fr`.
  /// One that names an area, as `es-419` names Latin America, gives the
  /// euro, as `Format.currency` does.
  ///
  /// ```dart
  /// Currency.languageOf(Language.fr);   // Currency.eur
  /// Currency.languageOf(Language.ptBR); // Currency.brl
  /// ```
  static Currency languageOf(TaggedLanguage language) => _ofTag(language.tag);

  /// Ties [current] to [region], the region of the device such as `FR` or
  /// `null`, and to [language], the tag of the language of the app such as
  /// `fr` or `pt-BR`.
  ///
  /// Both are asked again at each read of [current], so a change of region
  /// or of language needs nothing more. The `S.delegate` of strings and
  /// the `runApp` of fiber_app already call it; a test calls it to pin the
  /// currency:
  ///
  /// ```dart
  /// Currency.useLocale(region: () => 'CH', language: () => 'fr');
  /// Currency.current; // Currency.chf
  /// ```
  static void useLocale({
    required String? Function() region,
    required String Function() language,
  }) {
    CurrencyLocale.region = region;
    CurrencyLocale.language = language;
  }

  /// The currency of the country of [tag], else the euro.
  static Currency _ofTag(String tag) =>
      ofRegion(
        CurrencyLocale.regionOf(tag: tag, likely: _languageRegions) ?? '',
      ) ??
      eur;
}

const Map<String, Currency> _regionCurrencies = {
  'AC': Currency.shp,
  'AD': Currency.eur,
  'AE': Currency.aed,
  'AF': Currency.afn,
  'AG': Currency.xcd,
  'AI': Currency.xcd,
  'AL': Currency.all,
  'AM': Currency.amd,
  'AO': Currency.aoa,
  'AR': Currency.ars,
  'AS': Currency.usd,
  'AT': Currency.eur,
  'AU': Currency.aud,
  'AW': Currency.awg,
  'AX': Currency.eur,
  'AZ': Currency.azn,
  'BA': Currency.bam,
  'BB': Currency.bbd,
  'BD': Currency.bdt,
  'BE': Currency.eur,
  'BF': Currency.xof,
  'BG': Currency.eur,
  'BH': Currency.bhd,
  'BI': Currency.bif,
  'BJ': Currency.xof,
  'BL': Currency.eur,
  'BM': Currency.bmd,
  'BN': Currency.bnd,
  'BO': Currency.bob,
  'BQ': Currency.usd,
  'BR': Currency.brl,
  'BS': Currency.bsd,
  'BT': Currency.btn,
  'BV': Currency.nok,
  'BW': Currency.bwp,
  'BY': Currency.byn,
  'BZ': Currency.bzd,
  'CA': Currency.cad,
  'CC': Currency.aud,
  'CD': Currency.cdf,
  'CF': Currency.xaf,
  'CG': Currency.xaf,
  'CH': Currency.chf,
  'CI': Currency.xof,
  'CK': Currency.nzd,
  'CL': Currency.clp,
  'CM': Currency.xaf,
  'CN': Currency.cny,
  'CO': Currency.cop,
  'CR': Currency.crc,
  'CU': Currency.cup,
  'CV': Currency.cve,
  'CW': Currency.xcg,
  'CX': Currency.aud,
  'CY': Currency.eur,
  'CZ': Currency.czk,
  'DE': Currency.eur,
  'DG': Currency.usd,
  'DJ': Currency.djf,
  'DK': Currency.dkk,
  'DM': Currency.xcd,
  'DO': Currency.dop,
  'DZ': Currency.dzd,
  'EA': Currency.eur,
  'EC': Currency.usd,
  'EE': Currency.eur,
  'EG': Currency.egp,
  'EH': Currency.mad,
  'ER': Currency.ern,
  'ES': Currency.eur,
  'ET': Currency.etb,
  'EU': Currency.eur,
  'FI': Currency.eur,
  'FJ': Currency.fjd,
  'FK': Currency.fkp,
  'FM': Currency.usd,
  'FO': Currency.dkk,
  'FR': Currency.eur,
  'GA': Currency.xaf,
  'GB': Currency.gbp,
  'GD': Currency.xcd,
  'GE': Currency.gel,
  'GF': Currency.eur,
  'GG': Currency.gbp,
  'GH': Currency.ghs,
  'GI': Currency.gip,
  'GL': Currency.dkk,
  'GM': Currency.gmd,
  'GN': Currency.gnf,
  'GP': Currency.eur,
  'GQ': Currency.xaf,
  'GR': Currency.eur,
  'GS': Currency.gbp,
  'GT': Currency.gtq,
  'GU': Currency.usd,
  'GW': Currency.xof,
  'GY': Currency.gyd,
  'HK': Currency.hkd,
  'HM': Currency.aud,
  'HN': Currency.hnl,
  'HR': Currency.eur,
  'HT': Currency.htg,
  'HU': Currency.huf,
  'IC': Currency.eur,
  'ID': Currency.idr,
  'IE': Currency.eur,
  'IL': Currency.ils,
  'IM': Currency.gbp,
  'IN': Currency.inr,
  'IO': Currency.usd,
  'IQ': Currency.iqd,
  'IR': Currency.irr,
  'IS': Currency.isk,
  'IT': Currency.eur,
  'JE': Currency.gbp,
  'JM': Currency.jmd,
  'JO': Currency.jod,
  'JP': Currency.jpy,
  'KE': Currency.kes,
  'KG': Currency.kgs,
  'KH': Currency.khr,
  'KI': Currency.aud,
  'KM': Currency.kmf,
  'KN': Currency.xcd,
  'KP': Currency.kpw,
  'KR': Currency.krw,
  'KW': Currency.kwd,
  'KY': Currency.kyd,
  'KZ': Currency.kzt,
  'LA': Currency.lak,
  'LB': Currency.lbp,
  'LC': Currency.xcd,
  'LI': Currency.chf,
  'LK': Currency.lkr,
  'LR': Currency.lrd,
  'LS': Currency.zar,
  'LT': Currency.eur,
  'LU': Currency.eur,
  'LV': Currency.eur,
  'LY': Currency.lyd,
  'MA': Currency.mad,
  'MC': Currency.eur,
  'MD': Currency.mdl,
  'ME': Currency.eur,
  'MF': Currency.eur,
  'MG': Currency.mga,
  'MH': Currency.usd,
  'MK': Currency.mkd,
  'ML': Currency.xof,
  'MM': Currency.mmk,
  'MN': Currency.mnt,
  'MO': Currency.mop,
  'MP': Currency.usd,
  'MQ': Currency.eur,
  'MR': Currency.mru,
  'MS': Currency.xcd,
  'MT': Currency.eur,
  'MU': Currency.mur,
  'MV': Currency.mvr,
  'MW': Currency.mwk,
  'MX': Currency.mxn,
  'MY': Currency.myr,
  'MZ': Currency.mzn,
  'NA': Currency.nad,
  'NC': Currency.xpf,
  'NE': Currency.xof,
  'NF': Currency.aud,
  'NG': Currency.ngn,
  'NI': Currency.nio,
  'NL': Currency.eur,
  'NO': Currency.nok,
  'NP': Currency.npr,
  'NR': Currency.aud,
  'NU': Currency.nzd,
  'NZ': Currency.nzd,
  'OM': Currency.omr,
  'PA': Currency.pab,
  'PE': Currency.pen,
  'PF': Currency.xpf,
  'PG': Currency.pgk,
  'PH': Currency.php,
  'PK': Currency.pkr,
  'PL': Currency.pln,
  'PM': Currency.eur,
  'PN': Currency.nzd,
  'PR': Currency.usd,
  'PS': Currency.ils,
  'PT': Currency.eur,
  'PW': Currency.usd,
  'PY': Currency.pyg,
  'QA': Currency.qar,
  'RE': Currency.eur,
  'RO': Currency.ron,
  'RS': Currency.rsd,
  'RU': Currency.rub,
  'RW': Currency.rwf,
  'SA': Currency.sar,
  'SB': Currency.sbd,
  'SC': Currency.scr,
  'SD': Currency.sdg,
  'SE': Currency.sek,
  'SG': Currency.sgd,
  'SH': Currency.shp,
  'SI': Currency.eur,
  'SJ': Currency.nok,
  'SK': Currency.eur,
  'SL': Currency.sle,
  'SM': Currency.eur,
  'SN': Currency.xof,
  'SO': Currency.sos,
  'SR': Currency.srd,
  'SS': Currency.ssp,
  'ST': Currency.stn,
  'SV': Currency.usd,
  'SX': Currency.xcg,
  'SY': Currency.syp,
  'SZ': Currency.szl,
  'TA': Currency.gbp,
  'TC': Currency.usd,
  'TD': Currency.xaf,
  'TF': Currency.eur,
  'TG': Currency.xof,
  'TH': Currency.thb,
  'TJ': Currency.tjs,
  'TK': Currency.nzd,
  'TL': Currency.usd,
  'TM': Currency.tmt,
  'TN': Currency.tnd,
  'TO': Currency.top,
  'TR': Currency.tryLira,
  'TT': Currency.ttd,
  'TV': Currency.aud,
  'TW': Currency.twd,
  'TZ': Currency.tzs,
  'UA': Currency.uah,
  'UG': Currency.ugx,
  'UM': Currency.usd,
  'US': Currency.usd,
  'UY': Currency.uyu,
  'UZ': Currency.uzs,
  'VA': Currency.eur,
  'VC': Currency.xcd,
  'VE': Currency.ves,
  'VG': Currency.usd,
  'VI': Currency.usd,
  'VN': Currency.vnd,
  'VU': Currency.vuv,
  'WF': Currency.xpf,
  'WS': Currency.wst,
  'XK': Currency.eur,
  'YE': Currency.yer,
  'YT': Currency.eur,
  'ZA': Currency.zar,
  'ZM': Currency.zmw,
  'ZW': Currency.zwg,
};

const Map<String, String> _languageRegions = {
  'ady': 'RU',
  'af': 'ZA',
  'agq': 'CM',
  'ak': 'GH',
  'am': 'ET',
  'ar': 'EG',
  'as': 'IN',
  'asa': 'TZ',
  'ast': 'ES',
  'az': 'AZ',
  'az-Arab': 'IR',
  'ba': 'RU',
  'bal': 'PK',
  'bas': 'CM',
  'be': 'BY',
  'bem': 'ZM',
  'bez': 'TZ',
  'bg': 'BG',
  'bgc': 'IN',
  'bho': 'IN',
  'blo': 'BJ',
  'bm': 'ML',
  'bn': 'BD',
  'bo': 'CN',
  'br': 'FR',
  'brx': 'IN',
  'bs': 'BA',
  'bua': 'RU',
  'ca': 'ES',
  'ccp': 'BD',
  'ce': 'RU',
  'ceb': 'PH',
  'cgg': 'UG',
  'chr': 'US',
  'ckb': 'IQ',
  'cop': 'EG',
  'cs': 'CZ',
  'csw': 'CA',
  'cv': 'RU',
  'cy': 'GB',
  'da': 'DK',
  'dav': 'KE',
  'de': 'DE',
  'dje': 'NE',
  'doi': 'IN',
  'dsb': 'DE',
  'dua': 'CM',
  'dyo': 'SN',
  'dz': 'BT',
  'ebu': 'KE',
  'ee': 'GH',
  'el': 'GR',
  'en': 'US',
  'en-Shaw': 'GB',
  'es': 'ES',
  'et': 'EE',
  'eu': 'ES',
  'ewo': 'CM',
  'fa': 'IR',
  'ff': 'SN',
  'ff-Adlm': 'GN',
  'fi': 'FI',
  'fil': 'PH',
  'fo': 'FO',
  'fr': 'FR',
  'fur': 'IT',
  'fy': 'NL',
  'ga': 'IE',
  'gaa': 'GH',
  'gd': 'GB',
  'gl': 'ES',
  'gsw': 'CH',
  'gu': 'IN',
  'guz': 'KE',
  'gv': 'IM',
  'ha': 'NG',
  'haw': 'US',
  'he': 'IL',
  'hi': 'IN',
  'hr': 'HR',
  'hsb': 'DE',
  'hu': 'HU',
  'hy': 'AM',
  'id': 'ID',
  'ie': 'EE',
  'ig': 'NG',
  'ii': 'CN',
  'is': 'IS',
  'it': 'IT',
  'ja': 'JP',
  'jgo': 'CM',
  'jmc': 'TZ',
  'jv': 'ID',
  'ka': 'GE',
  'kab': 'DZ',
  'kam': 'KE',
  'kbd': 'RU',
  'kde': 'TZ',
  'kea': 'CV',
  'kek': 'GT',
  'kgp': 'BR',
  'khq': 'ML',
  'ki': 'KE',
  'kk': 'KZ',
  'kk-Arab': 'CN',
  'kkj': 'CM',
  'kl': 'GL',
  'kln': 'KE',
  'km': 'KH',
  'kn': 'IN',
  'ko': 'KR',
  'kok': 'IN',
  'ks': 'IN',
  'ksb': 'TZ',
  'ksf': 'CM',
  'ksh': 'DE',
  'ku': 'TR',
  'ku-Arab': 'IQ',
  'ku-Cyrl': 'AM',
  'ku-Yezi': 'GE',
  'kw': 'GB',
  'kxv': 'IN',
  'ky': 'KG',
  'ky-Arab': 'CN',
  'ky-Latn': 'TR',
  'lag': 'TZ',
  'lb': 'LU',
  'lg': 'UG',
  'lij': 'IT',
  'lkt': 'US',
  'lld': 'IT',
  'lmo': 'IT',
  'ln': 'CD',
  'lo': 'LA',
  'lrc': 'IR',
  'lt': 'LT',
  'lu': 'CD',
  'luo': 'KE',
  'luy': 'KE',
  'lv': 'LV',
  'mai': 'IN',
  'mas': 'KE',
  'mer': 'KE',
  'mfe': 'MU',
  'mg': 'MG',
  'mgh': 'MZ',
  'mgo': 'CM',
  'mi': 'NZ',
  'mk': 'MK',
  'ml': 'IN',
  'mn': 'MN',
  'mn-Mong': 'CN',
  'mni': 'IN',
  'mr': 'IN',
  'ms': 'MY',
  'mt': 'MT',
  'mua': 'CM',
  'my': 'MM',
  'mzn': 'IR',
  'naq': 'NA',
  'nb': 'NO',
  'nd': 'ZW',
  'nds': 'DE',
  'ne': 'NP',
  'nl': 'NL',
  'nmg': 'CM',
  'nn': 'NO',
  'nnh': 'CM',
  'no': 'NO',
  'nqo': 'GN',
  'nso': 'ZA',
  'nus': 'SS',
  'nyn': 'UG',
  'oc': 'FR',
  'om': 'ET',
  'or': 'IN',
  'os': 'GE',
  'pa': 'IN',
  'pa-Arab': 'PK',
  'pcm': 'NG',
  'pl': 'PL',
  'pms': 'IT',
  'prg': 'PL',
  'ps': 'AF',
  'pt': 'BR',
  'qu': 'PE',
  'quc': 'GT',
  'raj': 'IN',
  'rm': 'CH',
  'rn': 'BI',
  'ro': 'RO',
  'rof': 'TZ',
  'ru': 'RU',
  'rw': 'RW',
  'rwk': 'TZ',
  'sa': 'IN',
  'sah': 'RU',
  'saq': 'KE',
  'sat': 'IN',
  'sbp': 'TZ',
  'sc': 'IT',
  'scn': 'IT',
  'sd': 'PK',
  'sd-Deva': 'IN',
  'sd-Khoj': 'IN',
  'sd-Sind': 'IN',
  'se': 'NO',
  'seh': 'MZ',
  'ses': 'ML',
  'sg': 'CF',
  'shi': 'MA',
  'shn': 'MM',
  'si': 'LK',
  'sk': 'SK',
  'sl': 'SI',
  'smn': 'FI',
  'sn': 'ZW',
  'so': 'SO',
  'sq': 'AL',
  'sr': 'RS',
  'st': 'ZA',
  'su': 'ID',
  'suz': 'NP',
  'sv': 'SE',
  'sw': 'TZ',
  'syr': 'IQ',
  'szl': 'PL',
  'ta': 'IN',
  'te': 'IN',
  'teo': 'UG',
  'tg': 'TJ',
  'tg-Arab': 'PK',
  'th': 'TH',
  'ti': 'ET',
  'tk': 'TM',
  'tn': 'ZA',
  'to': 'TO',
  'tr': 'TR',
  'tt': 'RU',
  'twq': 'NE',
  'tyv': 'RU',
  'tzm': 'MA',
  'ug': 'CN',
  'ug-Cyrl': 'KZ',
  'uk': 'UA',
  'ur': 'PK',
  'uz': 'UZ',
  'uz-Arab': 'AF',
  'vai': 'LR',
  'vec': 'IT',
  'vi': 'VN',
  'vmw': 'MZ',
  'vun': 'TZ',
  'wae': 'CH',
  'wo': 'SN',
  'xh': 'ZA',
  'xnr': 'IN',
  'xog': 'UG',
  'yav': 'CM',
  'yi': 'UA',
  'yo': 'NG',
  'yrl': 'BR',
  'yue': 'HK',
  'yue-Hans': 'CN',
  'za': 'CN',
  'zgh': 'MA',
  'zh': 'CN',
  'zh-Bopo': 'TW',
  'zh-Hanb': 'TW',
  'zh-Hant': 'TW',
  'zu': 'ZA',
};
