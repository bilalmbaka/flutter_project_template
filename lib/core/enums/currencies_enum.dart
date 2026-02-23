import 'package:flutter/material.dart';

enum CurrenciesEnum {
  // Africa
  aed, // United Arab Emirates Dirham
  dzd, // Algerian Dinar
  egp, // Egyptian Pound
  etb, // Ethiopian Birr
  ghs, // Ghanaian Cedi
  kes, // Kenyan Shilling
  mad, // Moroccan Dirham
  mur, // Mauritian Rupee
  ngn, // Nigerian Naira
  tzs, // Tanzanian Shilling
  ugx, // Ugandan Shilling
  zar, // South African Rand
  zmw, // Zambian Kwacha

  // Americas
  ars, // Argentine Peso
  bob, // Bolivian Boliviano
  brl, // Brazilian Real
  cad, // Canadian Dollar
  clp, // Chilean Peso
  cop, // Colombian Peso
  crc, // Costa Rican Colón
  cup, // Cuban Peso
  dop, // Dominican Peso
  gtq, // Guatemalan Quetzal
  hnl, // Honduran Lempira
  jmd, // Jamaican Dollar
  mxn, // Mexican Peso
  pen, // Peruvian Sol
  pyg, // Paraguayan Guaraní
  ttd, // Trinidad and Tobago Dollar
  usd, // United States Dollar
  uyu, // Uruguayan Peso
  vef, // Venezuelan Bolívar

  // Asia
  afn, // Afghan Afghani
  amd, // Armenian Dram
  azn, // Azerbaijani Manat
  bdt, // Bangladeshi Taka
  bhd, // Bahraini Dinar
  bnd, // Brunei Dollar
  btc, // Bitcoin (Cryptocurrency)
  cny, // Chinese Yuan
  gel, // Georgian Lari
  hkd, // Hong Kong Dollar
  idr, // Indonesian Rupiah
  ils, // Israeli New Shekel
  inr, // Indian Rupee
  iqd, // Iraqi Dinar
  irr, // Iranian Rial
  jod, // Jordanian Dinar
  jpy, // Japanese Yen
  kgs, // Kyrgyzstani Som
  khr, // Cambodian Riel
  krw, // South Korean Won
  kwd, // Kuwaiti Dinar
  kzt, // Kazakhstani Tenge
  lak, // Lao Kip
  lbp, // Lebanese Pound
  lkr, // Sri Lankan Rupee
  mmk, // Myanmar Kyat
  mnt, // Mongolian Tögrög
  mop, // Macanese Pataca
  mvr, // Maldivian Rufiyaa
  myr, // Malaysian Ringgit
  npr, // Nepalese Rupee
  omr, // Omani Rial
  php, // Philippine Peso
  pkr, // Pakistani Rupee
  qar, // Qatari Riyal
  sar, // Saudi Riyal
  sgd, // Singapore Dollar
  syp, // Syrian Pound
  thb, // Thai Baht
  tjk, // Tajikistani Somoni
  tmx, // Turkmenistan Manat
  try_, // Turkish Lira (try_ to avoid conflict with Dart keyword)
  twd, // New Taiwan Dollar
  uzs, // Uzbekistani Som
  vnd, // Vietnamese Dong
  yer, // Yemeni Rial

  // Europe
  all, // Albanian Lek
  bam, // Bosnia and Herzegovina Convertible Mark
  bgn, // Bulgarian Lev
  byn, // Belarusian Ruble
  chf, // Swiss Franc
  czk, // Czech Koruna
  dkk, // Danish Krone
  eur, // Euro
  gbp, // British Pound Sterling
  hrk, // Croatian Kuna
  huf, // Hungarian Forint
  isk, // Icelandic Króna
  mdl, // Moldovan Leu
  mkd, // Macedonian Denar
  nok, // Norwegian Krone
  pln, // Polish Złoty
  ron, // Romanian Leu
  rsd, // Serbian Dinar
  rub, // Russian Ruble
  sek, // Swedish Krona
  uah, // Ukrainian Hryvnia

  // Oceania
  aud, // Australian Dollar
  fjd, // Fijian Dollar
  nzd, // New Zealand Dollar
  pgk, // Papua New Guinean Kina
  top, // Tongan Paʻanga
  vuv, // Vanuatu Vatu
  wst, // Samoan Tala
  xpf, // CFP Franc

  // Middle East (additional)
  bah, // Bahraini Dinar

  // Other regions
  ang, // Netherlands Antillean Guilder
  aoa, // Angolan Kwanza
  awg, // Aruban Florin
  bbd, // Barbadian Dollar
  bif, // Burundian Franc
  bmd, // Bermudian Dollar
  bwp, // Botswana Pula
  bzd, // Belize Dollar
  cdf, // Congolese Franc
  cve, // Cape Verdean Escudo
  djf, // Djiboutian Franc
  ern, // Eritrean Nakfa
  etb2, // Ethiopian Birr
  fkp, // Falkland Islands Pound
  gmd, // Gambian Dalasi
  gnf, // Guinean Franc
  gyd, // Guyanese Dollar
  htg, // Haitian Gourde
  kmf, // Comorian Franc
  kyd, // Cayman Islands Dollar
  lrd, // Liberian Dollar
  lsl, // Lesotho Loti
  mga, // Malagasy Ariary
  mro, // Mauritanian Ouguiya
  mwk, // Malawian Kwacha
  mzn, // Mozambican Metical
  nad, // Namibian Dollar
  nio, // Nicaraguan Córdoba
  pab, // Panamanian Balboa
  rwf, // Rwandan Franc
  shp, // Saint Helena Pound
  sll, // Sierra Leonean Leone
  sos, // Somali Shilling
  srd, // Surinamese Dollar
  ssp, // South Sudanese Pound
  std, // São Tomé and Príncipe Dobra
  szl, // Swazi Lilangeni
  xaf, // Central African CFA Franc
  xcd, // East Caribbean Dollar
  xof, // West African CFA Franc

  unknown;

  factory CurrenciesEnum.fromLocale(BuildContext context) {
    final locale = Localizations.localeOf(context);

    print("current locale is locale: $locale");

    return CurrenciesEnum.ngn;
  }

  String get name {
    switch (this) {
      // Africa
      case CurrenciesEnum.aed:
        return 'AED';
      case CurrenciesEnum.dzd:
        return 'DZD';
      case CurrenciesEnum.egp:
        return 'EGP';
      case CurrenciesEnum.etb:
        return 'ETB';
      case CurrenciesEnum.ghs:
        return 'GHS';
      case CurrenciesEnum.kes:
        return 'KES';
      case CurrenciesEnum.mad:
        return 'MAD';
      case CurrenciesEnum.mur:
        return 'MUR';
      case CurrenciesEnum.ngn:
        return 'NGN';
      case CurrenciesEnum.tzs:
        return 'TZS';
      case CurrenciesEnum.ugx:
        return 'UGX';
      case CurrenciesEnum.zar:
        return 'ZAR';
      case CurrenciesEnum.zmw:
        return 'ZMW';

      // Americas
      case CurrenciesEnum.ars:
        return 'ARS';
      case CurrenciesEnum.bob:
        return 'BOB';
      case CurrenciesEnum.brl:
        return 'BRL';
      case CurrenciesEnum.cad:
        return 'CAD';
      case CurrenciesEnum.clp:
        return 'CLP';
      case CurrenciesEnum.cop:
        return 'COP';
      case CurrenciesEnum.crc:
        return 'CRC';
      case CurrenciesEnum.cup:
        return 'CUP';
      case CurrenciesEnum.dop:
        return 'DOP';
      case CurrenciesEnum.gtq:
        return 'GTQ';
      case CurrenciesEnum.hnl:
        return 'HNL';
      case CurrenciesEnum.jmd:
        return 'JMD';
      case CurrenciesEnum.mxn:
        return 'MXN';
      case CurrenciesEnum.pen:
        return 'PEN';
      case CurrenciesEnum.pyg:
        return 'PYG';
      case CurrenciesEnum.ttd:
        return 'TTD';
      case CurrenciesEnum.usd:
        return 'USD';
      case CurrenciesEnum.uyu:
        return 'UYU';
      case CurrenciesEnum.vef:
        return 'VEF';

      // Asia
      case CurrenciesEnum.afn:
        return 'AFN';
      case CurrenciesEnum.amd:
        return 'AMD';
      case CurrenciesEnum.azn:
        return 'AZN';
      case CurrenciesEnum.bdt:
        return 'BDT';
      case CurrenciesEnum.bhd:
        return 'BHD';
      case CurrenciesEnum.bnd:
        return 'BND';
      case CurrenciesEnum.btc:
        return 'BTC';
      case CurrenciesEnum.cny:
        return 'CNY';
      case CurrenciesEnum.gel:
        return 'GEL';
      case CurrenciesEnum.hkd:
        return 'HKD';
      case CurrenciesEnum.idr:
        return 'IDR';
      case CurrenciesEnum.ils:
        return 'ILS';
      case CurrenciesEnum.inr:
        return 'INR';
      case CurrenciesEnum.iqd:
        return 'IQD';
      case CurrenciesEnum.irr:
        return 'IRR';
      case CurrenciesEnum.jod:
        return 'JOD';
      case CurrenciesEnum.jpy:
        return 'JPY';
      case CurrenciesEnum.kgs:
        return 'KGS';
      case CurrenciesEnum.khr:
        return 'KHR';
      case CurrenciesEnum.krw:
        return 'KRW';
      case CurrenciesEnum.kwd:
        return 'KWD';
      case CurrenciesEnum.kzt:
        return 'KZT';
      case CurrenciesEnum.lak:
        return 'LAK';
      case CurrenciesEnum.lbp:
        return 'LBP';
      case CurrenciesEnum.lkr:
        return 'LKR';
      case CurrenciesEnum.mmk:
        return 'MMK';
      case CurrenciesEnum.mnt:
        return 'MNT';
      case CurrenciesEnum.mop:
        return 'MOP';
      case CurrenciesEnum.mvr:
        return 'MVR';
      case CurrenciesEnum.myr:
        return 'MYR';
      case CurrenciesEnum.npr:
        return 'NPR';
      case CurrenciesEnum.omr:
        return 'OMR';
      case CurrenciesEnum.php:
        return 'PHP';
      case CurrenciesEnum.pkr:
        return 'PKR';
      case CurrenciesEnum.qar:
        return 'QAR';
      case CurrenciesEnum.sar:
        return 'SAR';
      case CurrenciesEnum.sgd:
        return 'SGD';
      case CurrenciesEnum.syp:
        return 'SYP';
      case CurrenciesEnum.thb:
        return 'THB';
      case CurrenciesEnum.tjk:
        return 'TJK';
      case CurrenciesEnum.tmx:
        return 'TMX';
      case CurrenciesEnum.try_:
        return 'TRY';
      case CurrenciesEnum.twd:
        return 'TWD';
      case CurrenciesEnum.uzs:
        return 'UZS';
      case CurrenciesEnum.vnd:
        return 'VND';
      case CurrenciesEnum.yer:
        return 'YER';

      // Europe
      case CurrenciesEnum.all:
        return 'ALL';
      case CurrenciesEnum.bam:
        return 'BAM';
      case CurrenciesEnum.bgn:
        return 'BGN';
      case CurrenciesEnum.byn:
        return 'BYN';
      case CurrenciesEnum.chf:
        return 'CHF';
      case CurrenciesEnum.czk:
        return 'CZK';
      case CurrenciesEnum.dkk:
        return 'DKK';
      case CurrenciesEnum.eur:
        return 'EUR';
      case CurrenciesEnum.gbp:
        return 'GBP';
      case CurrenciesEnum.hrk:
        return 'HRK';
      case CurrenciesEnum.huf:
        return 'HUF';
      case CurrenciesEnum.isk:
        return 'ISK';
      case CurrenciesEnum.mdl:
        return 'MDL';
      case CurrenciesEnum.mkd:
        return 'MKD';
      case CurrenciesEnum.nok:
        return 'NOK';
      case CurrenciesEnum.pln:
        return 'PLN';
      case CurrenciesEnum.ron:
        return 'RON';
      case CurrenciesEnum.rsd:
        return 'RSD';
      case CurrenciesEnum.rub:
        return 'RUB';
      case CurrenciesEnum.sek:
        return 'SEK';
      case CurrenciesEnum.uah:
        return 'UAH';

      // Oceania
      case CurrenciesEnum.aud:
        return 'AUD';
      case CurrenciesEnum.fjd:
        return 'FJD';
      case CurrenciesEnum.nzd:
        return 'NZD';
      case CurrenciesEnum.pgk:
        return 'PGK';
      case CurrenciesEnum.top:
        return 'TOP';
      case CurrenciesEnum.vuv:
        return 'VUV';
      case CurrenciesEnum.wst:
        return 'WST';
      case CurrenciesEnum.xpf:
        return 'XPF';

      // Middle East (additional)
      case CurrenciesEnum.bah:
        return 'BAH';

      // Other regions
      case CurrenciesEnum.ang:
        return 'ANG';
      case CurrenciesEnum.aoa:
        return 'AOA';
      case CurrenciesEnum.awg:
        return 'AWG';
      case CurrenciesEnum.bbd:
        return 'BBD';
      case CurrenciesEnum.bif:
        return 'BIF';
      case CurrenciesEnum.bmd:
        return 'BMD';
      case CurrenciesEnum.bwp:
        return 'BWP';
      case CurrenciesEnum.bzd:
        return 'BZD';
      case CurrenciesEnum.cdf:
        return 'CDF';
      case CurrenciesEnum.cve:
        return 'CVE';
      case CurrenciesEnum.djf:
        return 'DJF';
      case CurrenciesEnum.ern:
        return 'ERN';
      case CurrenciesEnum.etb2:
        return 'ETB';
      case CurrenciesEnum.fkp:
        return 'FKP';
      case CurrenciesEnum.gmd:
        return 'GMD';
      case CurrenciesEnum.gnf:
        return 'GNF';
      case CurrenciesEnum.gyd:
        return 'GYD';
      case CurrenciesEnum.htg:
        return 'HTG';
      case CurrenciesEnum.kmf:
        return 'KMF';
      case CurrenciesEnum.kyd:
        return 'KYD';
      case CurrenciesEnum.lrd:
        return 'LRD';
      case CurrenciesEnum.lsl:
        return 'LSL';
      case CurrenciesEnum.mga:
        return 'MGA';
      case CurrenciesEnum.mro:
        return 'MRO';
      case CurrenciesEnum.mwk:
        return 'MWK';
      case CurrenciesEnum.mzn:
        return 'MZN';
      case CurrenciesEnum.nad:
        return 'NAD';
      case CurrenciesEnum.nio:
        return 'NIO';
      case CurrenciesEnum.pab:
        return 'PAB';
      case CurrenciesEnum.rwf:
        return 'RWF';
      case CurrenciesEnum.shp:
        return 'SHP';
      case CurrenciesEnum.sll:
        return 'SLL';
      case CurrenciesEnum.sos:
        return 'SOS';
      case CurrenciesEnum.srd:
        return 'SRD';
      case CurrenciesEnum.ssp:
        return 'SSP';
      case CurrenciesEnum.std:
        return 'STD';
      case CurrenciesEnum.szl:
        return 'SZL';
      case CurrenciesEnum.xaf:
        return 'XAF';
      case CurrenciesEnum.xcd:
        return 'XCD';
      case CurrenciesEnum.xof:
        return 'XOF';

      case CurrenciesEnum.unknown:
        return 'Unknown';
    }
  }

  factory CurrenciesEnum.fromJson(String json) {
    switch (json.toUpperCase()) {
      // Africa
      case 'AED' || 'AE':
        return CurrenciesEnum.aed;
      case 'DZD' || 'DZ':
        return CurrenciesEnum.dzd;
      case 'EGP' || 'EG':
        return CurrenciesEnum.egp;
      case 'ETB' || 'ET':
        return CurrenciesEnum.etb;
      case 'GHS' || 'GH':
        return CurrenciesEnum.ghs;
      case 'KES' || 'KE':
        return CurrenciesEnum.kes;
      case 'MAD' || 'MA':
        return CurrenciesEnum.mad;
      case 'MUR' || 'MU':
        return CurrenciesEnum.mur;
      case 'NGN' || 'NG':
        return CurrenciesEnum.ngn;
      case 'TZS' || 'TZ':
        return CurrenciesEnum.tzs;
      case 'UGX' || 'UG':
        return CurrenciesEnum.ugx;
      case 'ZAR' || 'ZA':
        return CurrenciesEnum.zar;
      case 'ZMW' || 'ZM':
        return CurrenciesEnum.zmw;

      // Americas
      case 'ARS' || 'AR':
        return CurrenciesEnum.ars;
      case 'BOB' || 'BO':
        return CurrenciesEnum.bob;
      case 'BRL' || 'BR':
        return CurrenciesEnum.brl;
      case 'CAD' || 'CA':
        return CurrenciesEnum.cad;
      case 'CLP' || 'CL':
        return CurrenciesEnum.clp;
      case 'COP' || 'CO':
        return CurrenciesEnum.cop;
      case 'CRC' || 'CR':
        return CurrenciesEnum.crc;
      case 'CUP' || 'CU':
        return CurrenciesEnum.cup;
      case 'DOP' || 'DO':
        return CurrenciesEnum.dop;
      case 'GTQ' || 'GT':
        return CurrenciesEnum.gtq;
      case 'HNL' || 'HN':
        return CurrenciesEnum.hnl;
      case 'JMD' || 'JM':
        return CurrenciesEnum.jmd;
      case 'MXN' || 'MX':
        return CurrenciesEnum.mxn;
      case 'PEN' || 'PE':
        return CurrenciesEnum.pen;
      case 'PYG' || 'PY':
        return CurrenciesEnum.pyg;
      case 'TTD' || 'TT':
        return CurrenciesEnum.ttd;
      case 'USD' || 'US':
        return CurrenciesEnum.usd;
      case 'UYU' || 'UY':
        return CurrenciesEnum.uyu;
      case 'VEF' || 'VE':
        return CurrenciesEnum.vef;

      // Asia
      case 'AFN' || 'AF':
        return CurrenciesEnum.afn;
      case 'AMD' || 'AM':
        return CurrenciesEnum.amd;
      case 'AZN' || 'AZ':
        return CurrenciesEnum.azn;
      case 'BDT' || 'BD':
        return CurrenciesEnum.bdt;
      case 'BHD' || 'BH':
        return CurrenciesEnum.bhd;
      case 'BND' || 'BN':
        return CurrenciesEnum.bnd;
      case 'BTC':
        return CurrenciesEnum.btc;
      case 'CNY' || 'CN':
        return CurrenciesEnum.cny;
      case 'GEL' || 'GE':
        return CurrenciesEnum.gel;
      case 'HKD' || 'HK':
        return CurrenciesEnum.hkd;
      case 'IDR' || 'ID':
        return CurrenciesEnum.idr;
      case 'ILS' || 'IL':
        return CurrenciesEnum.ils;
      case 'INR' || 'IN':
        return CurrenciesEnum.inr;
      case 'IQD' || 'IQ':
        return CurrenciesEnum.iqd;
      case 'IRR' || 'IR':
        return CurrenciesEnum.irr;
      case 'JOD' || 'JO':
        return CurrenciesEnum.jod;
      case 'JPY' || 'JP':
        return CurrenciesEnum.jpy;
      case 'KGS' || 'KG':
        return CurrenciesEnum.kgs;
      case 'KHR' || 'KH':
        return CurrenciesEnum.khr;
      case 'KRW' || 'KR':
        return CurrenciesEnum.krw;
      case 'KWD' || 'KW':
        return CurrenciesEnum.kwd;
      case 'KZT' || 'KZ':
        return CurrenciesEnum.kzt;
      case 'LAK' || 'LA':
        return CurrenciesEnum.lak;
      case 'LBP' || 'LB':
        return CurrenciesEnum.lbp;
      case 'LKR' || 'LK':
        return CurrenciesEnum.lkr;
      case 'MMK' || 'MM':
        return CurrenciesEnum.mmk;
      case 'MNT' || 'MN':
        return CurrenciesEnum.mnt;
      case 'MOP' || 'MO':
        return CurrenciesEnum.mop;
      case 'MVR' || 'MV':
        return CurrenciesEnum.mvr;
      case 'MYR' || 'MY':
        return CurrenciesEnum.myr;
      case 'NPR' || 'NP':
        return CurrenciesEnum.npr;
      case 'OMR' || 'OM':
        return CurrenciesEnum.omr;
      case 'PHP' || 'PH':
        return CurrenciesEnum.php;
      case 'PKR' || 'PK':
        return CurrenciesEnum.pkr;
      case 'QAR' || 'QA':
        return CurrenciesEnum.qar;
      case 'SAR' || 'SA':
        return CurrenciesEnum.sar;
      case 'SGD' || 'SG':
        return CurrenciesEnum.sgd;
      case 'SYP' || 'SY':
        return CurrenciesEnum.syp;
      case 'THB' || 'TH':
        return CurrenciesEnum.thb;
      case 'TJK' || 'TJ':
        return CurrenciesEnum.tjk;
      case 'TMX' || 'TM':
        return CurrenciesEnum.tmx;
      case 'TRY' || 'TR':
        return CurrenciesEnum.try_;
      case 'TWD' || 'TW':
        return CurrenciesEnum.twd;
      case 'UZS' || 'UZ':
        return CurrenciesEnum.uzs;
      case 'VND' || 'VN':
        return CurrenciesEnum.vnd;
      case 'YER' || 'YE':
        return CurrenciesEnum.yer;

      // Europe
      case 'ALL' || 'AL':
        return CurrenciesEnum.all;
      case 'BAM' || 'BA':
        return CurrenciesEnum.bam;
      case 'BGN' || 'BG':
        return CurrenciesEnum.bgn;
      case 'BYN' || 'BY':
        return CurrenciesEnum.byn;
      case 'CHF' || 'CH':
        return CurrenciesEnum.chf;
      case 'CZK' || 'CZ':
        return CurrenciesEnum.czk;
      case 'DKK' || 'DK':
        return CurrenciesEnum.dkk;
      case 'EUR':
        return CurrenciesEnum.eur;
      case 'GBP' || 'GB':
        return CurrenciesEnum.gbp;
      case 'HRK' || 'HR':
        return CurrenciesEnum.hrk;
      case 'HUF' || 'HU':
        return CurrenciesEnum.huf;
      case 'ISK' || 'IS':
        return CurrenciesEnum.isk;
      case 'MDL' || 'MD':
        return CurrenciesEnum.mdl;
      case 'MKD' || 'MK':
        return CurrenciesEnum.mkd;
      case 'NOK' || 'NO':
        return CurrenciesEnum.nok;
      case 'PLN' || 'PL':
        return CurrenciesEnum.pln;
      case 'RON' || 'RO':
        return CurrenciesEnum.ron;
      case 'RSD' || 'RS':
        return CurrenciesEnum.rsd;
      case 'RUB' || 'RU':
        return CurrenciesEnum.rub;
      case 'SEK' || 'SE':
        return CurrenciesEnum.sek;
      case 'UAH' || 'UA':
        return CurrenciesEnum.uah;

      // Oceania
      case 'AUD' || 'AU':
        return CurrenciesEnum.aud;
      case 'FJD' || 'FJ':
        return CurrenciesEnum.fjd;
      case 'NZD' || 'NZ':
        return CurrenciesEnum.nzd;
      case 'PGK' || 'PG':
        return CurrenciesEnum.pgk;
      case 'TOP' || 'TO':
        return CurrenciesEnum.top;
      case 'VUV' || 'VU':
        return CurrenciesEnum.vuv;
      case 'WST' || 'WS':
        return CurrenciesEnum.wst;
      case 'XPF':
        return CurrenciesEnum.xpf;

      // Middle East (additional)
      case 'BAH':
        return CurrenciesEnum.bah;

      // Other regions
      case 'ANG':
        return CurrenciesEnum.ang;
      case 'AOA' || 'AO':
        return CurrenciesEnum.aoa;
      case 'AWG' || 'AW':
        return CurrenciesEnum.awg;
      case 'BBD' || 'BB':
        return CurrenciesEnum.bbd;
      case 'BIF' || 'BI':
        return CurrenciesEnum.bif;
      case 'BMD' || 'BM':
        return CurrenciesEnum.bmd;
      case 'BWP' || 'BW':
        return CurrenciesEnum.bwp;
      case 'BZD' || 'BZ':
        return CurrenciesEnum.bzd;
      case 'CDF' || 'CD':
        return CurrenciesEnum.cdf;
      case 'CVE' || 'CV':
        return CurrenciesEnum.cve;
      case 'DJF' || 'DJ':
        return CurrenciesEnum.djf;
      case 'ERN' || 'ER':
        return CurrenciesEnum.ern;
      case 'FKP' || 'FK':
        return CurrenciesEnum.fkp;
      case 'GMD' || 'GM':
        return CurrenciesEnum.gmd;
      case 'GNF' || 'GN':
        return CurrenciesEnum.gnf;
      case 'GYD' || 'GY':
        return CurrenciesEnum.gyd;
      case 'HTG' || 'HT':
        return CurrenciesEnum.htg;
      case 'KMF' || 'KM':
        return CurrenciesEnum.kmf;
      case 'KYD' || 'KY':
        return CurrenciesEnum.kyd;
      case 'LRD' || 'LR':
        return CurrenciesEnum.lrd;
      case 'LSL' || 'LS':
        return CurrenciesEnum.lsl;
      case 'MGA' || 'MG':
        return CurrenciesEnum.mga;
      case 'MRO' || 'MR':
        return CurrenciesEnum.mro;
      case 'MWK' || 'MW':
        return CurrenciesEnum.mwk;
      case 'MZN' || 'MZ':
        return CurrenciesEnum.mzn;
      case 'NAD' || 'NA':
        return CurrenciesEnum.nad;
      case 'NIO' || 'NI':
        return CurrenciesEnum.nio;
      case 'PAB' || 'PA':
        return CurrenciesEnum.pab;
      case 'RWF' || 'RW':
        return CurrenciesEnum.rwf;
      case 'SHP' || 'SH':
        return CurrenciesEnum.shp;
      case 'SLL' || 'SL':
        return CurrenciesEnum.sll;
      case 'SOS' || 'SO':
        return CurrenciesEnum.sos;
      case 'SRD' || 'SR':
        return CurrenciesEnum.srd;
      case 'SSP' || 'SS':
        return CurrenciesEnum.ssp;
      case 'STD' || 'ST':
        return CurrenciesEnum.std;
      case 'SZL' || 'SZ':
        return CurrenciesEnum.szl;
      case 'XAF':
        return CurrenciesEnum.xaf;
      case 'XCD':
        return CurrenciesEnum.xcd;
      case 'XOF':
        return CurrenciesEnum.xof;

      default:
        return CurrenciesEnum.unknown;
    }
  }

  String get symbol {
    switch (this) {
      // Africa
      case CurrenciesEnum.aed:
        return 'د.إ';
      case CurrenciesEnum.dzd:
        return 'د.ج';
      case CurrenciesEnum.egp:
        return 'E£';
      case CurrenciesEnum.etb:
        return 'Br';
      case CurrenciesEnum.ghs:
        return 'GH₵';
      case CurrenciesEnum.kes:
        return 'KSh';
      case CurrenciesEnum.mad:
        return 'د.م.';
      case CurrenciesEnum.mur:
        return '₨';
      case CurrenciesEnum.ngn:
        return '₦';
      case CurrenciesEnum.tzs:
        return 'TSh';
      case CurrenciesEnum.ugx:
        return 'USh';
      case CurrenciesEnum.zar:
        return 'R';
      case CurrenciesEnum.zmw:
        return 'ZK';

      // Americas
      case CurrenciesEnum.ars:
        return '\$';
      case CurrenciesEnum.bob:
        return 'Bs.';
      case CurrenciesEnum.brl:
        return 'R\$';
      case CurrenciesEnum.cad:
        return 'CA\$';
      case CurrenciesEnum.clp:
        return '\$';
      case CurrenciesEnum.cop:
        return '\$';
      case CurrenciesEnum.crc:
        return '₡';
      case CurrenciesEnum.cup:
        return '\$';
      case CurrenciesEnum.dop:
        return 'RD\$';
      case CurrenciesEnum.gtq:
        return 'Q';
      case CurrenciesEnum.hnl:
        return 'L';
      case CurrenciesEnum.jmd:
        return 'J\$';
      case CurrenciesEnum.mxn:
        return '\$';
      case CurrenciesEnum.pen:
        return 'S/';
      case CurrenciesEnum.pyg:
        return '₲';
      case CurrenciesEnum.ttd:
        return 'TT\$';
      case CurrenciesEnum.usd:
        return '\$';
      case CurrenciesEnum.uyu:
        return '\$U';
      case CurrenciesEnum.vef:
        return 'Bs.F';

      // Asia
      case CurrenciesEnum.afn:
        return '؋';
      case CurrenciesEnum.amd:
        return '֏';
      case CurrenciesEnum.azn:
        return '₼';
      case CurrenciesEnum.bdt:
        return '৳';
      case CurrenciesEnum.bhd:
        return '.د.ب';
      case CurrenciesEnum.bnd:
        return 'B\$';
      case CurrenciesEnum.btc:
        return '₿';
      case CurrenciesEnum.cny:
        return '¥';
      case CurrenciesEnum.gel:
        return '₾';
      case CurrenciesEnum.hkd:
        return 'HK\$';
      case CurrenciesEnum.idr:
        return 'Rp';
      case CurrenciesEnum.ils:
        return '₪';
      case CurrenciesEnum.inr:
        return '₹';
      case CurrenciesEnum.iqd:
        return 'ع.د';
      case CurrenciesEnum.irr:
        return '﷼';
      case CurrenciesEnum.jod:
        return 'د.ا';
      case CurrenciesEnum.jpy:
        return '¥';
      case CurrenciesEnum.kgs:
        return 'с';
      case CurrenciesEnum.khr:
        return '៛';
      case CurrenciesEnum.krw:
        return '₩';
      case CurrenciesEnum.kwd:
        return 'د.ك';
      case CurrenciesEnum.kzt:
        return '₸';
      case CurrenciesEnum.lak:
        return '₭';
      case CurrenciesEnum.lbp:
        return 'ل.ل';
      case CurrenciesEnum.lkr:
        return 'Rs';
      case CurrenciesEnum.mmk:
        return 'K';
      case CurrenciesEnum.mnt:
        return '₮';
      case CurrenciesEnum.mop:
        return 'MOP\$';
      case CurrenciesEnum.mvr:
        return 'Rf';
      case CurrenciesEnum.myr:
        return 'RM';
      case CurrenciesEnum.npr:
        return 'Rs';
      case CurrenciesEnum.omr:
        return 'ر.ع.';
      case CurrenciesEnum.php:
        return '₱';
      case CurrenciesEnum.pkr:
        return 'Rs';
      case CurrenciesEnum.qar:
        return 'ر.ق';
      case CurrenciesEnum.sar:
        return 'ر.س';
      case CurrenciesEnum.sgd:
        return 'S\$';
      case CurrenciesEnum.syp:
        return '£S';
      case CurrenciesEnum.thb:
        return '฿';
      case CurrenciesEnum.tjk:
        return 'ЅМ';
      case CurrenciesEnum.tmx:
        return 'm';
      case CurrenciesEnum.try_:
        return '₺';
      case CurrenciesEnum.twd:
        return 'NT\$';
      case CurrenciesEnum.uzs:
        return 'soʻm';
      case CurrenciesEnum.vnd:
        return '₫';
      case CurrenciesEnum.yer:
        return '﷼';

      // Europe
      case CurrenciesEnum.all:
        return 'L';
      case CurrenciesEnum.bam:
        return 'KM';
      case CurrenciesEnum.bgn:
        return 'лв';
      case CurrenciesEnum.byn:
        return 'Br';
      case CurrenciesEnum.chf:
        return 'CHF';
      case CurrenciesEnum.czk:
        return 'Kč';
      case CurrenciesEnum.dkk:
        return 'kr';
      case CurrenciesEnum.eur:
        return '€';
      case CurrenciesEnum.gbp:
        return '£';
      case CurrenciesEnum.hrk:
        return 'kn';
      case CurrenciesEnum.huf:
        return 'Ft';
      case CurrenciesEnum.isk:
        return 'kr';
      case CurrenciesEnum.mdl:
        return 'L';
      case CurrenciesEnum.mkd:
        return 'ден';
      case CurrenciesEnum.nok:
        return 'kr';
      case CurrenciesEnum.pln:
        return 'zł';
      case CurrenciesEnum.ron:
        return 'lei';
      case CurrenciesEnum.rsd:
        return 'дин';
      case CurrenciesEnum.rub:
        return '₽';
      case CurrenciesEnum.sek:
        return 'kr';
      case CurrenciesEnum.uah:
        return '₴';

      // Oceania
      case CurrenciesEnum.aud:
        return 'A\$';
      case CurrenciesEnum.fjd:
        return 'FJ\$';
      case CurrenciesEnum.nzd:
        return 'NZ\$';
      case CurrenciesEnum.pgk:
        return 'K';
      case CurrenciesEnum.top:
        return 'T\$';
      case CurrenciesEnum.vuv:
        return 'VT';
      case CurrenciesEnum.wst:
        return 'WS\$';
      case CurrenciesEnum.xpf:
        return '₣';

      // Middle East (additional)
      case CurrenciesEnum.bah:
        return '.د.ب';

      // Other regions
      case CurrenciesEnum.ang:
        return 'ƒ';
      case CurrenciesEnum.aoa:
        return 'Kz';
      case CurrenciesEnum.awg:
        return 'ƒ';
      case CurrenciesEnum.bbd:
        return 'Bds\$';
      case CurrenciesEnum.bif:
        return 'FBu';
      case CurrenciesEnum.bmd:
        return '\$';
      case CurrenciesEnum.bwp:
        return 'P';
      case CurrenciesEnum.bzd:
        return 'BZ\$';
      case CurrenciesEnum.cdf:
        return 'FC';
      case CurrenciesEnum.cve:
        return '\$';
      case CurrenciesEnum.djf:
        return 'Fdj';
      case CurrenciesEnum.ern:
        return 'Nfk';
      case CurrenciesEnum.etb2:
        return 'Br';
      case CurrenciesEnum.fkp:
        return '£';
      case CurrenciesEnum.gmd:
        return 'D';
      case CurrenciesEnum.gnf:
        return 'FG';
      case CurrenciesEnum.gyd:
        return 'G\$';
      case CurrenciesEnum.htg:
        return 'G';
      case CurrenciesEnum.kmf:
        return 'CF';
      case CurrenciesEnum.kyd:
        return 'CI\$';
      case CurrenciesEnum.lrd:
        return 'L\$';
      case CurrenciesEnum.lsl:
        return 'L';
      case CurrenciesEnum.mga:
        return 'Ar';
      case CurrenciesEnum.mro:
        return 'UM';
      case CurrenciesEnum.mwk:
        return 'MK';
      case CurrenciesEnum.mzn:
        return 'MT';
      case CurrenciesEnum.nad:
        return 'N\$';
      case CurrenciesEnum.nio:
        return 'C\$';
      case CurrenciesEnum.pab:
        return 'B/.';
      case CurrenciesEnum.rwf:
        return 'FRw';
      case CurrenciesEnum.shp:
        return '£';
      case CurrenciesEnum.sll:
        return 'Le';
      case CurrenciesEnum.sos:
        return 'Sh';
      case CurrenciesEnum.srd:
        return '\$';
      case CurrenciesEnum.ssp:
        return '£';
      case CurrenciesEnum.std:
        return 'Db';
      case CurrenciesEnum.szl:
        return 'L';
      case CurrenciesEnum.xaf:
        return 'FCFA';
      case CurrenciesEnum.xcd:
        return 'EC\$';
      case CurrenciesEnum.xof:
        return 'CFA';

      case CurrenciesEnum.unknown:
        return '';
    }
  }

  String get locale {
    switch (this) {
      // Africa
      case CurrenciesEnum.aed:
        return 'ar_AE';
      case CurrenciesEnum.dzd:
        return 'ar_DZ';
      case CurrenciesEnum.egp:
        return 'ar_EG';
      case CurrenciesEnum.etb:
        return 'am_ET';
      case CurrenciesEnum.ghs:
        return 'en_GH';
      case CurrenciesEnum.kes:
        return 'sw_KE';
      case CurrenciesEnum.mad:
        return 'ar_MA';
      case CurrenciesEnum.mur:
        return 'en_MU';
      case CurrenciesEnum.ngn:
        return 'en_NG';
      case CurrenciesEnum.tzs:
        return 'sw_TZ';
      case CurrenciesEnum.ugx:
        return 'en_UG';
      case CurrenciesEnum.zar:
        return 'en_ZA';
      case CurrenciesEnum.zmw:
        return 'en_ZM';

      // Americas
      case CurrenciesEnum.ars:
        return 'es_AR';
      case CurrenciesEnum.bob:
        return 'es_BO';
      case CurrenciesEnum.brl:
        return 'pt_BR';
      case CurrenciesEnum.cad:
        return 'en_CA';
      case CurrenciesEnum.clp:
        return 'es_CL';
      case CurrenciesEnum.cop:
        return 'es_CO';
      case CurrenciesEnum.crc:
        return 'es_CR';
      case CurrenciesEnum.cup:
        return 'es_CU';
      case CurrenciesEnum.dop:
        return 'es_DO';
      case CurrenciesEnum.gtq:
        return 'es_GT';
      case CurrenciesEnum.hnl:
        return 'es_HN';
      case CurrenciesEnum.jmd:
        return 'en_JM';
      case CurrenciesEnum.mxn:
        return 'es_MX';
      case CurrenciesEnum.pen:
        return 'es_PE';
      case CurrenciesEnum.pyg:
        return 'es_PY';
      case CurrenciesEnum.ttd:
        return 'en_TT';
      case CurrenciesEnum.usd:
        return 'en_US';
      case CurrenciesEnum.uyu:
        return 'es_UY';
      case CurrenciesEnum.vef:
        return 'es_VE';

      // Asia
      case CurrenciesEnum.afn:
        return 'fa_AF';
      case CurrenciesEnum.amd:
        return 'hy_AM';
      case CurrenciesEnum.azn:
        return 'az_AZ';
      case CurrenciesEnum.bdt:
        return 'bn_BD';
      case CurrenciesEnum.bhd:
        return 'ar_BH';
      case CurrenciesEnum.bnd:
        return 'ms_BN';
      case CurrenciesEnum.btc:
        return 'en_US';
      case CurrenciesEnum.cny:
        return 'zh_CN';
      case CurrenciesEnum.gel:
        return 'ka_GE';
      case CurrenciesEnum.hkd:
        return 'zh_HK';
      case CurrenciesEnum.idr:
        return 'id_ID';
      case CurrenciesEnum.ils:
        return 'he_IL';
      case CurrenciesEnum.inr:
        return 'hi_IN';
      case CurrenciesEnum.iqd:
        return 'ar_IQ';
      case CurrenciesEnum.irr:
        return 'fa_IR';
      case CurrenciesEnum.jod:
        return 'ar_JO';
      case CurrenciesEnum.jpy:
        return 'ja_JP';
      case CurrenciesEnum.kgs:
        return 'ky_KG';
      case CurrenciesEnum.khr:
        return 'km_KH';
      case CurrenciesEnum.krw:
        return 'ko_KR';
      case CurrenciesEnum.kwd:
        return 'ar_KW';
      case CurrenciesEnum.kzt:
        return 'kk_KZ';
      case CurrenciesEnum.lak:
        return 'lo_LA';
      case CurrenciesEnum.lbp:
        return 'ar_LB';
      case CurrenciesEnum.lkr:
        return 'si_LK';
      case CurrenciesEnum.mmk:
        return 'my_MM';
      case CurrenciesEnum.mnt:
        return 'mn_MN';
      case CurrenciesEnum.mop:
        return 'zh_MO';
      case CurrenciesEnum.mvr:
        return 'dv_MV';
      case CurrenciesEnum.myr:
        return 'ms_MY';
      case CurrenciesEnum.npr:
        return 'ne_NP';
      case CurrenciesEnum.omr:
        return 'ar_OM';
      case CurrenciesEnum.php:
        return 'en_PH';
      case CurrenciesEnum.pkr:
        return 'ur_PK';
      case CurrenciesEnum.qar:
        return 'ar_QA';
      case CurrenciesEnum.sar:
        return 'ar_SA';
      case CurrenciesEnum.sgd:
        return 'en_SG';
      case CurrenciesEnum.syp:
        return 'ar_SY';
      case CurrenciesEnum.thb:
        return 'th_TH';
      case CurrenciesEnum.tjk:
        return 'tg_TJ';
      case CurrenciesEnum.tmx:
        return 'tk_TM';
      case CurrenciesEnum.try_:
        return 'tr_TR';
      case CurrenciesEnum.twd:
        return 'zh_TW';
      case CurrenciesEnum.uzs:
        return 'uz_UZ';
      case CurrenciesEnum.vnd:
        return 'vi_VN';
      case CurrenciesEnum.yer:
        return 'ar_YE';

      // Europe
      case CurrenciesEnum.all:
        return 'sq_AL';
      case CurrenciesEnum.bam:
        return 'bs_BA';
      case CurrenciesEnum.bgn:
        return 'bg_BG';
      case CurrenciesEnum.byn:
        return 'be_BY';
      case CurrenciesEnum.chf:
        return 'de_CH';
      case CurrenciesEnum.czk:
        return 'cs_CZ';
      case CurrenciesEnum.dkk:
        return 'da_DK';
      case CurrenciesEnum.eur:
        return 'de_DE';
      case CurrenciesEnum.gbp:
        return 'en_GB';
      case CurrenciesEnum.hrk:
        return 'hr_HR';
      case CurrenciesEnum.huf:
        return 'hu_HU';
      case CurrenciesEnum.isk:
        return 'is_IS';
      case CurrenciesEnum.mdl:
        return 'ro_MD';
      case CurrenciesEnum.mkd:
        return 'mk_MK';
      case CurrenciesEnum.nok:
        return 'nb_NO';
      case CurrenciesEnum.pln:
        return 'pl_PL';
      case CurrenciesEnum.ron:
        return 'ro_RO';
      case CurrenciesEnum.rsd:
        return 'sr_RS';
      case CurrenciesEnum.rub:
        return 'ru_RU';
      case CurrenciesEnum.sek:
        return 'sv_SE';
      case CurrenciesEnum.uah:
        return 'uk_UA';

      // Oceania
      case CurrenciesEnum.aud:
        return 'en_AU';
      case CurrenciesEnum.fjd:
        return 'en_FJ';
      case CurrenciesEnum.nzd:
        return 'en_NZ';
      case CurrenciesEnum.pgk:
        return 'en_PG';
      case CurrenciesEnum.top:
        return 'to_TO';
      case CurrenciesEnum.vuv:
        return 'bi_VU';
      case CurrenciesEnum.wst:
        return 'sm_WS';
      case CurrenciesEnum.xpf:
        return 'fr_PF';

      // Middle East (additional)
      case CurrenciesEnum.bah:
        return 'ar_BH';

      // Other regions
      case CurrenciesEnum.ang:
        return 'nl_CW';
      case CurrenciesEnum.aoa:
        return 'pt_AO';
      case CurrenciesEnum.awg:
        return 'nl_AW';
      case CurrenciesEnum.bbd:
        return 'en_BB';
      case CurrenciesEnum.bif:
        return 'fr_BI';
      case CurrenciesEnum.bmd:
        return 'en_BM';
      case CurrenciesEnum.bwp:
        return 'en_BW';
      case CurrenciesEnum.bzd:
        return 'en_BZ';
      case CurrenciesEnum.cdf:
        return 'fr_CD';
      case CurrenciesEnum.cve:
        return 'pt_CV';
      case CurrenciesEnum.djf:
        return 'fr_DJ';
      case CurrenciesEnum.ern:
        return 'ti_ER';
      case CurrenciesEnum.etb2:
        return 'am_ET';
      case CurrenciesEnum.fkp:
        return 'en_FK';
      case CurrenciesEnum.gmd:
        return 'en_GM';
      case CurrenciesEnum.gnf:
        return 'fr_GN';
      case CurrenciesEnum.gyd:
        return 'en_GY';
      case CurrenciesEnum.htg:
        return 'ht_HT';
      case CurrenciesEnum.kmf:
        return 'ar_KM';
      case CurrenciesEnum.kyd:
        return 'en_KY';
      case CurrenciesEnum.lrd:
        return 'en_LR';
      case CurrenciesEnum.lsl:
        return 'st_LS';
      case CurrenciesEnum.mga:
        return 'mg_MG';
      case CurrenciesEnum.mro:
        return 'ar_MR';
      case CurrenciesEnum.mwk:
        return 'ny_MW';
      case CurrenciesEnum.mzn:
        return 'pt_MZ';
      case CurrenciesEnum.nad:
        return 'en_NA';
      case CurrenciesEnum.nio:
        return 'es_NI';
      case CurrenciesEnum.pab:
        return 'es_PA';
      case CurrenciesEnum.rwf:
        return 'rw_RW';
      case CurrenciesEnum.shp:
        return 'en_SH';
      case CurrenciesEnum.sll:
        return 'en_SL';
      case CurrenciesEnum.sos:
        return 'so_SO';
      case CurrenciesEnum.srd:
        return 'nl_SR';
      case CurrenciesEnum.ssp:
        return 'en_SS';
      case CurrenciesEnum.std:
        return 'pt_ST';
      case CurrenciesEnum.szl:
        return 'ss_SZ';
      case CurrenciesEnum.xaf:
        return 'fr_CM';
      case CurrenciesEnum.xcd:
        return 'en_AG';
      case CurrenciesEnum.xof:
        return 'fr_SN';

      case CurrenciesEnum.unknown:
        return 'en_US';
    }
  }

  int get decimalDigits {
    switch (this) {
      // Currencies with 0 decimal places
      case CurrenciesEnum.bif:
      case CurrenciesEnum.clp:
      case CurrenciesEnum.djf:
      case CurrenciesEnum.gnf:
      case CurrenciesEnum.idr:
      case CurrenciesEnum.isk:
      case CurrenciesEnum.jpy:
      case CurrenciesEnum.kmf:
      case CurrenciesEnum.krw:
      case CurrenciesEnum.pyg:
      case CurrenciesEnum.rwf:
      case CurrenciesEnum.ugx:
      case CurrenciesEnum.vnd:
      case CurrenciesEnum.vuv:
      case CurrenciesEnum.xaf:
      case CurrenciesEnum.xof:
      case CurrenciesEnum.xpf:
        return 0;

      // Currencies with 3 decimal places
      case CurrenciesEnum.bhd:
      case CurrenciesEnum.iqd:
      case CurrenciesEnum.jod:
      case CurrenciesEnum.kwd:
      case CurrenciesEnum.omr:
      case CurrenciesEnum.bah:
        return 3;

      // All other currencies use 2 decimal places
      default:
        return 2;
    }
  }
}
