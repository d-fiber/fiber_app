// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

import 'package:fiber_app/src/values/format/cldr/by_style.dart';
import 'package:fiber_app/src/values/format/cldr/cldr_locale_data.dart';
import 'package:fiber_app/src/values/format/cldr/list_pattern.dart';
import 'package:fiber_app/src/values/format/cldr/plural_category.dart';
import 'package:fiber_app/src/values/format/cldr/plural_forms.dart';
import 'package:fiber_app/src/values/format/cldr/plural_operands.dart';
import 'package:fiber_app/src/values/format/cldr/relative_time_data.dart';
import 'package:fiber_app/src/values/format/cldr/relative_unit.dart';
import 'package:fiber_app/src/values/format/cldr/unit_data.dart';

/// The CLDR data of each locale intl formats dates in, by its intl name.
const Map<String, CldrLocaleData> cldrLocales = {
  'af': CldrLocaleData(
    locale: 'af',
    source: 'af',
    region: 'ZA',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'oor {0} sekondes',
            one: 'oor {0} sekonde',
          ),
          past: PluralForms(
            other: '{0} sekondes gelede',
            one: '{0} sekonde gelede',
          ),
          current: 'nou',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'oor {0} s.'),
          past: PluralForms(other: '{0} s. gelede'),
          current: 'nou',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'oor {0} minute', one: 'oor {0} minuut'),
          past: PluralForms(
            other: '{0} minute gelede',
            one: '{0} minuut gelede',
          ),
          current: 'hierdie minuut',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'oor {0} min.'),
          past: PluralForms(other: '{0} min. gelede'),
          current: 'hierdie minuut',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'oor {0} uur'),
          past: PluralForms(other: '{0} uur gelede'),
          current: 'hierdie uur',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'oor {0} u.'),
          past: PluralForms(other: '{0} u. gelede'),
          current: 'hierdie uur',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'oor {0} dae', one: 'oor {0} dag'),
          past: PluralForms(other: '{0} dae gelede', one: '{0} dag gelede'),
          beforePrevious: 'eergister',
          previous: 'gister',
          current: 'vandag',
          next: 'môre',
          afterNext: 'oormôre',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'oor {0} weke', one: 'oor {0} week'),
          past: PluralForms(other: '{0} weke gelede', one: '{0} week gelede'),
          previous: 'verlede week',
          current: 'hierdie week',
          next: 'volgende week',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'oor {0} w.'),
          past: PluralForms(other: '{0} w. gelede'),
          previous: 'verlede w.',
          current: 'hierdie w.',
          next: 'volgende w.',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'oor {0} maande', one: 'oor {0} maand'),
          past: PluralForms(
            other: '{0} maande gelede',
            one: '{0} maand gelede',
          ),
          previous: 'verlede maand',
          current: 'vandeesmaand',
          next: 'volgende maand',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'oor {0} md.'),
          past: PluralForms(other: '{0} md. gelede'),
          previous: 'verlede md.',
          current: 'hierdie md.',
          next: 'volgende md.',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'oor {0} kwartale',
            one: 'oor {0} kwartaal',
          ),
          past: PluralForms(
            other: '{0} kwartale gelede',
            one: '{0} kwartaal gelede',
          ),
          previous: 'verlede kwartaal',
          current: 'hierdie kwartaal',
          next: 'volgende kwartaal',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'oor {0} kw.'),
          past: PluralForms(other: '{0} kw. gelede'),
          previous: 'verlede kwartaal',
          current: 'hierdie kwartaal',
          next: 'volgende kwartaal',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'oor {0} jaar'),
          past: PluralForms(other: '{0} jaar gelede'),
          previous: 'verlede jaar',
          current: 'hierdie jaar',
          next: 'volgende jaar',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'oor {0} j.'),
          past: PluralForms(other: '{0} j. gelede'),
          previous: 'verlede j.',
          current: 'hierdie j.',
          next: 'volgende j.',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} sekondes', one: '{0} sekonde'),
        short: PluralForms(other: '{0} s.'),
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} minute', one: '{0} minuut'),
        short: _f0,
      ),
      hour: ByStyle(long: _f1, short: _f2),
      day: ByStyle(
        long: PluralForms(other: '{0} dae', one: '{0} dag'),
        narrow: _f3,
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} weke', one: '{0} week'),
        short: PluralForms(other: '{0} w.'),
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} maande', one: '{0} maand'),
        short: _f4,
      ),
      year: ByStyle(
        long: _f5,
        short: PluralForms(other: '{0} j.'),
      ),
      byte: ByStyle(
        long: PluralForms(other: '{0} greep'),
        narrow: _f6,
      ),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0} kilogreep'),
        short: _f7,
        narrow: _f8,
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0} megagreep'),
        short: _f9,
        narrow: _f10,
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} gigagreep'),
        short: _f11,
        narrow: _f12,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} teragreep'),
        short: _f13,
        narrow: _f14,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} petagreep'),
        short: _f15,
        narrow: _f16,
      ),
      meter: _s0,
      kilometer: _s1,
      foot: ByStyle(
        long: _f21,
        short: PluralForms(other: '{0} vt.'),
      ),
      mile: ByStyle(long: PluralForms(other: '{0} myl')),
      gram: ByStyle(
        long: _f22,
        short: _f23,
        narrow: PluralForms(other: '{0}\u{A0}g'),
      ),
      kilogram: ByStyle(long: _f24, short: _f25, narrow: _f26),
      ounce: ByStyle(
        long: PluralForms(other: '{0}\u{A0}onse', one: '{0}\u{A0}ons'),
        short: PluralForms(other: '{0}\u{A0}oz.'),
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} pond'),
        short: PluralForms(other: '{0} lb.'),
        narrow: PluralForms(other: '{0} #'),
      ),
      celsius: ByStyle(
        long: PluralForms(other: '{0} grade Celsius', one: '{0} graad Celsius'),
        short: _f27,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} grade Fahrenheit',
          one: '{0} graad Fahrenheit',
        ),
        short: _f28,
        narrow: _f29,
      ),
      kilometerPerHour: ByStyle(long: _f30, short: _f31),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} myl per uur'),
        short: PluralForms(other: '{0} myl/h'),
        narrow: _f32,
      ),
      milliliter: _s2,
      liter: _s3,
      cubicMeter: _s4,
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} vloeistofons'),
        short: PluralForms(other: '{0} vl.oz.'),
        narrow: PluralForms(other: '{0}vl.oz.'),
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0} gelling'),
        short: PluralForms(other: '{0} gell.'),
        narrow: PluralForms(other: '{0}gell.'),
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} Br. vloeistofonse',
          one: '{0} Br. vloeistofons',
        ),
        short: PluralForms(other: '{0} Br. vl. oz.'),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} Britse gelling', one: '{0} Br. gelling'),
        short: PluralForms(other: '{0} Br. gell.'),
        narrow: PluralForms(other: '{0}Br.gell.'),
      ),
      squareMeter: _s5,
      hectare: ByStyle(
        long: PluralForms(other: '{0} hektaar'),
        short: _f39,
      ),
      squareKilometer: _s6,
      squareFoot: ByStyle(
        long: _f41,
        short: PluralForms(other: '{0} vt.²'),
      ),
      acre: ByStyle(long: _f42, narrow: _f43),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} vierkante myl'),
        short: PluralForms(other: '{0} myl²'),
        narrow: PluralForms(other: '{0}myl²'),
      ),
    ),
    unitLists: _s7,
    pluralRule: _plural0,
  ),
  'am': CldrLocaleData(
    locale: 'am',
    source: 'am',
    region: 'ET',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'በ{0} ሰከንዶች ውስጥ', one: 'በ{0} ሰከንድ ውስጥ'),
          past: PluralForms(other: 'ከ{0} ሰከንዶች በፊት', one: 'ከ{0} ሰከንድ በፊት'),
          current: 'አሁን',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'በ{0} ደቂቃዎች ውስጥ', one: 'በ{0} ደቂቃ ውስጥ'),
          past: PluralForms(other: 'ከ{0} ደቂቃዎች በፊት', one: 'ከ{0} ደቂቃ በፊት'),
          current: 'ይህ ደቂቃ',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'በ{0} ሰዓቶች ውስጥ', one: 'በ{0} ሰዓት ውስጥ'),
          past: PluralForms(other: 'ከ{0} ሰዓቶች በፊት', one: 'ከ{0} ሰዓት በፊት'),
          current: 'ይህ ሰዓት',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'በ{0} ቀናት ውስጥ', one: 'በ{0} ቀን ውስጥ'),
          past: PluralForms(other: 'ከ{0} ቀናት በፊት', one: 'ከ{0} ቀን በፊት'),
          beforePrevious: 'ከትናንት ወዲያ',
          previous: 'ትናንት',
          current: 'ዛሬ',
          next: 'ነገ',
          afterNext: 'ከነገ ወዲያ',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'በ{0} ቀኖች ውስጥ', one: 'በ{0} ቀን ውስጥ'),
          past: PluralForms(other: 'ከ{0} ቀኖች በፊት', one: 'ከ {0} ቀን በፊት'),
          beforePrevious: 'ከትናንት ወዲያ',
          previous: 'ትላንትና',
          current: 'ዛሬ',
          next: 'ነገ',
          afterNext: 'ከነገ ወዲያ',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'በ{0} ሳምንታት ውስጥ', one: 'በ{0} ሳምንት ውስጥ'),
          past: PluralForms(other: 'ከ{0} ሳምንታት በፊት', one: 'ከ{0} ሳምንት በፊት'),
          previous: 'ያለፈው ሳምንት',
          current: 'በዚህ ሳምንት',
          next: 'የሚቀጥለው ሳምንት',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'በ{0} ሳምንታት ውስጥ'),
          past: PluralForms(other: 'ከ{0} ሳምንታት በፊት'),
          previous: 'ባለፈው ሳምንት',
          current: 'በዚህ ሣምንት',
          next: 'የሚቀጥለው ሳምንት',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'በ{0} ወራት ውስጥ', one: 'በ{0} ወር ውስጥ'),
          past: PluralForms(other: 'ከ{0} ወራት በፊት', one: 'ከ{0} ወር በፊት'),
          previous: 'ያለፈው ወር',
          current: 'በዚህ ወር',
          next: 'የሚቀጥለው ወር',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'በ{0} ወራት ውስጥ'),
          past: PluralForms(other: 'ከ{0} ወራት በፊት'),
          previous: 'ያለፈው ወር',
          current: 'በዚህ ወር',
          next: 'የሚቀጥለው ወር',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'በ{0} ሩብ'),
          past: PluralForms(other: '{0} ሩብ በፊት'),
          previous: 'የመጨረሻው ሩብ',
          current: 'ይህ ሩብ',
          next: 'የሚቀጥለው ሩብ',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: _f44,
          past: PluralForms(other: 'ከ{0} ዓመታት በፊት', one: 'ከ{0} ዓመት በፊት'),
          previous: 'ያለፈው ዓመት',
          current: 'በዚህ ዓመት',
          next: 'የሚቀጥለው ዓመት',
        ),
        short: RelativeUnit(
          future: _f44,
          past: PluralForms(other: 'ከ{0} ዓመታት በፊት'),
          previous: 'ያለፈው ዓመት',
          current: 'በዚህ ዓመት',
          next: 'የሚቀጥለው ዓመት',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} ሰከንዶች', one: '{0} ሰከንድ'),
        short: PluralForms(other: '{0} ሰከ'),
        narrow: _f45,
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} ደቂቃዎች', one: '{0} ደቂቃ'),
        short: PluralForms(other: '{0} ደቂቃ', one: '{0} ደቂ'),
        narrow: PluralForms(other: '{0} ደ'),
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} ሰዓቶች', one: '{0} ሰዓት'),
        short: PluralForms(other: '{0} ሰዓ'),
        narrow: _f45,
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} ቀናት'),
        narrow: PluralForms(other: '{0} ቀ'),
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} ሳምንታት', one: '{0} ሳምንት'),
        narrow: PluralForms(other: '{0} ሳምንት'),
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} ወራት', one: '{0} ወር'),
        short: PluralForms(other: '{0} ወራት'),
        narrow: PluralForms(other: '{0} ወር'),
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} ዓመታት', one: '{0} ዓመት'),
        narrow: PluralForms(other: '{0} ዓ', one: '{0} ዓመት'),
      ),
      byte: ByStyle(long: PluralForms(other: '{0} ባይት')),
      kilobyte: ByStyle(long: PluralForms(other: '{0} ኪባ')),
      megabyte: ByStyle(long: PluralForms(other: '{0} ሜጋባይት')),
      gigabyte: ByStyle(long: PluralForms(other: '{0} ጊባ')),
      terabyte: ByStyle(long: PluralForms(other: '{0} ቴራባይት')),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} ፔታ ባይቶች', one: '{0} ፔታ ባይት'),
        short: PluralForms(other: '{0} ፔባ'),
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} ሜትር'),
        short: PluralForms(other: '{0} ሜ'),
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} ኪሎሜትር'),
        short: PluralForms(other: '{0} ኪሜ'),
      ),
      foot: ByStyle(long: PluralForms(other: '{0} ጫማ')),
      mile: ByStyle(long: PluralForms(other: '{0} ማይል')),
      gram: ByStyle(
        long: PluralForms(other: '{0} ግራም'),
        short: PluralForms(other: '{0} ግ'),
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} ኪሎግራም'),
        short: PluralForms(other: '{0} ኪግ'),
      ),
      ounce: ByStyle(long: PluralForms(other: '{0} አውንስ')),
      pound: ByStyle(long: PluralForms(other: '{0} ፓውንድ')),
      celsius: ByStyle(
        long: PluralForms(other: '{0} ዲግሪ ሴልሺየስ'),
        short: PluralForms(other: '{0}°ሴ'),
        narrow: _f29,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} ዲግሪ ፋራንሃይት'),
        short: PluralForms(other: '{0}°ፋ'),
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} ኪሎሜትር በሰዓት'),
        short: PluralForms(other: '{0} ኪሜ/ሰ'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} ማይል በሰዓት'),
        short: PluralForms(other: '{0} ማይል/ሰ'),
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} ሚሊ ሊትር'),
        narrow: PluralForms(other: '{0} ሚሊ'),
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} ሊትር'),
        short: PluralForms(other: '{0} ሊ'),
      ),
      cubicMeter: ByStyle(long: PluralForms(other: '{0} ሜ³')),
      fluidOunce: _s8,
      gallon: ByStyle(
        long: PluralForms(other: '{0}/ጋሎን'),
        short: PluralForms(other: '{0} ጋሎን', one: '{0}/ጋሎን'),
        narrow: PluralForms(other: '{0} ጋሎን'),
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} Imp. fluid ኦንስስ'),
        short: _f47,
      ),
      gallonImperial: _s9,
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} ካሬ ሜትር'),
        short: PluralForms(other: '{0} ሜ²'),
      ),
      hectare: ByStyle(long: PluralForms(other: '{0} ሄክታር')),
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} ካሬ ኪሎሜትር'),
        short: PluralForms(other: '{0} ኪሜ²'),
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} ካሬ ጫማ'),
        narrow: PluralForms(other: '{0} ጫማ²'),
      ),
      acre: ByStyle(long: PluralForms(other: '{0} ኤክር')),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} ካሬ ማይል'),
        narrow: PluralForms(other: '{0} ማይል²'),
      ),
    ),
    unitLists: ByStyle(
      long: ListPattern(
        two: '{0} እና {1}',
        start: '{0}፣ {1}',
        middle: '{0}፣ {1}',
        end: '{0} እና {1}',
      ),
    ),
    pluralRule: _plural1,
  ),
  'ar': CldrLocaleData(
    locale: 'ar',
    source: 'ar',
    region: 'EG',
    relative: _t0,
    units: _d0,
    unitLists: _s10,
    pluralRule: _plural2,
  ),
  'ar_DZ': CldrLocaleData(
    locale: 'ar_DZ',
    source: 'ar-DZ',
    region: 'DZ',
    relative: _t0,
    units: _d0,
    unitLists: _s10,
    pluralRule: _plural2,
  ),
  'ar_EG': CldrLocaleData(
    locale: 'ar_EG',
    source: 'ar-EG',
    region: 'EG',
    relative: _t0,
    units: _d0,
    unitLists: _s10,
    pluralRule: _plural2,
  ),
  'as': CldrLocaleData(
    locale: 'as',
    source: 'as',
    region: 'IN',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ছেকেণ্ডত'),
          past: PluralForms(other: '{0} ছেকেণ্ড পূৰ্বে'),
          current: 'এতিয়া',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} মিনিটত'),
          past: PluralForms(other: '{0} মিনিট পূৰ্বে'),
          current: 'এইটো মিনিটত',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ঘণ্টাত'),
          past: PluralForms(other: '{0} ঘণ্টা পূৰ্বে'),
          current: 'এইটো ঘণ্টাত',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} দিনত'),
          past: PluralForms(other: '{0} দিন পূৰ্বে'),
          beforePrevious: 'পৰহি',
          previous: 'কালি',
          current: 'আজি',
          next: 'কাইলৈ',
          afterNext: 'পৰহিলৈ',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} সপ্তাহত'),
          past: PluralForms(other: '{0} সপ্তাহ পূৰ্বে'),
          previous: 'যোৱা সপ্তাহ',
          current: 'এই সপ্তাহ',
          next: 'অহা সপ্তাহ',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: _f53,
          past: _f54,
          previous: 'যোৱা মাহ',
          current: 'এই মাহ',
          next: 'অহা মাহ',
        ),
        narrow: RelativeUnit(
          future: _f53,
          past: _f54,
          previous: 'যোৱা মা.',
          current: 'এই মা.',
          next: 'অহা মাহ',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} তিনি মাহত'),
          past: PluralForms(other: '{0} তিনি মাহ পূৰ্বে'),
          previous: 'যোৱা তিনি মাহ',
          current: 'এই তিনি মাহ',
          next: 'অহা তিনি মাহ',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} বছৰত'),
          past: PluralForms(other: '{0} বছৰৰ পূৰ্বে'),
          previous: 'যোৱা বছৰ',
          current: 'এই বছৰ',
          next: 'অহা বছৰ',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(long: PluralForms(other: '{0} ছে.')),
      minute: ByStyle(long: _f55),
      hour: ByStyle(long: _f56),
      day: _s11,
      week: _s12,
      month: ByStyle(long: PluralForms(other: '{0} মাহ')),
      year: ByStyle(long: PluralForms(other: '{0} বছৰ')),
      byte: ByStyle(
        long: _f57,
        narrow: PluralForms(other: '{0} বাঃ'),
      ),
      kilobyte: ByStyle(
        long: _f58,
        short: PluralForms(other: '{0} কিঃ বাঃ'),
      ),
      megabyte: ByStyle(
        long: _f59,
        short: PluralForms(other: '{0} মেঃ বাঃ'),
      ),
      gigabyte: ByStyle(
        long: _f60,
        short: PluralForms(other: '{0} গিঃ বাঃ'),
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} টেৰাবাইট'),
        short: PluralForms(other: '{0} টেঃ বাঃ'),
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} পেটাবাইট'),
        short: _f15,
        narrow: _f16,
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} মিটাৰ'),
        short: _f61,
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} কিলোমিটাৰ'),
        short: PluralForms(other: '{0} কিঃ মিঃ'),
      ),
      foot: ByStyle(
        long: _f62,
        short: PluralForms(other: '{0} ফুঃ'),
      ),
      mile: ByStyle(
        long: _f63,
        short: PluralForms(other: '{0} মাঃ'),
      ),
      gram: ByStyle(
        long: PluralForms(other: '{0} গ্ৰাম'),
        short: PluralForms(other: '{0} গ্ৰাঃ'),
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} কিলোগ্ৰাম'),
        short: PluralForms(other: '{0} কিগ্ৰা'),
      ),
      ounce: _s13,
      pound: ByStyle(long: PluralForms(other: '{0} পাউণ্ড')),
      celsius: ByStyle(
        long: PluralForms(other: '{0} ডিগ্ৰী চেলচিয়াছ'),
        short: PluralForms(other: '{0}°চেঃ'),
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} ডিগ্ৰী ফাৰেনহাইট'),
        short: PluralForms(other: '{0}°ফা.'),
        narrow: _f29,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} ঘণ্টা প্ৰতি কিলোমিটাৰ'),
        short: PluralForms(other: '{0} কিঃ মিঃ/ঘঃ'),
        narrow: _f31,
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} মাইল প্ৰতি ঘণ্টা'),
        short: PluralForms(other: '{0} মাঃ/ঘঃ'),
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} মিলিলিটাৰ'),
        short: PluralForms(other: '{0} মিঃ লিঃ'),
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} লিটাৰ'),
        short: PluralForms(other: '{0} লিঃ'),
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} ঘন মিটাৰ'),
        short: _f37,
      ),
      fluidOunce: ByStyle(
        long: _f64,
        short: PluralForms(other: '{0} ফ্লুঃ আঃ'),
      ),
      gallon: ByStyle(long: PluralForms(other: '{0} গেলন')),
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} ইম্পেৰিয়েল ফ্লুইড আউন্স'),
        short: PluralForms(other: '{0} ইম্পে. ফ্লু. আ.'),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} ইম্পেৰিয়াল গেলন'),
        short: PluralForms(other: '{0} ইম্পেঃ গেঃ'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} বৰ্গ মিটাৰ'),
        short: _f38,
      ),
      hectare: ByStyle(long: PluralForms(other: '{0} হেক্টৰ')),
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} বৰ্গ কিলোমিটাৰ'),
        short: _f40,
      ),
      squareFoot: ByStyle(long: PluralForms(other: '{0} বৰ্গ ফুট')),
      acre: ByStyle(long: PluralForms(other: '{0} একৰ')),
      squareMile: ByStyle(long: PluralForms(other: '{0} বৰ্গ মাইল')),
    ),
    unitLists: _s7,
    pluralRule: _plural1,
  ),
  'az': CldrLocaleData(
    locale: 'az',
    source: 'az',
    region: 'AZ',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} saniyə sonra'),
          past: PluralForms(other: '{0} saniyə əvvəl'),
          current: 'indi',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} san sonra'),
          past: PluralForms(other: '{0} san əvvəl'),
          current: 'indi',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} sn sonra'),
          past: PluralForms(other: '{0} sn əvvəl'),
          current: 'indi',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} dəqiqə sonra'),
          past: PluralForms(other: '{0} dəqiqə əvvəl'),
          current: 'bu dəqiqə',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} dəq sonra'),
          past: PluralForms(other: '{0} dəq əvvəl'),
          current: 'bu dəqiqə',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} dq sonra'),
          past: PluralForms(other: '{0} dq əvvəl'),
          current: 'bu dəqiqə',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: _f65,
          past: PluralForms(other: '{0} saat əvvəl'),
          current: 'bu saat',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} st sonra'),
          past: PluralForms(other: '{0} st əvvəl'),
          current: 'bu saat',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: _f66,
          past: PluralForms(other: '{0} gün əvvəl'),
          previous: 'dünən',
          current: 'bu gün',
          next: 'sabah',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} g sonra'),
          past: PluralForms(other: '{0} g əvvəl'),
          previous: 'dünən',
          current: 'bu gün',
          next: 'sabah',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} həftə sonra'),
          past: PluralForms(other: '{0} həftə əvvəl'),
          previous: 'keçən həftə',
          current: 'bu həftə',
          next: 'gələn həftə',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} hft sonra'),
          past: PluralForms(other: '{0} hft əvvəl'),
          previous: 'keçən hft',
          current: 'bu hft',
          next: 'gələn hft',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} h sonra'),
          past: PluralForms(other: '{0} h əvvəl'),
          previous: 'keçən h',
          current: 'bu h',
          next: 'gələn h',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: _f67,
          past: PluralForms(other: '{0} ay əvvəl'),
          previous: 'keçən ay',
          current: 'bu ay',
          next: 'gələn ay',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} rüb sonra'),
          past: PluralForms(other: '{0} rüb əvvəl'),
          previous: 'keçən rüb',
          current: 'bu rüb',
          next: 'gələn rüb',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} rb sonra'),
          past: PluralForms(other: '{0} rb əvvəl'),
          previous: 'keçən rüb',
          current: 'bu rüb',
          next: 'gələn rüb',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} r sonra'),
          past: PluralForms(other: '{0} r əvvəl'),
          previous: 'keçən rüb',
          current: 'bu rüb',
          next: 'gələn rüb',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} il sonra'),
          past: PluralForms(other: '{0} il əvvəl'),
          previous: 'keçən il',
          current: 'bu il',
          next: 'gələn il',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} saniyə'),
        short: PluralForms(other: '{0} san'),
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} dəqiqə'),
        short: PluralForms(other: '{0} dəq'),
      ),
      hour: ByStyle(long: _f68),
      day: ByStyle(long: _f69),
      week: ByStyle(
        long: PluralForms(other: '{0} həftə'),
        short: PluralForms(other: '{0} hft'),
      ),
      month: ByStyle(long: _f70),
      year: ByStyle(long: PluralForms(other: '{0} il')),
      byte: _s14,
      kilobyte: _s15,
      megabyte: ByStyle(
        long: PluralForms(other: '{0} meqabayt'),
        short: _f9,
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} giqabayt'),
        short: _f11,
      ),
      terabyte: _s16,
      petabyte: _s17,
      meter: _s18,
      kilometer: _s19,
      foot: ByStyle(long: _f71, short: _f72),
      mile: _s20,
      gram: ByStyle(
        long: PluralForms(other: '{0} qram'),
        short: PluralForms(other: '{0} q'),
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} kiloqram'),
        short: PluralForms(other: '{0} kq'),
      ),
      ounce: ByStyle(long: _f74, short: _f75),
      pound: ByStyle(long: _f76, short: _f77),
      celsius: ByStyle(
        long: PluralForms(other: '{0} dərəcə Selsi'),
        short: _f78,
        narrow: _f29,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} dərəcə Farengeyt'),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} kilometr/saat'),
        short: PluralForms(other: '{0} km/saat'),
      ),
      milePerHour: ByStyle(long: _f80),
      milliliter: ByStyle(long: _f81, short: _f82, narrow: _f34),
      liter: ByStyle(long: _f83, short: _f36),
      cubicMeter: _s21,
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} maye unsiyası'),
        short: _f46,
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0} qallon'),
        short: PluralForms(other: '{0} qal'),
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} fl oz İmp.'),
        narrow: _f84,
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} imp. qallon'),
        short: PluralForms(other: '{0} imp. qal'),
        narrow: PluralForms(other: '{0} imp.qal'),
      ),
      squareMeter: ByStyle(
        long: _f85,
        short: PluralForms(other: '{0} kv m'),
        narrow: _f38,
      ),
      hectare: _s22,
      squareKilometer: ByStyle(
        long: _f87,
        short: PluralForms(other: '{0} kv km'),
        narrow: _f40,
      ),
      squareFoot: ByStyle(
        long: _f88,
        short: PluralForms(other: '{0} kv ft'),
        narrow: _f89,
      ),
      acre: ByStyle(long: _f90, short: _f91),
      squareMile: ByStyle(
        long: _f92,
        short: PluralForms(other: '{0} kv mil'),
        narrow: PluralForms(other: '{0} mil²'),
      ),
    ),
    unitLists: _s23,
    pluralRule: _plural0,
  ),
  'be': CldrLocaleData(
    locale: 'be',
    source: 'be',
    region: 'BY',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'праз {0} секунды',
            one: 'праз {0} секунду',
            many: 'праз {0} секунд',
          ),
          past: PluralForms(
            other: '{0} секунды таму',
            one: '{0} секунду таму',
            many: '{0} секунд таму',
          ),
          current: 'цяпер',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'праз {0} с'),
          past: PluralForms(other: '{0} с таму'),
          current: 'цяпер',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'праз {0} хвіліны',
            one: 'праз {0} хвіліну',
            many: 'праз {0} хвілін',
          ),
          past: PluralForms(
            other: '{0} хвіліны таму',
            one: '{0} хвіліну таму',
            many: '{0} хвілін таму',
          ),
          current: 'у гэту хвіліну',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'праз {0} хв'),
          past: PluralForms(other: '{0} хв таму'),
          current: 'у гэту хвіліну',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'праз {0} гадзіны',
            one: 'праз {0} гадзіну',
            many: 'праз {0} гадзін',
          ),
          past: PluralForms(
            other: '{0} гадзіны таму',
            one: '{0} гадзіну таму',
            many: '{0} гадзін таму',
          ),
          current: 'у гэту гадзіну',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'праз {0} гадз'),
          past: PluralForms(other: '{0} гадз таму'),
          current: 'у гэту гадзіну',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'праз {0} дня',
            one: 'праз {0} дзень',
            few: 'праз {0} дні',
            many: 'праз {0} дзён',
          ),
          past: PluralForms(
            other: '{0} дня таму',
            one: '{0} дзень таму',
            few: '{0} дні таму',
            many: '{0} дзён таму',
          ),
          beforePrevious: 'пазаўчора',
          previous: 'учора',
          current: 'сёння',
          next: 'заўтра',
          afterNext: 'паслязаўтра',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'праз {0} тыдня',
            one: 'праз {0} тыдзень',
            few: 'праз {0} тыдні',
            many: 'праз {0} тыдняў',
          ),
          past: PluralForms(
            other: '{0} тыдня таму',
            one: '{0} тыдзень таму',
            few: '{0} тыдні таму',
            many: '{0} тыдняў таму',
          ),
          previous: 'на мінулым тыдні',
          current: 'на гэтым тыдні',
          next: 'на наступным тыдні',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'праз {0} тыд'),
          past: PluralForms(other: '{0} тыд таму'),
          previous: 'на мін. тыд.',
          current: 'на гэтым тыд.',
          next: 'на наст. тыд.',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'праз {0} месяца',
            one: 'праз {0} месяц',
            few: 'праз {0} месяцы',
            many: 'праз {0} месяцаў',
          ),
          past: PluralForms(
            other: '{0} месяца таму',
            one: '{0} месяц таму',
            few: '{0} месяцы таму',
            many: '{0} месяцаў таму',
          ),
          previous: 'у мінулым месяцы',
          current: 'у гэтым месяцы',
          next: 'у наступным месяцы',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'праз {0} мес.'),
          past: PluralForms(other: '{0} мес. таму'),
          previous: 'у мін. мес.',
          current: 'у гэтым мес.',
          next: 'у наст. мес.',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'праз {0} квартала',
            one: 'праз {0} квартал',
            few: 'праз {0} кварталы',
            many: 'праз {0} кварталаў',
          ),
          past: PluralForms(
            other: '{0} квартала таму',
            one: '{0} квартал таму',
            few: '{0} кварталы таму',
            many: '{0} кварталаў таму',
          ),
          previous: 'у мінулым квартале',
          current: 'у гэтым квартале',
          next: 'у наступным квартале',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'праз {0} кв.'),
          past: PluralForms(other: '{0} кв. таму'),
          previous: 'у мінулым квартале',
          current: 'у гэтым квартале',
          next: 'у наступным квартале',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'праз {0} года',
            one: 'праз {0} год',
            few: 'праз {0} гады',
            many: 'праз {0} гадоў',
          ),
          past: PluralForms(
            other: '{0} года таму',
            one: '{0} год таму',
            few: '{0} гады таму',
            many: '{0} гадоў таму',
          ),
          previous: 'летась',
          current: 'сёлета',
          next: 'у наступным годзе',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'праз {0} г.'),
          past: PluralForms(other: '{0} г. таму'),
          previous: 'у мін. годзе',
          current: 'сёлета',
          next: 'у наст. годзе',
        ),
      ),
    ),
    units: UnitData(
      second: _s24,
      minute: ByStyle(
        long: PluralForms(
          other: '{0} хвіліны',
          one: '{0} хвіліна',
          many: '{0} хвілін',
        ),
        short: _f94,
      ),
      hour: ByStyle(
        long: PluralForms(
          other: '{0} гадзіны',
          one: '{0} гадзіна',
          many: '{0} гадзін',
        ),
        short: PluralForms(other: '{0} гадз'),
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} сутак', one: '{0} суткі'),
        short: PluralForms(other: '{0} сут'),
      ),
      week: ByStyle(
        long: PluralForms(
          other: '{0} тыдня',
          one: '{0} тыдзень',
          few: '{0} тыдні',
          many: '{0} тыдняў',
        ),
        short: PluralForms(other: '{0} тыдз'),
      ),
      month: ByStyle(
        long: PluralForms(
          other: '{0} месяца',
          one: '{0} месяц',
          many: '{0} месяцаў',
        ),
        short: _f95,
      ),
      year: ByStyle(
        long: PluralForms(
          other: '{0} года',
          one: '{0} год',
          few: '{0} гады',
          many: '{0} гадоў',
        ),
        short: _f96,
      ),
      byte: ByStyle(
        long: PluralForms(
          other: '{0} байта',
          one: '{0} байт',
          few: '{0} байты',
          many: '{0} байт',
        ),
      ),
      kilobyte: ByStyle(
        long: PluralForms(
          other: '{0} кілабайта',
          one: '{0} кілабайт',
          few: '{0} кілабайты',
          many: '{0} кілабайт',
        ),
        short: PluralForms(other: '{0} КБ'),
      ),
      megabyte: ByStyle(
        long: PluralForms(
          other: '{0} мегабайта',
          one: '{0} мегабайт',
          few: '{0} мегабайты',
          many: '{0} мегабайт',
        ),
        short: _f97,
      ),
      gigabyte: ByStyle(
        long: PluralForms(
          other: '{0} гігабайта',
          one: '{0} гігабайт',
          few: '{0} гігабайты',
          many: '{0} гігабайт',
        ),
        short: _f98,
      ),
      terabyte: ByStyle(
        long: PluralForms(
          other: '{0} тэрабайта',
          one: '{0} тэрабайт',
          few: '{0} тэрабайты',
          many: '{0} тэрабайт',
        ),
        short: _f99,
      ),
      petabyte: ByStyle(
        long: PluralForms(
          other: '{0} петабайта',
          one: '{0} петабайт',
          few: '{0} петабайты',
          many: '{0} петабайт',
        ),
        short: _f100,
      ),
      meter: ByStyle(
        long: PluralForms(
          other: '{0} метра',
          one: '{0} метр',
          few: '{0} метры',
          many: '{0} метраў',
        ),
        short: _f101,
      ),
      kilometer: ByStyle(
        long: PluralForms(
          other: '{0} кіламетра',
          one: '{0} кіламетр',
          few: '{0} кіламетры',
          many: '{0} кіламетраў',
        ),
        short: _f102,
      ),
      foot: ByStyle(
        long: PluralForms(
          other: '{0} фута',
          one: '{0} фут',
          few: '{0} футы',
          many: '{0} футаў',
        ),
        short: _f103,
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} мілі', one: '{0} міля', many: '{0} міль'),
      ),
      gram: ByStyle(
        long: PluralForms(
          other: '{0} грама',
          one: '{0} грам',
          few: '{0} грамы',
          many: '{0} грамаў',
        ),
        short: _f104,
      ),
      kilogram: ByStyle(
        long: PluralForms(
          other: '{0} кілаграма',
          one: '{0} кілаграм',
          few: '{0} кілаграмы',
          many: '{0} кілаграмаў',
        ),
        short: _f105,
      ),
      ounce: ByStyle(
        long: PluralForms(
          other: '{0} унцыі',
          one: '{0} унцыя',
          many: '{0} унцый',
        ),
        short: _f106,
      ),
      pound: ByStyle(
        long: PluralForms(
          other: '{0} фунта',
          one: '{0} фунт',
          few: '{0} фунты',
          many: '{0} фунтаў',
        ),
      ),
      celsius: ByStyle(
        long: PluralForms(
          other: '{0} градуса Цэльсія',
          one: '{0} градус Цэльсія',
          few: '{0} градусы Цэльсія',
          many: '{0} градусаў Цэльсія',
        ),
        short: _f27,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} градуса Фарэнгейта',
          one: '{0} градус Фарэнгейта',
          few: '{0} градусы Фарэнгейта',
          many: '{0} градусаў Фарэнгейта',
        ),
        short: _f28,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} кіламетра за гадзіну',
          one: '{0} кіламетр за гадзіну',
          few: '{0} кіламетры за гадзіну',
          many: '{0} кіламетраў за гадзіну',
        ),
        short: PluralForms(other: '{0} км/гадз'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(
          other: '{0} мілі за гадзіну',
          one: '{0} міля за гадзіну',
          many: '{0} міль за гадзіну',
        ),
        short: PluralForms(
          other: '{0} мілі/гадз',
          one: '{0} міля/гадз',
          many: '{0} міль/гадз',
        ),
      ),
      milliliter: ByStyle(
        long: PluralForms(
          other: '{0} мілілітра',
          one: '{0} мілілітр',
          few: '{0} мілілітры',
          many: '{0} мілілітраў',
        ),
        short: _f107,
      ),
      liter: ByStyle(
        long: PluralForms(
          other: '{0} літра',
          one: '{0} літр',
          few: '{0} літры',
          many: '{0} літраў',
        ),
        short: _f108,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(
          other: '{0} кубічнага метра',
          one: '{0} кубічны метр',
          few: '{0} кубічныя метры',
          many: '{0} кубічных метраў',
        ),
        short: _f109,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(
          other: '{0} вадкай унцыі',
          one: '{0} вадкая унцыя',
          few: '{0} вадкія унцыі',
          many: '{0} вадкіх унцый',
        ),
        short: PluralForms(other: '{0} вадк. унц.'),
      ),
      gallon: ByStyle(
        long: PluralForms(
          other: '{0} галона',
          one: '{0} галон',
          few: '{0} галоны',
          many: '{0} галонаў',
        ),
        short: _f110,
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} імп. вадкай унцыі',
          one: '{0} імп. вадкая унцыя',
          few: '{0} імп. вадкія унцыі',
          many: '{0} імп. вадкіх унцый',
        ),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(
          other: '{0} імп. галона',
          one: '{0} імп. галон',
          few: '{0} імп. галоны',
          many: '{0} імп. галонаў',
        ),
        short: PluralForms(other: '{0} імп. гал'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(
          other: '{0} квадратнага метра',
          one: '{0} квадратны метр',
          few: '{0} квадратныя метры',
          many: '{0} квадратных метраў',
        ),
        short: _f111,
      ),
      hectare: ByStyle(
        long: PluralForms(
          other: '{0} гектара',
          one: '{0} гектар',
          few: '{0} гектары',
          many: '{0} гектараў',
        ),
        short: _f112,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} квадратнага кіламетра',
          one: '{0} квадратны кіламетр',
          few: '{0} квадратныя кіламетры',
          many: '{0} квадратных кіламетраў',
        ),
        short: _f113,
      ),
      squareFoot: ByStyle(
        long: PluralForms(
          other: '{0} квадратнага фута',
          one: '{0} квадратны фут',
          few: '{0} квадратныя футы',
          many: '{0} квадратных футаў',
        ),
        short: PluralForms(
          other: '{0} кв. фута',
          one: '{0} кв. фут',
          few: '{0} кв. футы',
          many: '{0} кв. футаў',
        ),
      ),
      acre: ByStyle(
        long: PluralForms(
          other: '{0} акра',
          one: '{0} акр',
          few: '{0} акры',
          many: '{0} акраў',
        ),
      ),
      squareMile: ByStyle(
        long: PluralForms(
          other: '{0} квадратнай мілі',
          one: '{0} квадратная міля',
          few: '{0} квадратныя мілі',
          many: '{0} квадратных міль',
        ),
        short: PluralForms(
          other: '{0} кв. мілі',
          one: '{0} кв. міля',
          many: '{0} кв. міль',
        ),
      ),
    ),
    unitLists: _s25,
    pluralRule: _plural3,
  ),
  'bg': CldrLocaleData(
    locale: 'bg',
    source: 'bg',
    region: 'BG',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'след {0} секунди',
            one: 'след {0} секунда',
          ),
          past: PluralForms(
            other: 'преди {0} секунди',
            one: 'преди {0} секунда',
          ),
          current: 'сега',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'след {0} сек'),
          past: PluralForms(other: 'преди {0} сек'),
          current: 'сега',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'сл. {0} сек'),
          past: PluralForms(other: 'пр. {0} сек'),
          current: 'сега',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'след {0} минути', one: 'след {0} минута'),
          past: PluralForms(other: 'преди {0} минути', one: 'преди {0} минута'),
          current: 'в тази минута',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'след {0} мин'),
          past: PluralForms(other: 'преди {0} мин'),
          current: 'в тази минута',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'сл. {0} мин'),
          past: PluralForms(other: 'пр. {0} мин'),
          current: 'в тази минута',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'след {0} часа', one: 'след {0} час'),
          past: PluralForms(other: 'преди {0} часа', one: 'преди {0} час'),
          current: 'в този час',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'след {0} ч'),
          past: PluralForms(other: 'преди {0} ч'),
          current: 'в този час',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'сл. {0} ч'),
          past: PluralForms(other: 'пр. {0} ч'),
          current: 'в този час',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'след {0} дни', one: 'след {0} ден'),
          past: PluralForms(other: 'преди {0} дни', one: 'преди {0} ден'),
          beforePrevious: 'онзи ден',
          previous: 'вчера',
          current: 'днес',
          next: 'утре',
          afterNext: 'вдругиден',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'сл. {0} д'),
          past: PluralForms(other: 'пр. {0} д'),
          beforePrevious: 'онзи ден',
          previous: 'вчера',
          current: 'днес',
          next: 'утре',
          afterNext: 'вдругиден',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'след {0} седмици',
            one: 'след {0} седмица',
          ),
          past: PluralForms(
            other: 'преди {0} седмици',
            one: 'преди {0} седмица',
          ),
          previous: 'предходната седмица',
          current: 'тази седмица',
          next: 'следващата седмица',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'след {0} седм.'),
          past: PluralForms(other: 'преди {0} седм.'),
          previous: 'мин. седм.',
          current: 'тази седм.',
          next: 'следв. седм.',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'сл. {0} седм.'),
          past: PluralForms(other: 'пр. {0} седм.'),
          previous: 'мин. седм.',
          current: 'тази седм.',
          next: 'сл. седм.',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'след {0} месеца', one: 'след {0} месец'),
          past: PluralForms(other: 'преди {0} месеца', one: 'преди {0} месец'),
          previous: 'предходен месец',
          current: 'този месец',
          next: 'следващ месец',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'след {0} м.'),
          past: PluralForms(other: 'преди {0} м.'),
          previous: 'мин. мес.',
          current: 'този мес.',
          next: 'следв. мес.',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'сл. {0} м.'),
          past: PluralForms(other: 'пр. {0} м.'),
          previous: 'мин. м.',
          current: 'т. м.',
          next: 'сл. м.',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'след {0} тримесечия',
            one: 'след {0} тримесечие',
          ),
          past: PluralForms(
            other: 'преди {0} тримесечия',
            one: 'преди {0} тримесечие',
          ),
          previous: 'предходно тримесечие',
          current: 'това тримесечие',
          next: 'следващо тримесечие',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'след {0} трим.'),
          past: PluralForms(other: 'преди {0} трим.'),
          previous: 'мин. трим.',
          current: 'това трим.',
          next: 'следв. трим.',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'сл. {0} трим.'),
          past: PluralForms(other: 'пр. {0} трим.'),
          previous: 'мин. трим.',
          current: 'това трим.',
          next: 'следв. трим.',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'след {0} години', one: 'след {0} година'),
          past: PluralForms(other: 'преди {0} години', one: 'преди {0} година'),
          previous: 'миналата година',
          current: 'тази година',
          next: 'следващата година',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'след {0} г.'),
          past: PluralForms(other: 'преди {0} г.'),
          previous: 'мин. г.',
          current: 'т. г.',
          next: 'следв. г.',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'сл. {0} г.'),
          past: PluralForms(other: 'пр. {0} г.'),
          previous: 'мин. г.',
          current: 'т. г.',
          next: 'сл. г.',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(long: _f114, short: _f115, narrow: _f93),
      minute: ByStyle(long: _f116, short: _f117),
      hour: ByStyle(long: _f118, short: _f119),
      day: ByStyle(
        long: PluralForms(other: '{0} дни', one: '{0} ден'),
        short: _f120,
      ),
      week: ByStyle(
        long: _f121,
        short: PluralForms(other: '{0} седм.'),
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} месеца', one: '{0} месец'),
        short: _f95,
      ),
      year: _s26,
      byte: ByStyle(
        long: PluralForms(other: '{0} байта', one: '{0} байт'),
        short: _f6,
      ),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0} килобайта', one: '{0} килобайт'),
        short: _f7,
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0} мегабайта', one: '{0} мегабайт'),
        short: _f9,
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} гигабайта', one: '{0} гигабайт'),
        short: _f11,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} терабайта', one: '{0} терабайт'),
        short: _f13,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} петабайта', one: '{0} петабайт'),
        short: _f15,
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} метра', one: '{0} метър'),
        short: _f18,
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} километра', one: '{0} километър'),
        short: _f20,
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} фута', one: '{0} фут'),
        short: _f72,
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} мили', one: '{0} миля'),
        short: _f122,
      ),
      gram: _s27,
      kilogram: _s28,
      ounce: ByStyle(
        long: PluralForms(other: '{0} унции', one: '{0} унция'),
        short: _f75,
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} фунта', one: '{0} фунт'),
        short: _f77,
      ),
      celsius: ByStyle(
        long: PluralForms(
          other: '{0} градуса Целзий',
          one: '{0} градус Целзий',
        ),
        short: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} градуса по Фаренхайт',
          one: '{0} градус по Фаренхайт',
        ),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} километра в час',
          one: '{0} километър в час',
        ),
        short: _f31,
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} мили в час', one: '{0} миля в час'),
        short: _f123,
        narrow: PluralForms(other: '{0} мили/ч', one: '{0} миля/ч'),
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} милилитра', one: '{0} милилитър'),
        short: _f34,
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} литра', one: '{0} литър'),
        short: _f36,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(
          other: '{0} кубически метра',
          one: '{0} кубически метър',
        ),
        short: _f37,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} течни унции', one: '{0} течна унция'),
        short: _f124,
      ),
      gallon: ByStyle(long: _f125, short: _f126),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} имперски течни унции',
          one: '{0} имперска течна унция',
        ),
        short: _f47,
      ),
      gallonImperial: ByStyle(
        long: PluralForms(
          other: '{0} имперски галона',
          one: '{0} имперски галон',
        ),
        short: _f127,
      ),
      squareMeter: ByStyle(
        long: PluralForms(
          other: '{0} квадратни метра',
          one: '{0} квадратен метър',
        ),
        short: _f38,
      ),
      hectare: _s29,
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} квадратни километра',
          one: '{0} квадратен километър',
        ),
        short: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(
          other: '{0} квадратни фута',
          one: '{0} квадратен фут',
        ),
        short: _f89,
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} акра', one: '{0} акър'),
      ),
      squareMile: ByStyle(
        long: PluralForms(
          other: '{0} квадратни мили',
          one: '{0} квадратна миля',
        ),
        short: _f128,
        narrow: PluralForms(other: '{0} кв. мили', one: '{0} кв. миля'),
      ),
    ),
    unitLists: ByStyle(
      long: _l2,
      short: ListPattern(
        two: '{0} и {1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0}, {1}',
      ),
    ),
    pluralRule: _plural0,
  ),
  'bm': CldrLocaleData(
    locale: 'bm',
    source: 'bm',
    region: 'ML',
    relative: RelativeTimeData(
      second: _s30,
      minute: _s31,
      hour: _s32,
      day: ByStyle(
        long: RelativeUnit(
          future: _f135,
          past: _f136,
          previous: 'kunu',
          current: 'bi',
          next: 'sini',
        ),
      ),
      week: _s33,
      month: _s34,
      quarter: _s35,
      year: _s36,
    ),
    units: _d1,
    unitLists: _s23,
    pluralRule: _plural4,
  ),
  'bn': CldrLocaleData(
    locale: 'bn',
    source: 'bn',
    region: 'BD',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} সেকেন্ডে'),
          past: PluralForms(other: '{0} সেকেন্ড আগে'),
          current: 'এখন',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} মিনিটে'),
          past: PluralForms(other: '{0} মিনিট আগে'),
          current: 'এই মিনিট',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ঘণ্টায়'),
          past: PluralForms(other: '{0} ঘণ্টা আগে'),
          current: 'এই ঘণ্টায়',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} দিনের মধ্যে'),
          past: PluralForms(other: '{0} দিন আগে'),
          beforePrevious: 'গত পরশু',
          previous: 'গতকাল',
          current: 'আজ',
          next: 'আগামীকাল',
          afterNext: 'আগামী পরশু',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} সপ্তাহে'),
          past: PluralForms(other: '{0} সপ্তাহ আগে'),
          previous: 'গত সপ্তাহ',
          current: 'এই সপ্তাহ',
          next: 'পরের সপ্তাহ',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} মাসে'),
          past: PluralForms(other: '{0} মাস আগে'),
          previous: 'গত মাস',
          current: 'এই মাস',
          next: 'পরের মাস',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ত্রৈমাসিকে'),
          past: PluralForms(other: '{0} ত্রৈমাসিক আগে'),
          previous: 'গত ত্রৈমাসিক',
          current: 'এই ত্রৈমাসিক',
          next: 'পরের ত্রৈমাসিক',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: _f150,
          past: PluralForms(other: '{0} বছর পূর্বে'),
          previous: 'গত বছর',
          current: 'এই বছর',
          next: 'পরের বছর',
        ),
        short: RelativeUnit(
          future: _f150,
          past: PluralForms(other: '{0} বছর আগে'),
          previous: 'গত বছর',
          current: 'এই বছর',
          next: 'পরের বছর',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} সেকেন্ড'),
        narrow: PluralForms(other: '{0} সেঃ'),
      ),
      minute: ByStyle(long: _f55, narrow: _f61),
      hour: ByStyle(
        long: _f56,
        narrow: PluralForms(other: '{0} ঘঃ'),
      ),
      day: _s11,
      week: _s12,
      month: ByStyle(long: PluralForms(other: '{0} মাস')),
      year: ByStyle(long: PluralForms(other: '{0} বছর')),
      byte: ByStyle(long: _f57),
      kilobyte: ByStyle(long: _f58, short: _f7),
      megabyte: ByStyle(long: _f59, short: _f9),
      gigabyte: ByStyle(long: _f60, short: _f11),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} টেরাবাইট'),
        short: _f13,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} পেটাবাইটস'),
        short: _f15,
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} মিটার'),
        short: PluralForms(other: '{0} মি'),
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} কিলোমিটার'),
        short: PluralForms(other: '{0} কিমি'),
      ),
      foot: ByStyle(long: _f62),
      mile: ByStyle(long: _f63),
      gram: ByStyle(
        long: _f151,
        short: PluralForms(other: '{0} গ্রাম', one: '{0}গ্রাম'),
        narrow: _f151,
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} কিলোগ্রাম'),
        short: PluralForms(other: '{0} কেজি'),
      ),
      ounce: _s13,
      pound: ByStyle(
        long: _f152,
        short: PluralForms(other: '{0} lb', one: '{0} পাউন্ড'),
        narrow: _f152,
      ),
      celsius: ByStyle(
        long: PluralForms(other: '{0} ডিগ্রী সেলসিয়াস'),
        short: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} ডিগ্রী ফারেনহাইট'),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} কিলোমিটার প্রতি ঘণ্টা'),
        short: PluralForms(other: '{0} km/h', one: '{0} kph'),
        narrow: _f153,
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} মাইল প্রতি ঘণ্টা'),
        short: _f123,
        narrow: _f32,
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} মিলিলিটার'),
        short: _f82,
      ),
      liter: ByStyle(long: PluralForms(other: '{0} লিটার')),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} কিউবিক মিটার'),
        short: _f37,
      ),
      fluidOunce: ByStyle(long: _f64, short: _f46),
      gallon: ByStyle(
        long: PluralForms(other: '{0} গ্যালন'),
        short: _f154,
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} ইম্পেরিয়াল ফ্লুইড আউন্স'),
        short: _f47,
        narrow: _f84,
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} ইম্পেরিয়াল গ্যালন'),
        short: _f48,
        narrow: _f155,
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} বর্গ মিটার'),
        short: PluralForms(other: '{0} m²', one: '{0} বর্গ মিটার'),
        narrow: PluralForms(other: '{0} m²', one: '{0}m²'),
      ),
      hectare: ByStyle(long: PluralForms(other: '{0} হেক্টর')),
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} বর্গ কিলোমিটার'),
        short: _f40,
        narrow: PluralForms(other: '{0} বর্গ কিমি'),
      ),
      squareFoot: ByStyle(long: PluralForms(other: '{0} বর্গ ফুট')),
      acre: ByStyle(long: PluralForms(other: '{0} একর')),
      squareMile: ByStyle(long: PluralForms(other: '{0} বর্গ মাইল')),
    ),
    unitLists: _s23,
    pluralRule: _plural1,
  ),
  'br': CldrLocaleData(
    locale: 'br',
    source: 'br',
    region: 'FR',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'a-benn {0} eilenn',
            many: 'a-benn {0} a eilennoù',
          ),
          past: PluralForms(other: '{0} eilenn zo'),
          current: 'bremañ',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'a-benn {0} s'),
          past: PluralForms(other: '{0} s zo'),
          current: 'brem.',
        ),
        narrow: RelativeUnit(future: _f129, past: _f130, current: 'brem.'),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'a-benn {0} munut',
            two: 'a-benn {0} vunut',
            many: 'a-benn {0} a vunutoù',
          ),
          past: PluralForms(
            other: '{0} munut zo',
            two: '{0} vunut zo',
            many: '{0} a vunutoù zo',
          ),
          current: 'ar munut-mañ',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'a-benn {0} min'),
          past: PluralForms(other: '{0} min zo'),
          current: 'ar munut-mañ',
        ),
        narrow: RelativeUnit(
          future: _f131,
          past: _f132,
          current: 'ar munut-mañ',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'a-benn {0} eur',
            many: 'a-benn {0} a eurioù',
          ),
          past: PluralForms(other: '{0} eur zo', many: '{0} a eurioù zo'),
          current: 'dʼan eur-mañ',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'a-benn {0} e'),
          past: PluralForms(other: '{0} e zo'),
          current: 'dʼan eur-mañ',
        ),
        narrow: RelativeUnit(
          future: _f133,
          past: _f134,
          current: 'dʼan eur-mañ',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'a-benn {0} deiz',
            two: 'a-benn {0} zeiz',
            many: 'a-benn {0} a zeizioù',
          ),
          past: PluralForms(
            other: '{0} deiz zo',
            two: '{0} zeiz zo',
            many: '{0} a zeizioù zo',
          ),
          beforePrevious: 'dercʼhent-decʼh',
          previous: 'decʼh',
          current: 'hiziv',
          next: 'warcʼhoazh',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'a-benn {0} d'),
          past: PluralForms(other: '{0} d zo'),
          beforePrevious: 'dercʼhent-decʼh',
          previous: 'decʼh',
          current: 'hiziv',
          next: 'warcʼhoazh',
        ),
        narrow: RelativeUnit(
          future: _f135,
          past: _f136,
          beforePrevious: 'dercʼhent-decʼh',
          previous: 'decʼh',
          current: 'hiziv',
          next: 'warcʼhoazh',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'a-benn {0} sizhun',
            many: 'a-benn {0} a sizhunioù',
          ),
          past: PluralForms(other: '{0} sizhun zo', many: '{0} a sizhunioù zo'),
          previous: 'ar sizhun diaraok',
          current: 'ar sizhun-mañ',
          next: 'ar sizhun a zeu',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'a-benn {0} sizh.'),
          past: PluralForms(other: '{0} sizh. zo'),
          previous: 'ar sizh. diaraok',
          current: 'ar sizh.-mañ',
          next: 'ar sizh. a zeu',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'a-benn {0} miz',
            two: 'a-benn {0} viz',
            many: 'a-benn {0} a vizioù',
          ),
          past: PluralForms(
            other: '{0} miz zo',
            two: '{0} viz zo',
            many: '{0} a vizioù zo',
          ),
          previous: 'ar miz diaraok',
          current: 'ar miz-mañ',
          next: 'ar miz a zeu',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} miz', two: '+{0} viz'),
          past: PluralForms(other: '-{0} miz', two: '-{0} viz'),
          previous: 'ar m. diaraok',
          current: 'ar m.-mañ',
          next: 'ar m. a zeu',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'a-benn {0} trimiziad',
            two: 'a-benn {0} drimiziad',
            few: 'a-benn {0} zrimiziad',
            many: 'a-benn {0} a drimiziadoù',
          ),
          past: PluralForms(
            other: '{0} trimiziad zo',
            two: '{0} drimiziad zo',
            few: '{0} zrimiziad zo',
            many: '{0} a zrimiziadoù zo',
          ),
          previous: 'an trimiziad diaraok',
          current: 'an trimiziad-mañ',
          next: 'an trimiziad a zeu',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'a-benn {0} trim.'),
          past: PluralForms(other: '{0} trim. zo'),
          previous: 'an trim. diaraok',
          current: 'an trim.-mañ',
          next: 'an trim. a zeu',
        ),
        narrow: RelativeUnit(
          future: _f156,
          past: _f157,
          previous: 'an trim. diaraok',
          current: 'an trim.-mañ',
          next: 'an trim. a zeu',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'a-benn {0} vloaz',
            one: 'a-benn {0} bloaz',
            few: 'a-benn {0} bloaz',
            many: 'a-benn {0} a vloazioù',
          ),
          past: PluralForms(
            other: '{0} vloaz zo',
            one: '{0} bloaz zo',
            few: '{0} bloaz zo',
            many: '{0} a vloazioù zo',
          ),
          previous: 'warlene',
          current: 'hevlene',
          next: 'ar bloaz a zeu',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'a-benn {0} bl.'),
          past: PluralForms(other: '{0} bl. zo'),
          previous: 'warlene',
          current: 'hevlene',
          next: 'ar bl. a zeu',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} bl.'),
          past: PluralForms(other: '-{0} bl.'),
          previous: 'warlene',
          current: 'hevlene',
          next: 'ar bl. a zeu',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} eilenn', many: '{0} a eilennoù'),
        short: _f141,
        narrow: _f158,
      ),
      minute: ByStyle(
        long: PluralForms(
          other: '{0} munut',
          two: '{0} vunut',
          many: '{0} a vunutoù',
        ),
        short: _f142,
        narrow: _f159,
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} eur', many: '{0} a eurioù'),
        short: _f143,
        narrow: _f160,
      ),
      day: ByStyle(
        long: PluralForms(
          other: '{0} deiz',
          two: '{0} zeiz',
          many: '{0} a zeizioù',
        ),
        short: _f144,
        narrow: _f161,
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} sizhun', many: '{0} a sizhunioù'),
        short: PluralForms(other: '{0} sizh.'),
        narrow: PluralForms(other: '{0}sizh.'),
      ),
      month: ByStyle(
        long: PluralForms(
          other: '{0} miz',
          two: '{0} viz',
          many: '{0} a vizioù',
        ),
        short: _f162,
        narrow: _f163,
      ),
      year: ByStyle(
        long: PluralForms(
          other: '{0} vloaz',
          one: '{0} bloaz',
          few: '{0} bloaz',
          many: '{0} a vloazioù',
        ),
        short: PluralForms(other: '{0} bl.'),
        narrow: PluralForms(other: '{0}b'),
      ),
      byte: ByStyle(
        long: PluralForms(other: '{0} okted', many: '{0} a oktedoù'),
        short: PluralForms(other: '{0} o'),
        narrow: PluralForms(
          other: '{0} o',
          one: '{0}o',
          two: '{0}o',
          few: '{0}o',
          many: '{0}o',
        ),
      ),
      kilobyte: ByStyle(
        long: PluralForms(
          other: '{0} kilookted',
          one: '{0} c\'hilookted',
          two: '{0} gilookted',
          few: '{0} c\'hilookted',
          many: '{0} a gilooktedoù',
        ),
        short: PluralForms(other: '{0} ko'),
        narrow: _f164,
      ),
      megabyte: ByStyle(
        long: PluralForms(
          other: '{0} megaokted',
          two: '{0} vegaokted',
          many: '{0} a vegaoktedoù',
        ),
        short: PluralForms(other: '{0} Mo'),
        narrow: _f165,
      ),
      gigabyte: ByStyle(
        long: PluralForms(
          other: '{0} gigaokted',
          two: '{0} c\'higaokted',
          many: '{0} a c\'higaoktedoù',
        ),
        short: PluralForms(other: '{0} Go'),
        narrow: _f166,
      ),
      terabyte: ByStyle(
        long: PluralForms(
          other: '{0} teraokted',
          two: '{0} deraokted',
          few: '{0} zeraokted',
          many: '{0} a deraoktedoù',
        ),
        short: PluralForms(other: '{0} To'),
        narrow: _f167,
      ),
      petabyte: ByStyle(
        long: PluralForms(
          other: '{0} petaokted',
          two: '{0} betaokted',
          few: '{0} fetaokted',
          many: '{0} a betaoktedoù',
        ),
        short: PluralForms(other: '{0} Po'),
        narrow: _f168,
      ),
      meter: ByStyle(
        long: PluralForms(
          other: '{0} metr',
          two: '{0} vetr',
          many: '{0} a vetroù',
        ),
        short: _f18,
        narrow: _f163,
      ),
      kilometer: ByStyle(
        long: PluralForms(
          other: '{0} kilometr',
          one: '{0} c\'hilometr',
          two: '{0} gilometr',
          few: '{0} c\'hilometr',
          many: '{0} a gilometroù',
        ),
        short: _f20,
        narrow: _f169,
      ),
      foot: ByStyle(
        long: PluralForms(
          other: '{0} troatad',
          two: '{0} droatad',
          few: '{0} zroatad',
          many: '{0} a droatadoù',
        ),
        short: _f72,
        narrow: _f170,
      ),
      mile: ByStyle(
        long: PluralForms(
          other: '{0} miltir',
          two: '{0} viltir',
          many: '{0} a viltirioù',
        ),
        short: _f122,
        narrow: _f171,
      ),
      gram: ByStyle(
        long: PluralForms(
          other: '{0} gramm',
          two: '{0} c\'hramm',
          many: '{0} a c\'hrammoù',
        ),
        short: _f23,
        narrow: _f172,
      ),
      kilogram: ByStyle(
        long: PluralForms(
          other: '{0} kilogramm',
          one: '{0} c\'hilogramm',
          two: '{0} gilogramm',
          few: '{0} c\'hilogramm',
          many: '{0} a gilogrammoù',
        ),
        short: _f25,
        narrow: _f173,
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} oñs', many: '{0} a oñsoù'),
        short: _f75,
        narrow: _f174,
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} lur', many: '{0} a lurioù'),
        short: _f77,
        narrow: _f175,
      ),
      celsius: ByStyle(
        long: PluralForms(
          other: '{0} derez Celsius',
          two: '{0} zerez Celsius',
          many: '{0} a zerezioù Celsius',
        ),
        short: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} derez Fahrenheit',
          two: '{0} zerez Fahrenheit',
          many: '{0} a zerezioù Fahrenheit',
        ),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} kilometr dre eur',
          one: '{0} c\'hilometr dre eur',
          two: '{0} gilometr dre eur',
          few: '{0} c\'hilometr dre eur',
          many: '{0} a gilometroù dre eur',
        ),
        short: _f31,
        narrow: _f176,
      ),
      milePerHour: ByStyle(
        long: PluralForms(
          other: '{0} miltir dre eur',
          two: '{0} viltir dre eur',
          many: '{0} a viltirioù dre eur',
        ),
        short: _f148,
        narrow: _f177,
      ),
      milliliter: ByStyle(
        long: PluralForms(
          other: '{0} mililitr',
          two: '{0} vililitr',
          many: '{0} a vililitroù',
        ),
        short: _f34,
        narrow: _f178,
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} litr', many: '{0} a litroù'),
        short: _f36,
        narrow: _f179,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(
          other: '{0} metr diñs',
          two: '{0} vetr diñs',
          many: '{0} a vetroù diñs',
        ),
        short: _f37,
        narrow: _f180,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} oñs liñvel', many: '{0} a oñsoù liñvel'),
        short: _f46,
        narrow: _f181,
      ),
      gallon: ByStyle(
        long: PluralForms(
          other: '{0} gallon',
          two: '{0} c\'hallon',
          many: '{0} a c\'hallonoù',
        ),
        short: _f154,
        narrow: _f182,
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} oñs liñvel impalaerel',
          many: '{0} a oñsoù liñvel impalaerel',
        ),
        short: _f183,
        narrow: _f84,
      ),
      gallonImperial: ByStyle(
        long: PluralForms(
          other: '{0} gallon impalaerel',
          two: '{0} c\'hallon impalaerel',
          many: '{0} a c\'hallonoù impalaerel',
        ),
        short: _f184,
        narrow: _f155,
      ),
      squareMeter: ByStyle(
        long: PluralForms(
          other: '{0} metr karrez',
          two: '{0} vetr karrez',
          many: '{0} a vetroù garrez',
        ),
        short: _f38,
        narrow: _f185,
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} hektar', many: '{0} a hektaroù'),
        short: _f39,
        narrow: _f186,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} kilometr karrez',
          one: '{0} c\'hilometr karrez',
          two: '{0} gilometr karrez',
          few: '{0} c\'hilometr karrez',
          many: '{0} a gilometroù karrez',
        ),
        short: _f40,
        narrow: _f187,
      ),
      squareFoot: ByStyle(
        long: PluralForms(
          other: '{0} troatad karrez',
          two: '{0} droatad karrez',
          few: '{0} zroatad karrez',
          many: '{0} a droatadoù karrez',
        ),
        short: _f89,
        narrow: _f188,
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} akr', many: '{0} a akroù'),
        short: _f149,
        narrow: _f43,
      ),
      squareMile: ByStyle(
        long: PluralForms(
          other: '{0} miltir karrez',
          two: '{0} viltir karrez',
          many: '{0} a viltirioù karrez',
        ),
        short: _f128,
        narrow: _f189,
      ),
    ),
    unitLists: _s23,
    pluralRule: _plural5,
  ),
  'bs': CldrLocaleData(
    locale: 'bs',
    source: 'bs',
    region: 'BA',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(future: _f190, past: _f191, current: 'sada'),
        short: RelativeUnit(
          future: _f192,
          past: PluralForms(other: 'prije {0} sek.'),
          current: 'sada',
        ),
      ),
      minute: _s73,
      hour: ByStyle(long: _r2),
      day: ByStyle(long: _r3),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'za {0} sedmica',
            one: 'za {0} sedmicu',
            few: 'za {0} sedmice',
          ),
          past: PluralForms(
            other: 'prije {0} sedmica',
            one: 'prije {0} sedmicu',
            few: 'prije {0} sedmice',
          ),
          previous: 'prošle sedmice',
          current: 'ove sedmice',
          next: 'sljedeće sedmice',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'za {0} sedm.'),
          past: PluralForms(other: 'prije {0} sedm.'),
          previous: 'prošle sedm.',
          current: 'ove sedm.',
          next: 'sljedeće sedm.',
        ),
      ),
      month: _s74,
      quarter: ByStyle(
        long: RelativeUnit(
          future: _f196,
          past: PluralForms(other: 'prije {0} kvartala'),
          previous: 'posljednji kvartal',
          current: 'ovaj kvartal',
          next: 'sljedeći kvartal',
        ),
        short: RelativeUnit(
          future: _f197,
          past: _f198,
          previous: 'posljednji kvartal',
          current: 'ovaj kvartal',
          next: 'sljedeći kvartal',
        ),
      ),
      year: ByStyle(
        long: _r4,
        short: RelativeUnit(
          future: _f200,
          past: PluralForms(other: 'prije {0} god.'),
          previous: 'prošle godine',
          current: 'ove godine',
          next: 'sljedeće godine',
        ),
        narrow: RelativeUnit(
          future: _f201,
          past: _f202,
          previous: 'prošle godine',
          current: 'ove godine',
          next: 'sljedeće godine',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(long: _f203, short: _f204, narrow: _f141),
      minute: ByStyle(long: _f205, short: _f0, narrow: _f18),
      hour: _s75,
      day: _s76,
      week: ByStyle(
        long: PluralForms(other: '{0} sedmica', few: '{0} sedmice'),
        short: PluralForms(other: '{0} sedm.'),
      ),
      month: _s77,
      year: ByStyle(
        long: _f208,
        short: PluralForms(other: '{0} god.'),
      ),
      byte: ByStyle(long: _f209, short: _f210, narrow: _f6),
      kilobyte: _s78,
      megabyte: _s79,
      gigabyte: _s80,
      terabyte: _s81,
      petabyte: _s82,
      meter: _s83,
      kilometer: _s84,
      foot: _s85,
      mile: _s86,
      gram: _s87,
      kilogram: _s88,
      ounce: _s89,
      pound: ByStyle(
        long: _f214,
        short: PluralForms(other: '{0} lbs', one: '{0} lb', few: '{0} lb'),
        narrow: _f77,
      ),
      celsius: ByStyle(long: _f215, short: _f27, narrow: _f29),
      fahrenheit: ByStyle(long: _f216, short: _f28),
      kilometerPerHour: _s90,
      milePerHour: _s91,
      milliliter: _s92,
      liter: ByStyle(long: _f218, short: _f36, narrow: _f179),
      cubicMeter: _s93,
      fluidOunce: ByStyle(
        long: PluralForms(
          other: '{0} tečnih unci',
          one: '{0} tečna unca',
          few: '{0} tečne unce',
        ),
        short: _f46,
      ),
      gallon: _s94,
      fluidOunceImperial: ByStyle(long: _f219, short: _f220),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} brit. galona', one: '{0} brit. galon'),
        short: PluralForms(other: '{0} b. gal'),
      ),
      squareMeter: _s95,
      hectare: _s96,
      squareKilometer: _s97,
      squareFoot: _s98,
      acre: ByStyle(long: _f221, short: _f149),
      squareMile: _s99,
    ),
    unitLists: _s100,
    pluralRule: _plural6,
  ),
  'ca': CldrLocaleData(
    locale: 'ca',
    source: 'ca',
    region: 'ES',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'd’aquí a {0} segons',
            one: 'd’aquí a {0} segon',
          ),
          past: PluralForms(other: 'fa {0} segons', one: 'fa {0} segon'),
          current: 'ara',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'd’aquí a {0} s'),
          past: PluralForms(other: 'fa {0} s'),
          current: 'ara',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'd’aquí a {0} minuts',
            one: 'd’aquí a {0} minut',
          ),
          past: PluralForms(other: 'fa {0} minuts', one: 'fa {0} minut'),
          current: 'aquest minut',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'd’aquí a {0} min'),
          past: PluralForms(other: 'fa {0} min'),
          current: 'aquest minut',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'd’aquí a {0} hores',
            one: 'd’aquí a {0} hora',
          ),
          past: PluralForms(other: 'fa {0} hores', one: 'fa {0} hora'),
          current: 'aquesta hora',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'd’aquí a {0} h'),
          past: _f222,
          current: 'aquesta hora',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'd‘aquí a {0} h'),
          past: _f222,
          current: 'aquesta hora',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'd’aquí a {0} dies',
            one: 'd’aquí a {0} dia',
          ),
          past: PluralForms(other: 'fa {0} dies', one: 'fa {0} dia'),
          beforePrevious: 'abans-d’ahir',
          previous: 'ahir',
          current: 'avui',
          next: 'demà',
          afterNext: 'demà passat',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'd’aquí a {0} setmanes',
            one: 'd’aquí a {0} setmana',
          ),
          past: PluralForms(other: 'fa {0} setmanes', one: 'fa {0} setmana'),
          previous: 'la setmana passada',
          current: 'aquesta setmana',
          next: 'la setmana que ve',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'd’aquí a {0} setm.'),
          past: PluralForms(other: 'fa {0} setm.'),
          previous: 'la setm. passada',
          current: 'aquesta setm.',
          next: 'la setm. que ve',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'd’aquí a {0} mesos',
            one: 'd’aquí a {0} mes',
          ),
          past: PluralForms(other: 'fa {0} mesos', one: 'fa {0} mes'),
          previous: 'el mes passat',
          current: 'aquest mes',
          next: 'el mes que ve',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'd’aquí a {0} trimestres',
            one: 'd’aquí a {0} trimestre',
          ),
          past: PluralForms(
            other: 'fa {0} trimestres',
            one: 'fa {0} trimestre',
          ),
          previous: 'el trimestre passat',
          current: 'aquest trimestre',
          next: 'el trimestre que ve',
        ),
        short: RelativeUnit(
          future: _f223,
          past: _f224,
          previous: 'el trim. passat',
          current: 'aquest trim.',
          next: 'el trim. que ve',
        ),
        narrow: RelativeUnit(
          future: _f223,
          past: _f224,
          previous: 'trim. passat',
          current: 'aquest trim.',
          next: 'trim. vinent',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'd’aquí a {0} anys',
            one: 'd’aquí a {0} any',
          ),
          past: PluralForms(other: 'fa {0} anys', one: 'fa {0} any'),
          previous: 'l’any passat',
          current: 'enguany',
          next: 'l’any que ve',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} segons', one: '{0} segon'),
        short: _f141,
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} minuts', one: '{0} minut'),
        short: _f142,
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} hores', one: '{0} hora'),
        short: _f143,
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} dies', one: '{0} dia'),
        narrow: _f144,
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} setmanes', one: '{0} setmana'),
        short: PluralForms(other: '{0} setm.'),
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} mesos', one: '{0} mes'),
        short: PluralForms(other: '{0} m', one: '{0} mes'),
        narrow: _f18,
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} anys', one: '{0} any'),
      ),
      byte: _s101,
      kilobyte: _s102,
      megabyte: _s103,
      gigabyte: _s104,
      terabyte: _s105,
      petabyte: _s106,
      meter: ByStyle(long: _f231, short: _f18),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} quilòmetres', one: '{0} quilòmetre'),
        short: _f20,
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} peus', one: '{0} peu'),
        short: _f72,
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} milles', one: '{0} milla'),
        short: _f122,
      ),
      gram: ByStyle(long: _f232, short: _f23),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} quilograms', one: '{0} quilogram'),
        short: _f25,
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} unces', one: '{0} unça'),
        short: _f75,
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} lliures', one: '{0} lliura'),
        short: _f77,
      ),
      celsius: _s107,
      fahrenheit: ByStyle(long: _f234, short: _f28, narrow: _f79),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} quilòmetres per hora',
          one: '{0} quilòmetre per hora',
        ),
        short: _f31,
      ),
      milePerHour: ByStyle(
        long: PluralForms(
          other: '{0} milles per hora',
          one: '{0} milla per hora',
        ),
        short: _f148,
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} mil·lilitres', one: '{0} mil·lilitre'),
        short: _f34,
      ),
      liter: ByStyle(long: _f235, short: _f36),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} metres cúbics', one: '{0} metre cúbic'),
        short: _f37,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} unces líquides', one: '{0} unça líquida'),
        short: _f46,
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0} galons', one: '{0} galó'),
        short: _f154,
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} unces líquides imperials',
          one: '{0} unça líquida imperial',
        ),
        short: _f183,
      ),
      gallonImperial: ByStyle(
        long: PluralForms(
          other: '{0} galons imperials',
          one: '{0} galó imperial',
        ),
        short: _f184,
      ),
      squareMeter: ByStyle(
        long: PluralForms(
          other: '{0} metres quadrats',
          one: '{0} metre quadrat',
        ),
        short: _f38,
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} hectàrees', one: '{0} hectàrea'),
        short: _f39,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} quilòmetres quadrats',
          one: '{0} quilòmetre quadrat',
        ),
        short: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} peus quadrats', one: '{0} peu quadrat'),
        short: _f89,
      ),
      acre: ByStyle(long: _f236, short: _f149),
      squareMile: ByStyle(
        long: PluralForms(
          other: '{0} milles quadrades',
          one: '{0} milla quadrada',
        ),
        short: _f128,
      ),
    ),
    unitLists: _s100,
    pluralRule: _plural7,
  ),
  'chr': CldrLocaleData(
    locale: 'chr',
    source: 'chr',
    region: 'US',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ᎾᎿ {0} ᏓᏓᎾᏩᏍᎬ ᏥᎨᏒ', one: 'ᎾᎿ {0} ᎠᏎᏢ'),
          past: PluralForms(other: '{0} ᏓᏓᎾᏩᏍᎬ ᏥᎨᏒ', one: '{0} ᎠᏎᏢ ᏥᎨᏒ'),
          current: 'ᏃᏊ',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'ᎾᎿ {0} ᎠᏎ.'),
          past: PluralForms(other: '{0} ᎠᏎ. ᏥᎨᏒ'),
          current: 'ᏃᏊ',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'ᎾᎿ {0}ᎠᏎ'),
          past: PluralForms(other: '{0}ᎠᏎ ᏥᎨᏒ'),
          current: 'ᏃᏊ',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ᎾᎿ {0} ᎢᏯᏔᏬᏍᏔᏅ'),
          past: PluralForms(other: '{0} ᎢᏯᏔᏬᏍᏔᏅ ᏥᎨᏒ'),
          current: 'ᎯᎠ ᎢᏯᏔᏬᏍᏔᏅ',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'ᎾᎿ {0} ᎢᏯᏔ.'),
          past: PluralForms(other: '{0} ᎢᏯᏔ. ᏥᎨᏒ'),
          current: 'ᎯᎠ ᎢᏯᏔᏬᏍᏔᏅ',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'ᎾᎿ {0}ᎢᏯᏔ'),
          past: PluralForms(other: '{0}ᎢᏯᏔ ᏥᎨᏒ'),
          current: 'ᎯᎠ ᎢᏯᏔᏬᏍᏔᏅ',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ᎾᎿ {0} ᎢᏳᏟᎶᏓ', one: 'ᎾᎿ {0} ᏑᏟᎶᏓ'),
          past: PluralForms(other: '{0} ᎢᏳᏟᎶᏓ ᏥᎨᏒ', one: '{0} ᏑᏟᎶᏓ ᏥᎨᏒ'),
          current: 'ᎯᎠ ᏑᏟᎶᏓ',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'ᎾᎿ {0} ᏑᏟ.'),
          past: PluralForms(other: '{0} ᏑᏟ. ᏥᎨᏒ'),
          current: 'ᎯᎠ ᏑᏟᎶᏓ',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'ᎾᎿ {0}ᏑᏟ'),
          past: PluralForms(other: '{0}ᏑᏟ ᏥᎨᏒ'),
          current: 'ᎯᎠ ᏑᏟᎶᏓ',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ᎾᎿ {0} ᎯᎸᏍᎩ ᏧᏒᎯᏛ', one: 'ᎾᎿ {0} ᎢᎦ'),
          past: PluralForms(other: '{0} ᎯᎸᏍᎩ ᏧᏒᎯᏛ ᏥᎨᏒ', one: '{0} ᎢᎦ ᏥᎨᏒ'),
          previous: 'ᏒᎯ',
          current: 'ᎪᎯ ᎢᎦ',
          next: 'ᏌᎾᎴᎢ',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'ᎾᎿ {0}ᎢᎦ'),
          past: PluralForms(other: '{0}ᎢᎦ ᏥᎨᏒ'),
          previous: 'ᏒᎯ',
          current: 'ᎪᎯ ᎢᎦ',
          next: 'ᏌᎾᎴᎢ',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ᎾᎿ {0} ᎢᏳᎾᏙᏓᏆᏍᏗ', one: 'ᎾᎿ {0} ᏒᎾᏙᏓᏆᏍᏗ'),
          past: PluralForms(other: '{0} ᎢᏳᎾᏙᏓᏆᏍᏗ ᏥᎨᏒ', one: '{0} ᏒᎾᏙᏓᏆᏍᏗ ᏥᎨᏒ'),
          previous: 'ᏥᎨᏒ ᏒᎾᏙᏓᏆᏍᏗ',
          current: 'ᎯᎠ ᏒᎾᏙᏓᏆᏍᏗ',
          next: 'ᏴᎢ ᏒᎾᏙᏓᏆᏍᏗ',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'ᎾᎿ {0} ᏒᎾ.'),
          past: PluralForms(other: '{0} ᏒᎾ. ᏥᎨᏒ'),
          previous: 'ᏥᎨᏒ ᏒᎾ.',
          current: 'ᎯᎠ ᏒᎾ.',
          next: 'ᏴᎢ ᏒᎾ.',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'ᎾᎿ {0}ᏒᎾ'),
          past: PluralForms(other: '{0}ᏒᎾ ᏥᎨᏒ'),
          previous: 'ᏥᎨᏒ ᏒᎾ.',
          current: 'ᎯᎠ ᏒᎾ.',
          next: 'ᏴᎢ ᏒᎾ.',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ᎾᎿ {0} ᏗᎧᎸᎢ', one: 'ᎾᎿ {0} ᎧᎸᎢ'),
          past: PluralForms(other: '{0} ᏗᎧᎸᎢ ᏥᎨᏒ', one: '{0} ᎧᎸᎢ ᏥᎨᏒ'),
          previous: 'ᎧᎸᎢ ᏥᎨᏒ',
          current: 'ᎯᎠ ᎧᎸᎢ',
          next: 'BᎢ ᎧᎸᎢ',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'ᎾᎿ {0} ᎧᎸ.'),
          past: PluralForms(other: '{0} ᎧᎸ. ᏥᎨᏒ'),
          previous: 'ᎧᎸ. ᏥᎨᏒ',
          current: 'ᎯᎠ ᎧᎸ.',
          next: 'ᏴᎢ ᎧᎸ.',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'ᎾᎿ {0}ᎧᎸ'),
          past: PluralForms(other: '{0}ᎧᎸ ᏥᎨᏒ'),
          previous: 'ᎧᎸ. ᏥᎨᏒ',
          current: 'ᎯᎠ ᎧᎸ.',
          next: 'ᏴᎢ ᎧᎸ.',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ᎾᎿ {0} ᎩᏄᏙᏗ'),
          past: PluralForms(other: '{0} ᎩᏄᏙᏗ ᏥᎨᏒ', one: 'ᎾᎿ {0} ᎩᏄᏙᏗ ᏥᎨᏒ'),
          previous: 'ᎩᏄᏙᏗ ᏥᎨᏒ',
          current: 'ᎯᎠ ᎩᏄᏙᏗ',
          next: 'ᏴᎢ ᎩᏄᏙᏗ',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'ᎾᎿ {0} ᎩᏄᏘ.'),
          past: PluralForms(other: '{0} ᎩᏄᏘ. ᏥᎨᏒ'),
          previous: 'ᎩᏄᏙᏗ ᏥᎨᏒ',
          current: 'ᎯᎠ ᎩᏄᏙᏗ',
          next: 'ᏴᎢ ᎩᏄᏙᏗ',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'ᎾᎿ {0}ᎩᏄᏘ'),
          past: PluralForms(other: '{0}ᎩᏄᏘ ᏥᎨᏒ'),
          previous: 'ᎩᏄᏙᏗ ᏥᎨᏒ',
          current: 'ᎯᎠ ᎩᏄᏙᏗ',
          next: 'ᏴᎢ ᎩᏄᏙᏗ',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'ᎾᎿ {0} ᎢᏧᏕᏘᏴᏌᏗᏒᎢ',
            one: 'ᎾᎿ {0} ᎤᏕᏘᏴᏌᏗᏒᎢ',
          ),
          past: PluralForms(
            other: '{0} ᎢᏧᏕᏘᏴᏌᏗᏒᎢ ᏥᎨᏒ',
            one: '{0} ᎤᏕᏘᏴᏌᏗᏒᎢ ᏥᎨᏒ',
          ),
          previous: 'ᏥᎨᏒ ᎤᏕᏘᏴᏌᏗᏒᎢ',
          current: 'ᎯᎠ ᎤᏕᏘᏴᏌᏗᏒᎢ',
          next: 'ᏴᎢ ᎤᏕᏘᏴᏌᏗᏒᎢ',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'ᎾᎿ {0} ᎤᏕ.'),
          past: PluralForms(other: '{0} ᎤᏕ. ᏥᎨᏒ'),
          previous: 'ᎤᏕ. ᏥᎨᏒ',
          current: 'ᎯᎠ ᎤᏕ.',
          next: 'ᎤᏕ. ᏴᎢ',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'ᎾᎿ {0}ᎤᏕ.'),
          past: PluralForms(other: '{0}ᎤᏕ. ᏥᎨᏒ'),
          previous: 'ᎤᏕ. ᏥᎨᏒ',
          current: 'ᎯᎠ ᎤᏕ.',
          next: 'ᎤᏕ. ᏴᎢ',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} ᏗᏎᏢ', one: '{0} ᎠᏎᏢ'),
        short: PluralForms(other: '{0} ᎠᏎᏢ'),
        narrow: PluralForms(other: '{0}ᎠᏎ'),
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} ᎢᏯᏔᏬᏍᏔᏅ'),
        short: PluralForms(other: '{0} ᎢᏯᏔ'),
        narrow: _f237,
      ),
      hour: ByStyle(
        long: _f238,
        short: PluralForms(other: '{0} ᏑᏟ'),
        narrow: PluralForms(other: '{0}Ꮡ'),
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} ᎯᎸᏍᎩ ᏧᏒᎯᏓ', one: '{0} ᎢᎦ'),
        short: PluralForms(other: '{0} ᏧᏒᎯᏓ', one: '{0} ᎢᎦ'),
        narrow: _f237,
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} ᎢᏳᎾᏙᏓᏆᏍᏗ', one: '{0} ᏒᎾᏙᏓᏆᏍᏗ'),
        short: PluralForms(other: '{0} ᎢᏳᎾ', one: '{0} ᏒᎾ'),
        narrow: PluralForms(other: '{0}Ꮢ'),
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} ᏗᎧᎸᎢ', one: '{0} ᎧᎸᎢ'),
        narrow: PluralForms(other: '{0}Ꭷ'),
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} ᏧᏕᏘᏴᏌᏗᏒᎢ', one: '{0} ᎤᏕᏘᏴᏌᏗᏒᎢ'),
        short: PluralForms(other: '{0} ᏧᏕ', one: '{0} ᎤᏕ'),
        narrow: PluralForms(other: '{0}Ꭴ'),
      ),
      byte: ByStyle(
        long: PluralForms(other: '{0} ᏗᏓᏍᎦᎵᎩ', one: '{0} ᎠᏍᎦᎳ'),
        short: PluralForms(other: '{0} ᎠᏍᎦᎳ'),
        narrow: _f239,
      ),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0} ᎠᎦᏴᎵ ᏗᏓᏍᎦᎵᎩ', one: '{0} ᎠᎦᏴᎵ ᎠᏍᎦᎳ'),
        short: _f7,
        narrow: _f8,
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0} ᎺᎦ ᏗᏓᏍᎦᎵᎩ', one: '{0} ᎺᎦ ᎠᏍᎦᎳ'),
        short: _f9,
        narrow: _f10,
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} ᎩᎦᏗᏓᏍᎦᎵᎩ', one: '{0} ᎩᎦᎠᏍᎦᎳ'),
        short: _f11,
        narrow: _f12,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} ᏕᎳ ᏗᏓᏍᎦᎵᎩ', one: '{0} ᏕᎳ ᎠᏍᎦᎳ'),
        short: _f13,
        narrow: _f14,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} ᏇᏔ ᏗᏓᏍᎦᎵᎩ'),
        short: _f15,
        narrow: _f16,
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} ᏗᏟᎶᏍᏗ', one: '{0} ᎠᏟᎶᏍᏗ'),
        short: PluralForms(other: '{0} ᎠᏟ'),
        narrow: PluralForms(other: '{0}ᎠᏟ'),
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} ᎠᎦᏴᎵ ᏗᏟᎶᏍᏗ', one: '{0} ᎠᎦᏴᎵ ᎠᏟᎶᏍᏗ'),
        short: PluralForms(other: '{0} ᎠᏗ'),
        narrow: PluralForms(other: '{0}ᎠᏗ'),
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} ᎢᏗᎳᏏᏗ', one: '{0} ᎢᎳᏏᏗ'),
        short: _f72,
        narrow: _f170,
      ),
      mile: ByStyle(long: _f238, short: _f122, narrow: _f171),
      gram: ByStyle(
        long: PluralForms(other: '{0} ᎤᏍᏗ ᏂᏚᏓᎨᏒ', one: '{0} ᎤᏍᏗ ᎤᏓᎨᏒ'),
        short: _f23,
        narrow: _f172,
      ),
      kilogram: ByStyle(
        long: PluralForms(
          other: '{0} ᎠᎦᏴᎵ ᎤᏍᏗ ᏂᏚᏓᎨᏒ',
          one: '{0} ᎠᎦᏴᎵ ᎤᏍᏗ ᎤᏓᎨᏒ',
        ),
        short: _f25,
        narrow: _f173,
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} ᎢᏯᎣᏂᏏ', one: '{0} ᎣᏂᏏ'),
        short: _f75,
        narrow: _f174,
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} ᎢᏧᏓᎨᏓ', one: '{0} ᏑᏓᎨᏓ'),
        short: _f77,
        narrow: _f240,
      ),
      celsius: ByStyle(
        long: PluralForms(
          other: '{0} ᎢᎦᎢ ᎢᏗᎦᏘ ᎠᏤ ᎠᏟᎶᏍᏙᏗ',
          one: '{0} ᎢᎦᎢ ᎢᎦ ᎠᏤ ᎠᏟᎶᏍᏙᏗ',
        ),
        short: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} ᎢᎦᎢ ᎢᏗᎦᏘ ᏅᎦᏃᏋ ᎠᎴ ᏅᏴᏢ ᎠᏟᎶᏍᏙᏗ',
          one: 'ᎢᎦᎢ ᎢᎦ ᏅᎦᏃᏋ ᎠᎴ ᏅᏴᏢ ᎠᏟᎶᏍᏙᏗ',
        ),
        short: _f79,
        narrow: _f29,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} ᎠᎦᏴᎵ ᏗᏟᎶᏍᏗ ᏑᏟᎶᏓ ᎢᏳᏓᎵ',
          one: '{0} ᎠᎦᏴᎵ ᎠᏟᎶᏍᏗ ᏑᏟᎶᏓ ᎢᏳᏓᎵ',
        ),
        short: _f31,
        narrow: _f176,
      ),
      milePerHour: ByStyle(
        long: PluralForms(
          other: '{0} ᎢᏧᏟᎶᏓ ᏑᏟᎶᏛ ᎢᏳᏓᎵ',
          one: '{0} ᏑᏟᎶᏓ ᏑᏟᎶᏛ ᎢᏳᏓᎵ',
        ),
        short: _f123,
        narrow: _f32,
      ),
      milliliter: ByStyle(
        long: PluralForms(
          other: '{0} ᏌᏉ ᎢᏯᎦᎨᎵᏁᎢ ᏗᎵᏔᎵ',
          one: '{0} ᏌᏉ ᎢᏯᎦᎨᎵᏁᎢ ᎵᏔᎢ',
        ),
        short: _f82,
        narrow: _f241,
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} ᎢᏧᏆᏗᏅᏛ', one: '{0} ᎢᏳᏆᏗᏅᏛ'),
        short: _f242,
        narrow: _f243,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} ᏅᎩ ᏧᏅᏏᏯ ᏗᏟᎶᏍᏗ', one: '{0} ᏅᎩ ᏧᏅᏏᏯ ᎠᏟᎶᏍᏗ'),
        short: _f37,
        narrow: _f180,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} ᎤᏓᏁᎯ ᎢᏯᎣᏂᏏ', one: '{0} ᎤᏓᏁᎯ ᎣᏂᏏ'),
        short: _f46,
        narrow: _f181,
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0} ᎢᏧᎵᎶᏓ', one: '{0} ᎢᏳᎵᎶᏓ'),
        short: _f154,
        narrow: _f182,
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} Imp. ᎤᏓᏁᎯ ᎢᏯᎣᏂᏏ',
          one: '{0} Imp. ᎤᏓᏁᎯ ᎣᏂᏏ',
        ),
        short: PluralForms(other: '{0} Imp. ᎤᏓᏁᎯ ᎣᏂᏏ'),
        narrow: _f84,
      ),
      gallonImperial: ByStyle(
        long: PluralForms(
          other: '{0} ᏂᎬᎾᏛᎢ ᎤᏓᏤᎵᎦᏯ ᎢᏧᎵᎶᏓ',
          one: '{0} ᏂᎬᎾᏛᎢ ᎤᏓᏤᎵᎦᏯ ᎢᏳᎵᎶᏓ',
        ),
        short: PluralForms(other: '{0} ᏂᎬᎾᏛᎢ ᎤᏓᏤᎵᎦᏯ ᎢᏧᎵᎶᏓ'),
        narrow: PluralForms(
          other: '{0}ᏂᎬᎾᏛᎢ ᎤᏓᏤᎵᎦᏯ ᎢᏧᎵᎶᏓ',
          one: '{0} ᏂᎬᎾᏛᎢ ᎤᏓᏤᎵᎦᏯ-ᎢᏧᎵᎶᏓ',
        ),
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} ᏅᎩ ᏧᏅᏏᏱ ᏗᏟᎶᏍᏗ', one: '{0} ᏅᎩ ᏧᏅᏏᏱ ᎠᏟᎶᏍᏗ'),
        short: _f38,
        narrow: _f185,
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} ᎮᏔ ᎢᏳᏟᎶᏛ', one: '{0} ᎮᏔ ᏑᏟᎶᏛ'),
        short: _f39,
        narrow: _f186,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} ᏅᎩ ᏧᏅᏏᏱ ᎠᎦᏴᎵ ᏗᏟᎶᏍᏗ',
          one: '{0} ᏅᎩ ᏧᏅᏏᏱ ᎠᎦᏴᎵ ᎠᏟᎶᏍᏗ',
        ),
        short: _f40,
        narrow: _f187,
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} ᏅᎩ ᏧᏅᏏᏱ ᎢᏗᎳᏏᏗ'),
        short: _f244,
        narrow: _f188,
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} ᎢᏧᏟᎶᏓ', one: '{0} ᏑᏟᎶᏓᎢ'),
        short: PluralForms(other: '{0} ᏑᏟᎶ'),
        narrow: _f43,
      ),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} ᏅᎩ ᏧᏅᏏᏱ ᎢᏳᏟᎶᏓ', one: '{0} ᏅᎩ ᏧᏅᏏᏱ ᏑᏟᎶᏓ'),
        short: PluralForms(other: '{0} ᏅᏧᎢ'),
        narrow: _f189,
      ),
    ),
    unitLists: _s7,
    pluralRule: _plural0,
  ),
  'cs': CldrLocaleData(
    locale: 'cs',
    source: 'cs',
    region: 'CZ',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'za {0} sekund',
            one: 'za {0} sekundu',
            few: 'za {0} sekundy',
            many: 'za {0} sekundy',
          ),
          past: PluralForms(
            other: 'před {0} sekundami',
            one: 'před {0} sekundou',
            many: 'před {0} sekundy',
          ),
          current: 'nyní',
        ),
        short: RelativeUnit(
          future: _f245,
          past: PluralForms(other: 'před {0} s'),
          current: 'nyní',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'za {0} minut',
            one: 'za {0} minutu',
            few: 'za {0} minuty',
            many: 'za {0} minuty',
          ),
          past: PluralForms(
            other: 'před {0} minutami',
            one: 'před {0} minutou',
            many: 'před {0} minuty',
          ),
          current: 'tuto minutu',
        ),
        short: RelativeUnit(
          future: _f193,
          past: PluralForms(other: 'před {0} min'),
          current: 'tuto minutu',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'za {0} hodin',
            one: 'za {0} hodinu',
            few: 'za {0} hodiny',
            many: 'za {0} hodiny',
          ),
          past: PluralForms(
            other: 'před {0} hodinami',
            one: 'před {0} hodinou',
            many: 'před {0} hodiny',
          ),
          current: 'tuto hodinu',
        ),
        short: RelativeUnit(
          future: _f246,
          past: PluralForms(other: 'před {0} h'),
          current: 'tuto hodinu',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'za {0} dní',
            one: 'za {0} den',
            few: 'za {0} dny',
            many: 'za {0} dne',
          ),
          past: PluralForms(
            other: 'před {0} dny',
            one: 'před {0} dnem',
            many: 'před {0} dne',
          ),
          beforePrevious: 'předevčírem',
          previous: 'včera',
          current: 'dnes',
          next: 'zítra',
          afterNext: 'pozítří',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'za {0} týdnů',
            one: 'za {0} týden',
            few: 'za {0} týdny',
            many: 'za {0} týdne',
          ),
          past: PluralForms(
            other: 'před {0} týdny',
            one: 'před {0} týdnem',
            many: 'před {0} týdne',
          ),
          previous: 'minulý týden',
          current: 'tento týden',
          next: 'příští týden',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'za {0} týd.'),
          past: PluralForms(other: 'před {0} týd.'),
          previous: 'minulý týd.',
          current: 'tento týd.',
          next: 'příští týd.',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'za {0} měsíců',
            one: 'za {0} měsíc',
            few: 'za {0} měsíce',
            many: 'za {0} měsíce',
          ),
          past: PluralForms(
            other: 'před {0} měsíci',
            one: 'před {0} měsícem',
            many: 'před {0} měsíce',
          ),
          previous: 'minulý měsíc',
          current: 'tento měsíc',
          next: 'příští měsíc',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'za {0} měs.'),
          past: PluralForms(other: 'před {0} měs.'),
          previous: 'minulý měs.',
          current: 'tento měs.',
          next: 'příští měs.',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'za {0} čtvrtletí'),
          past: PluralForms(
            other: 'před {0} čtvrtletími',
            one: 'před {0} čtvrtletím',
            many: 'před {0} čtvrtletí',
          ),
          previous: 'minulé čtvrtletí',
          current: 'toto čtvrtletí',
          next: 'příští čtvrtletí',
        ),
        short: RelativeUnit(
          future: _f139,
          past: _f140,
          previous: 'minulé čtvrtletí',
          current: 'toto čtvrtletí',
          next: 'příští čtvrtletí',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'za {0} let',
            one: 'za {0} rok',
            few: 'za {0} roky',
            many: 'za {0} roku',
          ),
          past: PluralForms(
            other: 'před {0} lety',
            one: 'před {0} rokem',
            many: 'před {0} roku',
          ),
          previous: 'minulý rok',
          current: 'tento rok',
          next: 'příští rok',
        ),
        short: RelativeUnit(
          future: PluralForms(
            other: 'za {0} l.',
            one: 'za {0} r.',
            few: 'za {0} r.',
            many: 'za {0} r.',
          ),
          past: PluralForms(
            other: 'před {0} l.',
            one: 'před {0} r.',
            few: 'před {0} r.',
            many: 'před {0} r.',
          ),
          previous: 'minulý rok',
          current: 'tento rok',
          next: 'příští rok',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(
          other: '{0} sekund',
          one: '{0} sekunda',
          few: '{0} sekundy',
          many: '{0} sekundy',
        ),
        short: _f141,
      ),
      minute: ByStyle(
        long: PluralForms(
          other: '{0} minut',
          one: '{0} minuta',
          few: '{0} minuty',
          many: '{0} minuty',
        ),
        short: _f142,
        narrow: _f18,
      ),
      hour: ByStyle(
        long: PluralForms(
          other: '{0} hodin',
          one: '{0} hodina',
          few: '{0} hodiny',
          many: '{0} hodiny',
        ),
        short: _f143,
      ),
      day: ByStyle(
        long: PluralForms(
          other: '{0} dnů',
          one: '{0} den',
          few: '{0} dny',
          many: '{0} dne',
        ),
        narrow: _f3,
      ),
      week: ByStyle(
        long: PluralForms(
          other: '{0} týdnů',
          one: '{0} týden',
          few: '{0} týdny',
          many: '{0} týdne',
        ),
        short: PluralForms(other: '{0} týd.'),
        narrow: _f247,
      ),
      month: ByStyle(
        long: PluralForms(
          other: '{0} měsíců',
          one: '{0} měsíc',
          few: '{0} měsíce',
          many: '{0} měsíce',
        ),
        short: PluralForms(other: '{0} měs.'),
        narrow: _f162,
      ),
      year: ByStyle(
        long: PluralForms(
          other: '{0} let',
          one: '{0} rok',
          few: '{0} roky',
          many: '{0} roku',
        ),
        narrow: PluralForms(
          other: '{0} l.',
          one: '{0} r.',
          few: '{0} r.',
          many: '{0} r.',
        ),
      ),
      byte: ByStyle(
        long: PluralForms(
          other: '{0} bajtů',
          one: '{0} bajt',
          few: '{0} bajty',
          many: '{0} bajtu',
        ),
        short: _f6,
      ),
      kilobyte: ByStyle(
        long: PluralForms(
          other: '{0} kilobajtů',
          one: '{0} kilobajt',
          few: '{0} kilobajty',
          many: '{0} kilobajtu',
        ),
        short: _f7,
      ),
      megabyte: ByStyle(
        long: PluralForms(
          other: '{0} megabajtů',
          one: '{0} megabajt',
          few: '{0} megabajty',
          many: '{0} megabajtu',
        ),
        short: _f9,
      ),
      gigabyte: ByStyle(
        long: PluralForms(
          other: '{0} gigabajtů',
          one: '{0} gigabajt',
          few: '{0} gigabajty',
          many: '{0} gigabajtu',
        ),
        short: _f11,
      ),
      terabyte: ByStyle(
        long: PluralForms(
          other: '{0} terabajtů',
          one: '{0} terabajt',
          few: '{0} terabajty',
          many: '{0} terabajtu',
        ),
        short: _f13,
      ),
      petabyte: ByStyle(
        long: PluralForms(
          other: '{0} petabajtů',
          one: '{0} petabajt',
          few: '{0} petabajty',
          many: '{0} petabajtu',
        ),
        short: _f15,
      ),
      meter: ByStyle(
        long: PluralForms(
          other: '{0} metrů',
          one: '{0} metr',
          few: '{0} metry',
          many: '{0} metru',
        ),
        short: _f18,
      ),
      kilometer: ByStyle(
        long: PluralForms(
          other: '{0} kilometrů',
          one: '{0} kilometr',
          few: '{0} kilometry',
          many: '{0} kilometru',
        ),
        short: _f20,
      ),
      foot: ByStyle(
        long: PluralForms(
          other: '{0} stop',
          one: '{0} stopa',
          few: '{0} stopy',
          many: '{0} stopy',
        ),
        short: _f72,
        narrow: _f170,
      ),
      mile: ByStyle(
        long: PluralForms(
          other: '{0} mil',
          one: '{0} míle',
          few: '{0} míle',
          many: '{0} míle',
        ),
        short: _f122,
      ),
      gram: ByStyle(
        long: PluralForms(
          other: '{0} gramů',
          one: '{0} gram',
          few: '{0} gramy',
          many: '{0} gramu',
        ),
        short: _f23,
      ),
      kilogram: ByStyle(
        long: PluralForms(
          other: '{0} kilogramů',
          one: '{0} kilogram',
          few: '{0} kilogramy',
          many: '{0} kilogramu',
        ),
        short: _f25,
      ),
      ounce: ByStyle(
        long: PluralForms(
          other: '{0} uncí',
          one: '{0} unce',
          few: '{0} unce',
          many: '{0} unce',
        ),
        short: _f75,
      ),
      pound: ByStyle(
        long: PluralForms(
          other: '{0} liber',
          one: '{0} libra',
          few: '{0} libry',
          many: '{0} libry',
        ),
        short: _f77,
      ),
      celsius: ByStyle(
        long: PluralForms(
          other: '{0} stupňů Celsia',
          one: '{0} stupeň Celsia',
          few: '{0} stupně Celsia',
          many: '{0} stupně Celsia',
        ),
        short: _f27,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} stupňů Fahrenheita',
          one: '{0} stupeň Fahrenheita',
          few: '{0} stupně Fahrenheita',
          many: '{0} stupně Fahrenheita',
        ),
        short: _f28,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} kilometrů za hodinu',
          one: '{0} kilometr za hodinu',
          few: '{0} kilometry za hodinu',
          many: '{0} kilometru za hodinu',
        ),
        short: _f31,
      ),
      milePerHour: ByStyle(
        long: PluralForms(
          other: '{0} mil za hodinu',
          one: '{0} míle za hodinu',
          few: '{0} míle za hodinu',
          many: '{0} míle za hodinu',
        ),
        short: _f148,
      ),
      milliliter: ByStyle(
        long: PluralForms(
          other: '{0} mililitrů',
          one: '{0} mililitr',
          few: '{0} mililitry',
          many: '{0} mililitru',
        ),
        short: _f34,
      ),
      liter: ByStyle(
        long: PluralForms(
          other: '{0} litrů',
          one: '{0} litr',
          few: '{0} litry',
          many: '{0} litru',
        ),
        short: _f36,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(
          other: '{0} metrů krychlových',
          one: '{0} metr krychlový',
          few: '{0} metry krychlové',
          many: '{0} metru krychlového',
        ),
        short: _f37,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(
          other: '{0} dutých uncí',
          one: '{0} dutá unce',
          few: '{0} duté unce',
          many: '{0} duté unce',
        ),
        short: _f46,
      ),
      gallon: ByStyle(
        long: PluralForms(
          other: '{0} galonů',
          one: '{0} galon',
          few: '{0} galony',
          many: '{0} galonu',
        ),
        short: _f154,
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} britských dutých uncí',
          one: '{0} britská dutá unce',
          few: '{0} britské duté unce',
          many: '{0} britské duté unce',
        ),
        short: _f47,
        narrow: _f248,
      ),
      gallonImperial: ByStyle(
        long: PluralForms(
          other: '{0} britských galonů',
          one: '{0} britský galon',
          few: '{0} britské galony',
          many: '{0} britského galonu',
        ),
        short: _f48,
        narrow: _f249,
      ),
      squareMeter: ByStyle(
        long: PluralForms(
          other: '{0} metrů čtverečních',
          one: '{0} metr čtvereční',
          few: '{0} metry čtvereční',
          many: '{0} metru čtverečního',
        ),
        short: _f38,
      ),
      hectare: ByStyle(
        long: PluralForms(
          other: '{0} hektarů',
          one: '{0} hektar',
          few: '{0} hektary',
          many: '{0} hektaru',
        ),
        short: _f39,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} kilometrů čtverečních',
          one: '{0} kilometr čtvereční',
          few: '{0} kilometry čtvereční',
          many: '{0} kilometru čtverečního',
        ),
        short: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(
          other: '{0} stop čtverečních',
          one: '{0} stopa čtvereční',
          few: '{0} stopy čtvereční',
          many: '{0} stopy čtvereční',
        ),
        short: _f89,
      ),
      acre: ByStyle(
        long: PluralForms(
          other: '{0} akrů',
          one: '{0} akr',
          few: '{0} akry',
          many: '{0} akru',
        ),
        short: _f149,
      ),
      squareMile: ByStyle(
        long: PluralForms(
          other: '{0} mil čtverečních',
          one: '{0} míle čtvereční',
          few: '{0} míle čtvereční',
          many: '{0} míle čtvereční',
        ),
        short: _f128,
      ),
    ),
    unitLists: ByStyle(
      long: ListPattern(
        two: '{0} a\u{A0}{1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0} a\u{A0}{1}',
      ),
      short: ListPattern(
        two: '{0}, {1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0} a\u{A0}{1}',
      ),
      narrow: _l1,
    ),
    pluralRule: _plural8,
  ),
  'cy': CldrLocaleData(
    locale: 'cy',
    source: 'cy',
    region: 'GB',
    relative: RelativeTimeData(
      second: ByStyle(
        long: _r5,
        short: RelativeUnit(
          future: PluralForms(
            other: 'ymhen {0} eil.',
            zero: 'ymhen {0} eiliad',
            two: 'ymhen {0} eiliad',
            few: 'ymhen {0} eiliad',
            many: 'ymhen {0} eiliad',
          ),
          past: PluralForms(
            other: '{0} eil. yn ôl',
            zero: '{0} eiliad yn ôl',
            two: '{0} eiliad yn ôl',
            few: '{0} eiliad yn ôl',
            many: '{0} eiliad yn ôl',
          ),
          current: 'nawr',
        ),
        narrow: _r5,
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ymhen {0} munud'),
          past: PluralForms(other: '{0} munud yn ôl'),
          current: 'y funud hon',
        ),
        short: RelativeUnit(
          future: PluralForms(
            other: 'ymhen {0} mun.',
            zero: 'ymhen {0} munud',
            two: 'ymhen {0} fun.',
            few: 'ymhen {0} munud',
            many: 'ymhen {0} munud',
          ),
          past: PluralForms(
            other: '{0} mun. yn ôl',
            zero: '{0} munud yn ôl',
            two: '{0} funud yn ôl',
            few: '{0} munud yn ôl',
            many: '{0} munud yn ôl',
          ),
          current: 'y funud hon',
        ),
        narrow: RelativeUnit(
          future: PluralForms(
            other: 'ymhen {0} mun.',
            zero: 'ymhen {0} munud',
            few: 'ymhen {0} munud',
            many: 'ymhen {0} munud',
          ),
          past: PluralForms(
            other: '{0} mun. yn ôl',
            zero: '{0} munud yn ôl',
            many: '{0} munud yn ôl',
          ),
          current: 'y funud hon',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(future: _f250, past: _f251, current: 'yr awr hon'),
        short: RelativeUnit(
          future: _f250,
          past: PluralForms(other: '{0} awr yn ôl', one: 'awr yn ôl'),
          current: 'yr awr hon',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'ymhen {0} awr'),
          past: _f251,
          current: 'yr awr hon',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'ymhen {0} diwrnod',
            one: 'ymhen diwrnod',
            two: 'ymhen deuddydd',
          ),
          past: _f252,
          beforePrevious: 'echdoe',
          previous: 'ddoe',
          current: 'heddiw',
          next: 'yfory',
          afterNext: 'drennydd',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'ymhen {0} diwrnod'),
          past: _f252,
          beforePrevious: 'echdoe',
          previous: 'ddoe',
          current: 'heddiw',
          next: 'yfory',
          afterNext: 'drennydd',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'ymhen {0} wythnos',
            one: 'ymhen wythnos',
            two: 'ymhen pythefnos',
          ),
          past: PluralForms(other: '{0} wythnos yn ôl'),
          previous: 'wythnos ddiwethaf',
          current: 'yr wythnos hon',
          next: 'wythnos nesaf',
        ),
        short: RelativeUnit(
          future: PluralForms(
            other: 'ymhen {0} ws.',
            zero: 'ymhen {0} wythnos',
            one: 'ymhen ws.',
            two: 'ymhen pythefnos',
            few: 'ymhen {0} wythnos',
            many: 'ymhen {0} wythnos',
          ),
          past: PluralForms(
            other: '{0} ws yn ôl.',
            zero: '{0} wythnos yn ôl',
            one: '{0} ws. yn ôl',
            two: 'pythefnos yn ôl',
            few: '{0} wythnos yn ôl',
            many: '{0} wythnos yn ôl',
          ),
          previous: 'ws. ddiwethaf',
          current: 'yr ws. hon',
          next: 'ws. nesaf',
        ),
        narrow: RelativeUnit(
          future: PluralForms(
            other: 'ymhen {0} ws.',
            zero: 'ymhen {0} wythnos',
            two: 'ymhen {0} wythnos',
            few: 'ymhen {0} wythnos',
            many: 'ymhen {0} wythnos',
          ),
          past: PluralForms(
            other: '{0} ws. yn ôl',
            zero: '{0} wythnos yn ôl',
            two: 'pythefnos yn ôl',
            few: '{0} wythnos yn ôl',
            many: '{0} wythnos yn ôl',
          ),
          previous: 'ws. ddiwethaf',
          current: 'yr ws. hon',
          next: 'ws. nesaf',
        ),
      ),
      month: ByStyle(
        long: _r6,
        short: RelativeUnit(
          future: _f253,
          past: PluralForms(other: '{0} mis yn ôl', two: 'deufis yn ôl'),
          previous: 'mis diwethaf',
          current: 'y mis hwn',
          next: 'mis nesaf',
        ),
        narrow: _r6,
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ymhen {0} chwarter'),
          past: PluralForms(
            other: '{0} o chwarteri yn ôl',
            one: '{0} chwarter yn ôl',
            two: '{0} chwarter yn ôl',
            few: '{0} chwarter yn ôl',
            many: '{0} chwarter yn ôl',
          ),
          previous: 'chwarter olaf',
          current: 'chwarter hwn',
          next: 'chwarter nesaf',
        ),
        short: RelativeUnit(
          future: PluralForms(
            other: 'ymhen {0} chw.',
            zero: 'ymhen {0} chwarter',
            two: 'ymhen {0} chwarter',
            few: 'ymhen {0} chwarter',
            many: 'ymhen {0} chwarter',
          ),
          past: PluralForms(
            other: '{0} chw. yn ôl',
            zero: '{0} o chwarteri yn ôl',
            two: '{0} chwarter yn ôl',
            few: '{0} chwarter yn ôl',
            many: '{0} chwarter yn ôl',
          ),
          previous: 'chwarter olaf',
          current: 'chwarter hwn',
          next: 'chwarter nesaf',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'ymhen {0} mlynedd',
            zero: 'ymhen {0} o flynyddoedd',
            one: 'ymhen blwyddyn',
            two: 'ymhen {0} flynedd',
            few: 'ymhen {0} blynedd',
            many: 'ymhen {0} blynedd',
          ),
          past: _f254,
          previous: 'llynedd',
          current: 'eleni',
          next: 'blwyddyn nesaf',
        ),
        short: RelativeUnit(
          future: PluralForms(
            other: 'ymhen {0} o flynyddoedd',
            one: 'ymhen blwyddyn',
            two: 'ymhen {0} flynedd',
            few: 'ymhen {0} blynedd',
            many: 'ymhen {0} blynedd',
          ),
          past: PluralForms(
            other: '{0} o flynyddoedd yn ôl',
            one: '{0} bl. yn ôl',
            two: '{0} flynedd yn ôl',
          ),
          previous: 'llynedd',
          current: 'eleni',
          next: 'blwyddyn nesaf',
        ),
        narrow: RelativeUnit(
          future: PluralForms(
            other: 'ymhen {0} o flynyddoedd',
            one: 'ymhen bl.',
            two: 'ymhen {0} flynedd',
            few: 'ymhen {0} blynedd',
            many: 'ymhen {0} blynedd',
          ),
          past: _f254,
          previous: 'llynedd',
          current: 'eleni',
          next: 'bl. nesaf',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} eiliad'),
        short: PluralForms(other: '{0} eil'),
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} munud', two: '{0} funud'),
        short: PluralForms(other: '{0} mun'),
        narrow: PluralForms(other: '{0}mun'),
      ),
      hour: ByStyle(long: PluralForms(other: '{0} awr')),
      day: ByStyle(
        long: PluralForms(other: '{0} diwrnod', two: '{0} ddiwrnod'),
        narrow: _f161,
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} wythnos'),
        short: PluralForms(other: '{0} ws'),
        narrow: PluralForms(
          other: '{0}w',
          zero: '{0} ws',
          two: '{0} ws',
          few: '{0} ws',
          many: '{0} ws',
        ),
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} mis', two: '{0} fis'),
        narrow: _f163,
      ),
      year: ByStyle(
        long: PluralForms(
          other: '{0} mlynedd',
          one: '{0} flwyddyn',
          two: '{0} flynedd',
          few: '{0} blynedd',
          many: '{0} blynedd',
        ),
        short: _f255,
        narrow: PluralForms(other: '{0}bl'),
      ),
      byte: ByStyle(
        long: PluralForms(other: '{0} beit', two: '{0} feit'),
        narrow: PluralForms(
          other: '{0}B',
          zero: '{0} beit',
          two: '{0} feit',
          few: '{0} beit',
          many: '{0} beit',
        ),
      ),
      kilobyte: ByStyle(
        long: PluralForms(
          other: '{0} cilobeit',
          zero: '{0} kB',
          two: '{0} kB',
          few: '{0} kB',
          many: '{0} kB',
        ),
        short: _f7,
        narrow: PluralForms(
          other: '{0}kB',
          zero: '{0} kB',
          two: '{0} kB',
          few: '{0} kB',
          many: '{0} kB',
        ),
      ),
      megabyte: ByStyle(
        long: PluralForms(
          other: '{0} megabeit',
          zero: '{0} MB',
          two: '{0} MB',
          few: '{0} MB',
          many: '{0} MB',
        ),
        short: _f9,
        narrow: PluralForms(
          other: '{0}MB',
          zero: '{0} MB',
          two: '{0} MB',
          few: '{0} MB',
          many: '{0} MB',
        ),
      ),
      gigabyte: ByStyle(
        long: PluralForms(
          other: '{0} gigabeit',
          zero: '{0} GB',
          two: '{0} GB',
          few: '{0} GB',
          many: '{0} GB',
        ),
        short: _f11,
        narrow: _f12,
      ),
      terabyte: ByStyle(
        long: PluralForms(
          other: '{0} terabeit',
          zero: '{0} TB',
          two: '{0} TB',
          few: '{0} TB',
          many: '{0} TB',
        ),
        short: _f13,
        narrow: _f14,
      ),
      petabyte: ByStyle(
        long: PluralForms(
          other: '{0} petabyte',
          zero: '{0} PB',
          two: '{0} PB',
          few: '{0} PB',
          many: '{0} PB',
        ),
        short: _f15,
      ),
      meter: ByStyle(
        long: PluralForms(
          other: '{0} metr',
          zero: '{0} m',
          two: '{0} m',
          few: '{0} m',
          many: '{0} m',
        ),
        short: _f18,
        narrow: _f163,
      ),
      kilometer: ByStyle(
        long: PluralForms(
          other: '{0} cilometr',
          zero: '{0} km',
          two: '{0} km',
          few: '{0} km',
          many: '{0} km',
        ),
        short: _f20,
        narrow: _f169,
      ),
      foot: ByStyle(
        long: PluralForms(
          other: '{0} troedfedd',
          one: '{0} droedfedd',
          two: '{0} droedfedd',
          many: '{0} throedfedd',
        ),
        short: _f170,
      ),
      mile: ByStyle(
        long: PluralForms(
          other: '{0} milltir',
          zero: '{0} mi',
          one: '{0} filltir',
          two: '{0} filltir',
        ),
        short: _f122,
        narrow: _f171,
      ),
      gram: ByStyle(
        long: PluralForms(
          other: '{0} gram',
          zero: '{0} g',
          two: '{0} g',
          few: '{0} g',
          many: '{0} g',
        ),
        short: _f23,
        narrow: _f172,
      ),
      kilogram: ByStyle(
        long: PluralForms(
          other: '{0} cilogram',
          zero: '{0} kg',
          two: '{0} kg',
          few: '{0} kg',
          many: '{0} kg',
        ),
        short: _f25,
        narrow: PluralForms(
          other: '{0}kg',
          zero: '{0} kg',
          one: '{0} kg',
          two: '{0} kg',
          few: '{0} kg',
          many: '{0} kg',
        ),
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} owns'),
        narrow: PluralForms(other: '{0}owns'),
      ),
      pound: ByStyle(
        long: PluralForms(
          other: '{0} pwys',
          two: '{0} bwys',
          few: '{0} phwys',
          many: '{0} phwys',
        ),
        narrow: PluralForms(
          other: '{0}pwys',
          two: '{0}bwys',
          few: '{0}phwys',
          many: '{0}phwys',
        ),
      ),
      celsius: ByStyle(
        long: PluralForms(
          other: '{0} gradd Celsius',
          one: '{0} radd Celsius',
          two: '{0}°C',
          few: '{0}°C',
          many: '{0}°C',
        ),
        short: _f78,
        narrow: PluralForms(other: '{0}°C', zero: '{0}°'),
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} gradd Fahrenheit',
          zero: '{0}°F',
          one: '{0} radd Fahrenheit',
          two: '{0}°F',
          few: '{0}°F',
          many: '{0}°F',
        ),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} cilometr yr awr',
          two: '{0} gilometr yr awr',
          few: '{0} chilometr yr awr',
          many: '{0} chilometr yr awr',
        ),
        short: _f31,
        narrow: _f176,
      ),
      milePerHour: ByStyle(
        long: PluralForms(
          other: '{0} milltir yr awr',
          one: '{0} filltir yr awr',
          two: '{0} filltir yr awr',
        ),
        short: PluralForms(other: '{0} m.y.a.'),
        narrow: PluralForms(other: '{0}m.y.a.'),
      ),
      milliliter: ByStyle(
        long: PluralForms(
          other: '{0} mililitr',
          zero: '{0} mL',
          two: '{0} mL',
          few: '{0} mL',
          many: '{0} mL',
        ),
        short: _f82,
        narrow: _f241,
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} litr', few: '{0} L', many: '{0} L'),
        short: _f242,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(
          other: '{0} metr ciwbig',
          zero: '{0} m³',
          two: '{0} m³',
          few: '{0} m³',
          many: '{0} m³',
        ),
        short: _f37,
        narrow: _f180,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} owns hylifol'),
        short: _f46,
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0} galwyn', two: '{0} alwyn'),
        short: _f154,
        narrow: _f182,
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} owns hylifol Imp.',
          zero: '{0} fl oz Imp.',
          two: '{0} fl oz Imp.',
          few: '{0} fl oz Imp.',
          many: '{0} fl oz Imp.',
        ),
        short: _f47,
        narrow: PluralForms(
          other: '{0}fl oz Im',
          zero: '{0} fl oz Imp.',
          two: '{0} fl oz Imp.',
          few: '{0} fl oz Imp.',
          many: '{0} fl oz Imp.',
        ),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} galwyn Imp.'),
        short: _f48,
        narrow: PluralForms(
          other: '{0}gal-Im',
          zero: '{0} gal Imp.',
          two: '{0} gal Imp.',
          few: '{0} gal Imp.',
          many: '{0} gal Imp.',
        ),
      ),
      squareMeter: ByStyle(
        long: PluralForms(
          other: '{0} metr sgwâr',
          zero: '{0} m²',
          two: '{0} m²',
          few: '{0} m²',
          many: '{0} m²',
        ),
        short: _f38,
        narrow: _f185,
      ),
      hectare: ByStyle(
        long: PluralForms(
          other: '{0} hectar',
          zero: '{0} ha',
          two: '{0} ha',
          few: '{0} ha',
          many: '{0} ha',
        ),
        short: _f39,
        narrow: _f186,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} cilometr sgwâr',
          zero: '{0} km²',
          one: '{0} km²',
          two: '{0} km²',
          few: '{0} km²',
          many: '{0} km²',
        ),
        short: _f40,
        narrow: _f187,
      ),
      squareFoot: ByStyle(
        long: PluralForms(
          other: '{0} troedfedd sgwâr',
          one: '{0} droedfedd sgwâr',
          two: '{0} droedfedd sgwâr',
          many: '{0} throedfedd sgwâr',
        ),
        short: _f256,
        narrow: _f188,
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} erw'),
        narrow: PluralForms(other: '{0}erw'),
      ),
      squareMile: ByStyle(
        long: PluralForms(
          other: '{0} milltir sgwâr',
          one: '{0} filltir sgwâr',
          two: '{0} filltir sgwâr',
        ),
        short: _f128,
        narrow: _f189,
      ),
    ),
    unitLists: _s23,
    pluralRule: _plural9,
  ),
  'da': CldrLocaleData(
    locale: 'da',
    source: 'da',
    region: 'DK',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(future: _f257, past: _f258, current: 'nu'),
        short: RelativeUnit(
          future: PluralForms(other: 'om {0} sek.'),
          past: PluralForms(other: '{0} sek. siden'),
          current: 'nu',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'om {0} minutter', one: 'om {0} minut'),
          past: PluralForms(
            other: 'for {0} minutter siden',
            one: 'for {0} minut siden',
          ),
          current: 'dette minut',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'om {0} min.'),
          past: PluralForms(other: '{0} min. siden'),
          current: 'dette minut',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(future: _f259, past: _f260, current: 'denne time'),
        short: RelativeUnit(
          future: _f259,
          past: PluralForms(other: '{0} timer siden', one: '{0} time siden'),
          current: 'denne time',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: _f261,
          past: PluralForms(
            other: 'for {0} dage siden',
            one: 'for {0} dag siden',
          ),
          beforePrevious: 'i forgårs',
          previous: 'i går',
          current: 'i dag',
          next: 'i morgen',
          afterNext: 'i overmorgen',
        ),
        short: RelativeUnit(
          future: _f261,
          past: PluralForms(other: '{0} dage siden', one: '{0} dag siden'),
          beforePrevious: 'i forgårs',
          previous: 'i går',
          current: 'i dag',
          next: 'i morgen',
          afterNext: 'i overmorgen',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: _f262,
          past: PluralForms(
            other: 'for {0} uger siden',
            one: 'for {0} uge siden',
          ),
          previous: 'sidste uge',
          current: 'denne uge',
          next: 'næste uge',
        ),
        short: RelativeUnit(
          future: _f262,
          past: PluralForms(other: '{0} uger siden', one: '{0} uge siden'),
          previous: 'sidste uge',
          current: 'denne uge',
          next: 'næste uge',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: _f263,
          past: _f264,
          previous: 'sidste måned',
          current: 'denne måned',
          next: 'næste måned',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'om {0} mdr.', one: 'om {0} md.'),
          past: PluralForms(other: '{0} mdr. siden', one: '{0} md. siden'),
          previous: 'sidste md.',
          current: 'denne md.',
          next: 'næste md.',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: _f265,
          past: _f266,
          previous: 'sidste kvartal',
          current: 'dette kvartal',
          next: 'næste kvartal',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'om {0} kvt.'),
          past: PluralForms(other: '{0} kvt. siden'),
          previous: 'sidste kvt.',
          current: 'dette kvt.',
          next: 'næste kvt.',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: _f267,
          past: _f268,
          previous: 'sidste år',
          current: 'i år',
          next: 'næste år',
        ),
        short: RelativeUnit(
          future: _f267,
          past: PluralForms(other: '{0} år siden'),
          previous: 'sidste år',
          current: 'i år',
          next: 'næste år',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(long: _f269, short: _f204, narrow: _f141),
      minute: ByStyle(
        long: PluralForms(other: '{0} minutter', one: '{0} minut'),
        short: _f0,
        narrow: _f18,
      ),
      hour: ByStyle(long: _f270, short: _f247, narrow: _f271),
      day: ByStyle(
        long: PluralForms(other: '{0} dage', one: '{0} dag'),
        narrow: _f144,
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} uger', one: '{0} uge'),
        narrow: _f272,
      ),
      month: ByStyle(
        long: _f273,
        short: PluralForms(other: '{0} mdr.', one: '{0} md.'),
        narrow: _f18,
      ),
      year: ByStyle(long: _f274),
      byte: _s101,
      kilobyte: _s102,
      megabyte: _s103,
      gigabyte: _s104,
      terabyte: _s105,
      petabyte: _s106,
      meter: _s0,
      kilometer: _s1,
      foot: ByStyle(long: PluralForms(other: '{0} fod')),
      mile: ByStyle(long: _f275, short: _f122),
      gram: _s108,
      kilogram: _s109,
      ounce: ByStyle(long: _f276, short: _f75),
      pound: ByStyle(long: _f277, short: _f77, narrow: _f277),
      celsius: ByStyle(long: _f278, short: _f78),
      fahrenheit: ByStyle(long: _f279, short: _f79),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} kilometer i timen'),
        short: PluralForms(other: '{0} km/t.'),
        narrow: _f280,
      ),
      milePerHour: ByStyle(
        long: PluralForms(
          other: '{0} engelske mil i timen',
          one: '{0} engelsk mil i timen',
        ),
        short: _f123,
      ),
      milliliter: _s2,
      liter: _s3,
      cubicMeter: _s110,
      fluidOunce: ByStyle(
        long: PluralForms(
          other: '{0} engelske fluid ounces',
          one: '{0} engelsk fluid ounce',
        ),
        short: _f46,
      ),
      gallon: ByStyle(long: _f281, short: _f154),
      fluidOunceImperial: _s111,
      gallonImperial: ByStyle(
        long: PluralForms(
          other: '{0} engelske gallons',
          one: '{0} engelsk gallon',
        ),
        short: PluralForms(other: '{0} eng. gal'),
      ),
      squareMeter: _s112,
      hectare: _s113,
      squareKilometer: _s114,
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} kvadratfod'),
        narrow: PluralForms(other: '{0} fod²'),
      ),
      acre: _s115,
      squareMile: ByStyle(
        long: PluralForms(
          other: '{0} kvadrat-engelske mil',
          one: '{0} kvadrat-engelsk mil',
        ),
        short: _f128,
      ),
    ),
    unitLists: ByStyle(long: _l4),
    pluralRule: _plural10,
  ),
  'de': CldrLocaleData(
    locale: 'de',
    source: 'de',
    region: 'DE',
    relative: _t1,
    units: _d2,
    unitLists: _s152,
    pluralRule: _plural11,
  ),
  'de_AT': CldrLocaleData(
    locale: 'de_AT',
    source: 'de-AT',
    region: 'AT',
    relative: _t1,
    units: _d2,
    unitLists: _s152,
    pluralRule: _plural11,
  ),
  'de_CH': CldrLocaleData(
    locale: 'de_CH',
    source: 'de-CH',
    region: 'CH',
    relative: _t1,
    units: UnitData(
      second: _s116,
      minute: _s117,
      hour: _s118,
      day: _s119,
      week: _s120,
      month: _s121,
      year: _s122,
      byte: _s123,
      kilobyte: _s124,
      megabyte: _s125,
      gigabyte: _s126,
      terabyte: _s127,
      petabyte: _s128,
      meter: _s129,
      kilometer: _s130,
      foot: ByStyle(
        long: PluralForms(other: '{0} Fuss'),
        short: _f72,
      ),
      mile: _s131,
      gram: _s132,
      kilogram: _s133,
      ounce: _s134,
      pound: _s135,
      celsius: _s136,
      fahrenheit: _s137,
      kilometerPerHour: _s138,
      milePerHour: _s139,
      milliliter: _s140,
      liter: _s141,
      cubicMeter: _s142,
      fluidOunce: _s143,
      gallon: _s144,
      fluidOunceImperial: _s145,
      gallonImperial: _s146,
      squareMeter: _s147,
      hectare: _s148,
      squareKilometer: _s149,
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} Quadratfuss'),
        short: _f89,
      ),
      acre: _s150,
      squareMile: _s151,
    ),
    unitLists: _s152,
    pluralRule: _plural11,
  ),
  'el': CldrLocaleData(
    locale: 'el',
    source: 'el',
    region: 'GR',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'σε {0} δευτερόλεπτα',
            one: 'σε {0} δευτερόλεπτο',
          ),
          past: PluralForms(
            other: 'πριν από {0} δευτερόλεπτα',
            one: 'πριν από {0} δευτερόλεπτο',
          ),
          current: 'τώρα',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'σε {0} δευτ.'),
          past: PluralForms(other: 'πριν από {0} δευτ.'),
          current: 'τώρα',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'σε {0} δ.'),
          past: PluralForms(other: '{0} δ. πριν'),
          current: 'τώρα',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'σε {0} λεπτά', one: 'σε {0} λεπτό'),
          past: PluralForms(
            other: 'πριν από {0} λεπτά',
            one: 'πριν από {0} λεπτό',
          ),
          current: 'τρέχον λεπτό',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'σε {0} λεπ.'),
          past: PluralForms(other: 'πριν από {0} λεπ.'),
          current: 'τρέχον λεπτό',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'σε {0} λ.'),
          past: PluralForms(other: '{0} λ. πριν'),
          current: 'τρέχον λεπτό',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'σε {0} ώρες', one: 'σε {0} ώρα'),
          past: PluralForms(
            other: 'πριν από {0} ώρες',
            one: 'πριν από {0} ώρα',
          ),
          current: 'τρέχουσα ώρα',
        ),
        short: RelativeUnit(
          future: _f284,
          past: PluralForms(other: 'πριν από {0} ώ.'),
          current: 'τρέχουσα ώρα',
        ),
        narrow: RelativeUnit(
          future: _f284,
          past: PluralForms(other: '{0} ώ. πριν'),
          current: 'τρέχουσα ώρα',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'σε {0} ημέρες', one: 'σε {0} ημέρα'),
          past: PluralForms(
            other: 'πριν από {0} ημέρες',
            one: 'πριν από {0} ημέρα',
          ),
          beforePrevious: 'προχθές',
          previous: 'χθες',
          current: 'σήμερα',
          next: 'αύριο',
          afterNext: 'μεθαύριο',
        ),
        short: RelativeUnit(
          future: _f285,
          past: PluralForms(other: 'πριν από {0} ημ.'),
          beforePrevious: 'προχθές',
          previous: 'χθες',
          current: 'σήμερα',
          next: 'αύριο',
          afterNext: 'μεθαύριο',
        ),
        narrow: RelativeUnit(
          future: _f285,
          past: PluralForms(other: '{0} ημ. πριν'),
          beforePrevious: 'προχθές',
          previous: 'χθες',
          current: 'σήμερα',
          next: 'αύριο',
          afterNext: 'μεθαύριο',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'σε {0} εβδομάδες',
            one: 'σε {0} εβδομάδα',
          ),
          past: PluralForms(
            other: 'πριν από {0} εβδομάδες',
            one: 'πριν από {0} εβδομάδα',
          ),
          previous: 'προηγούμενη εβδομάδα',
          current: 'τρέχουσα εβδομάδα',
          next: 'επόμενη εβδομάδα',
        ),
        short: RelativeUnit(
          future: _f286,
          past: PluralForms(other: 'πριν από {0} εβδ.'),
          previous: 'προηγ. εβδομάδα',
          current: 'τρέχ. εβδομάδα',
          next: 'επόμ. εβδομάδα',
        ),
        narrow: RelativeUnit(
          future: _f286,
          past: PluralForms(other: '{0} εβδ. πριν'),
          previous: 'προηγ. εβδ.',
          current: 'τρέχ. εβδ.',
          next: 'επόμ. εβδ.',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: _f287,
          past: _f288,
          previous: 'προηγούμενος μήνας',
          current: 'τρέχων μήνας',
          next: 'επόμενος μήνας',
        ),
        short: RelativeUnit(
          future: _f287,
          past: _f288,
          previous: 'προηγ. μήνας',
          current: 'τρέχων μήνας',
          next: 'επόμ. μήνας',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'σε {0} μ.'),
          past: PluralForms(other: '{0} μ. πριν'),
          previous: 'προηγ. μήνας',
          current: 'τρέχ. μήνας',
          next: 'επόμ. μήνας',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'σε {0} τρίμηνα', one: 'σε {0} τρίμηνο'),
          past: PluralForms(
            other: 'πριν από {0} τρίμηνα',
            one: 'πριν από {0} τρίμηνο',
          ),
          previous: 'προηγούμενο τρίμηνο',
          current: 'τρέχον τρίμηνο',
          next: 'επόμενο τρίμηνο',
        ),
        short: RelativeUnit(
          future: _f289,
          past: PluralForms(other: 'πριν από {0} τρίμ.'),
          previous: 'προηγ. τρίμ.',
          current: 'τρέχον τρίμ.',
          next: 'επόμ. τρίμ.',
        ),
        narrow: RelativeUnit(
          future: _f289,
          past: PluralForms(other: '{0} τρίμ. πριν'),
          previous: 'προηγ. τρίμ.',
          current: 'τρέχον τρίμ.',
          next: 'επόμ. τρίμ.',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: _f290,
          past: PluralForms(
            other: 'πριν από {0} έτη',
            one: 'πριν από {0} έτος',
          ),
          previous: 'πέρσι',
          current: 'φέτος',
          next: 'επόμενο έτος',
        ),
        narrow: RelativeUnit(
          future: _f290,
          past: PluralForms(other: '{0} έτη πριν', one: '{0} έτος πριν'),
          previous: 'πέρσι',
          current: 'φέτος',
          next: 'επόμενο έτος',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} δευτερόλεπτα', one: '{0} δευτερόλεπτο'),
        short: PluralForms(other: '{0} δευτ.'),
        narrow: PluralForms(other: '{0} δ'),
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} λεπτά', one: '{0} λεπτό'),
        short: _f291,
        narrow: PluralForms(other: '{0} λ'),
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} ώρες', one: '{0} ώρα'),
        short: PluralForms(other: '{0} ώ.'),
        narrow: PluralForms(other: '{0} ώ'),
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} ημέρες', one: '{0} ημέρα'),
        narrow: PluralForms(other: '{0} η'),
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} εβδομάδες', one: '{0} εβδομάδα'),
        short: PluralForms(other: '{0} εβδ.'),
        narrow: PluralForms(other: '{0} ε'),
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} μήνες', one: '{0} μήνας'),
        short: PluralForms(other: '{0} μήν.'),
        narrow: PluralForms(other: '{0} μ'),
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} έτη', one: '{0} έτος'),
        short: PluralForms(other: '{0} έτ.'),
        narrow: PluralForms(other: '{0} έ'),
      ),
      byte: _s44,
      kilobyte: _s153,
      megabyte: _s154,
      gigabyte: _s155,
      terabyte: _s156,
      petabyte: _s157,
      meter: ByStyle(
        long: PluralForms(other: '{0} μέτρα', one: '{0} μέτρο'),
        short: PluralForms(other: '{0} μ.'),
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} χιλιόμετρα', one: '{0} χιλιόμετρο'),
        short: PluralForms(other: '{0} χλμ.'),
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} πόδια', one: '{0} πόδι'),
        short: PluralForms(other: '{0} πδ'),
        narrow: _f72,
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} μίλια', one: '{0} μίλι'),
        short: PluralForms(other: '{0} μίλ.'),
        narrow: _f122,
      ),
      gram: ByStyle(
        long: PluralForms(other: '{0} γραμμάρια', one: '{0} γραμμάριο'),
        short: PluralForms(other: '{0} γρ.'),
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} χιλιόγραμμα', one: '{0} χιλιόγραμμο'),
        short: PluralForms(other: '{0} κιλά', one: '{0} κιλό'),
        narrow: _f25,
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} ουγγιές', one: '{0} ουγγιά'),
        short: _f75,
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} λίβρες', one: '{0} λίβρα'),
        short: PluralForms(other: '{0} λβ'),
      ),
      celsius: ByStyle(
        long: PluralForms(
          other: '{0} βαθμοί Κελσίου',
          one: '{0} βαθμός Κελσίου',
        ),
        short: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} βαθμοί Φαρενάιτ',
          one: '{0} βαθμός Φαρενάιτ',
        ),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} χιλιόμετρα ανά ώρα',
          one: '{0} χιλιόμετρο ανά ώρα',
        ),
        short: PluralForms(other: '{0} χλμ./ώρα'),
        narrow: PluralForms(other: '{0} χλμ/ώ.'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} μίλια ανά ώρα', one: '{0} μίλι ανά ώρα'),
        short: PluralForms(other: '{0} μίλια/ώρα', one: '{0} μίλι/ώρα'),
        narrow: PluralForms(other: '{0} μίλια/ώ.', one: '{0} μίλι/ώ.'),
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} χιλιοστόλιτρα', one: '{0} χιλιοστόλιτρο'),
        short: _f82,
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} λίτρα', one: '{0} λίτρο'),
        short: PluralForms(other: '{0} λίτ.'),
        narrow: _f291,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} κυβικά μέτρα', one: '{0} κυβικό μέτρο'),
        short: _f37,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} ουγγιές όγκου', one: '{0} ουγγιά όγκου'),
        short: _f46,
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0} γαλόνια', one: '{0} γαλόνι'),
        short: PluralForms(other: '{0} γαλ.'),
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} αγγλοσαξονικές ουγγιές όγκου',
          one: '{0} αγγλοσαξονική ουγγιά όγκου',
        ),
        short: PluralForms(
          other: '{0} αγγλ. ουγγιές όγκου',
          one: '{0} αγγλ. ουγγιά όγκου',
        ),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(
          other: '{0} αγγλοσαξονικά γαλόνια',
          one: '{0} αγγλοσαξονικό γαλόνι',
        ),
        short: PluralForms(
          other: '{0} αγγλοσαξ. γαλόνια',
          one: '{0} αγγλοσαξ. γαλόνι',
        ),
      ),
      squareMeter: ByStyle(
        long: PluralForms(
          other: '{0} τετραγωνικά μέτρα',
          one: '{0} τετραγωνικό μέτρο',
        ),
        short: PluralForms(other: '{0} τ.μ.'),
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} εκτάρια', one: '{0} εκτάριο'),
        short: PluralForms(other: '{0} εκτ.'),
        narrow: _f39,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} τετραγωνικά χιλιόμετρα',
          one: '{0} τετραγωνικό χιλιόμετρο',
        ),
        short: PluralForms(other: '{0} τ.χλμ.'),
        narrow: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(
          other: '{0} τετραγωνικά πόδια',
          one: '{0} τετραγωνικό πόδι',
        ),
        short: PluralForms(other: '{0} τ.πδ'),
      ),
      acre: ByStyle(long: PluralForms(other: '{0} ακρ')),
      squareMile: ByStyle(
        long: PluralForms(
          other: '{0} τετραγωνικά μίλια',
          one: '{0} τετραγωνικό μίλι',
        ),
        short: PluralForms(other: '{0} τ.μίλια', one: '{0} τ.μίλι'),
      ),
    ),
    unitLists: _s7,
    pluralRule: _plural0,
  ),
  'en': CldrLocaleData(
    locale: 'en',
    source: 'en',
    region: 'US',
    relative: _t2,
    units: _d3,
    unitLists: _s7,
    pluralRule: _plural11,
  ),
  'en_AU': CldrLocaleData(
    locale: 'en_AU',
    source: 'en-AU',
    region: 'AU',
    relative: RelativeTimeData(
      second: _s181,
      minute: _s182,
      hour: _s183,
      day: _s184,
      week: _s185,
      month: _s186,
      quarter: _s187,
      year: _s188,
    ),
    units: UnitData(
      second: _s189,
      minute: _s190,
      hour: _s191,
      day: _s159,
      week: _s160,
      month: _s161,
      year: _s162,
      byte: _s163,
      kilobyte: _s164,
      megabyte: _s165,
      gigabyte: _s166,
      terabyte: _s167,
      petabyte: _s168,
      meter: _s192,
      kilometer: _s193,
      foot: _s169,
      mile: _s170,
      gram: _s171,
      kilogram: _s172,
      ounce: _s173,
      pound: _s194,
      celsius: _s174,
      fahrenheit: _s195,
      kilometerPerHour: ByStyle(long: _f313, short: _f31),
      milePerHour: _s175,
      milliliter: _s196,
      liter: _s197,
      cubicMeter: _s198,
      fluidOunce: _s199,
      gallon: ByStyle(long: _f316, short: _f126),
      fluidOunceImperial: _s111,
      gallonImperial: ByStyle(
        long: _f281,
        short: PluralForms(other: '{0} gal.'),
        narrow: PluralForms(other: '{0}gal.'),
      ),
      squareMeter: _s200,
      hectare: _s178,
      squareKilometer: _s201,
      squareFoot: _s179,
      acre: _s115,
      squareMile: _s180,
    ),
    unitLists: _s7,
    pluralRule: _plural11,
  ),
  'en_CA': CldrLocaleData(
    locale: 'en_CA',
    source: 'en-CA',
    region: 'CA',
    relative: RelativeTimeData(
      second: _s181,
      minute: _s182,
      hour: _s183,
      day: _s158,
      week: _s185,
      month: ByStyle(
        long: _r12,
        short: RelativeUnit(
          future: PluralForms(other: 'in {0} mos', one: 'in {0} mo'),
          past: PluralForms(other: '{0} mos ago', one: '{0} mo ago'),
          previous: 'last mo',
          current: 'this mo',
          next: 'next mo',
        ),
      ),
      quarter: _s187,
      year: _s188,
    ),
    units: UnitData(
      second: _s189,
      minute: ByStyle(long: _f299, short: _f312, narrow: _f159),
      hour: _s191,
      day: _s159,
      week: _s160,
      month: ByStyle(
        long: _f303,
        short: PluralForms(other: '{0} mos', one: '{0} mo'),
        narrow: _f163,
      ),
      year: _s162,
      byte: ByStyle(long: _f225, narrow: _f239),
      kilobyte: _s164,
      megabyte: _s165,
      gigabyte: _s166,
      terabyte: _s167,
      petabyte: _s168,
      meter: _s192,
      kilometer: _s193,
      foot: _s169,
      mile: _s170,
      gram: _s171,
      kilogram: _s172,
      ounce: _s173,
      pound: _s194,
      celsius: ByStyle(long: _f306, short: _f27, narrow: _f29),
      fahrenheit: ByStyle(long: _f307, short: _f28, narrow: _f79),
      kilometerPerHour: _s202,
      milePerHour: _s175,
      milliliter: _s196,
      liter: _s197,
      cubicMeter: ByStyle(
        long: _f315,
        short: PluralForms(other: '{0}/cu m'),
        narrow: _f180,
      ),
      fluidOunce: _s199,
      gallon: _s203,
      fluidOunceImperial: _s176,
      gallonImperial: _s177,
      squareMeter: _s200,
      hectare: _s178,
      squareKilometer: _s201,
      squareFoot: _s179,
      acre: _s115,
      squareMile: _s180,
    ),
    unitLists: _s7,
    pluralRule: _plural11,
  ),
  'en_GB': CldrLocaleData(
    locale: 'en_GB',
    source: 'en-GB',
    region: 'GB',
    relative: _t3,
    units: _d4,
    unitLists: _s7,
    pluralRule: _plural11,
  ),
  'en_IE': CldrLocaleData(
    locale: 'en_IE',
    source: 'en-IE',
    region: 'IE',
    relative: _t3,
    units: _d4,
    unitLists: _s7,
    pluralRule: _plural11,
  ),
  'en_IN': CldrLocaleData(
    locale: 'en_IN',
    source: 'en-IN',
    region: 'IN',
    relative: _t3,
    units: UnitData(
      second: _s189,
      minute: _s190,
      hour: _s191,
      day: _s159,
      week: _s160,
      month: _s161,
      year: _s162,
      byte: _s163,
      kilobyte: _s164,
      megabyte: _s165,
      gigabyte: _s166,
      terabyte: _s167,
      petabyte: _s168,
      meter: _s192,
      kilometer: _s193,
      foot: _s169,
      mile: _s170,
      gram: _s171,
      kilogram: _s172,
      ounce: _s173,
      pound: _s194,
      celsius: _s174,
      fahrenheit: _s195,
      kilometerPerHour: ByStyle(long: _f313, short: _f319, narrow: _f153),
      milePerHour: _s175,
      milliliter: _s209,
      liter: _s210,
      cubicMeter: _s198,
      fluidOunce: _s199,
      gallon: _s203,
      fluidOunceImperial: _s176,
      gallonImperial: _s177,
      squareMeter: _s200,
      hectare: _s178,
      squareKilometer: _s201,
      squareFoot: _s179,
      acre: _s115,
      squareMile: _s180,
    ),
    unitLists: _s7,
    pluralRule: _plural11,
  ),
  'en_ISO': CldrLocaleData(
    locale: 'en_ISO',
    source: 'en',
    region: 'US',
    relative: _t2,
    units: _d3,
    unitLists: _s7,
    pluralRule: _plural11,
  ),
  'en_MY': CldrLocaleData(
    locale: 'en_MY',
    source: 'en-MY',
    region: 'MY',
    relative: _t3,
    units: _d4,
    unitLists: _s7,
    pluralRule: _plural11,
  ),
  'en_NZ': CldrLocaleData(
    locale: 'en_NZ',
    source: 'en-NZ',
    region: 'NZ',
    relative: _t3,
    units: _d4,
    unitLists: _s7,
    pluralRule: _plural11,
  ),
  'en_SG': CldrLocaleData(
    locale: 'en_SG',
    source: 'en-SG',
    region: 'SG',
    relative: RelativeTimeData(
      second: _s204,
      minute: _s205,
      hour: _s206,
      day: _s184,
      week: _s207,
      month: ByStyle(
        long: _r12,
        short: RelativeUnit(
          future: PluralForms(other: 'in {0} mth'),
          past: PluralForms(other: '{0} mth ago'),
          previous: 'last mth',
          current: 'this mth',
          next: 'next mth',
        ),
        narrow: _r15,
      ),
      quarter: ByStyle(
        long: _r13,
        short: RelativeUnit(
          future: _f310,
          past: _f311,
          previous: 'last qtr',
          current: 'this qtr',
          next: 'next qtr',
        ),
        narrow: RelativeUnit(
          future: _f317,
          past: _f318,
          previous: 'last qtr',
          current: 'this qtr',
          next: 'next qtr',
        ),
      ),
      year: _s208,
    ),
    units: _d4,
    unitLists: _s7,
    pluralRule: _plural11,
  ),
  'en_US': CldrLocaleData(
    locale: 'en_US',
    source: 'en',
    region: 'US',
    relative: _t2,
    units: _d3,
    unitLists: _s7,
    pluralRule: _plural11,
  ),
  'en_ZA': CldrLocaleData(
    locale: 'en_ZA',
    source: 'en-ZA',
    region: 'ZA',
    relative: _t3,
    units: _d4,
    unitLists: _s7,
    pluralRule: _plural11,
  ),
  'es': CldrLocaleData(
    locale: 'es',
    source: 'es',
    region: 'ES',
    relative: _t4,
    units: _d5,
    unitLists: _s245,
    pluralRule: _plural12,
  ),
  'es_419': CldrLocaleData(
    locale: 'es_419',
    source: 'es-419',
    relative: RelativeTimeData(
      second: _s211,
      minute: _s212,
      hour: _s213,
      day: _s246,
      week: ByStyle(
        long: _r19,
        short: RelativeUnit(
          future: _f331,
          past: _f332,
          previous: 'sem. pas.',
          current: 'esta sem.',
          next: 'próx. sem.',
        ),
      ),
      month: _s214,
      quarter: _s215,
      year: _s216,
    ),
    units: UnitData(
      second: _s217,
      minute: _s218,
      hour: _s219,
      day: ByStyle(
        long: _f345,
        short: PluralForms(other: '{0} dd.', one: '{0} d.'),
        narrow: PluralForms(other: '{0}dd.', one: '{0}d.'),
      ),
      week: _s247,
      month: ByStyle(
        long: _f349,
        short: PluralForms(other: '{0} mm.', one: '{0} m.'),
        narrow: PluralForms(other: '{0}mm.', one: '{0}m.'),
      ),
      year: ByStyle(
        long: _f350,
        short: PluralForms(other: '{0} aa.', one: '{0} a.'),
        narrow: PluralForms(other: '{0}aa.', one: '{0}a.'),
      ),
      byte: _s163,
      kilobyte: _s164,
      megabyte: _s165,
      gigabyte: _s166,
      terabyte: _s167,
      petabyte: _s168,
      meter: _s221,
      kilometer: _s222,
      foot: _s223,
      mile: _s224,
      gram: _s225,
      kilogram: _s226,
      ounce: _s227,
      pound: _s228,
      celsius: _s229,
      fahrenheit: _s230,
      kilometerPerHour: _s231,
      milePerHour: _s232,
      milliliter: _s248,
      liter: _s234,
      cubicMeter: _s235,
      fluidOunce: _s249,
      gallon: _s237,
      fluidOunceImperial: _s238,
      gallonImperial: _s239,
      squareMeter: _s240,
      hectare: _s241,
      squareKilometer: _s242,
      squareFoot: _s243,
      acre: _s115,
      squareMile: _s244,
    ),
    unitLists: _s245,
    pluralRule: _plural12,
  ),
  'es_ES': CldrLocaleData(
    locale: 'es_ES',
    source: 'es',
    region: 'ES',
    relative: _t4,
    units: _d5,
    unitLists: _s245,
    pluralRule: _plural12,
  ),
  'es_MX': CldrLocaleData(
    locale: 'es_MX',
    source: 'es-MX',
    region: 'MX',
    relative: RelativeTimeData(
      second: ByStyle(
        long: _r16,
        short: RelativeUnit(future: _f369, past: _f322, current: 'ahora'),
      ),
      minute: _s212,
      hour: ByStyle(
        long: _r17,
        short: RelativeUnit(future: _f370, past: _f327, current: 'esta hora'),
      ),
      day: ByStyle(
        long: _r18,
        short: RelativeUnit(
          future: _f371,
          past: _f328,
          beforePrevious: 'anteayer',
          previous: 'ayer',
          current: 'hoy',
          next: 'mañana',
          afterNext: 'pasado mañana',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: _f329,
          past: _f330,
          previous: 'la semana pasada',
          current: 'esta semana',
          next: 'la semana próxima',
        ),
        short: RelativeUnit(
          future: _f372,
          past: _f332,
          previous: 'sem. pas.',
          current: 'esta sem.',
          next: 'próx. sem.',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: _f373,
          past: _f333,
          previous: 'el mes pasado',
          current: 'este mes',
          next: 'el mes próximo',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'en {0} m'),
          past: _f334,
          previous: 'el mes pasado',
          current: 'este mes',
          next: 'el mes próximo',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'dentro de {0} trimetres',
            one: 'en {0} trimestre',
          ),
          past: _f336,
          previous: 'el trimestre pasado',
          current: 'este trimestre',
          next: 'el próximo trimestre',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'en {0} trim', one: 'en {0} trim.'),
          past: _f338,
          previous: 'el trimestre pasado',
          current: 'este trimestre',
          next: 'el próximo trimestre',
        ),
        narrow: RelativeUnit(
          future: _f374,
          past: _f338,
          previous: 'el trimestre pasado',
          current: 'este trimestre',
          next: 'el próximo trimestre',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: _f339,
          past: _f340,
          previous: 'el año pasado',
          current: 'este año',
          next: 'el año próximo',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'en {0} a'),
          past: _f341,
          previous: 'el año pasado',
          current: 'este año',
          next: 'el año próximo',
        ),
      ),
    ),
    units: UnitData(
      second: _s217,
      minute: _s218,
      hour: _s219,
      day: _s250,
      week: ByStyle(
        long: _f346,
        short: PluralForms(other: '{0} sem', one: '{0} sem.'),
        narrow: _f348,
      ),
      month: ByStyle(
        long: _f349,
        short: PluralForms(other: '{0} m', one: '{0} m.'),
        narrow: _f163,
      ),
      year: _s220,
      byte: ByStyle(
        long: _f225,
        short: PluralForms(other: '{0} byte', one: '{0} B'),
        narrow: _f239,
      ),
      kilobyte: _s164,
      megabyte: _s165,
      gigabyte: ByStyle(
        long: _f228,
        short: _f11,
        narrow: PluralForms(other: '{0}GB', one: '{0} GB'),
      ),
      terabyte: ByStyle(
        long: _f229,
        short: _f13,
        narrow: PluralForms(other: '{0}TB', one: '{0} TB'),
      ),
      petabyte: _s168,
      meter: _s221,
      kilometer: _s251,
      foot: _s223,
      mile: _s224,
      gram: _s225,
      kilogram: ByStyle(
        long: _f358,
        short: _f25,
        narrow: PluralForms(other: '{0}kg', one: '{0} kg'),
      ),
      ounce: _s227,
      pound: _s228,
      celsius: _s229,
      fahrenheit: _s230,
      kilometerPerHour: _s231,
      milePerHour: _s232,
      milliliter: _s248,
      liter: _s234,
      cubicMeter: _s235,
      fluidOunce: _s236,
      gallon: _s237,
      fluidOunceImperial: _s238,
      gallonImperial: _s239,
      squareMeter: _s240,
      hectare: _s241,
      squareKilometer: _s242,
      squareFoot: _s243,
      acre: _s115,
      squareMile: _s244,
    ),
    unitLists: _s245,
    pluralRule: _plural12,
  ),
  'es_US': CldrLocaleData(
    locale: 'es_US',
    source: 'es-US',
    region: 'US',
    relative: RelativeTimeData(
      second: _s211,
      minute: _s212,
      hour: _s213,
      day: _s246,
      week: ByStyle(
        long: _r19,
        short: RelativeUnit(
          future: _f331,
          past: _f332,
          previous: 'sem. pasada',
          current: 'esta sem.',
          next: 'próxima sem.',
        ),
      ),
      month: _s214,
      quarter: _s215,
      year: _s216,
    ),
    units: UnitData(
      second: _s217,
      minute: _s218,
      hour: _s219,
      day: _s250,
      week: _s247,
      month: ByStyle(
        long: _f349,
        short: PluralForms(other: '{0} mm.', one: '{0} m'),
        narrow: _f163,
      ),
      year: ByStyle(
        long: _f350,
        short: PluralForms(other: '{0} aa.', one: '{0} a'),
        narrow: _f352,
      ),
      byte: _s163,
      kilobyte: _s164,
      megabyte: _s165,
      gigabyte: _s166,
      terabyte: _s167,
      petabyte: _s168,
      meter: _s221,
      kilometer: _s251,
      foot: _s223,
      mile: _s224,
      gram: _s225,
      kilogram: _s226,
      ounce: _s227,
      pound: _s228,
      celsius: _s229,
      fahrenheit: ByStyle(long: _f361, short: _f28, narrow: _f29),
      kilometerPerHour: _s231,
      milePerHour: _s232,
      milliliter: _s248,
      liter: _s234,
      cubicMeter: _s235,
      fluidOunce: _s249,
      gallon: _s237,
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} onzas fluidas imperiales',
          one: 'onza fluida imperial',
        ),
        short: _f183,
        narrow: _f367,
      ),
      gallonImperial: _s239,
      squareMeter: _s240,
      hectare: _s241,
      squareKilometer: _s242,
      squareFoot: _s243,
      acre: _s115,
      squareMile: _s244,
    ),
    unitLists: ByStyle(long: _l5, narrow: _l1),
    pluralRule: _plural12,
  ),
  'et': CldrLocaleData(
    locale: 'et',
    source: 'et',
    region: 'EE',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} sekundi pärast'),
          past: PluralForms(other: '{0} sekundi eest'),
          current: 'nüüd',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} sek pärast'),
          past: PluralForms(other: '{0} sek eest'),
          current: 'nüüd',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} s pärast'),
          past: PluralForms(other: '{0} s eest'),
          current: 'nüüd',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} minuti pärast'),
          past: PluralForms(other: '{0} minuti eest'),
          current: 'praegusel minutil',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} min pärast'),
          past: PluralForms(other: '{0} min eest'),
          current: 'praegusel minutil',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} tunni pärast'),
          past: PluralForms(other: '{0} tunni eest'),
          current: 'praegusel tunnil',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} t pärast'),
          past: PluralForms(other: '{0} t eest'),
          current: 'praegusel tunnil',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} päeva pärast'),
          past: PluralForms(other: '{0} päeva eest'),
          beforePrevious: 'üleeile',
          previous: 'eile',
          current: 'täna',
          next: 'homme',
          afterNext: 'ülehomme',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} p pärast'),
          past: PluralForms(other: '{0} p eest'),
          beforePrevious: 'üleeile',
          previous: 'eile',
          current: 'täna',
          next: 'homme',
          afterNext: 'ülehomme',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} nädala pärast'),
          past: PluralForms(other: '{0} nädala eest'),
          previous: 'eelmine nädal',
          current: 'käesolev nädal',
          next: 'järgmine nädal',
        ),
        short: RelativeUnit(
          future: _f376,
          past: _f377,
          previous: 'eelm. näd',
          current: 'see näd',
          next: 'järgm. näd',
        ),
        narrow: RelativeUnit(
          future: _f376,
          past: _f377,
          previous: 'eelm. n',
          current: 'see n',
          next: 'järgm. n',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: _f378,
          past: _f379,
          previous: 'eelmine kuu',
          current: 'käesolev kuu',
          next: 'järgmine kuu',
        ),
        short: RelativeUnit(
          future: _f378,
          past: _f379,
          previous: 'eelm. kuu',
          current: 'see kuu',
          next: 'järgm. kuu',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} k pärast'),
          past: PluralForms(other: '{0} k eest'),
          previous: 'eelm. k',
          current: 'see k',
          next: 'järgm. k',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} kvartali pärast'),
          past: PluralForms(other: '{0} kvartali eest'),
          previous: 'eelmine kvartal',
          current: 'käesolev kvartal',
          next: 'järgmine kvartal',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} kv pärast'),
          past: PluralForms(other: '{0} kv eest'),
          previous: 'eelmine kv',
          current: 'käesolev kv',
          next: 'järgmine kv',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} aasta pärast'),
          past: PluralForms(other: '{0} aasta eest'),
          previous: 'eelmine aasta',
          current: 'käesolev aasta',
          next: 'järgmine aasta',
        ),
        short: RelativeUnit(
          future: _f380,
          past: _f381,
          previous: 'eelmine a',
          current: 'käesolev a',
          next: 'järgmine a',
        ),
        narrow: RelativeUnit(
          future: _f380,
          past: _f381,
          previous: 'eelm. a',
          current: 'see a',
          next: 'järgm. a',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} sekundit', one: '{0} sekund'),
        short: _f382,
        narrow: _f141,
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} minutit', one: '{0} minut'),
        short: _f142,
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} tundi', one: '{0} tund'),
        short: _f271,
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} ööpäeva', one: '{0} ööpäev'),
        short: PluralForms(other: '{0} päeva', one: '{0} päev'),
        narrow: _f383,
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} nädalat', one: '{0} nädal'),
        short: PluralForms(other: '{0} näd'),
        narrow: _f384,
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} kuud', one: '{0} kuu'),
        narrow: PluralForms(other: '{0} k'),
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} aastat', one: '{0} aasta'),
        short: _f351,
      ),
      byte: ByStyle(
        long: PluralForms(other: '{0} baiti', one: '{0} bait'),
        narrow: _f6,
      ),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0} kilobaiti', one: '{0} kilobait'),
        short: _f7,
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0} megabaiti', one: '{0} megabait'),
        short: _f9,
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} gigabaiti', one: '{0} gigabait'),
        short: _f11,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} terabaiti', one: '{0} terabait'),
        short: _f13,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} petabaiti', one: '{0} petabait'),
        short: _f15,
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} meetrit', one: '{0} meeter'),
        short: _f18,
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} kilomeetrit', one: '{0} kilomeeter'),
        short: _f20,
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} jalga', one: '{0} jalg'),
        short: _f72,
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} miili', one: '{0} miil'),
        short: _f122,
      ),
      gram: ByStyle(
        long: PluralForms(other: '{0} grammi', one: '{0} gramm'),
        short: _f23,
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} kilogrammi', one: '{0} kilogramm'),
        short: _f25,
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} untsi', one: '{0} unts'),
        short: _f75,
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} naela', one: '{0} nael'),
        short: _f77,
      ),
      celsius: ByStyle(
        long: PluralForms(
          other: '{0} Celsiuse kraadi',
          one: '{0} Celsiuse kraad',
        ),
        short: _f27,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} Fahrenheiti kraadi',
          one: '{0} Fahrenheiti kraad',
        ),
        short: _f28,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} kilomeetrit tunnis',
          one: '{0} kilomeeter tunnis',
        ),
        short: _f31,
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} miili tunnis', one: '{0} miil tunnis'),
        short: _f148,
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} milliliitrit', one: '{0} milliliiter'),
        short: _f34,
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} liitrit', one: '{0} liiter'),
        short: _f36,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} kuupmeetrit', one: '{0} kuupmeeter'),
        short: _f37,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} vedelikuuntsi', one: '{0} vedelikuunts'),
        short: _f46,
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0} gallonit', one: '{0} gallon'),
        short: _f154,
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} inglise vedelikuuntsi'),
        short: _f47,
        narrow: _f248,
      ),
      gallonImperial: ByStyle(
        long: PluralForms(
          other: '{0} inglise gallonit',
          one: '{0} inglise gallon',
        ),
        short: _f48,
        narrow: PluralForms(other: '{0} gal Im'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} ruutmeetrit', one: '{0} ruutmeeter'),
        short: _f38,
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} hektarit', one: '{0} hektar'),
        short: _f39,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} ruutkilomeetrit',
          one: '{0} ruutkilomeeter',
        ),
        short: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} ruutjalga', one: '{0} ruutjalg'),
        short: _f89,
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} aakrit', one: '{0} aaker'),
        short: _f149,
      ),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} ruutmiili', one: '{0} ruutmiil'),
        short: _f128,
      ),
    ),
    unitLists: _s7,
    pluralRule: _plural11,
  ),
  'eu': CldrLocaleData(
    locale: 'eu',
    source: 'eu',
    region: 'ES',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} segundo barru'),
          past: PluralForms(other: 'duela {0} segundo'),
          current: 'orain',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} minutu barru'),
          past: PluralForms(other: 'duela {0} minutu'),
          current: 'minutu honetan',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ordu barru'),
          past: PluralForms(other: 'duela {0} ordu'),
          current: 'ordu honetan',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} egun barru'),
          past: PluralForms(other: 'duela {0} egun'),
          beforePrevious: 'herenegun',
          previous: 'atzo',
          current: 'gaur',
          next: 'bihar',
          afterNext: 'etzi',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} aste barru'),
          past: PluralForms(other: 'duela {0} aste'),
          previous: 'aurreko astean',
          current: 'aste honetan',
          next: 'hurrengo astean',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} hilabete barru'),
          past: PluralForms(other: 'duela {0} hilabete'),
          previous: 'aurreko hilabetean',
          current: 'hilabete honetan',
          next: 'hurrengo hilabetean',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: _f385,
          past: _f386,
          previous: 'aurreko hiruhilekoa',
          current: 'hiruhileko hau',
          next: 'hurrengo hiruhilekoa',
        ),
        short: RelativeUnit(
          future: _f385,
          past: _f386,
          previous: 'aurreko hiruhil.',
          current: 'hiruhil. hau',
          next: 'hurrengo hiruhil.',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: _f387,
          past: _f388,
          previous: 'iaz',
          current: 'aurten',
          next: 'hurrengo urtean',
        ),
        short: RelativeUnit(
          future: _f387,
          past: _f388,
          previous: 'aurreko urtea',
          current: 'aurten',
          next: 'hurrengo urtea',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} segundo'),
        short: _f141,
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} minutu'),
        short: _f142,
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} ordu'),
        short: _f143,
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} egun'),
        narrow: PluralForms(other: '{0} e.'),
      ),
      week: ByStyle(long: PluralForms(other: '{0} aste')),
      month: ByStyle(
        long: PluralForms(other: '{0} hilabete'),
        narrow: PluralForms(other: '{0} hil'),
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} urte'),
        narrow: _f2,
      ),
      byte: _s44,
      kilobyte: _s153,
      megabyte: _s154,
      gigabyte: _s155,
      terabyte: _s156,
      petabyte: _s157,
      meter: ByStyle(
        long: PluralForms(other: '{0} metro'),
        short: _f18,
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} kilometro'),
        short: _f20,
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} oin'),
        short: _f72,
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} milia'),
        short: _f122,
      ),
      gram: ByStyle(
        long: PluralForms(other: '{0} gramo'),
        short: _f23,
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} kilogramo'),
        short: _f25,
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} ontza'),
        narrow: _f75,
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} libra'),
        short: _f77,
      ),
      celsius: ByStyle(
        long: PluralForms(other: '{0} Celsius gradu'),
        short: _f27,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} Fahrenheit gradu'),
        short: _f28,
        narrow: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} kilometro orduko'),
        short: _f31,
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} milia orduko'),
        short: _f123,
      ),
      milliliter: ByStyle(long: _f389, short: _f34),
      liter: ByStyle(
        long: PluralForms(other: '{0} litro'),
        short: _f36,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} metro kubiko'),
        short: _f37,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} likido-ontza'),
        narrow: _f181,
      ),
      gallon: ByStyle(long: PluralForms(other: '{0} galoi')),
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} likido-ontza inperial'),
        narrow: _f84,
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} galoi brit.'),
        short: PluralForms(other: '{0} gal brit.'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} metro karratu'),
        short: _f38,
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} hektarea'),
        short: _f39,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} kilometro karratu'),
        short: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} oin karratu'),
        short: _f89,
      ),
      acre: ByStyle(long: _f390, narrow: _f149),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} milia karratu'),
        short: _f128,
      ),
    ),
    unitLists: ByStyle(
      long: ListPattern(
        two: '{0} eta {1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0} eta {1}',
      ),
    ),
    pluralRule: _plural0,
  ),
  'fa': CldrLocaleData(
    locale: 'fa',
    source: 'fa',
    region: 'IR',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ثانیه بعد'),
          past: PluralForms(other: '{0} ثانیه پیش'),
          current: 'اکنون',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} دقیقه بعد'),
          past: PluralForms(other: '{0} دقیقه پیش'),
          current: 'همین دقیقه',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ساعت بعد'),
          past: PluralForms(other: '{0} ساعت پیش'),
          current: 'همین ساعت',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} روز دیگر'),
          past: _f391,
          beforePrevious: 'پریروز',
          previous: 'دیروز',
          current: 'امروز',
          next: 'فردا',
          afterNext: 'پس\u{200C}فردا',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} روز بعد'),
          past: _f391,
          beforePrevious: 'پریروز',
          previous: 'دیروز',
          current: 'امروز',
          next: 'فردا',
          afterNext: 'پس\u{200C}فردا',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} هفته بعد'),
          past: PluralForms(other: '{0} هفته پیش'),
          previous: 'هفتهٔ گذشته',
          current: 'این هفته',
          next: 'هفتهٔ آینده',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ماه بعد'),
          past: PluralForms(other: '{0} ماه پیش'),
          previous: 'ماه گذشته',
          current: 'این ماه',
          next: 'ماه آینده',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} سه\u{200C}ماههٔ بعد'),
          past: PluralForms(other: '{0} سه\u{200C}ماههٔ پیش'),
          previous: 'سه\u{200C}ماههٔ گذشته',
          current: 'سه\u{200C}ماههٔ کنونی',
          next: 'سه\u{200C}ماههٔ آینده',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} سال بعد'),
          past: PluralForms(other: '{0} سال پیش'),
          previous: 'سال گذشته',
          current: 'امسال',
          next: 'سال آینده',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} ثانیه'),
        narrow: _f158,
      ),
      minute: ByStyle(long: _f392, narrow: _f163),
      hour: ByStyle(
        long: PluralForms(other: '{0} ساعت'),
        narrow: _f160,
      ),
      day: ByStyle(long: PluralForms(other: '{0} روز')),
      week: ByStyle(long: PluralForms(other: '{0} هفته')),
      month: ByStyle(long: PluralForms(other: '{0} ماه')),
      year: _s252,
      byte: ByStyle(long: PluralForms(other: '{0} بایت')),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0} کیلوبایت'),
        short: _f7,
        narrow: _f8,
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0} مگابایت'),
        short: _f9,
        narrow: _f10,
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} گیگابایت'),
        short: _f11,
        narrow: _f12,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} ترابایت'),
        short: _f13,
        narrow: _f14,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} پتابایت'),
        short: _f15,
        narrow: _f16,
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} متر'),
        short: PluralForms(other: '{0}متر'),
        narrow: _f163,
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} کیلومتر'),
        narrow: _f169,
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} فوت'),
        narrow: _f355,
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} مایل'),
        narrow: _f171,
      ),
      gram: ByStyle(
        long: PluralForms(other: '{0} گرم'),
        narrow: _f172,
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} کیلوگرم'),
        narrow: _f173,
      ),
      ounce: ByStyle(long: _f393, narrow: _f174),
      pound: ByStyle(
        long: PluralForms(other: '{0} پوند'),
        narrow: _f175,
      ),
      celsius: ByStyle(
        long: PluralForms(other: '{0} درجهٔ سلسیوس'),
        short: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} درجهٔ فارنهایت'),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} کیلومتر در ساعت'),
        short: PluralForms(other: '{0}\u{200E} km/h'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} مایل در ساعت'),
        short: PluralForms(other: '{0}\u{200E} mph'),
        narrow: _f32,
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} میلی\u{200C}لیتر'),
        narrow: _f241,
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} لیتر'),
        short: _f243,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} متر مکعب'),
        short: _f180,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} اونس سیال'),
        short: PluralForms(other: '{0}\u{200E} fl oz'),
        narrow: _f181,
      ),
      gallon: ByStyle(long: PluralForms(other: '{0} گالن')),
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} اونس سیال انگلیسی'),
        short: _f394,
        narrow: _f84,
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} گالن امپریال'),
        narrow: _f395,
      ),
      squareMeter: ByStyle(long: _f52, short: _f38, narrow: _f185),
      hectare: ByStyle(
        long: PluralForms(other: '{0} هکتار'),
        narrow: _f186,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} کیلومتر مربع'),
        short: PluralForms(other: '{0}\u{200E} km²'),
        narrow: _f187,
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} فوت مربع'),
        narrow: _f188,
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} جریب'),
        narrow: _f43,
      ),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} مایل مربع'),
        narrow: _f128,
      ),
    ),
    unitLists: ByStyle(
      long: ListPattern(
        two: '{0} و {1}',
        start: '{0}،\u{200F} {1}',
        middle: '{0}،\u{200F} {1}',
        end: '{0}، و {1}',
      ),
      short: ListPattern(
        two: '{0}،\u{200F} {1}',
        start: '{0}،\u{200F} {1}',
        middle: '{0}،\u{200F} {1}',
        end: '{0}، و {1}',
      ),
      narrow: _l1,
    ),
    pluralRule: _plural1,
  ),
  'fi': CldrLocaleData(
    locale: 'fi',
    source: 'fi',
    region: 'FI',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} sekunnin päästä'),
          past: PluralForms(
            other: '{0} sekuntia sitten',
            one: '{0} sekunti sitten',
          ),
          current: 'nyt',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} s päästä'),
          past: PluralForms(other: '{0} s sitten'),
          current: 'nyt',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} minuutin päästä'),
          past: PluralForms(
            other: '{0} minuuttia sitten',
            one: '{0} minuutti sitten',
          ),
          current: 'tämän minuutin aikana',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} min päästä'),
          past: PluralForms(other: '{0} min sitten'),
          current: 'minuutin sisällä',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} tunnin päästä'),
          past: PluralForms(
            other: '{0} tuntia sitten',
            one: '{0} tunti sitten',
          ),
          current: 'tämän tunnin aikana',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} t päästä'),
          past: PluralForms(other: '{0} t sitten'),
          current: 'tunnin sisällä',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} päivän päästä'),
          past: PluralForms(
            other: '{0} päivää sitten',
            one: '{0} päivä sitten',
          ),
          beforePrevious: 'toissa päivänä',
          previous: 'eilen',
          current: 'tänään',
          next: 'huomenna',
          afterNext: 'ylihuomenna',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} pv päästä'),
          past: PluralForms(other: '{0} pv sitten'),
          beforePrevious: 'toissap.',
          previous: 'eilen',
          current: 'tänään',
          next: 'huom.',
          afterNext: 'ylihuom.',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} viikon päästä'),
          past: PluralForms(
            other: '{0} viikkoa sitten',
            one: '{0} viikko sitten',
          ),
          previous: 'viime viikolla',
          current: 'tällä viikolla',
          next: 'ensi viikolla',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} vk päästä'),
          past: PluralForms(other: '{0} vk sitten'),
          previous: 'viime vk',
          current: 'tällä vk',
          next: 'ensi vk',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} kuukauden päästä'),
          past: PluralForms(
            other: '{0} kuukautta sitten',
            one: '{0} kuukausi sitten',
          ),
          previous: 'viime kuussa',
          current: 'tässä kuussa',
          next: 'ensi kuussa',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} kk päästä'),
          past: PluralForms(other: '{0} kk sitten'),
          previous: 'viime kk',
          current: 'tässä kk',
          next: 'ensi kk',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} neljännesvuoden päästä'),
          past: PluralForms(
            other: '{0} neljännesvuotta sitten',
            one: '{0} neljännesvuosi sitten',
          ),
          previous: 'viime neljännesvuonna',
          current: 'tänä neljännesvuonna',
          next: 'ensi neljännesvuonna',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} neljänneksen päästä'),
          past: PluralForms(
            other: '{0} neljännestä sitten',
            one: '{0} neljännes sitten',
          ),
          previous: 'viime neljänneksenä',
          current: 'tänä neljänneksenä',
          next: 'ensi neljänneksenä',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} nelj. päästä'),
          past: PluralForms(other: '{0} nelj. sitten'),
          previous: 'viime nelj.',
          current: 'tänä nelj.',
          next: 'ensi nelj.',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} vuoden päästä'),
          past: PluralForms(
            other: '{0} vuotta sitten',
            one: '{0} vuosi sitten',
          ),
          previous: 'viime vuonna',
          current: 'tänä vuonna',
          next: 'ensi vuonna',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} v päästä'),
          past: PluralForms(other: '{0} v sitten'),
          previous: 'viime v',
          current: 'tänä v',
          next: 'ensi v',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} sekuntia', one: '{0} sekunti'),
        short: _f141,
        narrow: _f158,
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} minuuttia', one: '{0} minuutti'),
        short: _f142,
        narrow: _f159,
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} tuntia', one: '{0} tunti'),
        short: _f271,
        narrow: _f396,
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} päivää', one: '{0} päivä'),
        short: PluralForms(other: '{0} pv'),
        narrow: PluralForms(other: '{0}pv'),
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} viikkoa', one: '{0} viikko'),
        short: PluralForms(other: '{0} vk'),
        narrow: PluralForms(other: '{0}vk'),
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} kuukautta', one: '{0} kuukausi'),
        short: PluralForms(other: '{0} kk'),
        narrow: PluralForms(other: '{0}kk'),
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} vuotta', one: '{0} vuosi'),
        short: _f397,
        narrow: _f398,
      ),
      byte: ByStyle(
        long: PluralForms(other: '{0} tavua', one: '{0} tavu'),
        short: _f271,
        narrow: _f396,
      ),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0} kilotavua', one: '{0} kilotavu'),
        short: PluralForms(other: '{0} kt'),
        narrow: PluralForms(other: '{0}kt'),
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0} megatavua', one: '{0} megatavu'),
        short: PluralForms(other: '{0} Mt'),
        narrow: PluralForms(other: '{0}Mt'),
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} gigatavua', one: '{0} gigatavu'),
        short: PluralForms(other: '{0} Gt'),
        narrow: PluralForms(other: '{0}Gt'),
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} teratavua', one: '{0} teratavu'),
        short: PluralForms(other: '{0} Tt'),
        narrow: PluralForms(other: '{0}Tt'),
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} petatavua', one: '{0} petatavu'),
        short: PluralForms(other: '{0} Pt'),
        narrow: PluralForms(other: '{0}Pt'),
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} metriä', one: '{0} metri'),
        short: _f18,
        narrow: _f163,
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} kilometriä', one: '{0} kilometri'),
        short: _f20,
        narrow: _f169,
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} jalkaa', one: '{0} jalka'),
        short: _f72,
        narrow: _f170,
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} mailia', one: '{0} maili'),
        short: _f122,
        narrow: _f171,
      ),
      gram: ByStyle(
        long: PluralForms(other: '{0} grammaa', one: '{0} gramma'),
        short: _f23,
        narrow: _f172,
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} kilogrammaa', one: '{0} kilogramma'),
        short: _f25,
        narrow: _f173,
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} unssia', one: '{0} unssi'),
        short: _f75,
        narrow: _f174,
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} paunaa', one: '{0} pauna'),
        short: _f77,
        narrow: _f175,
      ),
      celsius: ByStyle(
        long: PluralForms(other: '{0} celsiusastetta', one: '{0} celsiusaste'),
        short: _f27,
        narrow: _f29,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} fahrenheitastetta',
          one: '{0} fahrenheitaste',
        ),
        short: _f28,
        narrow: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} kilometriä tunnissa',
          one: '{0} kilometri tunnissa',
        ),
        short: _f31,
        narrow: _f176,
      ),
      milePerHour: ByStyle(
        long: PluralForms(
          other: '{0} mailia tunnissa',
          one: '{0} maili tunnissa',
        ),
        short: _f148,
        narrow: _f177,
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} millilitraa', one: '{0} millilitra'),
        short: _f34,
        narrow: _f178,
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} litraa', one: '{0} litra'),
        short: _f36,
        narrow: _f179,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} kuutiometriä', one: '{0} kuutiometri'),
        short: _f37,
        narrow: _f180,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} nesteunssia', one: '{0} nesteunssi'),
        short: _f46,
        narrow: _f181,
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0} am. gallonaa', one: '{0} am. gallona'),
        short: PluralForms(other: '{0} am. gal'),
        narrow: PluralForms(other: '{0}am.gal'),
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} br. nesteunssia',
          one: '{0} br. nesteunssi',
        ),
        short: PluralForms(other: '{0} fl oz br.'),
        narrow: PluralForms(other: '{0}fl oz br.'),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} br. gallonaa', one: '{0} br. gallona'),
        short: _f399,
        narrow: _f400,
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} neliömetriä', one: '{0} neliömetri'),
        short: _f38,
        narrow: _f185,
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} hehtaaria', one: '{0} hehtaari'),
        short: _f39,
        narrow: _f186,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} neliökilometriä',
          one: '{0} neliökilometri',
        ),
        short: _f40,
        narrow: _f187,
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} neliöjalkaa', one: '{0} neliöjalka'),
        short: _f89,
        narrow: _f188,
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} eekkeriä', one: '{0} eekkeri'),
        short: _f149,
        narrow: _f43,
      ),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} neliömailia', one: '{0} neliömaili'),
        short: _f128,
        narrow: _f189,
      ),
    ),
    unitLists: ByStyle(
      long: ListPattern(
        two: '{0} ja {1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0} ja {1}',
      ),
      short: _l0,
      narrow: _l1,
    ),
    pluralRule: _plural11,
  ),
  'fil': CldrLocaleData(
    locale: 'fil',
    source: 'fil',
    region: 'PH',
    relative: _t5,
    units: _d6,
    unitLists: _s7,
    pluralRule: _plural13,
  ),
  'fr': CldrLocaleData(
    locale: 'fr',
    source: 'fr',
    region: 'FR',
    relative: _t6,
    units: _d7,
    unitLists: _s259,
    pluralRule: _plural14,
  ),
  'fr_CA': CldrLocaleData(
    locale: 'fr_CA',
    source: 'fr-CA',
    region: 'CA',
    relative: RelativeTimeData(
      second: ByStyle(
        long: _r22,
        short: _r23,
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} s', one: '+ {0} s'),
          past: _f130,
          current: 'maintenant',
        ),
      ),
      minute: _s253,
      hour: _s254,
      day: _s255,
      week: _s256,
      month: _s257,
      quarter: ByStyle(
        long: RelativeUnit(
          future: _f409,
          past: _f410,
          previous: 'le trimestre dernier',
          current: 'ce trimestre-ci',
          next: 'le trimestre prochain',
        ),
        short: RelativeUnit(
          future: _f411,
          past: _f412,
          previous: 'trim. dernier',
          current: 'ce trim.',
          next: 'trim. prochain',
        ),
        narrow: RelativeUnit(
          future: _f156,
          past: _f157,
          previous: 'trim. dernier',
          current: 'ce trim.',
          next: 'trim.prochain',
        ),
      ),
      year: _s258,
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} secondes', one: '{0} seconde'),
        short: PluralForms(other: '{0}\u{A0}s'),
        narrow: _f158,
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0}\u{A0}minutes', one: '{0}\u{A0}minute'),
        short: _f413,
        narrow: _f163,
      ),
      hour: ByStyle(
        long: _f414,
        short: PluralForms(other: '{0}\u{A0}h'),
        narrow: _f160,
      ),
      day: ByStyle(
        long: _f415,
        short: PluralForms(other: '{0}\u{A0}j'),
        narrow: _f416,
      ),
      week: ByStyle(
        long: _f417,
        short: PluralForms(other: '{0}\u{A0}sem.'),
        narrow: _f348,
      ),
      month: ByStyle(
        long: _f418,
        short: PluralForms(other: '{0}\u{A0}m.'),
        narrow: _f163,
      ),
      year: ByStyle(long: _f419, narrow: _f352),
      byte: ByStyle(
        long: _f420,
        short: PluralForms(other: '{0}\u{A0}o'),
        narrow: _f421,
      ),
      kilobyte: ByStyle(
        long: _f422,
        short: PluralForms(other: '{0}\u{A0}ko'),
        narrow: _f164,
      ),
      megabyte: ByStyle(
        long: _f423,
        short: PluralForms(other: '{0}\u{A0}Mo'),
        narrow: _f165,
      ),
      gigabyte: ByStyle(
        long: _f424,
        short: PluralForms(other: '{0}\u{A0}Go'),
        narrow: _f166,
      ),
      terabyte: ByStyle(
        long: _f425,
        short: PluralForms(other: '{0}\u{A0}To'),
        narrow: _f167,
      ),
      petabyte: ByStyle(
        long: _f426,
        short: PluralForms(other: '{0}\u{A0}Po'),
        narrow: _f168,
      ),
      meter: ByStyle(
        long: _f427,
        short: PluralForms(other: '{0}\u{A0}m'),
        narrow: _f163,
      ),
      kilometer: ByStyle(
        long: _f428,
        short: PluralForms(other: '{0}\u{A0}km'),
        narrow: _f169,
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0}\u{A0}pieds', one: '{0}\u{A0}pied'),
        short: PluralForms(other: '{0}\u{A0}pi'),
        narrow: PluralForms(other: '{0}pi'),
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0}\u{A0}milles', one: '{0}\u{A0}mille'),
        short: PluralForms(other: '{0}\u{A0}mi'),
        narrow: _f171,
      ),
      gram: ByStyle(
        long: PluralForms(other: '{0} grammes', one: '{0} gramme'),
        short: _f23,
        narrow: _f172,
      ),
      kilogram: ByStyle(long: _f429, short: _f26, narrow: _f173),
      ounce: ByStyle(
        long: PluralForms(other: '{0} onces', one: '{0} once'),
        short: _f75,
        narrow: _f174,
      ),
      pound: ByStyle(
        long: _f430,
        short: PluralForms(other: '{0}\u{A0}lb'),
        narrow: _f175,
      ),
      celsius: ByStyle(long: _f431, short: _f443, narrow: _f78),
      fahrenheit: ByStyle(long: _f432, short: _f444, narrow: _f79),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} kilomètres par heure',
          one: '{0} kilomètre par heure',
        ),
        short: PluralForms(other: '{0}\u{A0}km/h'),
        narrow: _f176,
      ),
      milePerHour: ByStyle(
        long: PluralForms(
          other: '{0} milles à l’heure',
          one: '{0} mille à l’heure',
        ),
        short: _f148,
      ),
      milliliter: ByStyle(
        long: PluralForms(
          other: '{0}\u{A0}millilitres',
          one: '{0}\u{A0}millilitre',
        ),
        short: _f283,
        narrow: _f178,
      ),
      liter: ByStyle(
        long: _f433,
        short: PluralForms(other: '{0}\u{A0}l'),
        narrow: _f179,
      ),
      cubicMeter: ByStyle(
        long: _f434,
        short: PluralForms(other: '{0}\u{A0}m³'),
        narrow: _f180,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(
          other: '{0}\u{A0}onces liquides',
          one: '{0}\u{A0}once liquide',
        ),
        short: PluralForms(other: '{0}\u{A0}oz liq.'),
        narrow: PluralForms(other: '{0}oz liq.'),
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0}\u{A0}gallons', one: '{0}\u{A0}gallon'),
        short: PluralForms(other: '{0}\u{A0}gal'),
        narrow: _f182,
      ),
      fluidOunceImperial: ByStyle(
        long: _f435,
        short: PluralForms(other: '{0}\u{A0}oz liq imp.'),
        narrow: PluralForms(other: '{0}oz liq imp.'),
      ),
      gallonImperial: ByStyle(
        long: _f436,
        short: PluralForms(other: '{0} gal Imp'),
        narrow: PluralForms(other: '{0}/gal imp'),
      ),
      squareMeter: ByStyle(
        long: _f437,
        short: PluralForms(other: '{0}\u{A0}m²'),
        narrow: _f185,
      ),
      hectare: ByStyle(
        long: _f438,
        short: PluralForms(other: '{0}\u{A0}ha'),
        narrow: _f186,
      ),
      squareKilometer: ByStyle(
        long: _f439,
        short: PluralForms(other: '{0}\u{A0}km²'),
        narrow: _f187,
      ),
      squareFoot: ByStyle(
        long: _f440,
        short: PluralForms(other: '{0}\u{A0}pi²'),
        narrow: _f441,
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0}\u{A0}acres', one: '{0}\u{A0}acre'),
        short: PluralForms(other: '{0}\u{A0}ac'),
        narrow: _f43,
      ),
      squareMile: ByStyle(
        long: _f442,
        short: PluralForms(other: '{0}\u{A0}mi²'),
        narrow: _f189,
      ),
    ),
    unitLists: _s259,
    pluralRule: _plural14,
  ),
  'fr_CH': CldrLocaleData(
    locale: 'fr_CH',
    source: 'fr-CH',
    region: 'CH',
    relative: _t6,
    units: _d7,
    unitLists: _s259,
    pluralRule: _plural14,
  ),
  'fur': CldrLocaleData(
    locale: 'fur',
    source: 'fur',
    region: 'IT',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'ca di {0} seconts',
            one: 'ca di {0} secont',
          ),
          past: PluralForms(
            other: '{0} seconts indaûr',
            one: '{0} secont indaûr',
          ),
          current: 'now',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'ca di {0} minûts',
            one: 'ca di {0} minût',
          ),
          past: PluralForms(
            other: '{0} minûts indaûr',
            one: '{0} minût indaûr',
          ),
          current: 'this minute',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ca di {0} oris', one: 'ca di {0} ore'),
          past: PluralForms(other: '{0} oris indaûr', one: '{0} ore indaûr'),
          current: 'this hour',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'ca di {0} zornadis',
            one: 'ca di {0} zornade',
          ),
          past: PluralForms(
            other: '{0} zornadis indaûr',
            one: '{0} zornade indaûr',
          ),
          beforePrevious: 'îr l’altri',
          previous: 'îr',
          current: 'vuê',
          next: 'doman',
          afterNext: 'passantdoman',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'ca di {0} setemanis',
            one: 'ca di {0} setemane',
          ),
          past: PluralForms(
            other: '{0} setemanis indaûr',
            one: '{0} setemane indaûr',
          ),
          previous: 'last week',
          current: 'this week',
          next: 'next week',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ca di {0} mês'),
          past: PluralForms(other: '{0} mês indaûr'),
          previous: 'last month',
          current: 'this month',
          next: 'next month',
        ),
      ),
      quarter: _s35,
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ca di {0} agns', one: 'ca di {0} an'),
          past: PluralForms(other: '{0} agns indaûr', one: '{0} an indaûr'),
          previous: 'last year',
          current: 'this year',
          next: 'next year',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} seconts', one: '{0} secont'),
        short: _f141,
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} minûts', one: '{0} minût'),
        short: _f142,
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} oris', one: '{0} ore'),
        short: _f143,
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} zornadis', one: '{0} zornade'),
        short: _f144,
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} setemanis', one: '{0} setemane'),
        short: _f145,
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} mês'),
        short: _f18,
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} agns', one: '{0} an'),
        short: _f146,
      ),
      byte: _s44,
      kilobyte: _s45,
      megabyte: _s46,
      gigabyte: _s47,
      terabyte: _s48,
      petabyte: _s49,
      meter: _s42,
      kilometer: _s50,
      foot: _s51,
      mile: _s52,
      gram: _s53,
      kilogram: _s54,
      ounce: _s55,
      pound: _s56,
      celsius: _s57,
      fahrenheit: _s58,
      kilometerPerHour: _s59,
      milePerHour: _s60,
      milliliter: _s61,
      liter: _s62,
      cubicMeter: _s63,
      fluidOunce: _s64,
      gallon: _s65,
      fluidOunceImperial: _s66,
      gallonImperial: _s9,
      squareMeter: _s67,
      hectare: _s68,
      squareKilometer: _s69,
      squareFoot: _s70,
      acre: _s71,
      squareMile: _s72,
    ),
    unitLists: _s260,
    pluralRule: _plural0,
  ),
  'ga': CldrLocaleData(
    locale: 'ga',
    source: 'ga',
    region: 'IE',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'i gceann {0} soicind',
            two: 'i gceann {0} shoicind',
            few: 'i gceann {0} shoicind',
          ),
          past: PluralForms(
            other: '{0} soicind ó shin',
            two: '{0} shoicind ó shin',
            few: '{0} shoicind ó shin',
          ),
          current: 'anois',
        ),
        short: RelativeUnit(
          future: PluralForms(
            other: 'i gceann {0} soic.',
            two: 'i gceann {0} shoic.',
            few: 'i gceann {0} shoic.',
          ),
          past: PluralForms(
            other: '{0} soic. ó shin',
            two: '{0} shoic. ó shin',
            few: '{0} shoic. ó shin',
          ),
          current: 'anois',
        ),
        narrow: RelativeUnit(future: _f129, past: _f130, current: 'anois'),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'i gceann {0} nóiméad'),
          past: PluralForms(other: '{0} nóiméad ó shin'),
          current: 'an nóiméad seo',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'i gceann {0} nóim.'),
          past: PluralForms(other: '{0} nóim. ó shin'),
          current: 'an nóiméad seo',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} n'),
          past: PluralForms(other: '-{0} n'),
          current: 'an nóiméad seo',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'i gceann {0} uair an chloig',
            many: 'i gceann {0} n-uair an chloig',
          ),
          past: PluralForms(
            other: '{0} uair an chloig ó shin',
            many: '{0} n-uair an chloig ó shin',
          ),
          current: 'an uair seo',
        ),
        short: RelativeUnit(
          future: PluralForms(
            other: 'i gceann {0} uair',
            few: 'i gceann {0} huaire',
            many: 'i gceann {0} n-uaire',
          ),
          past: PluralForms(
            other: '{0} uair ó shin',
            few: '{0} huaire ó shin',
            many: '{0} n-uaire ó shin',
          ),
          current: 'an uair seo',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} u'),
          past: PluralForms(other: '-{0} u'),
          current: 'an uair seo',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'i gceann {0} lá'),
          past: PluralForms(other: '{0} lá ó shin'),
          beforePrevious: 'arú inné',
          previous: 'inné',
          current: 'inniu',
          next: 'amárach',
          afterNext: 'arú amárach',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} lá'),
          past: PluralForms(other: '-{0} lá'),
          beforePrevious: 'arú inné',
          previous: 'inné',
          current: 'inniu',
          next: 'amárach',
          afterNext: 'arú amárach',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'i gceann {0} seachtain',
            one: 'i gceann {0} seachtaine',
            two: 'i gceann {0} sheachtain',
            few: 'i gceann {0} seachtaine',
            many: 'i gceann {0} seachtaine',
          ),
          past: PluralForms(
            other: '{0} seachtain ó shin',
            two: '{0} sheachtain ó shin',
            few: '{0} seachtaine ó shin',
            many: '{0} seachtaine ó shin',
          ),
          previous: 'an tseachtain seo caite',
          current: 'an tseachtain seo',
          next: 'an tseachtain seo chugainn',
        ),
        short: RelativeUnit(
          future: PluralForms(
            other: 'i gceann {0} scht.',
            two: 'i gceann {0} shcht.',
            few: 'i gceann {0} shcht.',
          ),
          past: PluralForms(
            other: '{0} scht. ó shin',
            two: '{0} shcht. ó shin',
            few: '{0} shcht. ó shin',
          ),
          previous: 'an tscht. seo caite',
          current: 'an tscht. seo',
          next: 'an tscht. seo chugainn',
        ),
        narrow: RelativeUnit(
          future: PluralForms(
            other: '+{0} scht.',
            two: 'i gceann {0} shcht.',
            few: 'i gceann {0} shcht.',
          ),
          past: PluralForms(
            other: '-{0} scht.',
            two: '{0} shcht. ó shin',
            few: '{0} shcht. ó shin',
          ),
          previous: 'an tscht. seo caite',
          current: 'an tscht. seo',
          next: 'an tscht. seo chugainn',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'i gceann {0} mí',
            one: 'i gceann {0} mhí',
            two: 'i gceann {0} mhí',
            few: 'i gceann {0} mhí',
          ),
          past: _f445,
          previous: 'an mhí seo caite',
          current: 'an mhí seo',
          next: 'an mhí seo chugainn',
        ),
        short: RelativeUnit(
          future: PluralForms(
            other: 'i gceann {0} mí',
            one: 'i gceann {0} míosa',
            two: 'i gceann {0} mhí',
            few: 'i gceann {0} mhí',
          ),
          past: _f445,
          previous: 'an mhí seo caite',
          current: 'an mhí seo',
          next: 'an mhí seo chugainn',
        ),
        narrow: RelativeUnit(
          future: PluralForms(
            other: '+{0} mí',
            one: '+{0} mhí',
            two: '+{0} mhí',
            few: '+{0} mhí',
          ),
          past: PluralForms(
            other: '-{0} mí',
            one: '-{0} mhí',
            two: '-{0} mhí',
            few: '-{0} mhí',
          ),
          previous: 'an mhí seo caite',
          current: 'an mhí seo',
          next: 'an mhí seo chugainn',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'i gceann {0} ráithe'),
          past: PluralForms(other: '{0} ráithe ó shin'),
          previous: 'an ráithe seo caite',
          current: 'an ráithe seo',
          next: 'an ráithe seo chugainn',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} R'),
          past: PluralForms(other: '-{0} R'),
          previous: 'an ráithe seo caite',
          current: 'an ráithe seo',
          next: 'an ráithe seo chugainn',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'i gceann {0} bliain',
            one: 'i gceann {0} bliana',
            two: 'i gceann {0} bhliain',
            few: 'i gceann {0} bliana',
            many: 'i gceann {0} mbliana',
          ),
          past: PluralForms(
            other: '{0} bliain ó shin',
            one: '{0} bhliain ó shin',
            two: '{0} bhliain ó shin',
            few: '{0} bliana ó shin',
            many: '{0} mbliana ó shin',
          ),
          previous: 'anuraidh',
          current: 'i mbliana',
          next: 'an bhliain seo chugainn',
        ),
        short: RelativeUnit(
          future: PluralForms(
            other: 'i gceann {0} bl.',
            two: 'i gceann {0} bhl.',
            many: 'i gceann {0} mbl.',
          ),
          past: PluralForms(
            other: '{0} bl. ó shin',
            one: '{0} bhl. ó shin',
            two: '{0} bhl. ó shin',
            many: '{0} mbl. ó shin',
          ),
          previous: 'anuraidh',
          current: 'i mbl.',
          next: 'an bhl. seo chugainn',
        ),
        narrow: RelativeUnit(
          future: PluralForms(
            other: '+{0} bl.',
            one: '+{0} bhl.',
            two: '+{0} bhl.',
            many: '+{0} mbl.',
          ),
          past: PluralForms(
            other: '-{0} bl.',
            one: '-{0} bhl.',
            two: '-{0} bhl.',
            many: '-{0} mbl.',
          ),
          previous: 'anuraidh',
          current: 'i mbl.',
          next: 'an bhl. seo chugainn',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(
          other: '{0} soic',
          two: '{0} shoic',
          few: '{0} shoic',
        ),
        short: PluralForms(other: '{0} soic'),
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} nóim'),
        narrow: PluralForms(other: '{0} nóim', many: '{0}n'),
      ),
      hour: ByStyle(long: _f272),
      day: ByStyle(long: PluralForms(other: '{0} lá')),
      week: ByStyle(long: PluralForms(other: '{0} scht')),
      month: ByStyle(
        long: PluralForms(
          other: '{0} mí',
          one: '{0} mhí',
          two: '{0} mhí',
          few: '{0} mhí',
        ),
        short: PluralForms(
          other: '{0} m',
          one: '{0} mí',
          two: '{0} mí',
          few: '{0} mí',
          many: '{0} mí',
        ),
        narrow: PluralForms(
          other: '{0} m',
          one: '{0}m',
          two: '{0}m',
          few: '{0}m',
          many: '{0}m',
        ),
      ),
      year: ByStyle(
        long: PluralForms(
          other: '{0} bl',
          one: '{0} bhliain',
          two: '{0} bhl',
          many: '{0} mbl',
        ),
        short: _f255,
      ),
      byte: ByStyle(
        long: PluralForms(
          other: '{0} beart',
          one: '{0} bheart',
          two: '{0} bheart',
          few: '{0} bheart',
          many: '{0} mbeart',
        ),
        narrow: _f239,
      ),
      kilobyte: ByStyle(
        long: PluralForms(
          other: '{0} cilibheart',
          one: '{0} chilibheart',
          two: '{0} chilibheart',
          few: '{0} chilibheart',
          many: '{0} gcilibheart',
        ),
        short: _f7,
        narrow: _f8,
      ),
      megabyte: ByStyle(
        long: PluralForms(
          other: '{0} meigibheart',
          one: '{0} mheigibheart',
          two: '{0} mheigibheart',
          few: '{0} mheigibheart',
        ),
        short: _f9,
        narrow: _f10,
      ),
      gigabyte: ByStyle(
        long: PluralForms(
          other: '{0} gigibheart',
          one: '{0} ghigibheart',
          two: '{0} ghigibheart',
          few: '{0} ghigibheart',
          many: '{0} ngigibheart',
        ),
        short: _f11,
        narrow: _f12,
      ),
      terabyte: ByStyle(
        long: PluralForms(
          other: '{0} teiribheart',
          two: '{0} theiribheart',
          few: '{0} theiribheart',
          many: '{0} dteiribheart',
        ),
        short: _f13,
        narrow: _f14,
      ),
      petabyte: ByStyle(
        long: PluralForms(
          other: '{0} petabytes',
          one: '{0} peitibheart',
          two: '{0} PB',
          few: '{0} PB',
          many: '{0} PB',
        ),
        short: _f15,
      ),
      meter: ByStyle(
        long: PluralForms(
          other: '{0} méadar',
          one: '{0} mhéadar',
          two: '{0} mhéadar',
          few: '{0} mhéadar',
        ),
        short: _f18,
        narrow: _f163,
      ),
      kilometer: ByStyle(
        long: PluralForms(
          other: '{0} ciliméadar',
          one: '{0} chiliméadar',
          two: '{0} chiliméadar',
          few: '{0} chiliméadar',
          many: '{0} gciliméadar',
        ),
        short: _f20,
        narrow: _f169,
      ),
      foot: ByStyle(
        long: PluralForms(
          other: '{0} tr.',
          one: '{0} troigh',
          two: '{0} thr.',
          few: '{0} thr.',
          many: '{0} dtr.',
        ),
        short: PluralForms(other: '{0} tr.'),
      ),
      mile: ByStyle(
        long: _f446,
        short: PluralForms(
          other: '{0} mi',
          one: '{0} mhíle',
          two: '{0} mhíle',
          few: '{0} mhíle',
          many: '{0} míle',
        ),
        narrow: _f446,
      ),
      gram: ByStyle(
        long: PluralForms(
          other: '{0} gram',
          one: '{0} ghram',
          two: '{0} ghram',
          few: '{0} ghram',
          many: '{0} ngram',
        ),
        short: _f23,
        narrow: _f172,
      ),
      kilogram: ByStyle(
        long: PluralForms(
          other: '{0} cileagram',
          one: '{0} chileagram',
          two: '{0} chileagram',
          few: '{0} chileagram',
          many: '{0} gcileagram',
        ),
        short: _f25,
        narrow: _f173,
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} unsa', many: '{0} n-unsa'),
      ),
      pound: ByStyle(
        long: PluralForms(
          other: '{0} punt',
          one: '{0} phunt',
          two: '{0} phunt',
          few: '{0} phunt',
          many: '{0} bpunt',
        ),
      ),
      celsius: ByStyle(
        long: PluralForms(
          other: '{0} céim Celsius',
          one: '{0} chéim Celsius',
          two: '{0} chéim Celsius',
          few: '{0} chéim Celsius',
          many: '{0} gcéim Celsius',
        ),
        short: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} céim Fahrenheit',
          one: '{0} chéim Fahrenheit',
          two: '{0} chéim Fahrenheit',
          few: '{0} chéim Fahrenheit',
          many: '{0} gcéim Fahrenheit',
        ),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(long: _f447),
      milePerHour: ByStyle(long: PluralForms(other: '{0} msu')),
      milliliter: ByStyle(
        long: PluralForms(
          other: '{0} millilítear',
          one: '{0} mhillilítear',
          two: '{0} mhillilítear',
          few: '{0} mhillilítear',
        ),
        short: _f34,
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} lítear'),
        short: _f36,
        narrow: _f179,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(
          other: '{0} méadar ciúbach',
          one: '{0} mhéadar ciúbach',
          two: '{0} mhéadar chiúbacha',
          few: '{0} mhéadar chiúbacha',
          many: '{0} méadar chiúbacha',
        ),
        short: _f37,
        narrow: _f180,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(
          other: '{0} unsa leachtach',
          two: '{0} unsa leachtacha',
          few: '{0} unsa leachtacha',
          many: '{0} n-unsa leachtacha',
        ),
        short: PluralForms(other: '{0} unsa l.', many: '{0} n-unsa l.'),
        narrow: PluralForms(other: '{0} unsa l.'),
      ),
      gallon: ByStyle(
        long: PluralForms(
          other: '{0} galún',
          one: '{0} ghalún',
          two: '{0} ghalún',
          few: '{0} ghalún',
          many: '{0} ngalún',
        ),
        short: PluralForms(
          other: '{0} gal.',
          one: '{0} ghal.',
          two: '{0} ghal.',
          few: '{0} ghal.',
          many: '{0} ngal.',
        ),
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} fl oz Imp.',
          one: '{0} unsa leachtach impiriúil',
          two: '{0} unsa leachtacha impiriúla',
        ),
        short: _f47,
      ),
      gallonImperial: ByStyle(
        long: PluralForms(
          other: '{0} galún impiriúil',
          one: '{0} ghalún impiriúil',
          two: '{0} ghalún impiriúla',
          few: '{0} ghalún impiriúla',
          many: '{0} ngalún impiriúla',
        ),
        short: PluralForms(
          other: '{0} gal. imp.',
          one: '{0} ghal. imp.',
          two: '{0} ghal. imp.',
          few: '{0} ghal. imp.',
          many: '{0} ngal. imp.',
        ),
        narrow: PluralForms(
          other: '{0}gal. Im',
          one: '{0}ghal. Im',
          two: '{0}ghal. Im',
          few: '{0}ghal. Im',
          many: '{0}ngal. Im',
        ),
      ),
      squareMeter: ByStyle(
        long: PluralForms(
          other: '{0} méadar cearnach',
          one: '{0} mhéadar cearnach',
          two: '{0} mhéadar chearnacha',
          few: '{0} mhéadar chearnacha',
          many: '{0} méadar chearnacha',
        ),
        short: _f38,
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} heicteár'),
        short: _f39,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} ciliméadar cearnach',
          one: '{0} chiliméadar cearnach',
          two: '{0} chiliméadar chearnacha',
          few: '{0} chiliméadar chearnacha',
          many: '{0} gciliméadar chearnacha',
        ),
        short: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(
          other: '{0} troigh chearnach',
          two: '{0} throigh chearnacha',
          few: '{0} throigh chearnacha',
          many: '{0} dtroigh chearnacha',
        ),
        short: _f256,
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} acra', many: '{0} n-acra'),
        short: _f149,
      ),
      squareMile: ByStyle(
        long: PluralForms(
          other: '{0} míle cearnach',
          one: '{0} mhíle cearnach',
          two: '{0} mhíle chearnacha',
          few: '{0} mhíle chearnacha',
          many: '{0} míle chearnacha',
        ),
        short: PluralForms(
          other: '{0} míle²',
          one: '{0} mhíle²',
          two: '{0} mhíle²',
          few: '{0} mhíle²',
        ),
      ),
    ),
    unitLists: ByStyle(
      long: ListPattern(
        two: '{0} agus {1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0} agus {1}',
      ),
      short: _l0,
      narrow: _l1,
    ),
    pluralRule: _plural15,
  ),
  'gl': CldrLocaleData(
    locale: 'gl',
    source: 'gl',
    region: 'ES',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'en {0} segundos', one: 'en {0} segundo'),
          past: PluralForms(other: 'hai {0} segundos', one: 'hai {0} segundo'),
          current: 'agora',
        ),
        short: RelativeUnit(
          future: _f369,
          past: PluralForms(other: 'hai {0} s'),
          current: 'agora',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'en {0} minutos', one: 'en {0} minuto'),
          past: PluralForms(other: 'hai {0} minutos', one: 'hai {0} minuto'),
          current: 'este minuto',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'en {0} min'),
          past: PluralForms(other: 'hai {0} min'),
          current: 'este minuto',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'en {0} horas', one: 'en {0} hora'),
          past: PluralForms(other: 'hai {0} horas', one: 'hai {0} hora'),
          current: 'esta hora',
        ),
        short: RelativeUnit(
          future: _f370,
          past: PluralForms(other: 'hai {0} h'),
          current: 'esta hora',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: _f371,
          past: PluralForms(other: 'hai {0} días', one: 'hai {0} día'),
          beforePrevious: 'antonte',
          previous: 'onte',
          current: 'hoxe',
          next: 'mañá',
          afterNext: 'pasadomañá',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'en {0} semanas', one: 'en {0} semana'),
          past: PluralForms(other: 'hai {0} semanas', one: 'hai {0} semana'),
          previous: 'a semana pasada',
          current: 'esta semana',
          next: 'a próxima semana',
        ),
        short: RelativeUnit(
          future: _f372,
          past: _f448,
          previous: 'a sem. pasada',
          current: 'esta sem.',
          next: 'a próxima sem.',
        ),
        narrow: RelativeUnit(
          future: _f372,
          past: _f448,
          previous: 'a sem. pas.',
          current: 'esta sem.',
          next: 'a próx. sem.',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: _f373,
          past: _f449,
          previous: 'o mes pasado',
          current: 'este mes',
          next: 'o próximo mes',
        ),
        narrow: RelativeUnit(
          future: _f373,
          past: _f449,
          previous: 'o mes pas.',
          current: 'este mes',
          next: 'o próx. mes',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'en {0} trimestres',
            one: 'en {0} trimestre',
          ),
          past: PluralForms(
            other: 'hai {0} trimestres',
            one: 'hai {0} trimestre',
          ),
          previous: 'o trimestre pasado',
          current: 'este trimestre',
          next: 'o próximo trimestre',
        ),
        short: RelativeUnit(
          future: _f374,
          past: PluralForms(other: 'hai {0} trim.'),
          previous: 'trim. pasado',
          current: 'este trim.',
          next: 'trim. seguinte',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: _f450,
          past: _f451,
          previous: 'o ano pasado',
          current: 'este ano',
          next: 'o próximo ano',
        ),
        narrow: RelativeUnit(
          future: _f450,
          past: _f451,
          previous: 'o ano pas.',
          current: 'este ano',
          next: 'o próx. ano',
        ),
      ),
    ),
    units: UnitData(
      second: _s261,
      minute: _s262,
      hour: _s263,
      day: ByStyle(long: _f345, narrow: _f3),
      week: _s264,
      month: ByStyle(long: _f349, narrow: _f162),
      year: ByStyle(
        long: _f452,
        narrow: PluralForms(other: '{0} a.'),
      ),
      byte: _s101,
      kilobyte: _s102,
      megabyte: _s103,
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} xigabytes', one: '{0} xigabyte'),
        short: _f11,
      ),
      terabyte: _s105,
      petabyte: _s106,
      meter: _s265,
      kilometer: _s266,
      foot: ByStyle(long: _f453, short: _f72),
      mile: ByStyle(long: _f356, short: _f122),
      gram: ByStyle(long: _f357, short: _f23),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} quilogramos', one: '{0} quilogramo'),
        short: _f25,
      ),
      ounce: ByStyle(long: _f359, short: _f75),
      pound: _s267,
      celsius: ByStyle(
        long: PluralForms(other: '{0} graos Celsius', one: '{0} grao Celsius'),
        short: _f27,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} graos Fahrenheit',
          one: '{0} grao Fahrenheit',
        ),
        short: _f28,
        narrow: _f79,
      ),
      kilometerPerHour: _s268,
      milePerHour: ByStyle(long: _f362, short: _f148),
      milliliter: _s233,
      liter: _s269,
      cubicMeter: _s270,
      fluidOunce: ByStyle(long: _f366, short: _f46),
      gallon: ByStyle(
        long: PluralForms(
          other: '{0} galóns estadounidenses',
          one: '{0} galón estadounidense',
        ),
        short: PluralForms(other: '{0} gal EUA'),
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} onzas líquidas imperiais',
          one: '{0} onza líquida imperial',
        ),
        short: _f183,
      ),
      gallonImperial: ByStyle(
        long: PluralForms(
          other: '{0} galóns imperiais',
          one: '{0} galón imperial',
        ),
        short: _f184,
      ),
      squareMeter: ByStyle(
        long: PluralForms(
          other: '{0} metros cadrados',
          one: '{0} metro cadrado',
        ),
        short: _f38,
      ),
      hectare: ByStyle(long: _f368, short: _f39),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} quilómetros cadrados',
          one: '{0} quilómetro cadrado',
        ),
        short: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} pés cadrados', one: '{0} pé cadrado'),
        short: _f89,
      ),
      acre: _s271,
      squareMile: ByStyle(
        long: PluralForms(
          other: '{0} millas cadradas',
          one: '{0} milla cadrada',
        ),
        short: _f128,
      ),
    ),
    unitLists: ByStyle(long: _l6, short: _l0),
    pluralRule: _plural7,
  ),
  'gsw': CldrLocaleData(
    locale: 'gsw',
    source: 'gsw',
    region: 'CH',
    relative: RelativeTimeData(
      second: _s30,
      minute: _s31,
      hour: _s32,
      day: ByStyle(
        long: RelativeUnit(
          future: _f135,
          past: _f136,
          beforePrevious: 'vorgeschter',
          previous: 'geschter',
          current: 'hüt',
          next: 'moorn',
          afterNext: 'übermoorn',
        ),
      ),
      week: _s33,
      month: _s34,
      quarter: _s35,
      year: _s36,
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} Sekunde'),
        short: _f141,
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} Minuute'),
        short: _f142,
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} Schtunde', one: '{0} Schtund'),
        short: _f143,
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} Tääg', one: '{0} Taag'),
        short: _f144,
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} Wuche'),
        short: _f145,
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} Mönet', one: '{0} Monet'),
        short: _f18,
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} Jahr'),
        short: _f146,
      ),
      byte: _s44,
      kilobyte: _s45,
      megabyte: _s46,
      gigabyte: _s47,
      terabyte: _s48,
      petabyte: _s49,
      meter: _s42,
      kilometer: _s50,
      foot: _s51,
      mile: _s52,
      gram: _s53,
      kilogram: _s54,
      ounce: _s55,
      pound: _s56,
      celsius: _s57,
      fahrenheit: _s58,
      kilometerPerHour: _s59,
      milePerHour: _s60,
      milliliter: _s61,
      liter: _s62,
      cubicMeter: _s63,
      fluidOunce: _s64,
      gallon: _s65,
      fluidOunceImperial: _s66,
      gallonImperial: _s9,
      squareMeter: _s67,
      hectare: _s68,
      squareKilometer: _s69,
      squareFoot: _s70,
      acre: _s71,
      squareMile: _s72,
    ),
    unitLists: ByStyle(
      long: ListPattern(
        two: '{0} und {1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0} und {1}',
      ),
    ),
    pluralRule: _plural0,
  ),
  'gu': CldrLocaleData(
    locale: 'gu',
    source: 'gu',
    region: 'IN',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} સેકંડમાં'),
          past: PluralForms(other: '{0} સેકંડ પહેલાં'),
          current: 'હમણાં',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} મિનિટમાં'),
          past: PluralForms(other: '{0} મિનિટ પહેલાં'),
          current: 'આ મિનિટ',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} કલાકમાં'),
          past: PluralForms(other: '{0} કલાક પહેલાં'),
          current: 'આ કલાક',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} દિવસમાં'),
          past: PluralForms(other: '{0} દિવસ પહેલાં'),
          beforePrevious: 'ગયા પરમદિવસે',
          previous: 'ગઈકાલે',
          current: 'આજે',
          next: 'આવતીકાલે',
          afterNext: 'પરમદિવસે',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} અઠવાડિયામાં'),
          past: PluralForms(other: '{0} અઠવાડિયા પહેલાં'),
          previous: 'ગયા અઠવાડિયે',
          current: 'આ અઠવાડિયે',
          next: 'આવતા અઠવાડિયે',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} અઠ. માં'),
          past: PluralForms(other: '{0} અઠ. પહેલાં'),
          previous: 'ગયા અઠવાડિયે',
          current: 'આ અઠવાડિયે',
          next: 'આવતા અઠવાડિયે',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} મહિનામાં'),
          past: PluralForms(other: '{0} મહિના પહેલાં'),
          previous: 'ગયા મહિને',
          current: 'આ મહિને',
          next: 'આવતા મહિને',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ત્રિમાસિકમાં'),
          past: PluralForms(other: '{0} ત્રિમાસિક પહેલાં'),
          previous: 'છેલ્લું ત્રિમાસિક',
          current: 'આ ત્રિમાસિક',
          next: 'પછીનું ત્રિમાસિક',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} વર્ષમાં'),
          past: PluralForms(other: '{0} વર્ષ પહેલાં'),
          previous: 'ગયા વર્ષે',
          current: 'આ વર્ષે',
          next: 'આવતા વર્ષે',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} સેકંડ'),
        narrow: PluralForms(other: '{0} સે'),
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} મિનિટ'),
        narrow: PluralForms(other: '{0} મિ'),
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} કલાક'),
        narrow: PluralForms(other: '{0} ક'),
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} દિવસ'),
        narrow: PluralForms(other: '{0} દિ'),
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} અઠવાડિયા', one: '{0} અઠવાડિયું'),
        short: PluralForms(other: '{0} અઠ.'),
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} મહિના', one: '{0} મહિનો'),
        narrow: PluralForms(other: '{0} મ'),
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} વર્ષ'),
        narrow: PluralForms(other: '{0} વ'),
      ),
      byte: ByStyle(long: PluralForms(other: '{0} બાઇટ')),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0} કિલોબાઇટ'),
        short: _f7,
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0} મેગાબાઇટ'),
        short: _f9,
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} ગીગાબાઇટ'),
        short: _f11,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} ટેરાબાઇટ'),
        short: _f13,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} પેટાબાઈટ્સ', one: '{0} પેટાબાઈટ'),
        short: _f15,
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} મીટર'),
        short: PluralForms(other: '{0} મી'),
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} કિલોમીટર'),
        short: PluralForms(other: '{0} કિમી'),
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} ફૂટ'),
        narrow: PluralForms(other: '{0} \''),
      ),
      mile: ByStyle(long: PluralForms(other: '{0} માઇલ')),
      gram: ByStyle(
        long: PluralForms(other: '{0} ગ્રામ'),
        short: PluralForms(other: '{0} ગ્રા'),
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} કિલોગ્રામ'),
        short: PluralForms(other: '{0} કિગ્રા'),
      ),
      ounce: ByStyle(long: PluralForms(other: '{0} ઔંસ')),
      pound: ByStyle(long: PluralForms(other: '{0} પાઉન્ડ')),
      celsius: ByStyle(
        long: PluralForms(other: '{0} ડિગ્રી સેલ્સિયસ'),
        short: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} ડિગ્રી ફેરનહીટ'),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} કિલોમીટર પ્રતિ કલાક'),
        short: PluralForms(other: '{0} કિમી/કલાક'),
        narrow: PluralForms(other: '{0} કિપ્રક'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} માઇલ પ્રતિ કલાક'),
        short: PluralForms(other: '{0} માઇલ/કલાક'),
      ),
      milliliter: ByStyle(long: PluralForms(other: '{0} મિલિલીટર')),
      liter: ByStyle(
        long: PluralForms(other: '{0} લિટર'),
        short: PluralForms(other: '{0} લિ'),
      ),
      cubicMeter: ByStyle(long: PluralForms(other: '{0} ઘન મીટર')),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} પ્રવાહી ઔંસ'),
        narrow: PluralForms(other: '{0} પ્ર. ઔંસ'),
      ),
      gallon: ByStyle(long: PluralForms(other: '{0} ગૅલન')),
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} ઇમ્પીરિયલ પ્રવાહી ઔંસ'),
        short: PluralForms(other: '{0} પ્રવાહી ઔંસ ઇમ્પીરિયલ'),
        narrow: PluralForms(other: '{0} પ્રવાહી ઔંસ ઈમ્પી.'),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} ઈમ્પિ. ગૅલન'),
        short: PluralForms(other: '{0} ગૅલન ઈમ્પિ.'),
        narrow: PluralForms(other: '{0} ગૅ. ઈમ્પિ.'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} ચોરસ મીટર'),
        narrow: PluralForms(other: '{0}ચો.મીટર'),
      ),
      hectare: ByStyle(long: PluralForms(other: '{0} હેક્ટર')),
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} ચોરસ કિલોમીટર'),
        short: PluralForms(other: '{0} ચોરસ કિમી'),
        narrow: PluralForms(other: '{0}ચો.કિમી'),
      ),
      squareFoot: ByStyle(long: PluralForms(other: '{0} ચોરસ ફૂટ')),
      acre: ByStyle(long: PluralForms(other: '{0} એકર')),
      squareMile: ByStyle(long: PluralForms(other: '{0} ચોરસ માઇલ')),
    ),
    unitLists: ByStyle(
      long: ListPattern(
        two: '{0} અને {1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0}, {1}',
      ),
      short: _l0,
    ),
    pluralRule: _plural1,
  ),
  'haw': CldrLocaleData(
    locale: 'haw',
    source: 'haw',
    region: 'US',
    relative: RelativeTimeData(
      second: _s30,
      minute: _s31,
      hour: _s32,
      day: ByStyle(
        long: RelativeUnit(
          future: _f135,
          past: _f136,
          previous: 'yesterday',
          current: 'today',
          next: 'tomorrow',
        ),
      ),
      week: _s33,
      month: _s34,
      quarter: _s35,
      year: _s36,
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} kekona'),
        short: _f141,
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} minuke'),
        short: _f142,
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} hola'),
        short: _f143,
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} lā'),
        short: _f144,
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} pule'),
        short: _f145,
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} mahina'),
        short: _f18,
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} makahiki'),
        short: _f146,
      ),
      byte: _s44,
      kilobyte: _s45,
      megabyte: _s46,
      gigabyte: _s47,
      terabyte: _s48,
      petabyte: _s49,
      meter: _s42,
      kilometer: _s50,
      foot: _s51,
      mile: _s52,
      gram: _s53,
      kilogram: _s54,
      ounce: _s55,
      pound: _s56,
      celsius: _s57,
      fahrenheit: ByStyle(long: _f79, narrow: _f29),
      kilometerPerHour: _s59,
      milePerHour: _s60,
      milliliter: _s61,
      liter: _s62,
      cubicMeter: _s63,
      fluidOunce: _s64,
      gallon: _s65,
      fluidOunceImperial: _s66,
      gallonImperial: _s9,
      squareMeter: _s67,
      hectare: _s68,
      squareKilometer: _s69,
      squareFoot: _s70,
      acre: _s71,
      squareMile: _s72,
    ),
    unitLists: _s23,
    pluralRule: _plural0,
  ),
  'he': CldrLocaleData(
    locale: 'he',
    source: 'he',
    region: 'IL',
    relative: _t7,
    units: _d8,
    unitLists: _s7,
    pluralRule: _plural16,
  ),
  'hi': CldrLocaleData(
    locale: 'hi',
    source: 'hi',
    region: 'IN',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} सेकंड में'),
          past: PluralForms(other: '{0} सेकंड पहले'),
          current: 'अब',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} से॰ में'),
          past: PluralForms(other: '{0} से॰ पहले'),
          current: 'अब',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} मिनट में'),
          past: PluralForms(other: '{0} मिनट पहले'),
          current: 'यह मिनट',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} मि॰ में'),
          past: PluralForms(other: '{0} मि॰ पहले'),
          current: 'यह मिनट',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} घंटे में'),
          past: PluralForms(other: '{0} घंटे पहले'),
          current: 'यह घंटा',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} घं॰ में'),
          past: PluralForms(other: '{0} घं॰ पहले'),
          current: 'यह घंटा',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: _f457,
          past: _f458,
          beforePrevious: 'परसों',
          previous: 'कल',
          current: 'आज',
          next: 'कल',
          afterNext: 'परसों',
        ),
        short: RelativeUnit(
          future: _f457,
          past: _f458,
          beforePrevious: 'परसों',
          previous: 'बीता कल',
          current: 'आज',
          next: 'आने वाला कल',
          afterNext: 'परसों',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} सप्ताह में'),
          past: PluralForms(other: '{0} सप्ताह पहले'),
          previous: 'पिछला सप्ताह',
          current: 'इस सप्ताह',
          next: 'अगला सप्ताह',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} माह में'),
          past: PluralForms(other: '{0} माह पहले'),
          previous: 'पिछला माह',
          current: 'इस माह',
          next: 'अगला माह',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: _f459,
          past: PluralForms(other: '{0} तिमाही पहले'),
          previous: 'अंतिम तिमाही',
          current: 'इस तिमाही',
          next: 'अगली तिमाही',
        ),
        short: RelativeUnit(
          future: _f459,
          past: PluralForms(
            other: '{0} तिमाहियों पहले',
            one: '{0} तिमाही पहले',
          ),
          previous: 'अंतिम तिमाही',
          current: 'इस तिमाही',
          next: 'अगली तिमाही',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} ति॰ में'),
          past: PluralForms(other: '{0} ति॰ पहले'),
          previous: 'अंतिम तिमाही',
          current: 'इस तिमाही',
          next: 'अगली तिमाही',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: _f460,
          past: _f461,
          previous: 'पिछला वर्ष',
          current: 'इस वर्ष',
          next: 'अगला वर्ष',
        ),
        narrow: RelativeUnit(
          future: _f460,
          past: _f461,
          previous: 'पिछले साल',
          current: 'इस साल',
          next: 'अगले साल',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} सेकंड'),
        short: PluralForms(other: '{0} से॰'),
        narrow: _f462,
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} मिनट'),
        short: PluralForms(other: '{0} मि॰'),
        narrow: PluralForms(other: '{0} मि'),
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} घंटे', one: '{0} घंटा'),
        short: PluralForms(other: '{0} घं॰'),
        narrow: PluralForms(other: '{0} घं'),
      ),
      day: ByStyle(
        long: _f463,
        narrow: PluralForms(other: '{0} दि'),
      ),
      week: ByStyle(long: PluralForms(other: '{0} सप्ताह')),
      month: ByStyle(
        long: PluralForms(other: '{0} महीने', one: '{0} महीना'),
        short: PluralForms(other: '{0} माह'),
      ),
      year: ByStyle(
        long: _f464,
        narrow: PluralForms(other: '{0} व'),
      ),
      byte: ByStyle(long: _f465),
      kilobyte: ByStyle(long: _f466, short: _f7),
      megabyte: ByStyle(long: _f467, short: _f9),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} गीगाबाइट'),
        short: _f11,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} टेराबाइट'),
        short: _f13,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} पेटाबाइट'),
        short: _f15,
      ),
      meter: ByStyle(long: _f468, short: _f469),
      kilometer: ByStyle(
        long: _f470,
        short: PluralForms(other: '{0} कि॰मी॰'),
        narrow: _f471,
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} फ़ीट', one: '{0} फ़ुट'),
        short: PluralForms(other: '{0} फ़ीट'),
        narrow: _f170,
      ),
      mile: ByStyle(long: PluralForms(other: '{0} मील')),
      gram: ByStyle(
        long: _f472,
        short: PluralForms(other: '{0} ग्रा॰'),
        narrow: PluralForms(other: '{0} ग्रा'),
      ),
      kilogram: ByStyle(
        long: _f473,
        short: PluralForms(other: '{0} कि॰ग्रा॰'),
        narrow: PluralForms(other: '{0} किग्रा'),
      ),
      ounce: ByStyle(
        long: _f474,
        narrow: PluralForms(other: '{0} औं॰'),
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} पौंड'),
        narrow: _f240,
      ),
      celsius: ByStyle(
        long: PluralForms(other: '{0} डिग्री सेल्सियस'),
        short: PluralForms(other: '{0}°से॰'),
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} डिग्री फ़ेरनहाइट'),
        short: PluralForms(other: '{0}°फ़ेरन'),
        narrow: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} किलोमीटर प्रति घंटा'),
        short: PluralForms(other: '{0} कि॰मी॰/घं॰'),
        narrow: PluralForms(other: '{0} किमी/घं'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} मील प्रति घंटा'),
        short: PluralForms(other: '{0} मी॰प्र॰घं॰'),
        narrow: PluralForms(other: '{0} मीप्रघं'),
      ),
      milliliter: ByStyle(
        long: _f475,
        short: PluralForms(other: '{0} मि॰ ली॰'),
        narrow: _f476,
      ),
      liter: ByStyle(
        long: _f477,
        short: PluralForms(other: '{0} ली॰'),
        narrow: _f478,
      ),
      cubicMeter: ByStyle(
        long: _f479,
        short: PluralForms(other: '{0} घन मी॰'),
        narrow: PluralForms(other: '{0} घन मी'),
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} फ़्लूइड आउंस'),
        narrow: _f46,
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0} गैलन'),
        narrow: PluralForms(other: '{0} गै'),
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} इम्पी॰ फ़्लुइड आउंस'),
        short: _f47,
        narrow: _f248,
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} इम्पीरियल गैलन'),
        short: PluralForms(other: '{0} इम्पी॰ गैलन'),
        narrow: PluralForms(other: '{0} इम्पी गैलन'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} वर्ग मीटर'),
        short: PluralForms(other: '{0} वर्ग मी॰'),
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} हेक्टेयर'),
        short: PluralForms(other: '{0} हे॰'),
      ),
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} वर्ग किलोमीटर'),
        short: PluralForms(other: '{0} वर्ग कि॰मी॰'),
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} वर्गफ़ीट', one: '{0} वर्गफ़ुट'),
        short: PluralForms(other: '{0} व॰फ़ी॰'),
        narrow: PluralForms(other: '{0} व फ़ी'),
      ),
      acre: ByStyle(long: PluralForms(other: '{0} एकड़')),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} वर्ग मील'),
        narrow: PluralForms(other: '{0} व मी', one: '{0} वर्ग मील'),
      ),
    ),
    unitLists: ByStyle(
      long: ListPattern(
        two: '{0} और {1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0} और {1}',
      ),
      short: _l0,
      narrow: ListPattern(
        two: '{0} {1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0} {1}',
      ),
    ),
    pluralRule: _plural1,
  ),
  'hr': CldrLocaleData(
    locale: 'hr',
    source: 'hr',
    region: 'HR',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(future: _f190, past: _f191, current: 'sad'),
        short: RelativeUnit(
          future: _f245,
          past: PluralForms(other: 'prije {0} s'),
          current: 'sad',
        ),
      ),
      minute: _s73,
      hour: ByStyle(
        long: _r2,
        short: RelativeUnit(
          future: _f246,
          past: PluralForms(other: 'prije {0} h'),
          current: 'ovaj sat',
        ),
      ),
      day: ByStyle(
        long: _r3,
        narrow: RelativeUnit(
          future: PluralForms(other: 'za {0} d'),
          past: PluralForms(other: 'prije {0} d'),
          beforePrevious: 'prekjučer',
          previous: 'jučer',
          current: 'danas',
          next: 'sutra',
          afterNext: 'prekosutra',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'za {0} tjedana',
            one: 'za {0} tjedan',
            few: 'za {0} tjedna',
          ),
          past: PluralForms(
            other: 'prije {0} tjedana',
            one: 'prije {0} tjedan',
            few: 'prije {0} tjedna',
          ),
          previous: 'prošli tjedan',
          current: 'ovaj tjedan',
          next: 'sljedeći tjedan',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'za {0} tj.'),
          past: PluralForms(other: 'prije {0} tj.'),
          previous: 'prošli tj.',
          current: 'ovaj tj.',
          next: 'sljedeći tj.',
        ),
      ),
      month: _s74,
      quarter: ByStyle(
        long: RelativeUnit(
          future: _f196,
          past: PluralForms(
            other: 'prije {0} kvartala',
            one: 'prije {0} kvartal',
          ),
          previous: 'prošli kvartal',
          current: 'ovaj kvartal',
          next: 'sljedeći kvartal',
        ),
        short: RelativeUnit(
          future: _f197,
          past: _f198,
          previous: 'prošli kv.',
          current: 'ovaj kv.',
          next: 'sljedeći kv.',
        ),
      ),
      year: ByStyle(
        long: _r4,
        short: RelativeUnit(
          future: _f201,
          past: _f202,
          previous: 'prošle god.',
          current: 'ove god.',
          next: 'sljedeće god.',
        ),
        narrow: RelativeUnit(
          future: _f201,
          past: _f202,
          previous: 'prošle g.',
          current: 'ove g.',
          next: 'sljedeće g.',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(long: _f203, short: _f141),
      minute: ByStyle(long: _f205, short: _f142, narrow: _f18),
      hour: _s75,
      day: _s76,
      week: ByStyle(
        long: PluralForms(
          other: '{0} tjedana',
          one: '{0} tjedan',
          few: '{0} tjedna',
        ),
        short: PluralForms(other: '{0} tj.'),
      ),
      month: _s77,
      year: ByStyle(long: _f208, short: _f480),
      byte: ByStyle(long: _f209),
      kilobyte: _s78,
      megabyte: _s79,
      gigabyte: _s80,
      terabyte: _s81,
      petabyte: _s82,
      meter: _s83,
      kilometer: _s84,
      foot: ByStyle(long: _f211, short: _f72, narrow: _f170),
      mile: _s86,
      gram: _s87,
      kilogram: _s88,
      ounce: _s89,
      pound: _s272,
      celsius: ByStyle(
        long: PluralForms(
          other: '{0} Celzijevih stupnjeva',
          one: '{0} Celzijev stupanj',
          few: '{0} Celzijeva stupnja',
        ),
        short: _f27,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} Fahrenheitovih stupnjeva',
          one: '{0} Fahrenheitov stupanj',
          few: '{0} Fahrenheitova stupnja',
        ),
        short: _f28,
      ),
      kilometerPerHour: _s90,
      milePerHour: _s91,
      milliliter: _s92,
      liter: ByStyle(
        long: PluralForms(
          other: '{0} litara',
          one: '{0} litra',
          few: '{0} litre',
        ),
        short: _f36,
      ),
      cubicMeter: _s93,
      fluidOunce: ByStyle(
        long: PluralForms(
          other: '{0} tekućih unci',
          one: '{0} tekuća unca',
          few: '{0} tekuće unce',
        ),
        short: _f46,
      ),
      gallon: _s94,
      fluidOunceImperial: ByStyle(
        long: _f219,
        short: _f220,
        narrow: PluralForms(other: '{0} i. fl oz'),
      ),
      gallonImperial: ByStyle(
        long: _f481,
        short: _f482,
        narrow: PluralForms(other: '{0} i. gal.'),
      ),
      squareMeter: _s95,
      hectare: ByStyle(
        long: PluralForms(
          other: '{0} hektara',
          one: '{0} hektar',
          few: '{0} hektra',
        ),
        short: _f39,
      ),
      squareKilometer: _s97,
      squareFoot: _s98,
      acre: ByStyle(
        long: _f221,
        short: PluralForms(other: '{0} kj'),
      ),
      squareMile: _s99,
    ),
    unitLists: ByStyle(long: _l3, narrow: _l1),
    pluralRule: _plural6,
  ),
  'hu': CldrLocaleData(
    locale: 'hu',
    source: 'hu',
    region: 'HU',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: _f483,
          past: PluralForms(other: '{0} másodperccel ezelőtt'),
          current: 'most',
        ),
        narrow: RelativeUnit(
          future: _f483,
          past: PluralForms(other: '{0} m.perce'),
          current: 'most',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: _f484,
          past: PluralForms(other: '{0} perccel ezelőtt'),
          current: 'ebben a percben',
        ),
        narrow: RelativeUnit(
          future: _f484,
          past: PluralForms(other: '{0} perce'),
          current: 'ebben a percben',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: _f485,
          past: PluralForms(other: '{0} órával ezelőtt'),
          current: 'ebben az órában',
        ),
        narrow: RelativeUnit(
          future: _f485,
          past: PluralForms(other: '{0} órája'),
          current: 'ebben az órában',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: _f486,
          past: PluralForms(other: '{0} nappal ezelőtt'),
          beforePrevious: 'tegnapelőtt',
          previous: 'tegnap',
          current: 'ma',
          next: 'holnap',
          afterNext: 'holnapután',
        ),
        short: RelativeUnit(
          future: _f486,
          past: PluralForms(other: '{0} napja'),
          beforePrevious: 'tegnapelőtt',
          previous: 'tegnap',
          current: 'ma',
          next: 'holnap',
          afterNext: 'holnapután',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: _f487,
          past: PluralForms(other: '{0} héttel ezelőtt'),
          previous: 'előző hét',
          current: 'ez a hét',
          next: 'következő hét',
        ),
        narrow: RelativeUnit(
          future: _f487,
          past: PluralForms(other: '{0} hete'),
          previous: 'előző hét',
          current: 'ez a hét',
          next: 'következő hét',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: _f488,
          past: PluralForms(other: '{0} hónappal ezelőtt'),
          previous: 'előző hónap',
          current: 'ez a hónap',
          next: 'következő hónap',
        ),
        narrow: RelativeUnit(
          future: _f488,
          past: PluralForms(other: '{0} hónapja'),
          previous: 'előző hónap',
          current: 'ez a hónap',
          next: 'következő hónap',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} negyedév múlva'),
          past: _f489,
          previous: 'előző negyedév',
          current: 'ez a negyedév',
          next: 'következő negyedév',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} n.év múlva'),
          past: _f489,
          previous: 'előző negyedév',
          current: 'ez a negyedév',
          next: 'következő negyedév',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: _f490,
          past: PluralForms(other: '{0} évvel ezelőtt'),
          previous: 'előző év',
          current: 'ez az év',
          next: 'következő év',
        ),
        narrow: RelativeUnit(
          future: _f490,
          past: PluralForms(other: '{0} éve'),
          previous: 'előző év',
          current: 'ez az év',
          next: 'következő év',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} másodperc'),
        short: PluralForms(other: '{0} mp'),
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} perc'),
        short: _f383,
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} óra'),
        short: PluralForms(other: '{0} ó'),
      ),
      day: ByStyle(long: PluralForms(other: '{0} nap')),
      week: ByStyle(long: PluralForms(other: '{0} hét')),
      month: ByStyle(
        long: PluralForms(other: '{0} hónap'),
        narrow: PluralForms(other: '{0} h.'),
      ),
      year: ByStyle(long: PluralForms(other: '{0} év')),
      byte: ByStyle(
        long: PluralForms(other: '{0} bájt'),
        narrow: _f6,
      ),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0} kilobájt'),
        short: _f7,
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0} megabájt'),
        short: _f9,
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} gigabájt'),
        short: _f11,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} terabájt'),
        short: _f13,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} petabájt'),
        short: _f15,
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} méter'),
        short: _f18,
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} kilométer'),
        short: _f20,
      ),
      foot: ByStyle(long: PluralForms(other: '{0} láb')),
      mile: ByStyle(
        long: PluralForms(other: '{0} mérföld'),
        short: PluralForms(other: '{0} mf'),
      ),
      gram: _s273,
      kilogram: _s274,
      ounce: ByStyle(
        long: PluralForms(other: '{0} uncia'),
        short: _f75,
        narrow: PluralForms(other: '{0} uncia', one: '{0} oz'),
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} font'),
        short: _f77,
        narrow: PluralForms(other: '{0} font', one: '{0} lb'),
      ),
      celsius: ByStyle(
        long: PluralForms(other: '{0} Celsius-fok'),
        short: _f27,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} Fahrenheit-fok'),
        short: _f28,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} kilométer per óra'),
        short: _f31,
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} mérföld per óra'),
        short: _f123,
      ),
      milliliter: _s2,
      liter: _s3,
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} köbméter'),
        short: _f37,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} folyadékuncia'),
        short: _f46,
      ),
      gallon: _s275,
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} bir. folyadék uncia'),
        short: PluralForms(other: '{0} bir. f. uncia'),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} birodalmi gallon'),
        short: PluralForms(other: '{0} bir. gal'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} négyzetméter'),
        short: _f38,
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} hektár'),
        short: _f39,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} négyzetkilométer'),
        short: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} négyzetláb'),
        short: _f89,
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} hold'),
        short: PluralForms(other: '{0} kh'),
        narrow: _f149,
      ),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} négyzetmérföld'),
        short: _f128,
      ),
    ),
    unitLists: ByStyle(
      long: ListPattern(
        two: '{0} és {1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0} és {1}',
      ),
    ),
    pluralRule: _plural0,
  ),
  'hy': CldrLocaleData(
    locale: 'hy',
    source: 'hy',
    region: 'AM',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} վայրկյանից'),
          past: PluralForms(other: '{0} վայրկյան առաջ'),
          current: 'հիմա',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} վրկ-ից'),
          past: PluralForms(other: '{0} վրկ առաջ'),
          current: 'հիմա',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} վ-ից'),
          past: PluralForms(other: '{0} վ առաջ'),
          current: 'հիմա',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} րոպեից'),
          past: PluralForms(other: '{0} րոպե առաջ'),
          current: 'այս րոպեին',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} ր-ից'),
          past: PluralForms(other: '{0} ր առաջ'),
          current: 'այս րոպեին',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ժամից'),
          past: PluralForms(other: '{0} ժամ առաջ'),
          current: 'այս ժամին',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} ժ-ից'),
          past: PluralForms(other: '{0} ժ առաջ'),
          current: 'այս ժամին',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: _f492,
          past: _f493,
          beforePrevious: 'նախանցյալ օրը',
          previous: 'երեկ',
          current: 'այսօր',
          next: 'վաղը',
          afterNext: 'վաղը չէ մյուս օրը',
        ),
        short: RelativeUnit(
          future: _f492,
          past: _f493,
          beforePrevious: 'երեկ չէ առաջի օրը',
          previous: 'երեկ',
          current: 'այսօր',
          next: 'վաղը',
          afterNext: 'վաղը չէ մյուս օրը',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} շաբաթից'),
          past: PluralForms(other: '{0} շաբաթ առաջ'),
          previous: 'նախորդ շաբաթ',
          current: 'այս շաբաթ',
          next: 'հաջորդ շաբաթ',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} շաբ-ից'),
          past: _f494,
          previous: 'նախորդ շաբաթ',
          current: 'այս շաբաթ',
          next: 'հաջորդ շաբաթ',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} շաբ անց'),
          past: _f494,
          previous: 'նախորդ շաբաթ',
          current: 'այս շաբաթ',
          next: 'հաջորդ շաբաթ',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ամսից'),
          past: PluralForms(other: '{0} ամիս առաջ'),
          previous: 'նախորդ ամիս',
          current: 'այս ամիս',
          next: 'հաջորդ ամիս',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} եռամսյակից'),
          past: PluralForms(other: '{0} եռամսյակ առաջ'),
          previous: 'նախորդ եռամսյակ',
          current: 'այս եռամսյակ',
          next: 'հաջորդ եռամսյակ',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} եռմս-ից'),
          past: PluralForms(other: '{0} եռմս առաջ'),
          previous: 'նախորդ եռամսյակ',
          current: 'այս եռամսյակ',
          next: 'հաջորդ եռամսյակ',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: _f495,
          past: PluralForms(other: '{0} տարի առաջ'),
          previous: 'նախորդ տարի',
          current: 'այս տարի',
          next: 'հաջորդ տարի',
        ),
        short: RelativeUnit(
          future: _f495,
          past: PluralForms(other: '{0} տ առաջ'),
          previous: 'նախորդ տարի',
          current: 'այս տարի',
          next: 'հաջորդ տարի',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} վայրկյան'),
        short: PluralForms(other: '{0} վրկ'),
        narrow: PluralForms(other: '{0} վ'),
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} րոպե'),
        short: PluralForms(other: '{0} ր'),
        narrow: PluralForms(other: '{0}ր'),
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} ժամ'),
        short: PluralForms(other: '{0} ժ'),
        narrow: PluralForms(other: '{0}ժ'),
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} օր'),
        narrow: PluralForms(other: '{0} օ'),
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} շաբաթ'),
        short: PluralForms(other: '{0} շաբ'),
        narrow: PluralForms(other: '{0} շ'),
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} ամիս'),
        short: PluralForms(other: '{0} ամս'),
        narrow: PluralForms(other: '{0}ա'),
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} տարի'),
        short: PluralForms(other: '{0} տ'),
      ),
      byte: ByStyle(
        long: PluralForms(other: '{0} բայթ'),
        short: PluralForms(other: '{0} Բ', one: '{0} բայթ'),
        narrow: PluralForms(other: '{0}Բ'),
      ),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0} կիլոբայթ'),
        short: PluralForms(other: '{0} կԲ'),
        narrow: PluralForms(other: '{0}կԲ'),
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0} մեգաբայթ'),
        short: PluralForms(other: '{0} ՄԲ'),
        narrow: PluralForms(other: '{0}ՄԲ'),
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} գիգաբայթ'),
        short: PluralForms(other: '{0} ԳԲ'),
        narrow: PluralForms(other: '{0}ԳԲ'),
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} տերաբայթ'),
        short: PluralForms(other: '{0} ՏԲ'),
        narrow: PluralForms(other: '{0}ՏԲ'),
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} պետաբայթ'),
        short: PluralForms(other: '{0} ՊԲ'),
        narrow: PluralForms(other: '{0}ՊԲ'),
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} մետր'),
        short: PluralForms(other: '{0} մ'),
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} կիլոմետր'),
        short: PluralForms(other: '{0} կմ'),
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} ֆուտ'),
        short: PluralForms(other: '{0} ֆտ'),
        narrow: _f170,
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} մղոն'),
        short: PluralForms(other: '{0} մղ'),
      ),
      gram: ByStyle(
        long: PluralForms(other: '{0} գրամ'),
        short: PluralForms(other: '{0} գ'),
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} կիլոգրամ'),
        short: PluralForms(other: '{0} կգ'),
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} ունկի'),
        short: PluralForms(other: '{0} ու'),
        narrow: PluralForms(other: '{0}ու'),
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} ֆունտ'),
        narrow: _f240,
      ),
      celsius: ByStyle(
        long: PluralForms(other: '{0} աստիճան ըստ Ցելսիուսի'),
        short: _f27,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} աստիճան ըստ Ֆարենհայթի'),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} կիլոմետր ժամում'),
        short: PluralForms(other: '{0} կմ/ժ'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} մղոն ժամում'),
        short: PluralForms(other: '{0} մղ/ժ'),
        narrow: PluralForms(other: '{0}մղ/ժ'),
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} միլիլիտր'),
        short: PluralForms(other: '{0} մլ'),
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} լիտր'),
        short: PluralForms(other: '{0} լ'),
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} խորանարդ մետր'),
        short: PluralForms(other: '{0} մ³'),
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} հեղուկ ունկի'),
        short: PluralForms(other: '{0} հղ. ու'),
        narrow: PluralForms(other: '{0}հղ.ու'),
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0} գալոն'),
        short: PluralForms(other: '{0} գալ'),
        narrow: PluralForms(other: '{0}գալ'),
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} անգլիական հեղուկ ունկի'),
        short: PluralForms(other: '{0} ա․ հ․ ու․'),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} անգլիական գալոն'),
        short: PluralForms(other: '{0} անգլ․ գալ'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} քառակուսի մետր'),
        short: PluralForms(other: '{0} մ²'),
        narrow: PluralForms(other: '{0}մ²'),
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} հեկտար'),
        short: PluralForms(other: '{0} հա'),
        narrow: PluralForms(other: '{0}հա'),
      ),
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} քառակուսի կիլոմետր'),
        short: PluralForms(other: '{0} կմ²'),
        narrow: PluralForms(other: '{0}կմ²'),
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} քառակուսի ֆուտ'),
        short: PluralForms(other: '{0} ֆտ²'),
        narrow: PluralForms(other: '{0}ֆտ²'),
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} ակր'),
        narrow: PluralForms(other: '{0}ակր'),
      ),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} քառակուսի մղոն'),
        short: PluralForms(other: '{0} մղ²'),
        narrow: PluralForms(other: '{0}մղ²'),
      ),
    ),
    unitLists: ByStyle(
      long: ListPattern(
        two: '{0} և {1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0} և {1}',
      ),
      short: ListPattern(
        two: '{0} և {1}',
        start: '{0} {1}',
        middle: '{0} {1}',
        end: '{0} և {1}',
      ),
      narrow: _l1,
    ),
    pluralRule: _plural17,
  ),
  'id': CldrLocaleData(
    locale: 'id',
    source: 'id',
    region: 'ID',
    relative: _t8,
    units: _d9,
    unitLists: _s23,
    pluralRule: _plural4,
  ),
  'in': CldrLocaleData(
    locale: 'in',
    source: 'id',
    region: 'ID',
    relative: _t8,
    units: _d9,
    unitLists: _s23,
    pluralRule: _plural4,
  ),
  'is': CldrLocaleData(
    locale: 'is',
    source: 'is',
    region: 'IS',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'eftir {0} sekúndur',
            one: 'eftir {0} sekúndu',
          ),
          past: PluralForms(
            other: 'fyrir {0} sekúndum',
            one: 'fyrir {0} sekúndu',
          ),
          current: 'núna',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'eftir {0} sek.'),
          past: PluralForms(other: 'fyrir {0} sek.'),
          current: 'núna',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} sek.'),
          past: PluralForms(other: '-{0} sek.'),
          current: 'núna',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'eftir {0} mínútur',
            one: 'eftir {0} mínútu',
          ),
          past: PluralForms(
            other: 'fyrir {0} mínútum',
            one: 'fyrir {0} mínútu',
          ),
          current: 'á þessari mínútu',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'eftir {0} mín.'),
          past: PluralForms(other: 'fyrir {0} mín.'),
          current: 'á þessari mínútu',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} mín.'),
          past: PluralForms(other: '-{0} mín.'),
          current: 'á þessari mínútu',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'eftir {0} klukkustundir',
            one: 'eftir {0} klukkustund',
          ),
          past: PluralForms(
            other: 'fyrir {0} klukkustundum',
            one: 'fyrir {0} klukkustund',
          ),
          current: 'þessa stundina',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'eftir {0} klst.'),
          past: PluralForms(other: 'fyrir {0} klst.'),
          current: 'þessa stundina',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} klst.'),
          past: PluralForms(other: '-{0} klst.'),
          current: 'þessa stundina',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'eftir {0} daga', one: 'eftir {0} dag'),
          past: PluralForms(other: 'fyrir {0} dögum', one: 'fyrir {0} degi'),
          beforePrevious: 'í fyrradag',
          previous: 'í gær',
          current: 'í dag',
          next: 'á morgun',
          afterNext: 'eftir tvo daga',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'eftir {0} vikur', one: 'eftir {0} viku'),
          past: PluralForms(other: 'fyrir {0} vikum', one: 'fyrir {0} viku'),
          previous: 'í síðustu viku',
          current: 'í þessari viku',
          next: 'í næstu viku',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'eftir {0} mánuði',
            one: 'eftir {0} mánuð',
          ),
          past: PluralForms(
            other: 'fyrir {0} mánuðum',
            one: 'fyrir {0} mánuði',
          ),
          previous: 'í síðasta mánuði',
          current: 'í þessum mánuði',
          next: 'í næsta mánuði',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'eftir {0} mán.'),
          past: PluralForms(other: 'fyrir {0} mán.'),
          previous: 'í síðasta mán.',
          current: 'í þessum mán.',
          next: 'í næsta mán.',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'eftir {0} ársfjórðunga',
            one: 'eftir {0} ársfjórðung',
          ),
          past: PluralForms(
            other: 'fyrir {0} ársfjórðungum',
            one: 'fyrir {0} ársfjórðungi',
          ),
          previous: 'síðasti ársfjórðungur',
          current: 'þessi ársfjórðungur',
          next: 'næsti ársfjórðungur',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'eftir {0} ársfj.'),
          past: PluralForms(other: 'fyrir {0} ársfj.'),
          previous: 'síðasti ársfj.',
          current: 'þessi ársfj.',
          next: 'næsti ársfj.',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'eftir {0} ár'),
          past: PluralForms(other: 'fyrir {0} árum', one: 'fyrir {0} ári'),
          previous: 'á síðasta ári',
          current: 'á þessu ári',
          next: 'á næsta ári',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} sekúndur', one: '{0} sekúnda'),
        short: _f204,
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} mínútur', one: '{0} mínúta'),
        short: PluralForms(other: '{0} mín.'),
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} klukkustundir', one: '{0} klukkustund'),
        short: PluralForms(other: '{0} klst.'),
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} dagar', one: '{0} dagur'),
        narrow: _f3,
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} vikur', one: '{0} vika'),
        narrow: PluralForms(other: '{0} v.'),
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} mánuðir', one: '{0} mánuður'),
        short: PluralForms(other: '{0} mán.'),
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} ár'),
        narrow: PluralForms(other: '{0}á'),
      ),
      byte: ByStyle(long: PluralForms(other: '{0} bæti')),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0} kílóbæti'),
        short: _f7,
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0} megabæti'),
        short: _f9,
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} gígabæti'),
        short: _f11,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} terabæti'),
        short: _f13,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} petabæti'),
        short: _f15,
        narrow: _f16,
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} metrar', one: '{0} metri'),
        short: _f18,
        narrow: _f163,
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} kílómetrar', one: '{0} kílómetri'),
        short: _f20,
      ),
      foot: ByStyle(long: PluralForms(other: '{0} fet')),
      mile: ByStyle(
        long: PluralForms(other: '{0} mílur', one: '{0} míla'),
        short: PluralForms(other: '{0} mí'),
      ),
      gram: ByStyle(
        long: PluralForms(other: '{0} grömm', one: '{0} gramm'),
        short: _f23,
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} kílógrömm', one: '{0} kílógramm'),
        short: _f25,
      ),
      ounce: ByStyle(long: _f512, short: _f75, narrow: _f512),
      pound: ByStyle(
        long: _f277,
        short: _f77,
        narrow: PluralForms(other: '{0} p.'),
      ),
      celsius: ByStyle(
        long: PluralForms(
          other: '{0} gráður á Celsíus',
          one: '{0} gráða á Celsíus',
        ),
        short: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} gráður á Fahrenheit',
          one: '{0} gráða á Fahrenheit',
        ),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} kílómetrar á klukkustund',
          one: '{0} kílómetri á klukkustund',
        ),
        short: PluralForms(other: '{0} km/klst.'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(
          other: '{0} mílur á klukkustund',
          one: '{0} míla á klukkustund',
        ),
        short: PluralForms(other: '{0} mílur/klst.', one: '{0} míla/klst.'),
        narrow: PluralForms(other: '{0} míl./klst.', one: '{0} míla/klst.'),
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} millilítrar', one: '{0} millilítri'),
        short: _f34,
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} lítrar', one: '{0} lítri'),
        short: _f36,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} rúmmetrar', one: '{0} rúmmetri'),
        short: _f37,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} vökvaúnsur', one: '{0} vökvaúnsa'),
        short: _f46,
      ),
      gallon: _s275,
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} breskar vökvaúnsur',
          one: '{0} bresk vökvaúnsa',
        ),
        short: PluralForms(other: '{0} breskar fl oz', one: '{0} bresk fl oz'),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} breskt gallon'),
        short: PluralForms(other: '{0} breskt gal.'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} fermetrar', one: '{0} fermetri'),
        short: _f38,
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} hektarar', one: '{0} hektari'),
        short: _f39,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} ferkílómetrar', one: '{0} ferkílómetri'),
        short: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} ferfet'),
        narrow: _f188,
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} ekrur', one: '{0} ekra'),
        short: PluralForms(other: '{0} ek.'),
      ),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} fermílur', one: '{0} fermíla'),
        narrow: PluralForms(other: '{0}mí²'),
      ),
    ),
    unitLists: ByStyle(
      long: _l4,
      narrow: ListPattern(
        two: '{0} og {1}',
        start: '{0} {1}',
        middle: '{0} {1}',
        end: '{0} og {1}',
      ),
    ),
    pluralRule: _plural18,
  ),
  'it': CldrLocaleData(
    locale: 'it',
    source: 'it',
    region: 'IT',
    relative: _t9,
    units: _d10,
    unitLists: _s290,
    pluralRule: _plural7,
  ),
  'it_CH': CldrLocaleData(
    locale: 'it_CH',
    source: 'it-CH',
    region: 'CH',
    relative: _t9,
    units: _d10,
    unitLists: _s290,
    pluralRule: _plural7,
  ),
  'iw': CldrLocaleData(
    locale: 'iw',
    source: 'he',
    region: 'IL',
    relative: _t7,
    units: _d8,
    unitLists: _s7,
    pluralRule: _plural16,
  ),
  'ja': CldrLocaleData(
    locale: 'ja',
    source: 'ja',
    region: 'JP',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(future: _f513, past: _f514, current: '今'),
        narrow: RelativeUnit(future: _f515, past: _f516, current: '今'),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} 分後'),
          past: PluralForms(other: '{0} 分前'),
          current: '1 分以内',
        ),
        narrow: RelativeUnit(future: _f517, past: _f518, current: '1 分以内'),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} 時間後'),
          past: PluralForms(other: '{0} 時間前'),
          current: '1 時間以内',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0}時間後'),
          past: PluralForms(other: '{0}時間前'),
          current: '1 時間以内',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: _f519,
          past: _f520,
          beforePrevious: '一昨日',
          previous: '昨日',
          current: '今日',
          next: '明日',
          afterNext: '明後日',
        ),
        narrow: RelativeUnit(
          future: _f521,
          past: _f522,
          beforePrevious: '一昨日',
          previous: '昨日',
          current: '今日',
          next: '明日',
          afterNext: '明後日',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} 週間後'),
          past: PluralForms(other: '{0} 週間前'),
          previous: '先週',
          current: '今週',
          next: '来週',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0}週間後'),
          past: PluralForms(other: '{0}週間前'),
          previous: '先週',
          current: '今週',
          next: '来週',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} か月後'),
          past: PluralForms(other: '{0} か月前'),
          previous: '先月',
          current: '今月',
          next: '来月',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0}か月後'),
          past: PluralForms(other: '{0}か月前'),
          previous: '先月',
          current: '今月',
          next: '来月',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} 四半期後'),
          past: PluralForms(other: '{0} 四半期前'),
          previous: '前四半期',
          current: '今四半期',
          next: '翌四半期',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0}四半期後'),
          past: PluralForms(other: '{0}四半期前'),
          previous: '前四半期',
          current: '今四半期',
          next: '翌四半期',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: _f523,
          past: _f524,
          previous: '昨年',
          current: '今年',
          next: '来年',
        ),
        narrow: RelativeUnit(
          future: _f525,
          past: _f526,
          previous: '昨年',
          current: '今年',
          next: '来年',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(long: _f527, narrow: _f158),
      minute: ByStyle(
        long: PluralForms(other: '{0} 分'),
        narrow: _f163,
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} 時間'),
        narrow: _f160,
      ),
      day: ByStyle(long: _f528, narrow: _f161),
      week: ByStyle(
        long: PluralForms(other: '{0} 週間'),
        narrow: _f302,
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} か月'),
        narrow: _f163,
      ),
      year: ByStyle(long: _f529, narrow: _f304),
      byte: ByStyle(
        long: PluralForms(other: '{0} バイト'),
        short: _f147,
        narrow: _f239,
      ),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0} キロバイト'),
        short: PluralForms(other: '{0} KB'),
        narrow: PluralForms(other: '{0}KB'),
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0} メガバイト'),
        short: _f9,
        narrow: _f10,
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} ギガバイト'),
        short: _f11,
        narrow: _f12,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} テラバイト'),
        short: _f13,
        narrow: _f14,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} ペタバイト'),
        short: _f15,
        narrow: _f16,
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} メートル'),
        short: _f18,
        narrow: _f163,
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} キロメートル'),
        short: _f20,
        narrow: _f169,
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} フィート'),
        short: _f72,
        narrow: _f170,
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} マイル'),
        short: _f122,
        narrow: _f171,
      ),
      gram: ByStyle(
        long: PluralForms(other: '{0} グラム'),
        short: _f23,
        narrow: _f172,
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} キログラム'),
        short: _f25,
        narrow: _f173,
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} オンス'),
        short: _f75,
        narrow: _f174,
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} ポンド'),
        short: _f77,
        narrow: _f175,
      ),
      celsius: ByStyle(
        long: PluralForms(other: '摂氏 {0} 度'),
        short: _f78,
      ),
      fahrenheit: _s291,
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '時速 {0} キロメートル'),
        short: _f31,
        narrow: _f176,
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '時速 {0} マイル'),
        short: _f123,
        narrow: _f177,
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} ミリリットル'),
        short: _f34,
        narrow: _f178,
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} リットル'),
        short: _f242,
        narrow: _f243,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} 立方メートル'),
        short: _f37,
        narrow: _f180,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} 液量オンス'),
        short: _f46,
        narrow: _f181,
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0} ガロン'),
        short: _f154,
        narrow: _f182,
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} 英液量オンス'),
        short: _f394,
        narrow: PluralForms(other: '{0}Imp fl oz'),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} 英ガロン'),
        short: _f48,
        narrow: _f530,
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} 平方メートル'),
        short: _f38,
        narrow: _f185,
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} ヘクタール'),
        short: _f39,
        narrow: _f186,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} 平方キロメートル'),
        short: _f40,
        narrow: _f187,
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} 平方フィート'),
        short: _f89,
        narrow: _f188,
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} エーカー'),
        short: _f149,
        narrow: _f43,
      ),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} 平方マイル'),
        short: _f128,
        narrow: _f189,
      ),
    ),
    unitLists: _s292,
    pluralRule: _plural4,
  ),
  'ka': CldrLocaleData(
    locale: 'ka',
    source: 'ka',
    region: 'GE',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: _f531,
          past: PluralForms(other: '{0} წამის წინ'),
          current: 'ახლა',
        ),
        short: RelativeUnit(
          future: _f531,
          past: PluralForms(other: '{0} წმ წინ'),
          current: 'ახლა',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: _f532,
          past: PluralForms(other: '{0} წუთის წინ'),
          current: 'ამ წუთში',
        ),
        short: RelativeUnit(
          future: _f532,
          past: PluralForms(other: '{0} წთ წინ'),
          current: 'ამ წუთში',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: _f533,
          past: PluralForms(other: '{0} საათის წინ'),
          current: 'ამ საათში',
        ),
        short: RelativeUnit(
          future: _f533,
          past: PluralForms(other: '{0} სთ წინ'),
          current: 'ამ საათში',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} დღეში'),
          past: PluralForms(other: '{0} დღის წინ'),
          beforePrevious: 'გუშინწინ',
          previous: 'გუშინ',
          current: 'დღეს',
          next: 'ხვალ',
          afterNext: 'ზეგ',
        ),
      ),
      week: ByStyle(
        long: _r26,
        short: RelativeUnit(
          future: _f534,
          past: PluralForms(other: '{0} კვ. წინ'),
          previous: 'გასულ კვირაში',
          current: 'ამ კვირაში',
          next: 'მომავალ კვირაში',
        ),
        narrow: _r26,
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} თვეში'),
          past: PluralForms(other: '{0} თვის წინ'),
          previous: 'გასულ თვეს',
          current: 'ამ თვეში',
          next: 'მომავალ თვეს',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: _f535,
          past: PluralForms(other: '{0} კვარტალის წინ'),
          previous: 'გასულ კვარტალში',
          current: 'ამ კვარტალში',
          next: 'შემდეგ კვარტალში',
        ),
        short: RelativeUnit(
          future: _f535,
          past: PluralForms(other: '{0} კვარტ. წინ'),
          previous: 'გასულ კვარტალში',
          current: 'ამ კვარტალში',
          next: 'შემდეგ კვარტალში',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} წელიწადში'),
          past: _f536,
          previous: 'გასულ წელს',
          current: 'ამ წელს',
          next: 'მომავალ წელს',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} წელში'),
          past: _f536,
          previous: 'გასულ წელს',
          current: 'ამ წელს',
          next: 'მომავალ წელს',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} წამი'),
        short: PluralForms(other: '{0} წმ'),
        narrow: PluralForms(other: '{0}წმ'),
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} წუთი'),
        short: PluralForms(other: '{0} წთ'),
        narrow: PluralForms(other: '{0}წთ'),
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} საათი'),
        short: PluralForms(other: '{0} სთ'),
        narrow: PluralForms(other: '{0}სთ'),
      ),
      day: ByStyle(long: PluralForms(other: '{0} დღე')),
      week: ByStyle(
        long: PluralForms(other: '{0} კვირა'),
        short: PluralForms(other: '{0} კვრ'),
      ),
      month: ByStyle(long: PluralForms(other: '{0} თვე')),
      year: ByStyle(
        long: PluralForms(other: '{0} წელი'),
        short: PluralForms(other: '{0} წ'),
      ),
      byte: ByStyle(long: PluralForms(other: '{0} ბაიტი')),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0} კილობაიტი'),
        short: PluralForms(other: '{0} კბაიტი'),
      ),
      megabyte: ByStyle(long: PluralForms(other: '{0} მეგაბაიტი')),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} გიგაბაიტი'),
        narrow: PluralForms(other: '{0} გბაიტი'),
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} ტერაბაიტი'),
        short: PluralForms(other: '{0} ტბაიტი'),
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} პეტაბაიტი', one: '{0} პბაიტი'),
        short: PluralForms(other: '{0} პბაიტი'),
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} მეტრი'),
        short: PluralForms(other: '{0} მ'),
        narrow: PluralForms(other: '{0}მ'),
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} კილომეტრი'),
        short: PluralForms(other: '{0} კმ'),
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} ფუტი'),
        short: PluralForms(other: '{0} ფტ'),
      ),
      mile: ByStyle(long: PluralForms(other: '{0} მილი')),
      gram: ByStyle(
        long: PluralForms(other: '{0} გრამი'),
        short: PluralForms(other: '{0} გ'),
        narrow: PluralForms(other: '{0}გ'),
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} კილოგრამი'),
        short: PluralForms(other: '{0} კგ'),
        narrow: PluralForms(other: '{0}კგ'),
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} უნცია'),
        short: PluralForms(other: '{0} უნც'),
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} ფუნტი'),
        short: PluralForms(other: '{0} ფნტ'),
      ),
      celsius: ByStyle(
        long: PluralForms(other: '{0} გრადუსი ცელსიუსით'),
        short: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} გრადუსი ფარენჰეიტით'),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} კილომეტრი საათში'),
        short: PluralForms(other: '{0} კმ/სთ'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} მილი საათში'),
        short: PluralForms(other: '{0} მილი/სთ'),
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} მილილიტრი'),
        short: PluralForms(other: '{0} მილილ.'),
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} ლიტრი'),
        short: PluralForms(other: '{0} ლ'),
        narrow: PluralForms(other: '{0}ლ'),
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} კუბური მეტრი'),
        short: PluralForms(other: '{0} მ³'),
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} თხევადი უნცია'),
        short: PluralForms(other: '{0} თხ. უნცია'),
      ),
      gallon: ByStyle(long: PluralForms(other: '{0} გალონი')),
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} ბრიტ. თხევადი უნცია'),
        short: PluralForms(other: '{0} ბრიტ. თხევ. უნც.'),
        narrow: PluralForms(other: '{0} ბრიტანული თხევადი უნცია'),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} იმპ. გალონი'),
        short: PluralForms(other: '{0} იმპ. გალ.'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} კვადრატული მეტრი'),
        short: PluralForms(other: '{0} მ²'),
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} ჰექტარი'),
        short: PluralForms(other: '{0} ჰა'),
      ),
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} კვადრატული კილომეტრი'),
        short: PluralForms(other: '{0} კმ²'),
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} კვადრატული ფუტი'),
        short: PluralForms(other: '{0} ფტ²'),
      ),
      acre: ByStyle(long: PluralForms(other: '{0} აკრი')),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} კვადრატული მილი'),
        short: PluralForms(other: '{0} მილი²'),
      ),
    ),
    unitLists: _s23,
    pluralRule: _plural0,
  ),
  'kk': CldrLocaleData(
    locale: 'kk',
    source: 'kk',
    region: 'KZ',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} секундтан кейін'),
          past: PluralForms(other: '{0} секунд бұрын'),
          current: 'қазір',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} сек. кейін'),
          past: PluralForms(other: '{0} сек. бұрын'),
          current: 'қазір',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} минуттан кейін'),
          past: PluralForms(other: '{0} минут бұрын'),
          current: 'осы минут',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} мин. кейін'),
          past: PluralForms(other: '{0} мин. бұрын'),
          current: 'осы минут',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} сағаттан кейін'),
          past: PluralForms(other: '{0} сағат бұрын'),
          current: 'осы сағат',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} сағ. кейін'),
          past: PluralForms(other: '{0} сағ. бұрын'),
          current: 'осы сағат',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: _f537,
          past: _f538,
          beforePrevious: 'алдыңгүні',
          previous: 'кеше',
          current: 'бүгін',
          next: 'ертең',
          afterNext: 'бүрсігүні',
        ),
        short: RelativeUnit(
          future: _f537,
          past: _f538,
          beforePrevious: 'алдыңғы күні',
          previous: 'кеше',
          current: 'бүгін',
          next: 'ертең',
          afterNext: 'бүрсігүні',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} аптадан кейін'),
          past: PluralForms(other: '{0} апта бұрын'),
          previous: 'өткен апта',
          current: 'осы апта',
          next: 'келесі апта',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} ап. кейін'),
          past: PluralForms(other: '{0} ап. бұрын'),
          previous: 'өткен апта',
          current: 'осы апта',
          next: 'келесі апта',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} айдан кейін'),
          past: PluralForms(other: '{0} ай бұрын'),
          previous: 'өткен ай',
          current: 'осы ай',
          next: 'келесі ай',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} тоқсаннан кейін'),
          past: PluralForms(other: '{0} тоқсан бұрын'),
          previous: 'өткен тоқсан',
          current: 'осы тоқсан',
          next: 'келесі тоқсан',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} тқс. кейін'),
          past: PluralForms(other: '{0} тқс. бұрын'),
          previous: 'өткен тоқсан',
          current: 'осы тоқсан',
          next: 'келесі тоқсан',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} жылдан кейін'),
          past: PluralForms(other: '{0} жыл бұрын'),
          previous: 'былтыр',
          current: 'биыл',
          next: 'келесі жыл',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} ж. кейін'),
          past: PluralForms(other: '{0} ж. бұрын'),
          previous: 'былтыр',
          current: 'биыл',
          next: 'келесі жыл',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(long: _f539, short: _f93),
      minute: _s293,
      hour: ByStyle(
        long: PluralForms(other: '{0} сағат'),
        short: PluralForms(other: '{0} сағ'),
      ),
      day: ByStyle(
        long: _f540,
        narrow: PluralForms(other: '{0} к.'),
      ),
      week: ByStyle(
        long: _f541,
        short: PluralForms(other: '{0} ап.'),
      ),
      month: _s294,
      year: ByStyle(long: _f542, short: _f543),
      byte: _s295,
      kilobyte: _s296,
      megabyte: ByStyle(
        long: _f545,
        short: PluralForms(other: '{0} MБ'),
      ),
      gigabyte: _s297,
      terabyte: ByStyle(
        long: _f546,
        short: PluralForms(other: '{0} TБ'),
      ),
      petabyte: _s298,
      meter: _s299,
      kilometer: _s300,
      foot: _s301,
      mile: ByStyle(long: _f549),
      gram: ByStyle(long: _f550, short: _f104),
      kilogram: _s302,
      ounce: ByStyle(long: _f551, short: _f106, narrow: _f551),
      pound: ByStyle(long: _f552),
      celsius: ByStyle(
        long: PluralForms(other: '{0} Цельсий градусы'),
        short: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} Фаренгейт градусы'),
        short: _f79,
        narrow: _f29,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} километр/сағат'),
        short: PluralForms(other: '{0} км/сағ'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} миль/сағат'),
        short: PluralForms(other: '{0} миль/сағ'),
      ),
      milliliter: _s303,
      liter: _s304,
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} текше метр'),
        short: _f109,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} сұйық унция'),
        short: PluralForms(other: '{0} сұй. унц.'),
      ),
      gallon: ByStyle(long: _f553, short: _f554),
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} имп. сұйық унция'),
        short: PluralForms(other: '{0} имп. сұй. унция'),
        narrow: PluralForms(other: '{0} имп. сұй. унц.'),
      ),
      gallonImperial: ByStyle(long: PluralForms(other: '{0} имп. галлон')),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} шаршы метр'),
        short: _f111,
      ),
      hectare: _s305,
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} шаршы километр'),
        short: _f113,
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} шаршы фут'),
        short: _f555,
      ),
      acre: _s306,
      squareMile: ByStyle(
        long: PluralForms(other: '{0} шаршы миль'),
        short: _f556,
      ),
    ),
    unitLists: _s25,
    pluralRule: _plural0,
  ),
  'km': CldrLocaleData(
    locale: 'km',
    source: 'km',
    region: 'KH',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} វិនាទីទៀត'),
          past: PluralForms(other: '{0} វិនាទី\u{200B}មុន'),
          current: 'ឥឡូវ',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: _f557,
          past: PluralForms(other: '{0} នាទី\u{200B}មុន'),
          current: 'នាទីនេះ',
        ),
        short: RelativeUnit(
          future: _f557,
          past: PluralForms(other: '{0} នាទី\u{200B}\u{200B}មុន'),
          current: 'នាទីនេះ',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ក្នុង\u{200B}រយៈ\u{200B}ពេល {0} ម៉ោង'),
          past: _f558,
          current: 'ម៉ោងនេះ',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} ម៉ោងទៀត'),
          past: _f558,
          current: 'ម៉ោងនេះ',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: _f559,
          past: PluralForms(other: '{0} ថ្ងៃ\u{200B}មុន'),
          beforePrevious: 'ម្សិល\u{200B}ម៉្ងៃ',
          previous: 'ម្សិលមិញ',
          current: 'ថ្ងៃ\u{200B}នេះ',
          next: 'ថ្ងៃ\u{200B}ស្អែក',
          afterNext: '\u{200B}ខាន\u{200B}ស្អែក',
        ),
        short: RelativeUnit(
          future: _f559,
          past: PluralForms(other: '{0} ថ្ងៃ\u{200B}\u{200B}មុន'),
          beforePrevious: 'ម្សិល\u{200B}ម៉្ងៃ',
          previous: 'ម្សិលមិញ',
          current: 'ថ្ងៃ\u{200B}នេះ',
          next: 'ថ្ងៃស្អែក',
          afterNext: '\u{200B}ខាន\u{200B}ស្អែក',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} សប្ដាហ៍ទៀត'),
          past: PluralForms(other: '{0} សប្ដាហ៍\u{200B}មុន'),
          previous: 'សប្ដាហ៍\u{200B}មុន',
          current: 'សប្ដាហ៍\u{200B}នេះ',
          next: 'សប្ដាហ៍\u{200B}ក្រោយ',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ខែទៀត'),
          past: PluralForms(other: '{0} ខែមុន'),
          previous: 'ខែ\u{200B}មុន',
          current: 'ខែ\u{200B}នេះ',
          next: 'ខែ\u{200B}ក្រោយ',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ត្រីមាសទៀត'),
          past: PluralForms(other: '{0} ត្រីមាស\u{200B}មុន'),
          previous: 'ត្រីមាស\u{200B}មុន',
          current: 'ត្រីមាស\u{200B}នេះ',
          next: 'ត្រីមាស\u{200B}ក្រោយ',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ឆ្នាំទៀត'),
          past: PluralForms(other: '{0} ឆ្នាំ\u{200B}មុន'),
          previous: 'ឆ្នាំ\u{200B}មុន',
          current: 'ឆ្នាំ\u{200B}នេះ',
          next: 'ឆ្នាំ\u{200B}ក្រោយ',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(long: PluralForms(other: '{0} វិនាទី')),
      minute: ByStyle(
        long: PluralForms(other: '{0} នាទី'),
        short: PluralForms(other: '{0}\u{A0}នាទី'),
      ),
      hour: ByStyle(long: PluralForms(other: '{0} ម៉ោង')),
      day: ByStyle(long: PluralForms(other: '{0} ថ្ងៃ')),
      week: ByStyle(long: PluralForms(other: '{0} សប្ដាហ៍')),
      month: ByStyle(long: PluralForms(other: '{0} ខែ')),
      year: ByStyle(long: PluralForms(other: '{0} ឆ្នាំ')),
      byte: ByStyle(
        long: PluralForms(other: '{0} បៃ'),
        short: _f147,
      ),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0}\u{A0}គីឡូបៃ'),
        short: _f7,
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0}\u{A0}មេកាបៃ'),
        short: _f9,
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} ជីកាបៃ'),
        short: _f11,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} តេរ៉ាបៃ'),
        short: _f13,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} ប៉េតាបៃ'),
        short: _f15,
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} ម៉ែត្រ'),
        short: PluralForms(other: '{0} ម'),
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} គីឡូម៉ែត្រ'),
        short: PluralForms(other: '{0} គម'),
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} ហ្វីត'),
        short: _f72,
        narrow: _f170,
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} ម៉ាយ'),
        short: _f122,
        narrow: PluralForms(other: '{0} ម៉.'),
      ),
      gram: ByStyle(
        long: PluralForms(other: '{0} ក្រាម'),
        short: _f23,
        narrow: _f172,
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} គីឡូក្រាម'),
        short: _f25,
        narrow: _f173,
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} អោន'),
        short: _f75,
        narrow: PluralForms(other: '{0} អ.'),
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} ផោន'),
        short: _f77,
        narrow: _f240,
      ),
      celsius: ByStyle(
        long: PluralForms(other: '{0} អង្សាសេ'),
        short: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0}\u{A0}អង្សា\u{200B}ហ្វារិនហៃ'),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} គីឡូម៉ែត្រ\u{200B}ក្នុង\u{200B}មួយ\u{200B}ម៉ោង',
        ),
        short: _f319,
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} ម៉ាយក្នុងមួយម៉ោង'),
        short: _f123,
        narrow: PluralForms(other: '{0} ម៉./ម៉'),
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} មិល្លីលីត្រ'),
        short: _f82,
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} លីត្រ'),
        short: _f242,
        narrow: _f243,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} ម៉ែត្រគូប'),
        short: _f37,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} អោន\u{200B}វត្ថុ\u{200B}រាវ'),
        short: _f46,
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0}\u{A0}ហ្គាឡុង'),
        short: _f154,
      ),
      fluidOunceImperial: _s66,
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} អ៊ីមភៀរៀលហ្គាឡុង'),
        short: _f48,
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} ម៉ែត្រ\u{200B}ការ៉េ'),
        short: _f38,
        narrow: PluralForms(other: '{0} ម².'),
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} ហិកតា'),
        short: _f39,
        narrow: PluralForms(other: '{0} ហ.'),
      ),
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} គីឡូម៉ែត្រ\u{200B}ការ៉េ'),
        short: _f40,
        narrow: PluralForms(other: '{0} គ.ម².'),
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} ហ្វីត\u{200B}ការ៉េ'),
        short: _f89,
        narrow: PluralForms(other: '{0} ហ្វ².'),
      ),
      acre: ByStyle(long: _f560, short: _f149, narrow: _f560),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} ម៉ាយការ៉េ'),
        short: _f128,
        narrow: PluralForms(other: '{0} ម៉².'),
      ),
    ),
    unitLists: _s25,
    pluralRule: _plural4,
  ),
  'kn': CldrLocaleData(
    locale: 'kn',
    source: 'kn',
    region: 'IN',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: '{0} ಸೆಕೆಂಡ್\u{200C}ಗಳಲ್ಲಿ',
            one: '{0} ಸೆಕೆಂಡ್\u{200C}ನಲ್ಲಿ',
          ),
          past: PluralForms(
            other: '{0} ಸೆಕೆಂಡುಗಳ ಹಿಂದೆ',
            one: '{0} ಸೆಕೆಂಡ್ ಹಿಂದೆ',
          ),
          current: 'ಈಗ',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ನಿಮಿಷಗಳಲ್ಲಿ', one: '{0} ನಿಮಿಷದಲ್ಲಿ'),
          past: PluralForms(
            other: '{0} ನಿಮಿಷಗಳ ಹಿಂದೆ',
            one: '{0} ನಿಮಿಷದ ಹಿಂದೆ',
          ),
          current: 'ಈ ನಿಮಿಷ',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ಗಂಟೆಗಳಲ್ಲಿ', one: '{0} ಗಂಟೆಯಲ್ಲಿ'),
          past: PluralForms(other: '{0} ಗಂಟೆಗಳ ಹಿಂದೆ', one: '{0} ಗಂಟೆ ಹಿಂದೆ'),
          current: 'ಈ ಗಂಟೆ',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ದಿನಗಳಲ್ಲಿ', one: '{0} ದಿನದಲ್ಲಿ'),
          past: PluralForms(other: '{0} ದಿನಗಳ ಹಿಂದೆ', one: '{0} ದಿನದ ಹಿಂದೆ'),
          beforePrevious: 'ಮೊನ್ನೆ',
          previous: 'ನಿನ್ನೆ',
          current: 'ಇಂದು',
          next: 'ನಾಳೆ',
          afterNext: 'ನಾಡಿದ್ದು',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ವಾರಗಳಲ್ಲಿ', one: '{0} ವಾರದಲ್ಲಿ'),
          past: PluralForms(other: '{0} ವಾರಗಳ ಹಿಂದೆ', one: '{0} ವಾರದ ಹಿಂದೆ'),
          previous: 'ಕಳೆದ ವಾರ',
          current: 'ಈ ವಾರ',
          next: 'ಮುಂದಿನ ವಾರ',
        ),
      ),
      month: ByStyle(
        long: _r27,
        short: RelativeUnit(
          future: _f561,
          past: PluralForms(
            other: '{0} ತಿಂಗಳುಗಳ ಹಿಂದೆ',
            one: '{0} ತಿಂಗಳು ಹಿಂದೆ',
          ),
          previous: 'ಕಳೆದ ತಿಂಗಳು',
          current: 'ಈ ತಿಂಗಳು',
          next: 'ಮುಂದಿನ ತಿಂಗಳು',
        ),
        narrow: _r27,
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: '{0} ತ್ರೈಮಾಸಿಕಗಳಲ್ಲಿ',
            one: '{0} ತ್ರೈಮಾಸಿಕದಲ್ಲಿ',
          ),
          past: PluralForms(
            other: '{0} ತ್ರೈಮಾಸಿಕಗಳ ಹಿಂದೆ',
            one: '{0} ತ್ರೈಮಾಸಿಕದ ಹಿಂದೆ',
          ),
          previous: 'ಹಿಂದಿನ ತ್ರೈಮಾಸಿಕ',
          current: 'ಈ ತ್ರೈಮಾಸಿಕ',
          next: 'ಮುಂದಿನ ತ್ರೈಮಾಸಿಕ',
        ),
        short: RelativeUnit(
          future: PluralForms(
            other: '{0} ತ್ರೈಮಾಸಿಕಗಳಲ್ಲಿ',
            one: '{0} ತ್ರೈ.ಮಾ.ದಲ್ಲಿ',
          ),
          past: _f562,
          previous: 'ಕಳೆದ ತ್ರೈಮಾಸಿಕ',
          current: 'ಈ ತ್ರೈಮಾಸಿಕ',
          next: 'ಮುಂದಿನ ತ್ರೈಮಾಸಿಕ',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} ತ್ರೈಮಾಸಿಕಗಳಲ್ಲಿ'),
          past: _f562,
          previous: 'ಕಳೆದ ತ್ರೈಮಾಸಿಕ',
          current: 'ಈ ತ್ರೈಮಾಸಿಕ',
          next: 'ಮುಂದಿನ ತ್ರೈಮಾಸಿಕ',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: _f563,
          past: _f564,
          previous: 'ಹಿಂದಿನ ವರ್ಷ',
          current: 'ಈ ವರ್ಷ',
          next: 'ಮುಂದಿನ ವರ್ಷ',
        ),
        short: RelativeUnit(
          future: _f563,
          past: _f564,
          previous: 'ಕಳೆದ ವರ್ಷ',
          current: 'ಈ ವರ್ಷ',
          next: 'ಮುಂದಿನ ವರ್ಷ',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} ಸೆಕೆಂಡುಗಳು', one: '{0} ಸೆಕೆಂಡ್'),
        short: PluralForms(other: '{0} ಸೆಕೆಂ'),
        narrow: PluralForms(other: '{0} ಸೆಕೆಂ', one: '{0}ಸೆಕೆಂ'),
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} ನಿಮಿಷಗಳು', one: '{0} ನಿಮಿಷ'),
        short: PluralForms(other: '{0} ನಿಮಿ'),
        narrow: PluralForms(other: '{0}ನಿಮಿ'),
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} ಗಂಟೆಗಳು', one: '{0} ಗಂಟೆ'),
        short: PluralForms(other: '{0} ಗಂ.'),
        narrow: PluralForms(other: '{0}ಗಂ.'),
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} ದಿನಗಳು', one: '{0} ದಿನ'),
        narrow: PluralForms(other: '{0}ದಿ'),
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} ವಾರಗಳು', one: '{0} ವಾರ'),
        narrow: PluralForms(other: '{0}ವಾ'),
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} ತಿಂಗಳು'),
        short: PluralForms(other: '{0} ತಿಂ.ಗಳು', one: '{0} ತಿಂ.'),
        narrow: PluralForms(other: '{0}ತಿಂ.'),
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} ವರ್ಷಗಳು', one: '{0} ವರ್ಷ'),
        narrow: PluralForms(other: '{0}ವ'),
      ),
      byte: ByStyle(
        long: PluralForms(
          other: '{0} ಬೈಟ್\u{200C}ಗಳು',
          one: '{0} ಬೈಟ್\u{200C}',
        ),
        short: PluralForms(other: '{0} ಬೈ.', one: '{0} ಬೈಟ್'),
        narrow: PluralForms(other: '{0} ಬೈ.', one: '{0}ಬೈ'),
      ),
      kilobyte: ByStyle(
        long: PluralForms(
          other: '{0} ಕಿಲೋಬೈಟ್\u{200C}ಗಳು',
          one: '{0} ಕಿಲೋಬೈಟ್\u{200C}',
        ),
        short: PluralForms(other: '{0} ಕಿ.ಬೈ.'),
        narrow: PluralForms(other: '{0}ಕಿ.ಬೈ.'),
      ),
      megabyte: ByStyle(
        long: PluralForms(
          other: '{0} ಮೆಗಾಬೈಟ್\u{200C}ಗಳು',
          one: '{0} ಮೆಗಾಬೈಟ್\u{200C}',
        ),
        short: PluralForms(other: '{0} ಮೆ.ಬೈ.'),
        narrow: PluralForms(other: '{0}ಮೆ.ಬೈ.'),
      ),
      gigabyte: ByStyle(
        long: PluralForms(
          other: '{0} ಗಿಗಾಬೈಟ್\u{200C}ಗಳು',
          one: '{0} ಗಿಗಾಬೈಟ್\u{200C}',
        ),
        short: PluralForms(other: '{0} ಗಿ.ಬೈ.'),
        narrow: PluralForms(other: '{0}ಗಿ.ಬೈ.'),
      ),
      terabyte: ByStyle(
        long: PluralForms(
          other: '{0} ಟೆರಾಬೈಟ್\u{200C}ಗಳು',
          one: '{0} ಟೆರಾಬೈಟ್\u{200C}',
        ),
        short: PluralForms(other: '{0} ಟೆ.ಬೈ.'),
        narrow: PluralForms(other: '{0}ಟೆ.ಬೈ.'),
      ),
      petabyte: ByStyle(
        long: PluralForms(
          other: '{0} ಪೆಟಾಬೈಟ್\u{200C}ಗಳು',
          one: '{0} ಪೆಟಾಬೈಟ್\u{200C}',
        ),
        short: PluralForms(other: '{0} ಪೆಬೈ'),
        narrow: PluralForms(other: '{0}ಪೆಬೈ'),
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} ಮೀಟರ್\u{200C}ಗಳು', one: '{0} ಮೀಟರ್'),
        short: PluralForms(other: '{0} ಮೀ'),
        narrow: PluralForms(other: '{0}ಮೀ'),
      ),
      kilometer: ByStyle(
        long: PluralForms(
          other: '{0} ಕಿಲೋಮೀಟರ್\u{200C}ಗಳು',
          one: '{0} ಕಿಲೋಮೀಟರ್',
        ),
        short: PluralForms(other: '{0} ಕಿಮೀ'),
        narrow: PluralForms(other: '{0}ಕಿಮೀ'),
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} ಅಡಿ'),
        short: PluralForms(other: '{0} ಅ'),
        narrow: PluralForms(other: '{0} ′'),
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} ಮೈಲುಗಳು', one: '{0} ಮೈಲು'),
        short: PluralForms(other: '{0} ಮೈ.'),
        narrow: PluralForms(other: '{0}ಮೈ.'),
      ),
      gram: ByStyle(
        long: PluralForms(other: '{0} ಗ್ರಾಂಗಳು', one: '{0} ಗ್ರಾಂ'),
        short: PluralForms(other: '{0} ಗ್ರಾ'),
        narrow: PluralForms(other: '{0}ಗ್ರಾ'),
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} ಕಿಲೋಗ್ರಾಂಗಳು', one: '{0} ಕಿಲೋಗ್ರಾಂ'),
        short: PluralForms(other: '{0} ಕೆಜಿ'),
        narrow: PluralForms(other: '{0}ಕೆಜಿ'),
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} ಔನ್ಸ್\u{200C}ಗಳು', one: '{0} ಔನ್ಸ್'),
        short: PluralForms(other: '{0} ಔ'),
        narrow: PluralForms(other: '{0}ಔ'),
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} ಪೌಂಡ್\u{200C}ಗಳು', one: '{0} ಪೌಂಡ್'),
        short: PluralForms(other: '{0} ಪೌಂ'),
        narrow: _f240,
      ),
      celsius: ByStyle(
        long: PluralForms(other: '{0} ಡಿಗ್ರಿ ಸೆಲ್ಶಿಯಸ್'),
        short: PluralForms(other: '{0}°ಸೆ'),
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0}ಡಿಗ್ರಿ ಫ್ಯಾರೆನ್\u{200C}ಹಿಟ್'),
        short: PluralForms(other: '{0}°ಫ್ಯಾ'),
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} ಕಿಲೋಮೀಟರ್\u{200C}ಗಳು ಪ್ರತಿ ಗಂಟೆಗೆ',
          one: '{0} ಕಿಲೋಮೀಟರ್ ಪ್ರತಿ ಗಂಟೆಗೆ',
        ),
        short: PluralForms(other: '{0} ಕಿ.ಮೀ./ಗಂ'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(
          other: '{0} ಗಂಟೆಗೆ ಮೈಲುಗಳು',
          one: '{0} ಮೈಲು ಪ್ರತಿ ಗಂಟೆಗೆ',
        ),
        short: PluralForms(other: '{0} ಮೈ/ಗಂ'),
        narrow: PluralForms(other: '{0}ಮೈ/ಗಂ'),
      ),
      milliliter: ByStyle(
        long: PluralForms(
          other: '{0} ಮಿಲಿಲೀಟರ್\u{200C}ಗಳು',
          one: '{0} ಮಿಲಿಲೀಟರ್',
        ),
        short: PluralForms(other: '{0} ಮಿ.ಲೀ'),
        narrow: PluralForms(other: '{0}ಮಿ.ಲೀ'),
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} ಲೀಟರ್\u{200C}ಗಳು', one: '{0} ಲೀಟರ್'),
        short: PluralForms(other: '{0} ಲೀ'),
        narrow: PluralForms(other: '{0}ಲೀ'),
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} ಘನ ಮೀಟರುಗಳು', one: '{0} ಘನ ಮೀಟರ್'),
        short: PluralForms(other: '{0} ಮೀ³'),
        narrow: PluralForms(other: '{0}ಮೀ³'),
      ),
      fluidOunce: ByStyle(
        long: PluralForms(
          other: '{0} ಫ್ಲೂಯ್ಡ್ ಔನ್ಸ್\u{200C}ಗಳು',
          one: '{0} ಫ್ಲೂಯ್ಡ್ ಔನ್ಸ್',
        ),
        short: PluralForms(other: '{0} ಫ್ಲೂ.ಔ'),
        narrow: PluralForms(other: '{0}ಫ್ಲೂ.ಔ'),
      ),
      gallon: ByStyle(
        long: PluralForms(
          other: '{0} ಗ್ಯಾಲನ್\u{200C}ಗಳು',
          one: '{0} ಗ್ಯಾಲನ್\u{200C}',
        ),
        short: PluralForms(other: '{0} ಗ್ಯಾ'),
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} ಇಂಪಿರಿಯಲ್ ಫ್ಲೂಯ್ಡ್ ಔನ್ಸ್\u{200C}ಗಳು',
          one: '{0} ಇಂಪಿರಿಯಲ್ ಫ್ಲೂಯ್ಡ್ ಔನ್ಸ್\u{200C}',
        ),
        short: _f47,
        narrow: _f84,
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} Imp ಗ್ಯಾಲನ್'),
        short: PluralForms(other: '{0} Imp ಗ್ಯಾ'),
        narrow: _f395,
      ),
      squareMeter: ByStyle(
        long: PluralForms(
          other: '{0} ಚದರ ಮೀಟರ್\u{200C}ಗಳು',
          one: '{0} ಚದರ ಮೀಟರ್',
        ),
        short: PluralForms(other: '{0} ಮೀ²'),
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} ಹೆಕ್ಟೇರುಗಳು', one: '{0} ಹೆಕ್ಟೇರ್'),
        short: PluralForms(other: '{0} ಹೆ.'),
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} ಚದರ ಕಿಲೋಮೀಟರ್\u{200C}ಗಳು',
          one: '{0} ಚದರ ಕಿಲೋಮೀಟರ್',
        ),
        short: PluralForms(other: '{0} ಕಿಮೀ²'),
        narrow: PluralForms(other: '{0} ಚ.ಕಿಮೀ.'),
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} ಚದರಡಿ'),
        short: PluralForms(other: '{0} ಚ.ಅ'),
        narrow: PluralForms(other: '{0}ಚ.ಅ'),
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} ಎಕರೆಗಳು', one: '{0} ಎಕರೆ'),
        short: PluralForms(other: '{0} ಎಕ.'),
      ),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} ಚದರ ಮೈಲುಗಳು', one: '{0} ಚದರ ಮೈಲು'),
        short: PluralForms(other: '{0} ಚ.ಮೀ.'),
        narrow: PluralForms(other: '{0}ಚ.ಮೀ.'),
      ),
    ),
    unitLists: ByStyle(long: _l0, narrow: _l8),
    pluralRule: _plural1,
  ),
  'ko': CldrLocaleData(
    locale: 'ko',
    source: 'ko',
    region: 'KR',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0}초 후'),
          past: PluralForms(other: '{0}초 전'),
          current: '지금',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0}분 후'),
          past: PluralForms(other: '{0}분 전'),
          current: '현재 분',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0}시간 후'),
          past: PluralForms(other: '{0}시간 전'),
          current: '현재 시간',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0}일 후'),
          past: PluralForms(other: '{0}일 전'),
          beforePrevious: '그저께',
          previous: '어제',
          current: '오늘',
          next: '내일',
          afterNext: '모레',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0}주 후'),
          past: PluralForms(other: '{0}주 전'),
          previous: '지난주',
          current: '이번 주',
          next: '다음 주',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0}개월 후'),
          past: PluralForms(other: '{0}개월 전'),
          previous: '지난달',
          current: '이번 달',
          next: '다음 달',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0}분기 후'),
          past: PluralForms(other: '{0}분기 전'),
          previous: '지난 분기',
          current: '이번 분기',
          next: '다음 분기',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0}년 후'),
          past: PluralForms(other: '{0}년 전'),
          previous: '작년',
          current: '올해',
          next: '내년',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(long: PluralForms(other: '{0}초')),
      minute: ByStyle(long: PluralForms(other: '{0}분')),
      hour: ByStyle(long: PluralForms(other: '{0}시간')),
      day: ByStyle(long: PluralForms(other: '{0}일')),
      week: ByStyle(long: PluralForms(other: '{0}주')),
      month: ByStyle(long: PluralForms(other: '{0}개월')),
      year: ByStyle(long: PluralForms(other: '{0}년')),
      byte: ByStyle(
        long: PluralForms(other: '{0}바이트'),
        short: _f565,
      ),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0}킬로바이트'),
        short: _f8,
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0}메가바이트'),
        short: _f10,
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0}기가바이트'),
        short: _f12,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0}테라바이트'),
        short: _f14,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0}페타바이트'),
        short: _f16,
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0}미터'),
        short: _f163,
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0}킬로미터'),
        short: _f169,
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0}피트'),
        short: _f355,
        narrow: _f170,
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0}마일'),
        short: _f171,
      ),
      gram: ByStyle(
        long: PluralForms(other: '{0}그램'),
        short: _f172,
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0}킬로그램'),
        short: _f173,
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0}온스'),
        short: _f174,
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0}파운드'),
        short: _f175,
      ),
      celsius: ByStyle(
        long: PluralForms(other: '섭씨 {0}도'),
        short: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '화씨 {0}도'),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '시속 {0}킬로미터'),
        short: _f176,
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '시속 {0}마일'),
        short: _f177,
        narrow: _f32,
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0}밀리리터'),
        short: _f241,
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0}리터'),
        short: _f243,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0}세제곱미터'),
        short: _f180,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0}액량 온스'),
        short: _f181,
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0}갤런'),
        short: _f182,
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0}영국 액량 온스'),
        short: PluralForms(other: '{0}fl oz Imp.'),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0}영국식 갤런'),
        short: _f530,
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0}제곱미터'),
        short: _f185,
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0}헥타르'),
        short: _f186,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0}제곱킬로미터'),
        short: _f187,
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0}제곱피트'),
        short: _f188,
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0}에이커'),
        short: _f43,
      ),
      squareMile: ByStyle(
        long: PluralForms(other: '{0}제곱마일'),
        short: _f189,
      ),
    ),
    unitLists: _s25,
    pluralRule: _plural4,
  ),
  'ky': CldrLocaleData(
    locale: 'ky',
    source: 'ky',
    region: 'KG',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} секунддан кийин'),
          past: PluralForms(other: '{0} секунд мурун'),
          current: 'азыр',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} сек. кийин'),
          past: PluralForms(other: '{0} сек. мурун'),
          current: 'азыр',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} сек. кийн'),
          past: PluralForms(other: '{0} сек. мурн'),
          current: 'азыр',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} мүнөттөн кийин'),
          past: PluralForms(other: '{0} мүнөт мурун'),
          current: 'ушул мүнөттө',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} мүн. кийин'),
          past: PluralForms(other: '{0} мүн. мурун'),
          current: 'ушул мүнөттө',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} мүн. кийн'),
          past: PluralForms(other: '{0} мүн. мурн'),
          current: 'ушул мүнөттө',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} сааттан кийин'),
          past: PluralForms(other: '{0} саат мурун'),
          current: 'ушул саатта',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} саат. кийин'),
          past: PluralForms(other: '{0} саат. мурун'),
          current: 'ушул саатта',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} с. кийн'),
          past: PluralForms(other: '{0} с. мурн'),
          current: 'ушул саатта',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} күндөн кийин'),
          past: _f566,
          beforePrevious: 'мурдагы күнү',
          previous: 'кечээ',
          current: 'бүгүн',
          next: 'эртең',
          afterNext: 'бүрсүгүнү',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} күн. кийин'),
          past: _f566,
          beforePrevious: 'мурдагы күнү',
          previous: 'кечээ',
          current: 'бүгүн',
          next: 'эртең',
          afterNext: 'бүрсүгүнү',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} аптадан кийин'),
          past: PluralForms(other: '{0} апта мурун'),
          previous: 'өткөн аптада',
          current: 'ушул аптада',
          next: 'келерки аптада',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} апт. кийин'),
          past: PluralForms(other: '{0} апт. мурун'),
          previous: 'өткөн апт.',
          current: 'ушул апт.',
          next: 'келерки апт.',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} айдан кийин'),
          past: _f567,
          previous: 'өткөн айда',
          current: 'бул айда',
          next: 'эмдиги айда',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} айд. кийин'),
          past: _f567,
          previous: 'өткөн айда',
          current: 'бул айда',
          next: 'эмдиги айда',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} айд. кийн'),
          past: PluralForms(other: '{0} ай мурн'),
          previous: 'өткөн айда',
          current: 'бул айда',
          next: 'эмдиги айда',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: _f568,
          past: PluralForms(other: '{0} чейрек мурун'),
          previous: 'акыркы чейрек',
          current: 'бул чейрек',
          next: 'кийинки чейрек',
        ),
        short: RelativeUnit(
          future: _f568,
          past: _f569,
          previous: 'акыркы чейр.',
          current: 'бул чейр.',
          next: 'кийинки чейр.',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} чейр. кийин'),
          past: _f569,
          previous: 'акыркы чейр.',
          current: 'бул чейр.',
          next: 'кийинки чейр.',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} жылдан кийин'),
          past: _f570,
          previous: 'былтыр',
          current: 'быйыл',
          next: 'эмдиги жылы',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} жыл. кийин'),
          past: _f570,
          previous: 'былтыр',
          current: 'быйыл',
          next: 'эмдиги жылы',
        ),
      ),
    ),
    units: UnitData(
      second: _s307,
      minute: ByStyle(
        long: PluralForms(other: '{0} мүнөт'),
        short: PluralForms(other: '{0} мүн'),
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} саат'),
        short: PluralForms(other: '{0} ст'),
      ),
      day: ByStyle(
        long: _f540,
        narrow: PluralForms(other: '{0} кн'),
      ),
      week: ByStyle(
        long: _f541,
        short: PluralForms(other: '{0} апт'),
        narrow: PluralForms(other: '{0} ап'),
      ),
      month: _s294,
      year: ByStyle(
        long: _f542,
        short: PluralForms(other: '{0} ж.', one: '{0}-ж.'),
        narrow: _f543,
      ),
      byte: _s295,
      kilobyte: _s296,
      megabyte: _s308,
      gigabyte: _s297,
      terabyte: _s309,
      petabyte: ByStyle(
        long: PluralForms(other: '{0} ПТБ', one: '{0} петабайт'),
        short: PluralForms(other: '{0} Птб'),
      ),
      meter: ByStyle(long: _f547, short: _f101, narrow: _f571),
      kilometer: _s300,
      foot: _s301,
      mile: ByStyle(long: PluralForms(other: '{0} миля')),
      gram: _s310,
      kilogram: _s302,
      ounce: ByStyle(long: _f551, short: _f106),
      pound: _s311,
      celsius: ByStyle(
        long: PluralForms(other: '{0} Цельсий градусу'),
        short: _f78,
        narrow: _f29,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} Фаренгейт градусу'),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: 'саатына {0} километр'),
        short: PluralForms(other: '{0} км/с'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: 'саатына {0} миля'),
        short: PluralForms(other: '{0} миля/с'),
        narrow: PluralForms(other: '{0} чак/с'),
      ),
      milliliter: _s303,
      liter: _s304,
      cubicMeter: _s312,
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} суюк унция'),
        short: PluralForms(other: '{0} с. унц.'),
      ),
      gallon: _s313,
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} имп. суюктук унциясы',
          one: '{0} Имп. суюктук унциялары',
        ),
        short: _f47,
        narrow: _f84,
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} англ. галлону'),
        short: PluralForms(other: '{0} англ. гал'),
        narrow: PluralForms(other: '{0}англ.гал'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} чарчы метр'),
        short: _f111,
      ),
      hectare: _s305,
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} чарчы километр'),
        short: _f113,
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} чарчы фут'),
        short: _f555,
      ),
      acre: _s306,
      squareMile: ByStyle(
        long: PluralForms(other: '{0} чарчы миля'),
        short: PluralForms(other: '{0} мл²'),
        narrow: _f572,
      ),
    ),
    unitLists: _s7,
    pluralRule: _plural0,
  ),
  'ln': CldrLocaleData(
    locale: 'ln',
    source: 'ln',
    region: 'CD',
    relative: RelativeTimeData(
      second: _s30,
      minute: _s31,
      hour: _s32,
      day: ByStyle(
        long: RelativeUnit(
          future: _f135,
          past: _f136,
          previous: 'Lóbi elékí',
          current: 'Lɛlɔ́',
          next: 'Lóbi ekoyâ',
        ),
      ),
      week: _s33,
      month: _s34,
      quarter: _s35,
      year: _s36,
    ),
    units: _d1,
    unitLists: _s23,
    pluralRule: _plural19,
  ),
  'lo': CldrLocaleData(
    locale: 'lo',
    source: 'lo',
    region: 'LA',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ໃນອີກ {0} ວິນາທີ'),
          past: PluralForms(other: '{0} ວິນາທີກ່ອນ'),
          current: 'ຕອນນີ້',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'ໃນ {0} ວິ.'),
          past: PluralForms(other: '{0} ວິ. ກ່ອນ'),
          current: 'ຕອນນີ້',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ໃນອີກ {0} ນາທີ'),
          past: PluralForms(other: '{0} ນາທີກ່ອນ'),
          current: 'ນາທີນີ້',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'ໃນ {0} ນທ.'),
          past: PluralForms(other: '{0} ນທ. ກ່ອນ'),
          current: 'ນາທີນີ້',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ໃນອີກ {0} ຊົ່ວໂມງ'),
          past: PluralForms(other: '{0} ຊົ່ວໂມງກ່ອນ'),
          current: 'ຊົ່ວໂມງນີ້',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'ໃນອີກ {0} ຊມ.'),
          past: PluralForms(other: '{0} ຊມ. ກ່ອນ'),
          current: 'ຊົ່ວໂມງນີ້',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ໃນອີກ {0} ມື້'),
          past: PluralForms(other: '{0} ມື້ກ່ອນ'),
          beforePrevious: 'ມື້ກ່ອນ',
          previous: 'ມື້ວານ',
          current: 'ມື້ນີ້',
          next: 'ມື້ອື່ນ',
          afterNext: 'ມື້ຮື',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ໃນອີກ {0} ອາທິດ'),
          past: PluralForms(other: '{0} ອາທິດກ່ອນ'),
          previous: 'ອາທິດແລ້ວ',
          current: 'ອາທິດນີ້',
          next: 'ອາທິດໜ້າ',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'ໃນອີກ {0} ອທ.'),
          past: PluralForms(other: '{0} ອທ. ກ່ອນ'),
          previous: 'ອາທິດແລ້ວ',
          current: 'ອາທິດນີ້',
          next: 'ອາທິດໜ້າ',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ໃນອີກ {0} ເດືອນ'),
          past: PluralForms(other: '{0} ເດືອນກ່ອນ'),
          previous: 'ເດືອນແລ້ວ',
          current: 'ເດືອນນີ້',
          next: 'ເດືອນໜ້າ',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'ໃນອີກ {0} ດ.'),
          past: PluralForms(other: '{0} ດ. ກ່ອນ'),
          previous: 'ເດືອນແລ້ວ',
          current: 'ເດືອນນີ້',
          next: 'ເດືອນໜ້າ',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ໃນອີກ {0} ໄຕຣມາດ'),
          past: PluralForms(other: '{0} ໄຕຣມາດກ່ອນ'),
          previous: 'ໄຕຣມາດກ່ອນໜ້າ',
          current: 'ໄຕຣມາດນີ້',
          next: 'ໄຕຣມາດໜ້າ',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'ໃນ {0} ຕມ.'),
          past: PluralForms(other: '{0} ຕມ. ກ່ອນ'),
          previous: 'ໄຕຣມາດກ່ອນໜ້າ',
          current: 'ໄຕຣມາດນີ້',
          next: 'ໄຕຣມາດໜ້າ',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ໃນອີກ {0} ປີ'),
          past: PluralForms(other: '{0} ປີກ່ອນ'),
          previous: 'ປີກາຍ',
          current: 'ປີນີ້',
          next: 'ປີໜ້າ',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} ວິນາທີ'),
        short: PluralForms(other: '{0} ວິ'),
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} ນາທີ'),
        short: PluralForms(other: '{0} ນທ'),
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} ຊົ່ວໂມງ'),
        short: PluralForms(other: '{0} ຊມ'),
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} ມື້'),
        narrow: PluralForms(other: '{0} ມ.'),
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} ອາທິດ'),
        short: PluralForms(other: '{0} ອທ.'),
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} ເດືອນ'),
        short: PluralForms(other: '{0} ດ.'),
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} ປີ'),
        narrow: _f573,
      ),
      byte: _s44,
      kilobyte: _s153,
      megabyte: _s154,
      gigabyte: _s155,
      terabyte: _s48,
      petabyte: ByStyle(
        long: PluralForms(other: '{0} ເພຕາໄບຕ໌'),
        short: _f15,
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} ແມັດ'),
        short: PluralForms(other: '{0} ມ'),
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} ກິໂລແມັດ'),
        short: PluralForms(other: '{0} ກມ'),
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} ຟຸດ'),
        short: PluralForms(other: '{0} ຟ'),
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} ໄມລ໌'),
        short: PluralForms(other: '{0} ໄມ'),
      ),
      gram: ByStyle(
        long: PluralForms(other: '{0} ກຣາມ'),
        short: PluralForms(other: '{0} ກຼ'),
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} ກິໂລກຣາມ'),
        short: PluralForms(other: '{0} ກິໂລ'),
        narrow: PluralForms(other: '{0} ກລ'),
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} ອອນສ'),
        short: PluralForms(other: '{0} ອ'),
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} ປອນ'),
        short: _f573,
      ),
      celsius: ByStyle(
        long: PluralForms(other: '{0} ອົງສາ ຊີ.'),
        narrow: _f29,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} ອົງສາຟາເຣນຮາຍ'),
        short: PluralForms(other: '{0} ອົງສາ ຟ.'),
        narrow: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} ກິໂລແມັດຕໍ່ຊົ່ວໂມງ'),
        short: PluralForms(other: '{0} ກມ/ຊມ'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} ໄມລ໌ຕໍ່ຊົ່ວໂມງ'),
        short: PluralForms(other: '{0} ມ/ຊມ'),
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} ມິນລີລິດ'),
        short: _f82,
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} ລິດ'),
        short: _f242,
        narrow: _f243,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} ແມັດກ້ອນ'),
        short: PluralForms(other: '{0} ມ³'),
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} ອອນສຂອງແຫຼວ'),
        short: _f46,
      ),
      gallon: ByStyle(long: PluralForms(other: '{0} ແກລລອນ')),
      fluidOunceImperial: ByStyle(long: _f47, narrow: _f248),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} ແກລລອນອັງກິດ'),
        short: _f48,
        narrow: _f249,
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} ຕາແມັດ'),
        short: PluralForms(other: '{0} ມ²'),
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} ເຮັກຕາ'),
        short: PluralForms(other: '{0} ຮຕ.'),
        narrow: PluralForms(other: '{0} ຮຕ'),
      ),
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} ກິໂລຕາແມັດ'),
        short: PluralForms(other: '{0} ກມ²'),
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} ຕາ\u{200B}ຟຸດ'),
        short: PluralForms(other: '{0} ຟຸດ²'),
        narrow: _f89,
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} ເອເຄີ'),
        narrow: _f149,
      ),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} ຕາ\u{200B}ລາງໄມລ໌'),
        short: _f128,
      ),
    ),
    unitLists: _s7,
    pluralRule: _plural4,
  ),
  'lt': CldrLocaleData(
    locale: 'lt',
    source: 'lt',
    region: 'LT',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'po {0} sekundžių',
            one: 'po {0} sekundės',
            many: 'po {0} sekundės',
          ),
          past: PluralForms(
            other: 'prieš {0} sekundžių',
            one: 'prieš {0} sekundę',
            few: 'prieš {0} sekundes',
            many: 'prieš {0} sekundės',
          ),
          current: 'dabar',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'po {0} sek.'),
          past: PluralForms(other: 'prieš {0} sek.'),
          current: 'dabar',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'po {0} s'),
          past: PluralForms(other: 'prieš {0} s'),
          current: 'dabar',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'po {0} minučių',
            one: 'po {0} minutės',
            many: 'po {0} minutės',
          ),
          past: PluralForms(
            other: 'prieš {0} minučių',
            one: 'prieš {0} minutę',
            few: 'prieš {0} minutes',
            many: 'prieš {0} minutės',
          ),
          current: 'šią minutę',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'po {0} min.'),
          past: PluralForms(other: 'prieš {0} min.'),
          current: 'šią minutę',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'po {0} valandų',
            one: 'po {0} valandos',
            many: 'po {0} valandos',
          ),
          past: PluralForms(
            other: 'prieš {0} valandų',
            one: 'prieš {0} valandą',
            few: 'prieš {0} valandas',
            many: 'prieš {0} valandos',
          ),
          current: 'šią valandą',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'po {0} val.'),
          past: PluralForms(other: 'prieš {0} val.'),
          current: 'šią valandą',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'po {0} dienų',
            one: 'po {0} dienos',
            many: 'po {0} dienos',
          ),
          past: PluralForms(
            other: 'prieš {0} dienų',
            one: 'prieš {0} dieną',
            few: 'prieš {0} dienas',
            many: 'prieš {0} dienos',
          ),
          beforePrevious: 'užvakar',
          previous: 'vakar',
          current: 'šiandien',
          next: 'rytoj',
          afterNext: 'poryt',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'po {0} d.'),
          past: PluralForms(other: 'prieš {0} d.'),
          beforePrevious: 'užvakar',
          previous: 'vakar',
          current: 'šiandien',
          next: 'rytoj',
          afterNext: 'poryt',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'po {0} savaičių',
            one: 'po {0} savaitės',
            many: 'po {0} savaitės',
          ),
          past: PluralForms(
            other: 'prieš {0} savaičių',
            one: 'prieš {0} savaitę',
            few: 'prieš {0} savaites',
            many: 'prieš {0} savaitės',
          ),
          previous: 'praėjusią savaitę',
          current: 'šią savaitę',
          next: 'kitą savaitę',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'po {0} sav.'),
          past: PluralForms(other: 'prieš {0} sav.'),
          previous: 'praėjusią savaitę',
          current: 'šią savaitę',
          next: 'kitą savaitę',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'po {0} mėnesių',
            one: 'po {0} mėnesio',
            many: 'po {0} mėnesio',
          ),
          past: PluralForms(
            other: 'prieš {0} mėnesių',
            one: 'prieš {0} mėnesį',
            few: 'prieš {0} mėnesius',
            many: 'prieš {0} mėnesio',
          ),
          previous: 'praėjusį mėnesį',
          current: 'šį mėnesį',
          next: 'kitą mėnesį',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'po {0} mėn.'),
          past: PluralForms(other: 'prieš {0} mėn.'),
          previous: 'praėjusį mėnesį',
          current: 'šį mėnesį',
          next: 'kitą mėnesį',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'po {0} ketvirčių',
            one: 'po {0} ketvirčio',
            many: 'po {0} ketvirčio',
          ),
          past: PluralForms(
            other: 'prieš {0} ketvirčių',
            one: 'prieš {0} ketvirtį',
            few: 'prieš {0} ketvirčius',
            many: 'prieš {0} ketvirčio',
          ),
          previous: 'praėjęs ketvirtis',
          current: 'šis ketvirtis',
          next: 'kitas ketvirtis',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'po {0} ketv.'),
          past: PluralForms(other: 'prieš {0} ketv.'),
          previous: 'praėjęs ketvirtis',
          current: 'šis ketvirtis',
          next: 'kitas ketvirtis',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'po {0} metų'),
          past: PluralForms(
            other: 'prieš {0} metų',
            one: 'prieš {0} metus',
            few: 'prieš {0} metus',
          ),
          previous: 'praėjusiais metais',
          current: 'šiais metais',
          next: 'kitais metais',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'po {0} m.'),
          past: PluralForms(other: 'prieš {0} m.'),
          previous: 'praėjusiais metais',
          current: 'šiais metais',
          next: 'kitais metais',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(
          other: '{0} sekundžių',
          one: '{0} sekundė',
          few: '{0} sekundės',
          many: '{0} sekundės',
        ),
        short: _f204,
        narrow: _f141,
      ),
      minute: ByStyle(
        long: PluralForms(
          other: '{0} minučių',
          one: '{0} minutė',
          few: '{0} minutės',
          many: '{0} minutės',
        ),
        short: _f0,
      ),
      hour: ByStyle(
        long: PluralForms(
          other: '{0} valandų',
          one: '{0} valanda',
          few: '{0} valandos',
          many: '{0} valandos',
        ),
        short: PluralForms(other: '{0} val.'),
        narrow: _f143,
      ),
      day: ByStyle(
        long: PluralForms(
          other: '{0} dienų',
          one: '{0} diena',
          few: '{0} dienos',
          many: '{0} dienos',
        ),
        short: _f3,
      ),
      week: ByStyle(
        long: PluralForms(
          other: '{0} savaičių',
          one: '{0} savaitė',
          few: '{0} savaitės',
          many: '{0} savaitės',
        ),
        short: PluralForms(other: '{0} sav.'),
      ),
      month: ByStyle(
        long: PluralForms(
          other: '{0} mėnesių',
          one: '{0} mėnuo',
          few: '{0} mėnesiai',
          many: '{0} mėnesio',
        ),
        short: PluralForms(other: '{0} mėn.'),
      ),
      year: ByStyle(
        long: PluralForms(
          other: '{0} metų',
          one: '{0} metai',
          few: '{0} metai',
        ),
        short: _f162,
      ),
      byte: ByStyle(
        long: PluralForms(
          other: '{0} baitų',
          one: '{0} baitas',
          few: '{0} baitai',
          many: '{0} baito',
        ),
        short: _f6,
      ),
      kilobyte: ByStyle(
        long: PluralForms(
          other: '{0} kilobaitų',
          one: '{0} kilobaitas',
          few: '{0} kilobaitai',
          many: '{0} kilobaito',
        ),
        short: _f7,
      ),
      megabyte: ByStyle(
        long: PluralForms(
          other: '{0} megabaitų',
          one: '{0} megabaitas',
          few: '{0} megabaitai',
          many: '{0} megabaito',
        ),
        short: _f9,
      ),
      gigabyte: ByStyle(
        long: PluralForms(
          other: '{0} gigabaitų',
          one: '{0} gigabaitas',
          few: '{0} gigabaitai',
          many: '{0} gigabaito',
        ),
        short: _f11,
      ),
      terabyte: ByStyle(
        long: PluralForms(
          other: '{0} terabaitų',
          one: '{0} terabaitas',
          few: '{0} terabaitai',
          many: '{0} terabaito',
        ),
        short: _f13,
      ),
      petabyte: ByStyle(
        long: PluralForms(
          other: '{0} pentabaitų',
          one: '{0} pentabaitas',
          few: '{0} PB',
          many: '{0} PB',
        ),
        short: _f15,
      ),
      meter: ByStyle(
        long: PluralForms(
          other: '{0} metrų',
          one: '{0} metras',
          few: '{0} metrai',
          many: '{0} metro',
        ),
        short: _f18,
      ),
      kilometer: ByStyle(
        long: PluralForms(
          other: '{0} kilometrų',
          one: '{0} kilometras',
          few: '{0} kilometrai',
          many: '{0} kilometro',
        ),
        short: _f20,
      ),
      foot: ByStyle(
        long: PluralForms(
          other: '{0} pėdų',
          one: '{0} pėda',
          few: '{0} pėdos',
          many: '{0} pėdos',
        ),
        short: _f72,
      ),
      mile: ByStyle(
        long: PluralForms(
          other: '{0} mylių',
          one: '{0} mylia',
          few: '{0} mylios',
          many: '{0} mylios',
        ),
        short: _f122,
      ),
      gram: ByStyle(
        long: PluralForms(
          other: '{0} gramų',
          one: '{0} gramas',
          few: '{0} gramai',
          many: '{0} gramo',
        ),
        short: _f23,
      ),
      kilogram: ByStyle(
        long: PluralForms(
          other: '{0} kilogramų',
          one: '{0} kilogramas',
          few: '{0} kilogramai',
          many: '{0} kilogramo',
        ),
        short: _f25,
      ),
      ounce: ByStyle(
        long: PluralForms(
          other: '{0} uncijų',
          one: '{0} uncija',
          few: '{0} uncijos',
          many: '{0} uncijos',
        ),
        short: _f75,
      ),
      pound: ByStyle(
        long: PluralForms(
          other: '{0} svarų',
          one: '{0} svaras',
          few: '{0} svarai',
          many: '{0} svaro',
        ),
        short: _f77,
      ),
      celsius: ByStyle(
        long: PluralForms(
          other: '{0} Celsijaus laipsnių',
          one: '{0} Celsijaus laipsnis',
          few: '{0} Celsijaus laipsniai',
          many: '{0} Celsijaus laipsnio',
        ),
        short: _f78,
        narrow: _f29,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} Farenheito laipsnių',
          one: '{0} Farenheito laipsnis',
          few: '{0} Farenheito laipsniai',
          many: '{0} Farenheito laipsnio',
        ),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} kilometrų per valandą',
          one: '{0} kilometras per valandą',
          few: '{0} kilometrai per valandą',
          many: '{0} kilometro per valandą',
        ),
        short: PluralForms(other: '{0} km/val.'),
        narrow: _f31,
      ),
      milePerHour: ByStyle(
        long: PluralForms(
          other: '{0} mylių per valandą',
          one: '{0} mylia per valandą',
          few: '{0} mylios per valandą',
          many: '{0} mylios per valandą',
        ),
        short: _f148,
      ),
      milliliter: ByStyle(
        long: PluralForms(
          other: '{0} mililitrų',
          one: '{0} mililitras',
          few: '{0} mililitrai',
          many: '{0} mililitro',
        ),
        short: _f34,
      ),
      liter: ByStyle(
        long: PluralForms(
          other: '{0} litrų',
          one: '{0} litras',
          few: '{0} litrai',
          many: '{0} litro',
        ),
        short: _f36,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(
          other: '{0} kubinių metrų',
          one: '{0} kubinis metras',
          few: '{0} kubiniai metrai',
          many: '{0} kubinio metro',
        ),
        short: _f37,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(
          other: '{0} skysčio uncijų',
          one: '{0} skysčio uncija',
          few: '{0} skysčio uncijos',
          many: '{0} skysčio uncijos',
        ),
        short: PluralForms(other: '{0} skysčio oz'),
        narrow: _f46,
      ),
      gallon: ByStyle(
        long: PluralForms(
          other: '{0} galonų',
          one: '{0} galonas',
          few: '{0} galonai',
          many: '{0} galono',
        ),
        short: _f154,
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} imp. skysčio uncijų',
          one: '{0} imp. skysčio uncija',
          few: '{0} imp. skysčio uncijos',
          many: '{0} imp. skysčio uncijos',
        ),
        short: _f220,
      ),
      gallonImperial: ByStyle(
        long: PluralForms(
          other: '{0} imperinių galonų',
          one: '{0} imperinis galonas',
          few: '{0} imperiniai galonai',
          many: '{0} imperinio galono',
        ),
        short: PluralForms(
          other: '{0} imp. galonų',
          one: '{0} imp. galonas',
          few: '{0} imp. galonai',
          many: '{0} imp. galono',
        ),
      ),
      squareMeter: ByStyle(
        long: PluralForms(
          other: '{0} kvadratinių metrų',
          one: '{0} kvadratinis metras',
          few: '{0} kvadratiniai metrai',
          many: '{0} kvadratinio metro',
        ),
        short: PluralForms(other: '{0} kv. m'),
        narrow: _f38,
      ),
      hectare: ByStyle(
        long: PluralForms(
          other: '{0} hektarų',
          one: '{0} hektaras',
          few: '{0} hektarai',
          many: '{0} hektaro',
        ),
        short: _f39,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} kvadratinių kilometrų',
          one: '{0} kvadratinis kilometras',
          few: '{0} kvadratiniai kilometrai',
          many: '{0} kvadratinio kilometro',
        ),
        short: PluralForms(other: '{0} kv. km'),
        narrow: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(
          other: '{0} kvadratinių pėdų',
          one: '{0} kvadratinė pėda',
          few: '{0} kvadratinės pėdos',
          many: '{0} kvadratinės pėdos',
        ),
        short: PluralForms(
          other: '{0} kv. pėdų',
          one: '{0} kv. pėda',
          few: '{0} kv. pėdos',
          many: '{0} kv. pėdos',
        ),
        narrow: _f89,
      ),
      acre: ByStyle(
        long: PluralForms(
          other: '{0} akrų',
          one: '{0} akras',
          few: '{0} akrai',
          many: '{0} akro',
        ),
        short: PluralForms(other: '{0} akr.'),
        narrow: _f91,
      ),
      squareMile: ByStyle(
        long: PluralForms(
          other: '{0} kvadratinių mylių',
          one: '{0} kvadratinė mylia',
          few: '{0} kvadratinės mylios',
          many: '{0} kvadratinės mylios',
        ),
        short: PluralForms(other: '{0} kv. my'),
        narrow: PluralForms(other: '{0} my²'),
      ),
    ),
    unitLists: ByStyle(
      long: ListPattern(
        two: '{0} ir {1}',
        start: '{0} {1}',
        middle: '{0} {1}',
        end: '{0} ir {1}',
      ),
      short: _l1,
    ),
    pluralRule: _plural20,
  ),
  'lv': CldrLocaleData(
    locale: 'lv',
    source: 'lv',
    region: 'LV',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'pēc {0} sekundēm',
            one: 'pēc {0} sekundes',
          ),
          past: PluralForms(
            other: 'pirms {0} sekundēm',
            one: 'pirms {0} sekundes',
          ),
          current: 'tagad',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'pēc {0} sek.'),
          past: PluralForms(other: 'pirms {0} sek.'),
          current: 'tagad',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'pēc {0}\u{A0}s'),
          past: PluralForms(other: 'pirms {0}\u{A0}s', one: 'pirms {0} s'),
          current: 'tagad',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'pēc {0} minūtēm', one: 'pēc {0} minūtes'),
          past: PluralForms(
            other: 'pirms {0} minūtēm',
            one: 'pirms {0} minūtes',
          ),
          current: 'šajā minūtē',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'pēc {0} min.'),
          past: PluralForms(other: 'pirms {0} min.'),
          current: 'šajā minūtē',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'pēc {0} min', one: 'pēc {0}\u{A0}min'),
          past: PluralForms(other: 'pirms {0}\u{A0}min'),
          current: 'šajā minūtē',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'pēc {0} stundām', one: 'pēc {0} stundas'),
          past: PluralForms(
            other: 'pirms {0} stundām',
            one: 'pirms {0} stundas',
          ),
          current: 'šajā stundā',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'pēc {0}\u{A0}st.'),
          past: PluralForms(other: 'pirms {0}\u{A0}st.'),
          current: 'šajā stundā',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'pēc {0} h'),
          past: PluralForms(other: 'pirms {0} h'),
          current: 'šajā stundā',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'pēc {0} dienām', one: 'pēc {0} dienas'),
          past: PluralForms(other: 'pirms {0} dienām', one: 'pirms {0} dienas'),
          beforePrevious: 'aizvakar',
          previous: 'vakar',
          current: 'šodien',
          next: 'rīt',
          afterNext: 'parīt',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'pēc {0} d.', one: 'pēc {0}\u{A0}d.'),
          past: PluralForms(other: 'pirms {0} d.', one: 'pirms {0}\u{A0}d.'),
          beforePrevious: 'aizvakar',
          previous: 'vakar',
          current: 'šodien',
          next: 'rīt',
          afterNext: 'parīt',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'pēc {0} nedēļām', one: 'pēc {0} nedēļas'),
          past: PluralForms(
            other: 'pirms {0} nedēļām',
            one: 'pirms {0} nedēļas',
          ),
          previous: 'pagājušajā nedēļā',
          current: 'šajā nedēļā',
          next: 'nākamajā nedēļā',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'pēc {0} ned.'),
          past: PluralForms(other: 'pirms {0} ned.'),
          previous: 'pag. ned.',
          current: 'šajā ned.',
          next: 'nāk. ned.',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'pēc {0} mēnešiem', one: 'pēc {0} mēneša'),
          past: PluralForms(
            other: 'pirms {0} mēnešiem',
            one: 'pirms {0} mēneša',
          ),
          previous: 'pagājušajā mēnesī',
          current: 'šajā mēnesī',
          next: 'nākamajā mēnesī',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'pēc {0} mēn.'),
          past: PluralForms(other: 'pirms {0} mēn.'),
          previous: 'pag. mēn.',
          current: 'šajā mēn.',
          next: 'nāk. mēn.',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'pēc {0}\u{A0}ceturkšņiem',
            one: 'pēc {0}\u{A0}ceturkšņa',
          ),
          past: PluralForms(
            other: 'pirms {0}\u{A0}ceturkšņiem',
            one: 'pirms {0}\u{A0}ceturkšņa',
          ),
          previous: 'pēdējais ceturksnis',
          current: 'šis ceturksnis',
          next: 'nākamais ceturksnis',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'pēc {0}\u{A0}cet.'),
          past: PluralForms(other: 'pirms {0}\u{A0}cet.'),
          previous: 'pēdējais ceturksnis',
          current: 'šis ceturksnis',
          next: 'nākamais ceturksnis',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'pēc {0} gadiem', one: 'pēc {0} gada'),
          past: PluralForms(other: 'pirms {0} gadiem', one: 'pirms {0} gada'),
          previous: 'pagājušajā gadā',
          current: 'šajā gadā',
          next: 'nākamajā gadā',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'pēc {0} g.'),
          past: PluralForms(other: 'pirms {0} g.'),
          previous: 'pag. gadā',
          current: 'šajā g.',
          next: 'nāk. gadā',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(
          other: '{0} sekundes',
          zero: '{0} sekunžu',
          one: '{0} sekunde',
        ),
        short: _f204,
        narrow: _f141,
      ),
      minute: ByStyle(
        long: PluralForms(
          other: '{0} minūtes',
          zero: '{0} minūšu',
          one: '{0} minūte',
        ),
        short: _f142,
      ),
      hour: ByStyle(
        long: PluralForms(
          other: '{0} stundas',
          zero: '{0} stundu',
          one: '{0} stunda',
        ),
        short: PluralForms(other: '{0} st.'),
        narrow: _f143,
      ),
      day: ByStyle(
        long: PluralForms(
          other: '{0} dienas',
          zero: '{0} dienu',
          one: '{0} diena',
        ),
        short: _f3,
      ),
      week: ByStyle(
        long: PluralForms(
          other: '{0} nedēļas',
          zero: '{0} nedēļu',
          one: '{0} nedēļa',
        ),
        short: _f574,
        narrow: PluralForms(other: '{0} n.'),
      ),
      month: ByStyle(
        long: PluralForms(
          other: '{0} mēneši',
          zero: '{0} mēnešu',
          one: '{0} mēnesis',
        ),
        short: PluralForms(other: '{0} mēn.'),
        narrow: _f162,
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} gadi', zero: '{0} gadu', one: '{0} gads'),
        short: _f480,
      ),
      byte: ByStyle(
        long: PluralForms(
          other: '{0} baiti',
          zero: '{0} baitu',
          one: '{0} baits',
        ),
        short: _f6,
      ),
      kilobyte: ByStyle(
        long: PluralForms(
          other: '{0} kilobaiti',
          zero: '{0} kilobaitu',
          one: '{0} kilobaits',
        ),
        short: _f7,
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0} megabaits', zero: '{0} megabaitu'),
        short: _f9,
      ),
      gigabyte: ByStyle(
        long: PluralForms(
          other: '{0} gigabaiti',
          zero: '{0} gigabaitu',
          one: '{0} gigabaits',
        ),
        short: _f11,
      ),
      terabyte: ByStyle(
        long: PluralForms(
          other: '{0} terabaiti',
          zero: '{0} terabaitu',
          one: '{0} terabaits',
        ),
        short: _f13,
      ),
      petabyte: ByStyle(
        long: PluralForms(
          other: '{0} petabaiti',
          zero: '{0} petabaitu',
          one: '{0} petabaits',
        ),
        short: _f15,
      ),
      meter: ByStyle(
        long: PluralForms(
          other: '{0} metri',
          zero: '{0} metru',
          one: '{0} metrs',
        ),
        short: _f18,
      ),
      kilometer: ByStyle(
        long: PluralForms(
          other: '{0} kilometri',
          zero: '{0} kilometru',
          one: '{0} kilometrs',
        ),
        short: _f20,
      ),
      foot: ByStyle(
        long: PluralForms(
          other: '{0} pēdas',
          zero: '{0} pēdu',
          one: '{0} pēda',
        ),
        short: _f72,
        narrow: _f355,
      ),
      mile: ByStyle(
        long: PluralForms(
          other: '{0} jūdzes',
          zero: '{0} jūdžu',
          one: '{0} jūdze',
        ),
        short: PluralForms(other: '{0} jūdzes', one: '{0} jūdze'),
        narrow: _f171,
      ),
      gram: ByStyle(
        long: PluralForms(
          other: '{0} grami',
          zero: '{0} gramu',
          one: '{0} grams',
        ),
        short: _f23,
      ),
      kilogram: ByStyle(
        long: PluralForms(
          other: '{0} kilogrami',
          zero: '{0} kilogramu',
          one: '{0} kilograms',
        ),
        short: _f25,
      ),
      ounce: ByStyle(
        long: PluralForms(
          other: '{0} unces',
          zero: '{0} unču',
          one: '{0} unce',
        ),
        short: PluralForms(
          other: '{0} unces',
          zero: '{0}\u{A0}unču',
          one: '{0} unce',
        ),
        narrow: _f174,
      ),
      pound: ByStyle(
        long: PluralForms(
          other: '{0} mārciņas',
          zero: '{0} mārciņu',
          one: '{0} mārciņa',
        ),
        short: _f77,
        narrow: _f175,
      ),
      celsius: ByStyle(
        long: PluralForms(
          other: '{0} Celsija grādi',
          zero: '{0} Celsija grādu',
          one: '{0} Celsija grāds',
        ),
        short: _f27,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} Fārenheita grādi',
          zero: '{0} Fārenheita grādu',
          one: '{0} Fārenheita grāds',
        ),
        short: _f28,
        narrow: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} kilometri stundā',
          zero: '{0} kilometru stundā',
          one: '{0} kilometrs stundā',
        ),
        short: PluralForms(other: '{0} km/st.'),
        narrow: _f31,
      ),
      milePerHour: ByStyle(
        long: PluralForms(
          other: '{0} jūdzes stundā',
          zero: '{0} jūdžu stundā',
          one: '{0} jūdze stundā',
        ),
        short: _f148,
        narrow: _f177,
      ),
      milliliter: ByStyle(
        long: PluralForms(
          other: '{0} mililitri',
          zero: '{0} mililitru',
          one: '{0} mililitrs',
        ),
        short: _f34,
      ),
      liter: ByStyle(
        long: PluralForms(
          other: '{0} litri',
          zero: '{0} litru',
          one: '{0} litrs',
        ),
        short: _f36,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(
          other: '{0} kubikmetri',
          zero: '{0} kubikmetru',
          one: '{0} kubikmetrs',
        ),
        short: _f37,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(
          other: '{0} šķidruma unces',
          zero: '{0} šķidruma unču',
          one: '{0} šķidruma unce',
        ),
        short: _f46,
      ),
      gallon: ByStyle(
        long: PluralForms(
          other: '{0} galoni',
          zero: '{0} galonu',
          one: '{0} galons',
        ),
        short: _f154,
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} britu šķidruma unces',
          zero: '{0} britu šķidruma unču',
          one: '{0} britu šķidruma unce',
        ),
        short: PluralForms(
          other: '{0} britu šķidr. unces',
          zero: '{0} britu šķidr. unču',
          one: '{0} britu šķidr. unce',
        ),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(
          other: '{0} britu galoni',
          zero: '{0} britu galonu',
          one: '{0} britu galons',
        ),
      ),
      squareMeter: ByStyle(
        long: PluralForms(
          other: '{0} kvadrātmetri',
          zero: '{0} kvadrātmetru',
          one: '{0} kvadrātmetrs',
        ),
        short: _f38,
        narrow: _f185,
      ),
      hectare: ByStyle(
        long: PluralForms(
          other: '{0} hektāri',
          zero: '{0} hektāru',
          one: '{0} hektārs',
        ),
        short: _f39,
        narrow: _f186,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} kvadrātkilometri',
          zero: '{0} kvadrātkilometru',
          one: '{0} kvadrātkilometrs',
        ),
        short: _f40,
        narrow: _f187,
      ),
      squareFoot: ByStyle(
        long: PluralForms(
          other: '{0} kvadrātpēdas',
          zero: '{0} kvadrātpēdu',
          one: '{0} kvadrātpēda',
        ),
        short: _f89,
        narrow: _f188,
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} akri', zero: '{0} akru', one: '{0} akrs'),
        short: _f149,
        narrow: _f43,
      ),
      squareMile: ByStyle(
        long: PluralForms(
          other: '{0} kvadrātjūdzes',
          zero: '{0} kvadrātjūdžu',
          one: '{0} kvadrātjūdze',
        ),
        short: _f128,
        narrow: _f189,
      ),
    ),
    unitLists: ByStyle(
      long: ListPattern(
        two: '{0} un {1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0} un {1}',
      ),
      narrow: _l1,
    ),
    pluralRule: _plural21,
  ),
  'mg': CldrLocaleData(
    locale: 'mg',
    source: 'mg',
    region: 'MG',
    relative: RelativeTimeData(
      second: _s30,
      minute: _s31,
      hour: _s32,
      day: ByStyle(
        long: RelativeUnit(
          future: _f135,
          past: _f136,
          previous: 'Omaly',
          current: 'Anio',
          next: 'Rahampitso',
        ),
      ),
      week: _s33,
      month: _s34,
      quarter: _s35,
      year: _s36,
    ),
    units: _d1,
    unitLists: _s23,
    pluralRule: _plural19,
  ),
  'mk': CldrLocaleData(
    locale: 'mk',
    source: 'mk',
    region: 'MK',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'за {0} секунди', one: 'за {0} секунда'),
          past: PluralForms(other: 'пред {0} секунди', one: 'пред {0} секунда'),
          current: 'сега',
        ),
        short: RelativeUnit(
          future: _f575,
          past: PluralForms(other: 'пред {0} сек.'),
          current: 'сега',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'за {0} минути', one: 'за {0} минута'),
          past: PluralForms(other: 'пред {0} минути', one: 'пред {0} минута'),
          current: 'оваа минута',
        ),
        short: RelativeUnit(
          future: _f576,
          past: PluralForms(other: 'пред {0} мин.'),
          current: 'оваа минута',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'за {0} часа', one: 'за {0} час'),
          past: PluralForms(other: 'пред {0} часа', one: 'пред {0} час'),
          current: 'овој час',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'за {0} дена', one: 'за {0} ден'),
          past: PluralForms(other: 'пред {0} дена', one: 'пред {0} ден'),
          beforePrevious: 'завчера',
          previous: 'вчера',
          current: 'денес',
          next: 'утре',
          afterNext: 'задутре',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'за {0} седмици', one: 'за {0} седмица'),
          past: PluralForms(other: 'пред {0} седмици', one: 'пред {0} седмица'),
          previous: 'минатата седмица',
          current: 'оваа седмица',
          next: 'следната седмица',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'за {0} месеци', one: 'за {0} месец'),
          past: PluralForms(other: 'пред {0} месеци', one: 'пред {0} месец'),
          previous: 'минатиот месец',
          current: 'овој месец',
          next: 'следниот месец',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'за {0} тримесечја',
            one: 'за {0} тримесечје',
          ),
          past: PluralForms(
            other: 'пред {0} тримесечја',
            one: 'пред {0} тримесечје',
          ),
          previous: 'последното тримесечје',
          current: 'ова тримесечје',
          next: 'следното тримесечје',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'за {0} тримес.'),
          past: PluralForms(other: 'пред {0} тримес.'),
          previous: 'последното тримесечје',
          current: 'ова тримесечје',
          next: 'следното тримесечје',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'за {0} години', one: 'за {0} година'),
          past: PluralForms(other: 'пред {0} години', one: 'пред {0} година'),
          previous: 'лани',
          current: 'оваа година',
          next: 'догодина',
        ),
        short: RelativeUnit(
          future: _f577,
          past: PluralForms(other: 'пред {0} год.'),
          previous: 'минатата год.',
          current: 'оваа год.',
          next: 'следната год.',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: _f114,
        short: PluralForms(other: '{0} сек.'),
        narrow: _f578,
      ),
      minute: ByStyle(
        long: _f116,
        short: PluralForms(other: '{0} мин.'),
        narrow: _f579,
      ),
      hour: ByStyle(
        long: _f118,
        short: PluralForms(other: '{0} ч.'),
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} дена', one: '{0} ден'),
        narrow: _f580,
      ),
      week: ByStyle(
        long: _f121,
        short: PluralForms(other: '{0} сед.'),
        narrow: _f578,
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} месеци', one: '{0} месец'),
        short: _f95,
        narrow: _f579,
      ),
      year: _s26,
      byte: ByStyle(
        long: PluralForms(other: '{0} бајти', one: '{0} бајт'),
        narrow: _f6,
      ),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0} килобајти', one: '{0} килобајт'),
        short: _f7,
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0} мегабајти', one: '{0} мегабајт'),
        short: _f9,
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} гигабајти', one: '{0} гигабајт'),
        short: _f11,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} терабајти', one: '{0} терабајт'),
        short: _f13,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} петабајти', one: '{0} петабајт'),
        short: _f15,
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} метри', one: '{0} метар'),
        short: _f18,
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} километри', one: '{0} километар'),
        short: _f20,
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} стапки', one: '{0} стапка'),
        short: _f72,
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} милји', one: '{0} милја'),
        short: _f122,
      ),
      gram: _s27,
      kilogram: ByStyle(
        long: PluralForms(other: '{0} килограми', one: '{0} килограм'),
        short: _f25,
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} унци', one: '{0} унца'),
        short: _f75,
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} фунти', one: '{0} фунта'),
        short: _f77,
      ),
      celsius: ByStyle(
        long: PluralForms(
          other: '{0} целзиусови степени',
          one: '{0} целзиусов степен',
        ),
        short: _f27,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} фаренхајтови степени',
          one: '{0} фаренхајтов степен',
        ),
        short: _f28,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} километри на час',
          one: '{0} километар на час',
        ),
        short: _f31,
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} милји на час', one: '{0} милја на час'),
        short: _f123,
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} милилитри', one: '{0} милилитар'),
        short: _f82,
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} литри', one: '{0} литар'),
        short: _f242,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} кубни метри', one: '{0} кубен метар'),
        short: _f37,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} течни унци', one: '{0} течна унца'),
        short: _f46,
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0} галони', one: '{0} галон'),
        short: _f154,
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} имп. течни унци',
          one: '{0} имп. течна унца',
        ),
        short: _f47,
        narrow: _f248,
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} имп. галони', one: '{0} имп. галон'),
        short: _f48,
        narrow: _f249,
      ),
      squareMeter: ByStyle(
        long: PluralForms(
          other: '{0} квадратни метри',
          one: '{0} квадратен метар',
        ),
        short: _f38,
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} хектари', one: '{0} хектар'),
        short: _f39,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} квадратни километри',
          one: '{0} квадратен километар',
        ),
        short: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(
          other: '{0} квадратни стапки',
          one: '{0} квадратна стапка',
        ),
        short: _f244,
        narrow: _f89,
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} акри', one: '{0} акр'),
        short: _f149,
      ),
      squareMile: ByStyle(
        long: PluralForms(
          other: '{0} квадратни милји',
          one: '{0} квадратна милја',
        ),
        short: _f309,
        narrow: _f128,
      ),
    ),
    unitLists: _s314,
    pluralRule: _plural22,
  ),
  'ml': CldrLocaleData(
    locale: 'ml',
    source: 'ml',
    region: 'IN',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} സെക്കൻഡിൽ'),
          past: PluralForms(other: '{0} സെക്കൻഡ് മുമ്പ്'),
          current: 'ഇപ്പോൾ',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} മിനിറ്റിൽ'),
          past: PluralForms(other: '{0} മിനിറ്റ് മുമ്പ്'),
          current: 'ഈ മിനിറ്റിൽ',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} മണിക്കൂറിൽ'),
          past: PluralForms(other: '{0} മണിക്കൂർ മുമ്പ്'),
          current: 'ഈ മണിക്കൂറിൽ',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ദിവസത്തിൽ'),
          past: PluralForms(other: '{0} ദിവസം മുമ്പ്'),
          beforePrevious: 'മിനിഞ്ഞാന്ന്',
          previous: 'ഇന്നലെ',
          current: 'ഇന്ന്',
          next: 'നാളെ',
          afterNext: 'മറ്റന്നാൾ',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ആഴ്ചയിൽ'),
          past: PluralForms(other: '{0} ആഴ്ച മുമ്പ്'),
          previous: 'കഴിഞ്ഞ ആഴ്ച',
          current: 'ഈ ആഴ്ച',
          next: 'അടുത്ത ആഴ്ച',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} മാസത്തിൽ'),
          past: PluralForms(other: '{0} മാസം മുമ്പ്'),
          previous: 'കഴിഞ്ഞ മാസം',
          current: 'ഈ മാസം',
          next: 'അടുത്ത മാസം',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} പാദത്തിൽ'),
          past: PluralForms(other: '{0} പാദം മുമ്പ്'),
          previous: 'കഴിഞ്ഞ പാദം',
          current: 'ഈ പാദം',
          next: 'അടുത്ത പാദം',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} വർഷത്തിൽ'),
          past: PluralForms(other: '{0} വർഷം മുമ്പ്'),
          previous: 'കഴിഞ്ഞ വർഷം',
          current: 'ഈ വർഷം',
          next: 'അടുത്തവർഷം',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} സെക്കൻഡ്'),
        short: _f298,
        narrow: _f158,
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} മിനിറ്റ്'),
        short: _f142,
        narrow: _f163,
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} മണിക്കൂർ'),
        short: _f301,
        narrow: _f160,
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} ദിവസം'),
        short: PluralForms(other: '{0} ദിവസം\u{200C}'),
        narrow: PluralForms(other: '{0} ദി'),
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} ആഴ്ച'),
        short: PluralForms(other: '{0} ആ'),
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} മാസം'),
        narrow: PluralForms(other: '{0} മാ'),
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} വർഷം'),
        short: PluralForms(other: '{0} വ'),
      ),
      byte: ByStyle(
        long: PluralForms(other: '{0} ബൈറ്റ്'),
        narrow: _f239,
      ),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0} കിലോബൈറ്റ്'),
        short: _f7,
        narrow: _f8,
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0} മെഗാബൈറ്റ്'),
        short: _f9,
        narrow: _f10,
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} ഗിഗാബൈറ്റ്'),
        short: _f11,
        narrow: _f12,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} ടെറാബൈറ്റ്'),
        short: _f13,
        narrow: _f14,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} പെറ്റാബൈറ്റ്'),
        short: _f15,
        narrow: _f16,
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} മീറ്റർ'),
        short: _f18,
        narrow: _f163,
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} കിലോമീറ്റർ'),
        short: _f20,
        narrow: _f169,
      ),
      foot: ByStyle(long: _f72, narrow: _f170),
      mile: ByStyle(
        long: _f122,
        narrow: PluralForms(other: '{0}mi', one: '{0} mi'),
      ),
      gram: ByStyle(long: _f23, narrow: _f172),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} കിലോഗ്രാം'),
        short: _f25,
        narrow: _f173,
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} ഔൺസ്'),
        short: _f75,
        narrow: _f174,
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} പൗണ്ട്'),
        short: _f77,
        narrow: _f240,
      ),
      celsius: ByStyle(
        long: PluralForms(other: '{0} ഡിഗ്രി സെൽഷ്യസ്'),
        short: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} ഡിഗ്രി ഫാരൻഹീറ്റ്'),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} കിലോമീറ്റർ/മണിക്കൂർ'),
        short: _f31,
        narrow: _f176,
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} മൈൽ/മണിക്കൂർ'),
        short: _f123,
        narrow: _f32,
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} മില്ലിലിറ്റർ'),
        short: _f82,
        narrow: _f241,
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} ലിറ്റർ'),
        short: _f242,
        narrow: _f243,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} ക്യൂബിക് മീറ്റർ'),
        short: _f37,
        narrow: _f180,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} ഫ്ലൂയിഡ് ഔൺസ്'),
        short: _f46,
        narrow: _f181,
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0} ഗാലൺ'),
        short: _f154,
        narrow: _f182,
      ),
      fluidOunceImperial: _s315,
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} ഇംപീ. ഗാലൺ'),
        short: _f48,
        narrow: _f155,
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} ചതുരശ്ര മീറ്റർ'),
        short: _f38,
        narrow: _f185,
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} ഹെക്\u{200C}ടർ'),
        short: _f39,
        narrow: _f186,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} ചതുരശ്ര കിലോമീറ്റർ'),
        short: _f40,
        narrow: _f187,
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} ചതുരശ്ര അടി'),
        short: _f89,
        narrow: _f188,
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} ഏക്കർ'),
        short: _f149,
        narrow: _f43,
      ),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} ചതുരശ്ര മൈൽ'),
        short: _f128,
        narrow: _f189,
      ),
    ),
    unitLists: ByStyle(
      long: _l0,
      narrow: ListPattern(
        two: '{0}, {1}',
        start: '{0} {1}',
        middle: '{0} {1}',
        end: '{0} {1}',
      ),
    ),
    pluralRule: _plural0,
  ),
  'mn': CldrLocaleData(
    locale: 'mn',
    source: 'mn',
    region: 'MN',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} секундын дараа'),
          past: PluralForms(other: '{0} секундын өмнө'),
          current: 'одоо',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} сек дараа'),
          past: PluralForms(other: '{0} сек өмнө'),
          current: 'одоо',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} минутын дараа'),
          past: PluralForms(other: '{0} минутын өмнө'),
          current: 'энэ минут',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} мин дараа'),
          past: PluralForms(other: '{0} мин өмнө'),
          current: 'энэ минут',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} цагийн дараа'),
          past: PluralForms(other: '{0} цагийн өмнө'),
          current: 'энэ цаг',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} ц дараа'),
          past: PluralForms(other: '{0} ц өмнө'),
          current: 'энэ цаг',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} өдрийн дараа'),
          past: PluralForms(other: '{0} өдрийн өмнө'),
          beforePrevious: 'уржигдар',
          previous: 'өчигдөр',
          current: 'өнөөдөр',
          next: 'маргааш',
          afterNext: 'нөгөөдөр',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} долоо хоногийн дараа'),
          past: PluralForms(other: '{0} долоо хоногийн өмнө'),
          previous: 'өнгөрсөн долоо хоног',
          current: 'энэ долоо хоног',
          next: 'ирэх долоо хоног',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} 7 хоногийн дараа'),
          past: PluralForms(other: '{0} 7 хоногийн өмнө'),
          previous: 'өнгөрсөн 7 хоног',
          current: 'энэ 7 хоног',
          next: 'ирэх 7 хоног',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} сарын дараа'),
          past: PluralForms(other: '{0} сарын өмнө'),
          previous: 'өнгөрсөн сар',
          current: 'энэ сар',
          next: 'ирэх сар',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} улирлын дараа'),
          past: PluralForms(other: '{0} улирлын өмнө'),
          previous: 'өнгөрсөн улирал',
          current: 'энэ улирал',
          next: 'дараагийн улирал',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} жилийн дараа'),
          past: PluralForms(other: '{0} жилийн өмнө'),
          previous: 'өнгөрсөн жил',
          current: 'энэ жил',
          next: 'ирэх жил',
        ),
      ),
    ),
    units: UnitData(
      second: _s307,
      minute: _s293,
      hour: ByStyle(
        long: PluralForms(other: '{0} цаг'),
        narrow: PluralForms(other: '{0} ц'),
      ),
      day: ByStyle(long: PluralForms(other: '{0} хоног')),
      week: ByStyle(
        long: PluralForms(other: '{0} долоо хоног'),
        short: PluralForms(other: '{0} д.х'),
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} сар'),
        narrow: _f581,
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} жил'),
        narrow: PluralForms(other: '{0}ж'),
      ),
      byte: _s295,
      kilobyte: _s296,
      megabyte: _s308,
      gigabyte: _s297,
      terabyte: _s309,
      petabyte: _s298,
      meter: _s299,
      kilometer: _s300,
      foot: ByStyle(long: _f548, narrow: _f170),
      mile: ByStyle(long: _f549, short: _f582, narrow: _f549),
      gram: _s310,
      kilogram: _s302,
      ounce: ByStyle(long: PluralForms(other: '{0} унц')),
      pound: _s311,
      celsius: ByStyle(
        long: PluralForms(other: '{0} Цельсийн хэм'),
        short: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} Фаренгейтын хэм'),
        short: _f79,
        narrow: _f29,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: 'цагт {0} километр'),
        short: PluralForms(other: '{0} км/ц'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: 'цагт {0} миль'),
        short: PluralForms(other: '{0} ми/ц'),
      ),
      milliliter: _s303,
      liter: _s304,
      cubicMeter: _s312,
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} шингэн унц'),
        short: PluralForms(other: '{0} ш.унц'),
      ),
      gallon: _s313,
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} анг. шингэн унц'),
        short: PluralForms(other: '{0} анг. ш.унц'),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} анг. галлон'),
        short: PluralForms(other: '{0} анг. гал'),
        narrow: PluralForms(other: '{0} анг.гал'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} квадрат метр'),
        short: _f111,
      ),
      hectare: _s305,
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} квадрат километр'),
        short: _f113,
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} квадрат фут'),
        short: _f555,
        narrow: _f583,
      ),
      acre: _s306,
      squareMile: ByStyle(
        long: PluralForms(other: '{0} квадрат миль'),
        short: _f556,
      ),
    ),
    unitLists: _s25,
    pluralRule: _plural0,
  ),
  'mr': CldrLocaleData(
    locale: 'mr',
    source: 'mr',
    region: 'IN',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: '{0} सेकंदांमध्ये',
            one: '{0} सेकंदामध्ये',
          ),
          past: PluralForms(
            other: '{0} सेकंदांपूर्वी',
            one: '{0} सेकंदापूर्वी',
          ),
          current: 'आत्ता',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} से. मध्ये'),
          past: _f584,
          current: 'आत्ता',
        ),
        narrow: RelativeUnit(
          future: PluralForms(
            other: 'येत्या {0} से. मध्ये',
            one: '{0} से. मध्ये',
          ),
          past: _f584,
          current: 'आत्ता',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: '{0} मिनिटांमध्ये',
            one: '{0} मिनिटामध्ये',
          ),
          past: PluralForms(
            other: '{0} मिनिटांपूर्वी',
            one: '{0} मिनिटापूर्वी',
          ),
          current: 'या मिनिटात',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} मिनि. मध्ये'),
          past: PluralForms(other: '{0} मिनि. पूर्वी'),
          current: 'या मिनिटात',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} तासांमध्ये', one: '{0} तासामध्ये'),
          past: _f585,
          current: 'तासात',
        ),
        narrow: RelativeUnit(
          future: PluralForms(
            other: 'येत्या {0} तासांमध्ये',
            one: 'येत्या {0} तासामध्ये',
          ),
          past: _f585,
          current: 'तासात',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'येत्या {0} दिवसांमध्ये',
            one: 'येत्या {0} दिवसामध्ये',
          ),
          past: _f586,
          previous: 'काल',
          current: 'आज',
          next: 'उद्या',
        ),
        short: RelativeUnit(
          future: PluralForms(
            other: 'येत्या {0} दिवसांमध्ये',
            one: '{0} दिवसामध्ये',
          ),
          past: _f586,
          previous: 'काल',
          current: 'आज',
          next: 'उद्या',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} दिवसांमध्ये', one: '{0} दिवसामध्ये'),
          past: _f586,
          previous: 'काल',
          current: 'आज',
          next: 'उद्या',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: '{0} आठवड्यांमध्ये',
            one: '{0} आठवड्यामध्ये',
          ),
          past: _f587,
          previous: 'मागील आठवडा',
          current: 'हा आठवडा',
          next: 'पुढील आठवडा',
        ),
        short: RelativeUnit(
          future: PluralForms(
            other: 'येत्या {0} आठवड्यांमध्ये',
            one: 'येत्या {0} आठवड्यामध्ये',
          ),
          past: _f587,
          previous: 'मागील आठवडा',
          current: 'हा आठवडा',
          next: 'पुढील आठवडा',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'येत्या {0} महिन्यांमध्ये',
            one: 'येत्या {0} महिन्यामध्ये',
          ),
          past: _f588,
          previous: 'मागील महिना',
          current: 'हा महिना',
          next: 'पुढील महिना',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} महिन्यामध्ये'),
          past: _f588,
          previous: 'मागील महिना',
          current: 'हा महिना',
          next: 'पुढील महिना',
        ),
        narrow: RelativeUnit(
          future: PluralForms(
            other: '{0} महिन्यांमध्ये',
            one: '{0} महिन्यामध्ये',
          ),
          past: _f588,
          previous: 'मागील महिना',
          current: 'हा महिना',
          next: 'पुढील महिना',
        ),
      ),
      quarter: ByStyle(
        long: _r28,
        short: RelativeUnit(
          future: PluralForms(
            other: 'येत्या {0} तिमाहींमध्ये',
            one: 'येत्या {0} तिमाहीमध्ये',
          ),
          past: _f589,
          previous: 'मागील तिमाही',
          current: 'ही तिमाही',
          next: 'पुढील तिमाही',
        ),
        narrow: _r28,
      ),
      year: ByStyle(
        long: _r29,
        short: RelativeUnit(
          future: PluralForms(other: '{0} वर्षांमध्ये', one: '{0} वर्षामध्ये'),
          past: _f590,
          previous: 'मागील वर्ष',
          current: 'हे वर्ष',
          next: 'पुढील वर्ष',
        ),
        narrow: _r29,
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} सेकंद'),
        short: _f462,
        narrow: PluralForms(other: '{0}से'),
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} मिनिटे', one: '{0} मिनिट'),
        short: _f591,
        narrow: PluralForms(other: '{0}मि'),
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} तास'),
        short: PluralForms(other: '{0} ता'),
        narrow: PluralForms(other: '{0}ता'),
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} दिवस'),
        narrow: PluralForms(other: '{0}दि'),
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} आठवडे', one: '{0} आठवडा'),
        short: PluralForms(other: '{0} आ'),
        narrow: PluralForms(other: '{0}आ'),
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} महिने', one: '{0} महिना'),
        narrow: PluralForms(other: '{0}म'),
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} वर्षे', one: '{0} वर्ष'),
        narrow: PluralForms(other: '{0}व'),
      ),
      byte: ByStyle(long: _f465, narrow: _f239),
      kilobyte: ByStyle(long: _f466, short: _f7, narrow: _f8),
      megabyte: ByStyle(long: _f467, short: _f9, narrow: _f10),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} गिगाबाइट'),
        short: _f11,
        narrow: _f12,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} टेराबाइट्स', one: '{0} टेराबाइट'),
        short: _f13,
        narrow: _f14,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} पेटाबाइट्स', one: '{0} पेटाबाइट'),
        short: _f15,
        narrow: _f16,
      ),
      meter: ByStyle(
        long: _f468,
        short: _f469,
        narrow: PluralForms(other: '{0}मी'),
      ),
      kilometer: ByStyle(
        long: _f470,
        short: _f471,
        narrow: PluralForms(other: '{0}किमी'),
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} फूट'),
        narrow: _f592,
      ),
      mile: ByStyle(long: PluralForms(other: '{0} मैल')),
      gram: ByStyle(
        long: PluralForms(other: '{0} ग्रॅम'),
        short: PluralForms(other: '{0} ग्रॅ'),
        narrow: PluralForms(other: '{0}ग्रॅ'),
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} किलोग्रॅम'),
        short: PluralForms(other: '{0} किग्रॅ'),
        narrow: PluralForms(other: '{0}किग्रॅ'),
      ),
      ounce: ByStyle(
        long: _f474,
        narrow: PluralForms(other: '{0}औंस'),
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} पाउंड'),
        narrow: _f240,
      ),
      celsius: ByStyle(
        long: PluralForms(other: '{0} अंश सेल्सिअस'),
        short: _f593,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} अंश फॅरनहाईट'),
        short: PluralForms(other: '{0}°फॅ'),
        narrow: _f29,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} किलोमीटर प्रति तास'),
        short: PluralForms(other: '{0} किप्रता'),
        narrow: PluralForms(other: '{0}किप्रता'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} मैल प्रति तास'),
        short: PluralForms(other: '{0} मैप्रता'),
        narrow: PluralForms(other: '{0}मैप्रता'),
      ),
      milliliter: ByStyle(long: _f475, short: _f476),
      liter: ByStyle(
        long: _f477,
        short: _f478,
        narrow: PluralForms(other: '{0}ली'),
      ),
      cubicMeter: ByStyle(
        long: _f479,
        short: PluralForms(other: '{0} मी³'),
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} फ्लूइड औंस'),
        short: _f46,
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0} गॅलन'),
        short: _f154,
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} इम्पे. फ्लुईड औंस'),
        short: _f47,
        narrow: _f84,
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} इम्पिरीयल गॅलन'),
        short: PluralForms(other: '{0} गॅ इम्पि'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} चौरस मीटर'),
        short: PluralForms(other: '{0} मी²'),
      ),
      hectare: ByStyle(
        long: _f594,
        narrow: PluralForms(other: '{0}हेक्टर'),
      ),
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} चौरस किलोमीटर'),
        short: PluralForms(other: '{0} किमी²'),
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} चौरस फूट'),
        short: PluralForms(other: '{0} चौ फूट'),
        narrow: PluralForms(other: '{0}फूट²', one: '{0} फूट²'),
      ),
      acre: ByStyle(
        long: _f595,
        narrow: PluralForms(other: '{0}एकर'),
      ),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} चौरस मैल'),
        short: PluralForms(other: '{0} चौ मै'),
        narrow: PluralForms(other: '{0}मै²'),
      ),
    ),
    unitLists: _s7,
    pluralRule: _plural0,
  ),
  'ms': CldrLocaleData(
    locale: 'ms',
    source: 'ms',
    region: 'MY',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'dalam {0} saat'),
          past: _f596,
          current: 'sekarang',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'dlm {0} saat'),
          past: _f596,
          current: 'sekarang',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'dalam {0} minit'),
          past: PluralForms(other: '{0} minit lalu'),
          current: 'pada minit ini',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'dlm {0} min'),
          past: PluralForms(other: '{0} min lalu'),
          current: 'pada minit ini',
        ),
      ),
      hour: ByStyle(long: _r24, short: _r25),
      day: ByStyle(
        long: RelativeUnit(
          future: _f498,
          past: _f597,
          beforePrevious: 'kelmarin',
          previous: 'semalam',
          current: 'hari ini',
          next: 'esok',
          afterNext: 'lusa',
        ),
        short: RelativeUnit(
          future: _f598,
          past: _f597,
          beforePrevious: 'kelmarin',
          previous: 'semalam',
          current: 'hari ini',
          next: 'esok',
          afterNext: 'lusa',
        ),
        narrow: RelativeUnit(
          future: _f598,
          past: _f597,
          beforePrevious: 'kelmarin',
          previous: 'semlm',
          current: 'hari ini',
          next: 'esok',
          afterNext: 'lusa',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: _f499,
          past: PluralForms(other: '{0} minggu lalu'),
          previous: 'minggu lalu',
          current: 'minggu ini',
          next: 'minggu depan',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'dlm {0} mgu'),
          past: PluralForms(other: '{0} mgu lalu'),
          previous: 'mgu lepas',
          current: 'mgu ini',
          next: 'mgu depan',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: _f500,
          past: _f599,
          previous: 'bulan lalu',
          current: 'bulan ini',
          next: 'bulan depan',
        ),
        short: RelativeUnit(
          future: _f501,
          past: _f502,
          previous: 'bln lalu',
          current: 'bln ini',
          next: 'bln depan',
        ),
        narrow: RelativeUnit(
          future: _f501,
          past: _f599,
          previous: 'bln lalu',
          current: 'bln ini',
          next: 'bln depan',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'dalam {0} suku tahun'),
          past: PluralForms(other: '{0} suku tahun lalu'),
          previous: 'suku tahun lalu',
          current: 'suku tahun ini',
          next: 'suku tahun seterusnya',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'dlm {0} suku thn'),
          past: PluralForms(other: '{0} suku thn lalu'),
          previous: 'suku lepas',
          current: 'suku ini',
          next: 'suku seterusnya',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: _f503,
          past: PluralForms(other: '{0} tahun lalu'),
          previous: 'tahun lalu',
          current: 'tahun ini',
          next: 'tahun depan',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'dalam {0} thn'),
          past: _f504,
          previous: 'thn lepas',
          current: 'thn ini',
          next: 'thn depan',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(long: _f68, narrow: _f141),
      minute: ByStyle(
        long: PluralForms(other: '{0} minit'),
        short: _f142,
      ),
      hour: _s276,
      day: ByStyle(long: _f505, narrow: _f143),
      week: ByStyle(
        long: _f506,
        short: PluralForms(other: '{0} mgu'),
      ),
      month: _s277,
      year: _s278,
      byte: ByStyle(
        long: PluralForms(other: '{0} bait'),
        narrow: _f239,
      ),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0} kilobait'),
        short: _f7,
        narrow: _f8,
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0} megabait'),
        short: _f9,
        narrow: _f10,
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} gigabait'),
        short: _f11,
        narrow: _f12,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} terabait'),
        short: _f13,
        narrow: _f14,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} petabait'),
        short: _f15,
        narrow: _f16,
      ),
      meter: _s0,
      kilometer: _s1,
      foot: ByStyle(
        long: _f507,
        short: PluralForms(other: '{0} ka'),
        narrow: _f592,
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} batu'),
        short: PluralForms(other: '{0} bt'),
      ),
      gram: _s108,
      kilogram: _s109,
      ounce: ByStyle(long: _f600, short: _f75, narrow: _f600),
      pound: ByStyle(long: _f601, short: _f77, narrow: _f601),
      celsius: ByStyle(
        long: PluralForms(other: '{0} darjah Celsius'),
        short: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} darjah Fahrenheit'),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} kilometer sejam'),
        short: PluralForms(other: '{0} kmj'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} batu sejam'),
        short: PluralForms(other: '{0} bsj'),
      ),
      milliliter: _s281,
      liter: _s3,
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} meter padu'),
        short: _f37,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} auns cecair'),
        short: _f46,
        narrow: _f181,
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0} gelen'),
        short: _f154,
      ),
      fluidOunceImperial: _s315,
      gallonImperial: _s316,
      squareMeter: _s283,
      hectare: _s22,
      squareKilometer: _s284,
      squareFoot: ByStyle(
        long: _f510,
        short: PluralForms(other: '{0} ka²'),
      ),
      acre: ByStyle(long: _f511),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} batu persegi'),
        short: PluralForms(other: '{0} bt²'),
      ),
    ),
    unitLists: ByStyle(
      long: _l0,
      short: ListPattern(
        two: '{0} dan {1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0} dan {1}',
      ),
      narrow: _l1,
    ),
    pluralRule: _plural4,
  ),
  'mt': CldrLocaleData(
    locale: 'mt',
    source: 'mt',
    region: 'MT',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'sa {0} sekonda oħra',
            one: 'sa sekonda oħra',
            two: 'sa {0} sekondi oħra',
            few: 'sa {0} sekondi oħra',
            many: 'sa {0}-il sekonda oħra',
          ),
          past: PluralForms(
            other: '{0} sekonda ilu',
            one: 'sekonda ilu',
            two: '{0} sekondi ilu',
            few: '{0} sekondi ilu',
            many: '{0}-il sekonda ilu',
          ),
          current: 'issa',
        ),
        short: RelativeUnit(
          future: PluralForms(
            other: 'sa {0} sek. oħra',
            one: 'sa sek. oħra',
            many: 'sa {0}-il sek. oħra',
          ),
          past: PluralForms(
            other: '{0} sek. ilu',
            one: 'sek. ilu',
            many: '{0}-il sek. ilu',
          ),
          current: 'issa',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'sa {0} minuta oħra',
            one: 'sa minuta oħra',
            two: 'sa {0} minuti oħra',
            few: 'sa {0} minuti oħra',
            many: 'sa {0}-il minuta oħra',
          ),
          past: PluralForms(
            other: '{0} minuta ilu',
            one: 'minuta ilu',
            two: '{0} minuti ilu',
            few: '{0} minuti ilu',
            many: '{0}-il minuta ilu',
          ),
          current: 'din il-minuta',
        ),
        short: RelativeUnit(
          future: PluralForms(
            other: 'sa {0} min. oħra',
            one: 'sa min. oħra',
            many: 'sa {0}-il min. oħra',
          ),
          past: _f602,
          current: 'din il-minuta',
        ),
        narrow: RelativeUnit(
          future: PluralForms(
            other: 'sa {0} min. oħra',
            one: 'sa min. oħra',
            many: 'sa {0}-il min',
          ),
          past: _f602,
          current: 'din il-minuta',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'fi żmien {0} siegħa',
            one: 'fi żmien siegħa oħra',
            two: 'fi żmien sagħtejn',
            few: 'fi żmien {0} sigħat',
            many: 'fi żmien {0}-il siegħa',
          ),
          past: PluralForms(
            other: '{0} siegħa ilu',
            one: 'siegħa ilu',
            two: 'sagħtejn ilu',
            few: '{0} sigħat ilu',
            many: '{0}-il siegħa ilu',
          ),
          current: 'din is-siegħa',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'fi żmien {0} ġurnata oħra',
            one: 'fi żmien ġurnata',
            two: 'fi żmien jumejn oħra',
            few: 'fi żmien {0} ġranet oħra',
            many: 'fi żmien {0}-il ġurnata oħra',
          ),
          past: _f603,
          previous: 'lbieraħ',
          current: 'illum',
          next: 'għada',
        ),
        narrow: RelativeUnit(
          future: PluralForms(
            other: 'fi żmien {0} ġurnata oħra',
            one: 'fi żmien ġurnata',
            two: 'fi żmien jumejn oħra',
            many: 'fi żmien {0}-il ġurnata oħra',
          ),
          past: _f603,
          previous: 'lbieraħ',
          current: 'illum',
          next: 'għada',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'sa {0} ġimgħa oħra',
            one: 'sa ġimgħa oħra',
            two: 'sa ġimagħtejn oħra',
            few: 'sa {0} ġimgħat oħra',
            many: 'sa {0}-il ġimgħa oħra',
          ),
          past: PluralForms(
            other: '{0} ġimgħa ilu',
            one: 'ġimgħa ilu',
            two: 'ġimagħtejn ilu',
            few: '{0} ġimgħat ilu',
            many: '{0}-il ġimgħa ilu',
          ),
          previous: 'il-ġimgħa li għaddiet',
          current: 'din il-ġimgħa',
          next: 'il-ġimgħa d-dieħla',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'fi {0} xahar oħra',
            one: 'sa xahar ieħor',
            two: 'fi xahrejn oħra',
            few: 'fi {0} xhur oħra',
            many: 'fi {0}-xahar oħra',
          ),
          past: _f604,
          previous: 'ix-xahar li għadda',
          current: 'dan ix-xahar',
          next: 'ix-xahar id-dieħel',
        ),
        short: RelativeUnit(
          future: _f605,
          past: PluralForms(
            other: '{0} xahar ilu',
            two: 'xahrejn ilu',
            few: '{0} xhur ilu',
            many: '{0}-il xahar ilu',
          ),
          previous: 'ix-xahar li għadda',
          current: 'dan ix-xahar',
          next: 'ix-xahar id-dieħel',
        ),
        narrow: RelativeUnit(
          future: _f605,
          past: _f604,
          previous: 'ix-xahar li għadda',
          current: 'dan ix-xahar',
          next: 'ix-xahar id-dieħel',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'f’{0} kwart ta’ sena oħrajn',
            two: 'f’{0} kwarti ta’ sena oħrajn',
            few: 'f’{0} kwarti ta’ sena oħrajn',
            many: 'f’{0}-il kwart ta’ sena oħrajn',
          ),
          past: PluralForms(
            other: '{0} kwart ta’ sena li għaddew',
            one: 'il-kwart ta’ sena li għadda',
            two: '{0} kwarti ta’ sena li għaddew',
            few: '{0} kwarti ta’ sena li għaddew',
            many: '{0}-il kwart ta’ sena li għaddew',
          ),
          previous: 'il-kwart ta’ sena li għadda',
          current: 'il-kwart ta’ sena li qegħdin fih',
          next: 'il-kwart li jmiss tas-sena',
        ),
        short: RelativeUnit(
          future: PluralForms(
            other: 'f’{0} kwart ta’ sena oħrajn',
            one: 'fil-kwart tas-sena li ġej',
            two: 'f’{0} kwarti ta’ sena oħrajn',
            few: 'f’{0} kwarti ta’ sena oħrajn',
            many: 'f’{0}-il kwart ta’ sena oħrajn',
          ),
          past: _f606,
          previous: 'il-kwart ta’ sena li għadda',
          current: 'il-kwart ta’ sena li qegħdin fih',
          next: 'il-kwart li jmiss tas-sena',
        ),
        narrow: RelativeUnit(
          future: PluralForms(
            other: 'f’{0} kwart ta’ sena oħrajn',
            one: 'fi kwart ta’ sena ieħor',
            two: 'f’{0} kwarti ta’ sena oħrajn',
            few: 'f’{0} kwarti ta’ sena oħrajn',
            many: 'f’{0}-il kwart ta’ sena oħrajn',
          ),
          past: _f606,
          previous: 'il-kwart ta’ sena li għadda',
          current: 'il-kwart ta’ sena li qegħdin fih',
          next: 'il-kwart li jmiss tas-sena',
        ),
      ),
      year: ByStyle(
        long: _r30,
        short: RelativeUnit(
          future: _f607,
          past: PluralForms(
            other: '{0} sena ilu',
            one: 'sa sena ilu',
            two: 'sentejn ilu',
            few: '{0} snin ilu',
            many: '{0}-il sena ilu',
          ),
          previous: 'is-sena l-oħra',
          current: 'din is-sena',
          next: 'is-sena d-dieħla',
        ),
        narrow: _r30,
      ),
    ),
    units: UnitData(
      second: _s37,
      minute: _s38,
      hour: _s39,
      day: _s40,
      week: _s41,
      month: _s42,
      year: _s43,
      byte: _s44,
      kilobyte: _s45,
      megabyte: ByStyle(
        long: PluralForms(
          other: '{0} megabyte',
          two: '{0} megabytes',
          few: '{0} megabytes',
          many: '{0}-il megabyte',
        ),
        short: _f9,
      ),
      gigabyte: _s47,
      terabyte: _s105,
      petabyte: _s49,
      meter: _s42,
      kilometer: _s50,
      foot: _s51,
      mile: _s52,
      gram: _s53,
      kilogram: _s54,
      ounce: _s55,
      pound: _s56,
      celsius: _s57,
      fahrenheit: _s58,
      kilometerPerHour: _s59,
      milePerHour: _s60,
      milliliter: _s61,
      liter: _s62,
      cubicMeter: _s63,
      fluidOunce: _s64,
      gallon: _s65,
      fluidOunceImperial: _s66,
      gallonImperial: _s9,
      squareMeter: _s67,
      hectare: _s68,
      squareKilometer: _s69,
      squareFoot: _s70,
      acre: _s71,
      squareMile: _s72,
    ),
    unitLists: ByStyle(
      long: ListPattern(
        two: '{0} u {1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0}, u {1}',
      ),
      narrow: _l0,
    ),
    pluralRule: _plural23,
  ),
  'my': CldrLocaleData(
    locale: 'my',
    source: 'my',
    region: 'MM',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} စက္ကန့်အတွင်း'),
          past: PluralForms(other: 'ပြီးခဲ့သည့် {0} စက္ကန့်'),
          current: 'ယခု',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} မိနစ်အတွင်း'),
          past: PluralForms(other: 'ပြီးခဲ့သည့် {0} မိနစ်'),
          current: 'ဤမိနစ်',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} နာရီအတွင်း'),
          past: PluralForms(other: 'ပြီးခဲ့သည့် {0} နာရီ'),
          current: 'ဤအချိန်',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ရက်အတွင်း'),
          past: PluralForms(other: 'ပြီးခဲ့သည့် {0} ရက်'),
          beforePrevious: 'တစ်နေ့က',
          previous: 'မနေ့က',
          current: 'ယနေ့',
          next: 'မနက်ဖြန်',
          afterNext: 'သန်ဘက်ခါ',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ပတ်အတွင်း'),
          past: PluralForms(other: 'ပြီးခဲ့သည့် {0} ပတ်'),
          previous: 'ပြီးခဲ့သည့် သီတင်းပတ်',
          current: 'ယခု သီတင်းပတ်',
          next: 'လာမည့် သီတင်းပတ်',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} လအတွင်း'),
          past: PluralForms(other: 'ပြီးခဲ့သည့် {0} လ'),
          previous: 'ပြီးခဲ့သည့်လ',
          current: 'ယခုလ',
          next: 'လာမည့်လ',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'သုံးလပတ်ကာလ {0} အတွင်း'),
          past: _f608,
          previous: 'ပြီးခဲ့သည့် သုံးလပတ်',
          current: 'ယခု သုံးလပတ်',
          next: 'လာမည့် သုံးလပတ်',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'သုံးလပတ်ကာလ {0} ခုအတွင်း'),
          past: _f608,
          previous: 'ပြီးခဲ့သောသုံးလပတ်',
          current: 'ယခုသုံးလပတ်',
          next: 'နောက်လာမည့်သုံးလပတ်',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} နှစ်အတွင်း'),
          past: PluralForms(other: 'ပြီးခဲ့သည့် {0} နှစ်'),
          previous: 'ယမန်နှစ်',
          current: 'ယခုနှစ်',
          next: 'လာမည့်နှစ်',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} စက္ကန့်'),
        short: _f298,
        narrow: _f141,
      ),
      minute: ByStyle(long: PluralForms(other: '{0} မိနစ်')),
      hour: ByStyle(long: PluralForms(other: '{0} နာရီ')),
      day: ByStyle(long: PluralForms(other: '{0} ရက်')),
      week: ByStyle(long: PluralForms(other: '{0} ပတ်')),
      month: ByStyle(long: PluralForms(other: '{0} လ')),
      year: ByStyle(long: PluralForms(other: '{0} နှစ်')),
      byte: ByStyle(
        long: PluralForms(other: '{0} ဘိုက်'),
        short: _f147,
        narrow: _f239,
      ),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0} ကီလိုဘိုက်'),
        short: _f7,
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0} မီဂါဘိုက်'),
        short: _f9,
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} ဂစ်ဂါဘိုက်'),
        short: _f11,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} တယ်ရာဘိုက်'),
        short: _f13,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} ပက်တာဘိုက်'),
        short: _f15,
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} မီတာ'),
        short: _f18,
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} ကီလိုမီတာ'),
        short: _f20,
        narrow: _f169,
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} ပေ'),
        short: _f72,
        narrow: _f170,
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} မိုင်'),
        short: _f122,
      ),
      gram: ByStyle(
        long: PluralForms(other: '{0} ဂရမ်'),
        short: _f23,
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} ကီလိုဂရမ်'),
        short: _f25,
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} အောင်စ'),
        short: _f75,
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} ပေါင်'),
        short: _f77,
      ),
      celsius: ByStyle(
        long: PluralForms(other: '{0} ဒီဂရီ စင်တီဂရိတ်'),
        short: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} ဒီဂရီ ဖာရင်ဟိုက်'),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: 'တစ်နာရီလျှင် {0} ကီလိုမီတာ'),
        short: _f31,
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: 'တစ်နာရီလျှင် {0} မိုင်'),
        short: _f148,
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} မီလီလီတာ'),
        short: _f82,
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} လီတာ'),
        narrow: _f243,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} ကုဗမီတာ'),
        short: _f37,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} အရည်အောင်စ'),
        short: _f46,
      ),
      gallon: ByStyle(long: PluralForms(other: '{0} ဂါလံ')),
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} Imp. fl oz'),
        short: _f47,
        narrow: _f84,
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} ယူကေ ဂါလံ'),
        narrow: PluralForms(other: 'ယူကေ ဂါလံ {0} ဂါလံ'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} စတုရန်းမီတာ'),
        short: _f38,
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} ဟက်တာ'),
        short: _f39,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} စတုရန်းကီလိုမီတာ'),
        short: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} စတုရန်းပေ'),
        short: _f89,
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} ဧက'),
        short: _f149,
      ),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} စတုရန်းမိုင်'),
        short: _f128,
      ),
    ),
    unitLists: ByStyle(
      long: ListPattern(
        two: '{0}၊ {1}',
        start: '{0}၊ {1}',
        middle: '{0}၊ {1}',
        end: '{0}၊ {1}',
      ),
    ),
    pluralRule: _plural4,
  ),
  'nb': CldrLocaleData(
    locale: 'nb',
    source: 'nb',
    region: 'NO',
    relative: _t10,
    units: _d11,
    unitLists: _s325,
    pluralRule: _plural0,
  ),
  'ne': CldrLocaleData(
    locale: 'ne',
    source: 'ne',
    region: 'NP',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} सेकेन्डमा'),
          past: PluralForms(other: '{0} सेकेन्ड पहिले'),
          current: 'अहिले',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} मिनेटमा'),
          past: PluralForms(other: '{0} मिनेट पहिले'),
          current: 'यही मिनेटमा',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} घण्टामा'),
          past: PluralForms(other: '{0} घण्टा पहिले'),
          current: 'यस घडीमा',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} दिनमा'),
          past: PluralForms(other: '{0} दिन पहिले'),
          beforePrevious: 'अस्ति',
          previous: 'हिजो',
          current: 'आज',
          next: 'भोलि',
          afterNext: 'पर्सि',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} हप्तामा'),
          past: PluralForms(other: '{0} हप्ता पहिले'),
          previous: 'गत हप्ता',
          current: 'यो हप्ता',
          next: 'आगामी हप्ता',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: _f616,
          past: _f617,
          previous: 'गत महिना',
          current: 'यो महिना',
          next: 'अर्को महिना',
        ),
        short: RelativeUnit(
          future: _f616,
          past: _f617,
          previous: 'गत महिना',
          current: 'यो महिना',
          next: 'आगामी महिना',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0}सत्रमा', one: '+{0} सत्रमा'),
          past: _f618,
          previous: 'अघिल्लो सत्र',
          current: 'यो सत्र',
          next: 'अर्को सत्र',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0}सत्रमा'),
          past: _f618,
          previous: 'अघिल्लो सत्र',
          current: 'यो सत्र',
          next: 'अर्को सत्र',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} वर्षमा'),
          past: PluralForms(other: '{0} वर्ष अघि'),
          previous: 'गत वर्ष',
          current: 'यो वर्ष',
          next: 'आगामी वर्ष',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(long: PluralForms(other: '{0} सेकेन्ड')),
      minute: ByStyle(long: PluralForms(other: '{0} मिनेट')),
      hour: ByStyle(long: PluralForms(other: '{0} घण्टा')),
      day: ByStyle(long: _f463),
      week: ByStyle(long: PluralForms(other: '{0} हप्ता')),
      month: ByStyle(long: PluralForms(other: '{0} महिना')),
      year: ByStyle(long: _f464),
      byte: ByStyle(
        long: PluralForms(other: '{0}बाइट'),
        short: _f147,
        narrow: _f239,
      ),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0}किलोबाइट'),
        short: _f7,
        narrow: _f8,
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0}मेगाबाइट'),
        short: _f9,
        narrow: _f10,
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0}गिगाबाइट'),
        short: _f11,
        narrow: _f12,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0}टेराबाइट'),
        short: _f13,
        narrow: _f14,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} पिटाबाइट'),
        short: PluralForms(other: '{0} पिटा', one: '{0} PB'),
        narrow: _f16,
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} मिटर'),
        short: _f591,
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0}किलोमिटर', one: '{0} किलोमिटर'),
        short: PluralForms(other: '{0}कि.मि.'),
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0}फिट', one: '{0} फुट'),
        short: PluralForms(other: '{0}फिट'),
        narrow: PluralForms(other: '{0}′', one: '{0}फिट'),
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} माइल', one: 'माइल'),
        short: PluralForms(other: '{0} माइल'),
      ),
      gram: ByStyle(long: _f472),
      kilogram: ByStyle(
        long: _f473,
        short: PluralForms(other: '{0} किलो'),
      ),
      ounce: ByStyle(long: PluralForms(other: '{0} आउन्स')),
      pound: ByStyle(
        long: PluralForms(other: '{0}पाउन्ड'),
        narrow: PluralForms(other: '{0} पाउण्ड'),
      ),
      celsius: ByStyle(
        long: PluralForms(other: '{0} डिग्री सेल्सियस्'),
        short: _f593,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0}डिग्री फरेनहाइट'),
        short: PluralForms(other: '{0}°फ'),
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} किलोमिटर प्रति घण्टा'),
        short: _f319,
        narrow: _f31,
      ),
      milePerHour: ByStyle(
        long: PluralForms(
          other: '{0} माइल प्रति घण्टा',
          one: 'माइल प्रति घण्टा',
        ),
        short: _f123,
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0}मिलिलिटर'),
        short: _f82,
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} लिटर'),
        short: PluralForms(other: '{0} लि.'),
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0}घन मिटर'),
        short: PluralForms(other: '{0}घन मि.'),
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0}तरल आउन्स', one: '{0} तरल आउन्स'),
        short: _f46,
      ),
      gallon: ByStyle(long: PluralForms(other: '{0}ग्यालोन')),
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} इम्पिरियल फल्युइड आउन्स'),
        short: _f47,
      ),
      gallonImperial: _s9,
      squareMeter: ByStyle(
        long: PluralForms(other: '{0}वर्ग मिटर'),
        narrow: PluralForms(other: '{0} ब.मि.'),
      ),
      hectare: ByStyle(
        long: _f594,
        short: PluralForms(other: '{0} हे.'),
      ),
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0}वर्ग किलोमिटर'),
        narrow: PluralForms(other: '{0} ब.कि.मि.'),
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0}वर्ग फुट'),
        narrow: PluralForms(other: '{0} ब.फु.'),
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0}वर्ग गज'),
        narrow: _f595,
      ),
      squareMile: ByStyle(
        long: PluralForms(other: '{0}वर्ग माइल'),
        short: PluralForms(other: '{0}वर्ग माइल', one: '{0} वर्ग माइल'),
      ),
    ),
    unitLists: ByStyle(long: _l0, short: _l8, narrow: _l1),
    pluralRule: _plural0,
  ),
  'nl': CldrLocaleData(
    locale: 'nl',
    source: 'nl',
    region: 'NL',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'over {0} seconden',
            one: 'over {0} seconde',
          ),
          past: PluralForms(
            other: '{0} seconden geleden',
            one: '{0} seconde geleden',
          ),
          current: 'nu',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'over {0} sec.'),
          past: PluralForms(other: '{0} sec. geleden'),
          current: 'nu',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'over {0} s'),
          past: PluralForms(other: '{0} s geleden'),
          current: 'nu',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'over {0} minuten',
            one: 'over {0} minuut',
          ),
          past: PluralForms(
            other: '{0} minuten geleden',
            one: '{0} minuut geleden',
          ),
          current: 'binnen een minuut',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'over {0} min.'),
          past: PluralForms(other: '{0} min. geleden'),
          current: 'binnen een minuut',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'over {0} uur'),
          past: PluralForms(other: '{0} uur geleden'),
          current: 'binnen een uur',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'over {0} dagen', one: 'over {0} dag'),
          past: PluralForms(other: '{0} dagen geleden', one: '{0} dag geleden'),
          beforePrevious: 'eergisteren',
          previous: 'gisteren',
          current: 'vandaag',
          next: 'morgen',
          afterNext: 'overmorgen',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'over {0} dgn', one: 'over {0} dag'),
          past: PluralForms(other: '{0} dgn geleden', one: '{0} dag geleden'),
          beforePrevious: 'eergisteren',
          previous: 'gisteren',
          current: 'vandaag',
          next: 'morgen',
          afterNext: 'overmorgen',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'over {0} weken', one: 'over {0} week'),
          past: PluralForms(
            other: '{0} weken geleden',
            one: '{0} week geleden',
          ),
          previous: 'vorige week',
          current: 'deze week',
          next: 'volgende week',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'over {0} maanden', one: 'over {0} maand'),
          past: PluralForms(
            other: '{0} maanden geleden',
            one: '{0} maand geleden',
          ),
          previous: 'vorige maand',
          current: 'deze maand',
          next: 'volgende maand',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'over {0} kwartalen',
            one: 'over {0} kwartaal',
          ),
          past: PluralForms(
            other: '{0} kwartalen geleden',
            one: '{0} kwartaal geleden',
          ),
          previous: 'vorig kwartaal',
          current: 'dit kwartaal',
          next: 'volgend kwartaal',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'over {0} kwart.'),
          past: PluralForms(other: '{0} kwart. geleden'),
          previous: 'vorig kwartaal',
          current: 'dit kwartaal',
          next: 'volgend kwartaal',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'over {0} kw.'),
          past: PluralForms(other: '{0} kw. geleden'),
          previous: 'vorig kwartaal',
          current: 'dit kwartaal',
          next: 'volgend kwartaal',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'over {0} jaar'),
          past: PluralForms(other: '{0} jaar geleden'),
          previous: 'vorig jaar',
          current: 'dit jaar',
          next: 'volgend jaar',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} seconden', one: '{0} seconde'),
        short: _f298,
        narrow: _f141,
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} minuten', one: '{0} minuut'),
        short: _f142,
        narrow: _f18,
      ),
      hour: ByStyle(long: _f1, narrow: _f272),
      day: ByStyle(
        long: PluralForms(other: '{0} dagen', one: '{0} dag'),
        narrow: _f144,
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} weken', one: '{0} week'),
        short: PluralForms(other: '{0} wkn', one: '{0} wk'),
        narrow: _f145,
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} maanden', one: '{0} maand'),
        short: PluralForms(other: '{0} mnd'),
        narrow: _f18,
      ),
      year: ByStyle(
        long: _f5,
        short: PluralForms(other: '{0} jr'),
      ),
      byte: _s44,
      kilobyte: _s153,
      megabyte: _s154,
      gigabyte: _s155,
      terabyte: _s156,
      petabyte: _s157,
      meter: _s0,
      kilometer: _s1,
      foot: ByStyle(long: _f21, short: _f72),
      mile: ByStyle(
        long: PluralForms(other: '{0} mijl'),
        short: _f122,
      ),
      gram: _s108,
      kilogram: _s109,
      ounce: _s280,
      pound: ByStyle(long: _f508, short: _f77),
      celsius: ByStyle(
        long: PluralForms(
          other: '{0} graden Celsius',
          one: '{0} graad Celsius',
        ),
        short: _f78,
        narrow: _f29,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} graden Fahrenheit',
          one: '{0} graad Fahrenheit',
        ),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(long: _f30, short: _f447),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} mijl per uur'),
        short: _f148,
      ),
      milliliter: _s2,
      liter: _s3,
      cubicMeter: _s4,
      fluidOunce: _s282,
      gallon: _s275,
      fluidOunceImperial: ByStyle(long: _f406, short: _f47, narrow: _f619),
      gallonImperial: ByStyle(long: _f620, short: _f621, narrow: _f395),
      squareMeter: _s5,
      hectare: ByStyle(
        long: PluralForms(other: '{0} hectare'),
        short: _f39,
      ),
      squareKilometer: _s6,
      squareFoot: ByStyle(long: _f41, short: _f89),
      acre: _s271,
      squareMile: ByStyle(
        long: PluralForms(other: '{0} vierkante mijl'),
        short: _f128,
      ),
    ),
    unitLists: ByStyle(
      long: ListPattern(
        two: '{0} en {1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0} en {1}',
      ),
      short: _l0,
    ),
    pluralRule: _plural11,
  ),
  'no': CldrLocaleData(
    locale: 'no',
    source: 'no',
    region: 'NO',
    relative: _t10,
    units: _d11,
    unitLists: _s325,
    pluralRule: _plural0,
  ),
  'no_NO': CldrLocaleData(
    locale: 'no_NO',
    source: 'no',
    region: 'NO',
    relative: _t10,
    units: _d11,
    unitLists: _s325,
    pluralRule: _plural0,
  ),
  'nyn': CldrLocaleData(
    locale: 'nyn',
    source: 'nyn',
    region: 'UG',
    relative: RelativeTimeData(
      second: _s30,
      minute: _s31,
      hour: _s32,
      day: ByStyle(
        long: RelativeUnit(
          future: _f135,
          past: _f136,
          previous: 'Nyomwabazyo',
          current: 'Erizooba',
          next: 'Nyenkyakare',
        ),
      ),
      week: _s33,
      month: _s34,
      quarter: _s35,
      year: _s36,
    ),
    units: _d1,
    unitLists: _s23,
    pluralRule: _plural0,
  ),
  'or': CldrLocaleData(
    locale: 'or',
    source: 'or',
    region: 'IN',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ସେକେଣ୍ଡରେ'),
          past: PluralForms(other: '{0} ସେକେଣ୍ଡ ପୂର୍ବେ'),
          current: 'ବର୍ତ୍ତମାନ',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} ସେ. ରେ'),
          past: PluralForms(other: '{0} ସେ. ପୂର୍ବେ'),
          current: 'ବର୍ତ୍ତମାନ',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ମିନିଟ୍\u{200C}\u{200C}ରେ'),
          past: PluralForms(other: '{0} ମିନିଟ୍ ପୂର୍ବେ'),
          current: 'ଏହି ମିନିଟ୍',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} ମି. ରେ'),
          past: PluralForms(other: '{0} ମି. ପୂର୍ବେ'),
          current: 'ଏହି ମିନିଟ୍',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ଘଣ୍ଟାରେ'),
          past: PluralForms(other: '{0} ଘଣ୍ଟା ପୂର୍ବେ'),
          current: 'ଏହି ଘଣ୍ଟା',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} ଘ. ରେ'),
          past: PluralForms(other: '{0} ଘ. ପୂର୍ବେ'),
          current: 'ଏହି ଘଣ୍ଟା',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ଦିନରେ'),
          past: PluralForms(other: '{0} ଦିନ ପୂର୍ବେ'),
          previous: 'ଗତକାଲି',
          current: 'ଆଜି',
          next: 'ଆସନ୍ତାକାଲି',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ସପ୍ତାହରେ'),
          past: PluralForms(other: '{0} ସପ୍ତାହ ପୂର୍ବେ'),
          previous: 'ଗତ ସପ୍ତାହ',
          current: 'ଏହି ସପ୍ତାହ',
          next: 'ଆଗାମୀ ସପ୍ତାହ',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} ସପ୍ତା. ରେ'),
          past: PluralForms(other: '{0} ସପ୍ତା. ପୂର୍ବେ'),
          previous: 'ଗତ ସପ୍ତାହ',
          current: 'ଏହି ସପ୍ତାହ',
          next: 'ଆଗାମୀ ସପ୍ତାହ',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ମାସରେ'),
          past: PluralForms(other: '{0} ମାସ ପୂର୍ବେ'),
          previous: 'ଗତ ମାସ',
          current: 'ଏହି ମାସ',
          next: 'ଆଗାମୀ ମାସ',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} ମା. ରେ'),
          past: PluralForms(other: '{0} ମା. ପୂର୍ବେ'),
          previous: 'ଗତ ମାସ',
          current: 'ଏହି ମାସ',
          next: 'ଆଗାମୀ ମାସ',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ତ୍ରୟମାସରେ'),
          past: PluralForms(other: '{0} ତ୍ରୟମାସ ପୂର୍ବେ'),
          previous: 'ଗତ ତ୍ରୟମାସ',
          current: 'ଏହି ତ୍ରୟମାସ',
          next: 'ଆଗାମୀ ତ୍ରୟମାସ',
        ),
        short: RelativeUnit(
          future: _f622,
          past: _f623,
          previous: 'ଗତ ତିନିମାସ',
          current: 'ଏହି ତ୍ରୟମାସ',
          next: 'ଆଗାମୀ ତ୍ରୟମାସ',
        ),
        narrow: RelativeUnit(
          future: _f622,
          past: _f623,
          previous: 'ଗତ ତିନିମାସ',
          current: 'ଏହି ତିନିମାସ',
          next: 'ଆଗାମୀ ତିନିମାସ',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ବର୍ଷରେ'),
          past: PluralForms(other: '{0} ବର୍ଷ ପୂର୍ବେ'),
          previous: 'ଗତ ବର୍ଷ',
          current: 'ଏହି ବର୍ଷ',
          next: 'ଆଗାମୀ ବର୍ଷ',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} ବ. ରେ'),
          past: PluralForms(other: '{0} ବ. ପୂର୍ବେ'),
          previous: 'ଗତ ବର୍ଷ',
          current: 'ଏହି ବର୍ଷ',
          next: 'ଆଗାମୀ ବର୍ଷ',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} ସେକେଣ୍ଡ'),
        narrow: PluralForms(other: '{0}ସେକ୍'),
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} ମିନିଟ୍', one: '{0} ମିନିଟ୍\u{200C}'),
        short: PluralForms(other: '{0} ମିନିଟ୍\u{200C}'),
        narrow: PluralForms(other: '{0}ମିନିଟ୍\u{200C}'),
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} ଘଣ୍ଟା'),
        narrow: PluralForms(other: '{0}ଘଣ୍ଟା'),
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} ଦିନ'),
        narrow: PluralForms(other: '{0}ଦିନ'),
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} ସପ୍ତାହ'),
        narrow: PluralForms(other: '{0} ସପ୍', one: '{0}ସପ୍'),
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} ମାସ'),
        narrow: PluralForms(other: '{0}ମାସ'),
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} ବର୍ଷ'),
        narrow: PluralForms(other: '{0}ବର୍ଷ'),
      ),
      byte: ByStyle(long: PluralForms(other: '{0} ବାଇଟ୍')),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0} କିଲୋବାଇଟ୍'),
        short: _f7,
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0} ମେଗାବାଇଟ୍'),
        short: _f9,
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} ଗିଗାବାଇଟ୍'),
        short: _f11,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} ଟେରାବାଇଟ୍'),
        short: _f13,
      ),
      petabyte: _s49,
      meter: ByStyle(
        long: PluralForms(other: '{0} ମିଟର୍'),
        short: PluralForms(other: '{0} ମି'),
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} କିଲୋମିଟର୍'),
        short: PluralForms(other: '{0} କିମି'),
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} ଫିଟ୍', one: '{0} ଫୁଟ୍'),
        short: PluralForms(other: '{0} ଫିଟ୍'),
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} ମାଇଲ୍'),
        short: PluralForms(other: '{0} ମା'),
        narrow: PluralForms(other: '{0}ମାଇଲ'),
      ),
      gram: ByStyle(
        long: PluralForms(other: '{0} ଗ୍ରାମ୍'),
        short: PluralForms(other: '{0} ଗ୍ରା'),
        narrow: PluralForms(other: '{0}ଗ୍ରା'),
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} କିଲୋଗ୍ରାମ୍'),
        short: PluralForms(other: '{0} କିଗ୍ରା'),
        narrow: PluralForms(other: '{0}କିଗ୍ରା'),
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} ଆଉନ୍ସ'),
        short: PluralForms(other: '{0} ଓଜ୍'),
        narrow: PluralForms(other: '{0}ଅ.'),
      ),
      pound: ByStyle(long: PluralForms(other: '{0} ପାଉଣ୍ଡ୍')),
      celsius: ByStyle(
        long: PluralForms(other: '{0} ଡିଗ୍ରୀ ସେଲସିୟସ୍'),
        short: PluralForms(other: '{0}°ସେ'),
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} ଡିଗ୍ରୀ ଫାରେନହାଇଟ୍'),
        short: PluralForms(other: '{0}°ଫା'),
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} କିଲୋମିଟର୍ ପ୍ରତି ଘଣ୍ଟା'),
        short: PluralForms(other: '{0} କେପିଏଚ୍'),
        narrow: PluralForms(other: '{0}କେପିଏଚ୍'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} ମାଇଲ୍ ପ୍ରତି ଘଣ୍ଟା'),
        short: PluralForms(other: '{0} ଏମପିଏଚ୍'),
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} ମିଲିଲିଟର୍'),
        short: PluralForms(other: '{0} ମିଲି'),
        narrow: PluralForms(other: '{0} ମି. ଲି.'),
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} ଲିଟର୍'),
        short: PluralForms(other: '{0} ଲି'),
        narrow: PluralForms(other: '{0}ଲି'),
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} କ୍ୟୁବିକ୍ ମିଟର୍'),
        short: PluralForms(other: '{0} ମି³'),
        narrow: PluralForms(other: '{0}/ ଘନମି'),
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} ଫ୍ଲୁଇଡ୍ ଆଉନ୍ସ'),
        short: PluralForms(other: '{0} ଫ୍ଲୁ ଓଜ୍'),
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0} ଗ୍ୟାଲନ୍'),
        short: PluralForms(other: '{0} ଗ୍ୟାଲ୍'),
        narrow: PluralForms(other: '{0} ଗେ'),
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} ଇମ୍ପ. ତରଳ ଆଉନ୍ସ'),
        short: _f47,
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} ଇମ୍ପେରିଆଲ୍ ଗ୍ୟାଲନ୍'),
        short: PluralForms(other: '{0} ଇମ୍ପେ. ଗ୍ୟା'),
        narrow: PluralForms(other: '{0} ଇମ୍ପିଗେଲନ୍'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} ବର୍ଗ ମିଟର୍'),
        short: PluralForms(other: '{0} ମି²'),
        narrow: PluralForms(other: '{0} ବର୍ଗମି'),
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} ହେକ୍ଟର୍'),
        short: PluralForms(other: '{0} ହେ'),
      ),
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} ବର୍ଗ କିଲୋମିଟର୍'),
        short: PluralForms(other: '{0} କିମି²'),
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} ବର୍ଗ ଫିଟ୍', one: '{0} ବର୍ଗ ଫୁଟ୍'),
        short: PluralForms(other: '{0} ବର୍ଗ ଫିଟ୍'),
      ),
      acre: ByStyle(long: PluralForms(other: '{0} ଏକର')),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} ବର୍ଗ ମାଇଲ୍'),
        narrow: PluralForms(other: '{0}ବର୍ଗମାଇଲ୍'),
      ),
    ),
    unitLists: _s7,
    pluralRule: _plural0,
  ),
  'pa': CldrLocaleData(
    locale: 'pa',
    source: 'pa',
    region: 'IN',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ਸਕਿੰਟਾਂ ਵਿੱਚ', one: '{0} ਸਕਿੰਟ ਵਿੱਚ'),
          past: PluralForms(other: '{0} ਸਕਿੰਟ ਪਹਿਲਾਂ'),
          current: 'ਹੁਣ',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ਮਿੰਟਾਂ ਵਿੱਚ', one: '{0} ਮਿੰਟ ਵਿੱਚ'),
          past: PluralForms(other: '{0} ਮਿੰਟ ਪਹਿਲਾਂ'),
          current: 'ਇਸ ਮਿੰਟ',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ਘੰਟਿਆਂ ਵਿੱਚ', one: '{0} ਘੰਟੇ ਵਿੱਚ'),
          past: PluralForms(other: '{0} ਘੰਟੇ ਪਹਿਲਾਂ', one: '{0} ਘੰਟਾ ਪਹਿਲਾਂ'),
          current: 'ਇਸ ਘੰਟੇ',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ਦਿਨਾਂ ਵਿੱਚ', one: '{0} ਦਿਨ ਵਿੱਚ'),
          past: PluralForms(other: '{0} ਦਿਨ ਪਹਿਲਾਂ'),
          previous: 'ਬੀਤਿਆ ਕੱਲ੍ਹ',
          current: 'ਅੱਜ',
          next: 'ਭਲਕੇ',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ਹਫ਼ਤਿਆਂ ਵਿੱਚ', one: '{0} ਹਫ਼ਤੇ ਵਿੱਚ'),
          past: PluralForms(other: '{0} ਹਫ਼ਤੇ ਪਹਿਲਾਂ', one: '{0} ਹਫ਼ਤਾ ਪਹਿਲਾਂ'),
          previous: 'ਪਿਛਲਾ ਹਫ਼ਤਾ',
          current: 'ਇਹ ਹਫ਼ਤਾ',
          next: 'ਅਗਲਾ ਹਫ਼ਤਾ',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ਮਹੀਨਿਆਂ ਵਿੱਚ', one: '{0} ਮਹੀਨੇ ਵਿੱਚ'),
          past: PluralForms(other: '{0} ਮਹੀਨੇ ਪਹਿਲਾਂ', one: '{0} ਮਹੀਨਾ ਪਹਿਲਾਂ'),
          previous: 'ਪਿਛਲਾ ਮਹੀਨਾ',
          current: 'ਇਹ ਮਹੀਨਾ',
          next: 'ਅਗਲਾ ਮਹੀਨਾ',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: _f624,
          past: _f625,
          previous: 'ਪਿਛਲੀ ਤਿਮਾਹੀ',
          current: 'ਇਸ ਤਿਮਾਹੀ',
          next: 'ਅਗਲੀ ਤਿਮਾਹੀ',
        ),
        short: RelativeUnit(
          future: _f624,
          past: _f625,
          previous: 'ਪਿਛਲੀ ਤਿਮਾਹੀ',
          current: 'ਇਹ ਤਿਮਾਹੀ',
          next: 'ਅਗਲੀ ਤਿਮਾਹੀ',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ਸਾਲਾਂ ਵਿੱਚ', one: '{0} ਸਾਲ ਵਿੱਚ'),
          past: PluralForms(other: '{0} ਸਾਲ ਪਹਿਲਾਂ'),
          previous: 'ਪਿਛਲਾ ਸਾਲ',
          current: 'ਇਹ ਸਾਲ',
          next: 'ਅਗਲਾ ਸਾਲ',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(long: PluralForms(other: '{0} ਸਕਿੰਟ')),
      minute: ByStyle(long: PluralForms(other: '{0} ਮਿੰਟ')),
      hour: ByStyle(
        long: PluralForms(other: '{0} ਘੰਟੇ', one: '{0} ਘੰਟਾ'),
      ),
      day: ByStyle(long: PluralForms(other: '{0} ਦਿਨ')),
      week: ByStyle(
        long: PluralForms(other: '{0} ਹਫ਼ਤੇ', one: '{0} ਹਫ਼ਤਾ'),
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} ਮਹੀਨੇ', one: '{0} ਮਹੀਨਾ'),
      ),
      year: ByStyle(long: PluralForms(other: '{0} ਸਾਲ')),
      byte: ByStyle(
        long: PluralForms(other: '{0} ਬਾਇਟ'),
        narrow: PluralForms(other: '{0}ਬਾਇਟ'),
      ),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0} ਕਿਲੋਬਾਇਟ'),
        short: _f7,
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0} ਮੈਗਾਬਾਇਟ'),
        short: _f9,
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} ਗੀਗਾਬਾਇਟ'),
        short: _f11,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} ਟੈਰਾਬਾਇਟ'),
        short: _f13,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} ਪੈਟਾਬਾਇਟ'),
        short: _f15,
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} ਮੀਟਰ'),
        short: PluralForms(other: '{0} ਮੀ.'),
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} ਕਿਲੋਮੀਟਰ'),
        short: PluralForms(other: '{0} ਕਿ.ਮੀ.'),
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} ਫੁੱਟ'),
        narrow: _f592,
      ),
      mile: ByStyle(long: PluralForms(other: '{0} ਮੀਲ')),
      gram: ByStyle(
        long: PluralForms(other: '{0} ਗ੍ਰਾਮ'),
        short: PluralForms(other: '{0} ਗ੍ਰਾ.'),
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} ਕਿਲੋਗ੍ਰਾਮ'),
        short: PluralForms(other: '{0} ਕਿ.ਗ੍ਰਾ.'),
      ),
      ounce: ByStyle(long: PluralForms(other: '{0} ਔਂਸ')),
      pound: ByStyle(
        long: PluralForms(other: '{0} ਪੌਂਡ'),
        narrow: _f240,
      ),
      celsius: ByStyle(
        long: PluralForms(other: '{0} ਡਿਗਰੀ ਸੈਲਸੀਅਸ'),
        short: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} ਡਿਗਰੀ ਫਾਰੇਨਹਾਈਟ'),
        short: _f79,
        narrow: _f29,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} ਕਿਲੋਮੀਟਰ ਪ੍ਰਤਿ ਘੰਟਾ'),
        short: PluralForms(other: '{0} ਕਿ.ਮੀ./ਘੰ.'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} ਮੀਲ ਪ੍ਰਤੀ ਘੰਟਾ'),
        short: PluralForms(other: '{0} ਮੀਲ/ਘੰ.'),
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} ਮਿਲੀਲਿਟਰ'),
        short: PluralForms(other: '{0} ਮਿ.ਲਿ.'),
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} ਲਿਟਰ'),
        short: PluralForms(other: '{0} ਲਿ.'),
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} ਘਣ ਮੀਟਰ'),
        short: PluralForms(other: '{0} ਮੀ³'),
        narrow: PluralForms(other: '{0}ਮੀ³'),
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} ਤਰਲ ਔਂਸ'),
        short: PluralForms(other: '{0} ਤ. ਔਂਸ'),
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0} ਗੈਲਨ'),
        narrow: PluralForms(other: '{0}ਗੈਲਨ'),
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} ਇੰਪੀਰੀਅਲ ਫਲੁਡ ਔਂਸ'),
        short: PluralForms(other: '{0} ਫਲੂ. ਔ. ਇੰਪ.'),
        narrow: PluralForms(other: '{0} ਫ.ਔ.ਇ.'),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} ਇੰਪ. ਗੈਲਨ'),
        short: PluralForms(other: '{0} ਗੈਲਨ ਇੰਪ.'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} ਵਰਗ ਮੀਟਰ'),
        short: PluralForms(other: '{0} ਮੀ²'),
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} ਹੈਕਟੇਅਰ'),
        short: PluralForms(other: '{0} ਹੈਕਟ.'),
      ),
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} ਵਰਗ ਕਿਲੋਮੀਟਰ'),
        short: PluralForms(other: '{0} ਕਿਮੀ²'),
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} ਵਰਗ ਫੁੱਟ'),
        short: PluralForms(other: '{0} ਵ. ਫੁੱਟ'),
        narrow: PluralForms(other: '{0}ਫੁੱਟ²'),
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} ਏਕੜ'),
        narrow: PluralForms(other: '{0}ਏਕੜ'),
      ),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} ਵਰਗ ਮੀਲ'),
        short: PluralForms(other: '{0} ਵ. ਮੀਲ'),
        narrow: PluralForms(other: '{0}ਮੀਲ²'),
      ),
    ),
    unitLists: _s7,
    pluralRule: _plural19,
  ),
  'pl': CldrLocaleData(
    locale: 'pl',
    source: 'pl',
    region: 'PL',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'za {0} sekundy',
            one: 'za {0} sekundę',
            many: 'za {0} sekund',
          ),
          past: PluralForms(
            other: '{0} sekundy temu',
            one: '{0} sekundę temu',
            many: '{0} sekund temu',
          ),
          current: 'teraz',
        ),
        short: RelativeUnit(
          future: _f192,
          past: PluralForms(other: '{0} sek. temu'),
          current: 'teraz',
        ),
        narrow: RelativeUnit(
          future: _f245,
          past: PluralForms(other: '{0} s temu'),
          current: 'teraz',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'za {0} minuty',
            one: 'za {0} minutę',
            many: 'za {0} minut',
          ),
          past: PluralForms(
            other: '{0} minuty temu',
            one: '{0} minutę temu',
            many: '{0} minut temu',
          ),
          current: 'ta minuta',
        ),
        short: RelativeUnit(
          future: _f193,
          past: PluralForms(other: '{0} min temu'),
          current: 'ta minuta',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'za {0} godziny',
            one: 'za {0} godzinę',
            many: 'za {0} godzin',
          ),
          past: PluralForms(
            other: '{0} godziny temu',
            one: '{0} godzinę temu',
            many: '{0} godzin temu',
          ),
          current: 'ta godzina',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'za {0} godz.'),
          past: PluralForms(other: '{0} godz. temu'),
          current: 'ta godzina',
        ),
        narrow: RelativeUnit(
          future: _f201,
          past: PluralForms(other: '{0} g. temu'),
          current: 'ta godzina',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: _f626,
          past: _f627,
          beforePrevious: 'przedwczoraj',
          previous: 'wczoraj',
          current: 'dzisiaj',
          next: 'jutro',
          afterNext: 'pojutrze',
        ),
        narrow: RelativeUnit(
          future: _f626,
          past: _f627,
          beforePrevious: 'przedwczoraj',
          previous: 'wcz.',
          current: 'dziś',
          next: 'jutro',
          afterNext: 'pojutrze',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'za {0} tygodnia',
            one: 'za {0} tydzień',
            few: 'za {0} tygodnie',
            many: 'za {0} tygodni',
          ),
          past: PluralForms(
            other: '{0} tygodnia temu',
            one: '{0} tydzień temu',
            few: '{0} tygodnie temu',
            many: '{0} tygodni temu',
          ),
          previous: 'w zeszłym tygodniu',
          current: 'w tym tygodniu',
          next: 'w przyszłym tygodniu',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'za {0} tyg.', one: 'za {0} tydz.'),
          past: PluralForms(other: '{0} tyg. temu', one: '{0} tydz. temu'),
          previous: 'w zeszłym tyg.',
          current: 'w tym tyg.',
          next: 'w przyszłym tyg.',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'za {0} miesiąca',
            one: 'za {0} miesiąc',
            few: 'za {0} miesiące',
            many: 'za {0} miesięcy',
          ),
          past: PluralForms(
            other: '{0} miesiąca temu',
            one: '{0} miesiąc temu',
            few: '{0} miesiące temu',
            many: '{0} miesięcy temu',
          ),
          previous: 'w zeszłym miesiącu',
          current: 'w tym miesiącu',
          next: 'w przyszłym miesiącu',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'za {0} mies.'),
          past: PluralForms(other: '{0} mies. temu'),
          previous: 'w zeszłym mies.',
          current: 'w tym mies.',
          next: 'w przyszłym mies.',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'za {0} kwartału',
            one: 'za {0} kwartał',
            few: 'za {0} kwartały',
            many: 'za {0} kwartałów',
          ),
          past: PluralForms(
            other: '{0} kwartału temu',
            one: '{0} kwartał temu',
            few: '{0} kwartały temu',
            many: '{0} kwartałów temu',
          ),
          previous: 'w zeszłym kwartale',
          current: 'w tym kwartale',
          next: 'w przyszłym kwartale',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'za {0} kw.'),
          past: PluralForms(other: '{0} kw. temu'),
          previous: 'w zeszłym kwartale',
          current: 'w tym kwartale',
          next: 'w przyszłym kwartale',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'za {0} roku',
            one: 'za {0} rok',
            few: 'za {0} lata',
            many: 'za {0} lat',
          ),
          past: PluralForms(
            other: '{0} roku temu',
            one: '{0} rok temu',
            few: '{0} lata temu',
            many: '{0} lat temu',
          ),
          previous: 'w zeszłym roku',
          current: 'w tym roku',
          next: 'w przyszłym roku',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(
          other: '{0} sekundy',
          one: '{0} sekunda',
          many: '{0} sekund',
        ),
        short: _f204,
        narrow: _f141,
      ),
      minute: ByStyle(
        long: PluralForms(
          other: '{0} minuty',
          one: '{0} minuta',
          many: '{0} minut',
        ),
        short: _f142,
      ),
      hour: ByStyle(
        long: PluralForms(
          other: '{0} godziny',
          one: '{0} godzina',
          many: '{0} godzin',
        ),
        short: PluralForms(other: '{0} godz.'),
        narrow: _f143,
      ),
      day: ByStyle(
        long: PluralForms(
          other: '{0} dnia',
          one: '{0} dzień',
          few: '{0} dni',
          many: '{0} dni',
        ),
        narrow: _f3,
      ),
      week: ByStyle(
        long: PluralForms(
          other: '{0} tygodnia',
          one: '{0} tydzień',
          few: '{0} tygodnie',
          many: '{0} tygodni',
        ),
        short: PluralForms(other: '{0} tyg.', one: '{0} tydz.'),
        narrow: _f247,
      ),
      month: ByStyle(
        long: PluralForms(
          other: '{0} miesiąca',
          one: '{0} miesiąc',
          few: '{0} miesiące',
          many: '{0} miesięcy',
        ),
        short: PluralForms(other: '{0} mies.'),
        narrow: PluralForms(
          other: '{0} m-ca',
          one: '{0} m-c',
          few: '{0} m-ce',
          many: '{0} m-cy',
        ),
      ),
      year: ByStyle(
        long: PluralForms(
          other: '{0} roku',
          one: '{0} rok',
          few: '{0} lata',
          many: '{0} lat',
        ),
        narrow: PluralForms(other: '{0} r.', few: '{0} l.', many: '{0} l.'),
      ),
      byte: ByStyle(
        long: PluralForms(
          other: '{0} bajta',
          one: '{0} bajt',
          few: '{0} bajty',
          many: '{0} bajtów',
        ),
        short: _f6,
      ),
      kilobyte: ByStyle(
        long: PluralForms(
          other: '{0} kilobajta',
          one: '{0} kilobajt',
          few: '{0} kilobajty',
          many: '{0} kilobajtów',
        ),
        short: _f7,
      ),
      megabyte: ByStyle(
        long: PluralForms(
          other: '{0} megabajta',
          one: '{0} megabajt',
          few: '{0} megabajty',
          many: '{0} megabajtów',
        ),
        short: _f9,
      ),
      gigabyte: ByStyle(
        long: PluralForms(
          other: '{0} gigabajta',
          one: '{0} gigabajt',
          few: '{0} gigabajty',
          many: '{0} gigabajtów',
        ),
        short: _f11,
      ),
      terabyte: ByStyle(
        long: PluralForms(
          other: '{0} terabajta',
          one: '{0} terabajt',
          few: '{0} terabajty',
          many: '{0} terabajtów',
        ),
        short: _f13,
      ),
      petabyte: ByStyle(
        long: PluralForms(
          other: '{0} petabajta',
          one: '{0} petabajt',
          few: '{0} petabajty',
          many: '{0} petabajtów',
        ),
        short: _f15,
      ),
      meter: ByStyle(
        long: PluralForms(
          other: '{0} metra',
          one: '{0} metr',
          few: '{0} metry',
          many: '{0} metrów',
        ),
        short: _f18,
      ),
      kilometer: ByStyle(
        long: PluralForms(
          other: '{0} kilometra',
          one: '{0} kilometr',
          few: '{0} kilometry',
          many: '{0} kilometrów',
        ),
        short: _f20,
      ),
      foot: ByStyle(
        long: PluralForms(
          other: '{0} stopy',
          one: '{0} stopa',
          many: '{0} stóp',
        ),
        short: _f72,
      ),
      mile: ByStyle(
        long: PluralForms(
          other: '{0} mili',
          one: '{0} mila',
          few: '{0} mile',
          many: '{0} mil',
        ),
      ),
      gram: ByStyle(
        long: PluralForms(
          other: '{0} grama',
          one: '{0} gram',
          few: '{0} gramy',
          many: '{0} gramów',
        ),
        short: _f23,
      ),
      kilogram: ByStyle(
        long: PluralForms(
          other: '{0} kilograma',
          one: '{0} kilogram',
          few: '{0} kilogramy',
          many: '{0} kilogramów',
        ),
        short: _f25,
      ),
      ounce: ByStyle(
        long: PluralForms(
          other: '{0} uncji',
          one: '{0} uncja',
          few: '{0} uncje',
        ),
        short: _f75,
      ),
      pound: ByStyle(
        long: PluralForms(
          other: '{0} funta',
          one: '{0} funt',
          few: '{0} funty',
          many: '{0} funtów',
        ),
      ),
      celsius: ByStyle(
        long: PluralForms(
          other: '{0} stopnia Celsjusza',
          one: '{0} stopień Celsjusza',
          few: '{0} stopnie Celsjusza',
          many: '{0} stopni Celsjusza',
        ),
        short: PluralForms(other: '{0} st. C'),
        narrow: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} stopnia Fahrenheita',
          one: '{0} stopień Fahrenheita',
          few: '{0} stopnie Fahrenheita',
          many: '{0} stopni Fahrenheita',
        ),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} kilometra na godzinę',
          one: '{0} kilometr na godzinę',
          few: '{0} kilometry na godzinę',
          many: '{0} kilometrów na godzinę',
        ),
        short: PluralForms(other: '{0} km/godz.'),
        narrow: PluralForms(
          other: '{0}km/h',
          one: '{0} km/h',
          few: '{0} km/h',
          many: '{0} km/h',
        ),
      ),
      milePerHour: ByStyle(
        long: PluralForms(
          other: '{0} mili na godzinę',
          one: '{0} mila na godzinę',
          few: '{0} mile na godzinę',
          many: '{0} mil na godzinę',
        ),
        short: PluralForms(
          other: '{0} mili/h',
          one: '{0} mila/h',
          few: '{0} mile/h',
          many: '{0} mil/h',
        ),
        narrow: _f123,
      ),
      milliliter: ByStyle(
        long: PluralForms(
          other: '{0} mililitra',
          one: '{0} mililitr',
          few: '{0} mililitry',
          many: '{0} mililitrów',
        ),
        short: _f34,
      ),
      liter: ByStyle(
        long: PluralForms(
          other: '{0} litra',
          one: '{0} litr',
          few: '{0} litry',
          many: '{0} litrów',
        ),
        short: _f36,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(
          other: '{0} metra sześciennego',
          one: '{0} metr sześcienny',
          few: '{0} metry sześcienne',
          many: '{0} metrów sześciennych',
        ),
        short: _f37,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(
          other: '{0} uncji płynu amerykańskiej',
          one: '{0} uncja płynu amerykańska',
          few: '{0} uncje płynu amerykańskie',
          many: '{0} uncji płynu amerykańskich',
        ),
        short: PluralForms(other: '{0} fl oz am.'),
      ),
      gallon: ByStyle(
        long: PluralForms(
          other: '{0} galona amerykańskiego',
          one: '{0} galon amerykański',
          few: '{0} galony amerykańskie',
          many: '{0} galonów amerykańskich',
        ),
        short: PluralForms(other: '{0} gal am.'),
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} uncji płynu angielskiej',
          one: '{0} uncja płynu angielska',
          few: '{0} uncje płynu angielskie',
          many: '{0} uncji płynu angielskich',
        ),
        short: PluralForms(other: '{0} fl oz ang.'),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(
          other: '{0} galona angielskiego',
          one: '{0} galon angielski',
          few: '{0} galony angielskie',
          many: '{0} galonów angielskich',
        ),
        short: PluralForms(other: '{0} gal ang.'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(
          other: '{0} metra kwadratowego',
          one: '{0} metr kwadratowy',
          few: '{0} metry kwadratowe',
          many: '{0} metrów kwadratowych',
        ),
        short: _f38,
      ),
      hectare: ByStyle(
        long: PluralForms(
          other: '{0} hektara',
          one: '{0} hektar',
          few: '{0} hektary',
          many: '{0} hektarów',
        ),
        short: _f39,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} kilometra kwadratowego',
          one: '{0} kilometr kwadratowy',
          few: '{0} kilometry kwadratowe',
          many: '{0} kilometrów kwadratowych',
        ),
        short: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(
          other: '{0} stopy kwadratowej',
          one: '{0} stopa kwadratowa',
          few: '{0} stopy kwadratowe',
          many: '{0} stóp kwadratowych',
        ),
        short: PluralForms(
          other: '{0} stopy kw.',
          one: '{0} stopa kw.',
          many: '{0} stóp kw.',
        ),
        narrow: _f89,
      ),
      acre: ByStyle(
        long: PluralForms(
          other: '{0} akra',
          one: '{0} akr',
          few: '{0} akry',
          many: '{0} akrów',
        ),
      ),
      squareMile: ByStyle(
        long: PluralForms(
          other: '{0} mili kwadratowej',
          one: '{0} mila kwadratowa',
          few: '{0} mile kwadratowe',
          many: '{0} mil kwadratowych',
        ),
        short: PluralForms(
          other: '{0} mili kw.',
          one: '{0} mila kw.',
          few: '{0} mile kw.',
          many: '{0} mil kw.',
        ),
        narrow: _f128,
      ),
    ),
    unitLists: _s100,
    pluralRule: _plural24,
  ),
  'ps': CldrLocaleData(
    locale: 'ps',
    source: 'ps',
    region: 'AF',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: _f628,
          past: PluralForms(other: '{0} ثانيې مخکې', one: '{0} ثانيه مخکې'),
          current: 'اوس',
        ),
        narrow: RelativeUnit(
          future: _f628,
          past: PluralForms(other: '{0} ثانيه کې'),
          current: 'اوس',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: _f629,
          past: PluralForms(other: '{0} دقيقې مخکې', one: '{0} دقيقه مخکې'),
          current: 'دا دقيقه',
        ),
        short: RelativeUnit(
          future: _f629,
          past: PluralForms(other: '{0} دقيقه مخکې'),
          current: 'دا دقيقه',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'په {0} ساعتو کې', one: 'په {0} ساعت کې'),
          past: PluralForms(other: '{0} ساعتونه مخکې', one: '{0} ساعت مخکې'),
          current: 'دا ساعت',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'په {0} ساعت کې'),
          past: PluralForms(other: '{0} ساعت مخکې'),
          current: 'دا ساعت',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'په {0} ورځو کې', one: 'په {0} ورځ کې'),
          past: PluralForms(other: '{0} ورځې مخکې', one: '{0} ورځ مخکې'),
          previous: 'پرون',
          current: 'نن',
          next: 'سبا',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: _f630,
          past: _f631,
          previous: 'تيره اونۍ',
          current: 'دا اونۍ',
          next: 'راتلونکې اونۍ',
        ),
        short: RelativeUnit(
          future: _f630,
          past: _f631,
          previous: 'تېره اونۍ',
          current: 'دا اونۍ',
          next: 'راتلونکې اونۍ',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'په {0} مياشتو کې',
            one: 'په {0} مياشت کې',
          ),
          past: PluralForms(other: '{0} مياشتې مخکې', one: '{0} مياشت مخکې'),
          previous: 'تېره مياشت',
          current: 'دا مياشت',
          next: 'راتلونکې مياشت',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'په {0} ربعو کې', one: 'په {0} ربع کې'),
          past: PluralForms(other: '{0} ربعې مخکې', one: '{0} ربع مخکې'),
          previous: 'ورستۍ ربع',
          current: 'دا ربع',
          next: 'راتلونکې ربع',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: _f632,
          past: _f633,
          previous: 'پروسږکال',
          current: 'سږکال',
          next: 'راتلونکی کال',
        ),
        short: RelativeUnit(
          future: _f632,
          past: _f633,
          previous: 'تېر کال',
          current: 'سږ کال',
          next: 'روتلونکی کال',
        ),
        narrow: RelativeUnit(
          future: _f632,
          past: _f633,
          previous: 'تير کال',
          current: 'سږ کال',
          next: 'راتلونکی کال',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} ثانیې', one: '{0} ثانیه'),
        short: _f298,
        narrow: _f141,
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} دقیقې', one: '{0} دقیقه'),
        short: _f392,
        narrow: _f163,
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} h', one: '{0} ساعت'),
        short: _f143,
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} ورځې', one: '{0} ورځ'),
        narrow: PluralForms(other: '{0}d', one: '{0} ورځ'),
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} اونۍ'),
        short: PluralForms(other: '{0} wks', one: '{0} w'),
        narrow: _f145,
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} مياشتې', one: '{0} مياشت'),
        short: PluralForms(other: '{0} mths', one: '{0} m'),
        narrow: _f18,
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} کالونه', one: '{0} کال'),
        short: PluralForms(other: '{0} کالونه', one: '{0}/کال'),
        narrow: _f146,
      ),
      byte: _s44,
      kilobyte: ByStyle(
        long: PluralForms(other: '{0} کيلو بايټس', one: '{0} کيلو بايټ'),
        short: _f7,
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0} ميګا بايټس', one: '{0} ميګا بايټ'),
        short: _f9,
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} ګيګا بايټس'),
        short: _f11,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} ټيرا بايټس', one: '{0} ټيرا بايټ'),
        short: _f13,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} پيټا بايټس', one: '{0} پيټا بايټ'),
        short: _f15,
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} متره', one: '{0} متر'),
        short: _f18,
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} کيلومتره', one: '{0} کيلومتر'),
        short: _f20,
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} فټه', one: '{0} فټ'),
        short: _f72,
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} ميلونه', one: '{0} ميل'),
        short: _f122,
      ),
      gram: ByStyle(
        long: PluralForms(other: '{0} ګرامز', one: '{0} ګرام'),
        short: _f23,
        narrow: _f172,
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} کيلو ګرامز', one: '{0} کيلو ګرام'),
        short: _f25,
        narrow: _f173,
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} اونسز', one: '{0} اونس'),
        short: _f75,
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} پاونډز', one: '{0} پاونډ'),
        short: _f77,
      ),
      celsius: _s57,
      fahrenheit: _s58,
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} کيلو متر في ساعت'),
        short: _f319,
        narrow: _f153,
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} ميل في ساعت'),
        short: _f123,
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} ملي ليټرز', one: '{0} ملي ليټر'),
        short: _f82,
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} ليټرز', one: '{0} ليټر'),
        short: _f242,
        narrow: _f243,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} مکعب متر'),
        short: _f37,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} مایع اونس'),
        short: _f46,
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0} ګيلنز', one: '{0} ګيلن'),
        short: PluralForms(other: '{0} ګيلن'),
        narrow: PluralForms(other: '{0}ګيلن'),
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} امپيريل مايع اونس'),
        short: _f47,
        narrow: _f84,
      ),
      gallonImperial: _s316,
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} مربع متره', one: '{0} مربع متر'),
        short: _f38,
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} هيکترې', one: '{0} هيکتر'),
        short: _f39,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} مربع کيلو متره',
          one: '{0} مربع کيلو متر',
        ),
        short: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} مربع فټ'),
        narrow: _f188,
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} ايکړز', one: '{0} ايکړ'),
        short: _f149,
      ),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} مربع ميل'),
        short: _f309,
      ),
    ),
    unitLists: ByStyle(
      long: ListPattern(
        two: '{0} او {1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0}, {1}',
      ),
      short: ListPattern(
        two: '{0} و {1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0}, {1}',
      ),
      narrow: _l1,
    ),
    pluralRule: _plural0,
  ),
  'pt': CldrLocaleData(
    locale: 'pt',
    source: 'pt',
    region: 'BR',
    relative: _t11,
    units: _d12,
    unitLists: _s290,
    pluralRule: _plural14,
  ),
  'pt_BR': CldrLocaleData(
    locale: 'pt_BR',
    source: 'pt',
    region: 'BR',
    relative: _t11,
    units: _d12,
    unitLists: _s290,
    pluralRule: _plural14,
  ),
  'pt_PT': CldrLocaleData(
    locale: 'pt_PT',
    source: 'pt-PT',
    region: 'PT',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(future: _f320, past: _f634, current: 'agora'),
        short: RelativeUnit(
          future: _f321,
          past: PluralForms(other: 'há {0} s'),
          current: 'agora',
        ),
        narrow: RelativeUnit(future: _f129, past: _f130, current: 'agora'),
      ),
      minute: ByStyle(
        long: RelativeUnit(future: _f323, past: _f635, current: 'este minuto'),
        short: RelativeUnit(
          future: _f324,
          past: PluralForms(other: 'há {0} min'),
          current: 'este minuto',
        ),
        narrow: RelativeUnit(
          future: _f131,
          past: _f132,
          current: 'este minuto',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(future: _f325, past: _f636, current: 'esta hora'),
        short: RelativeUnit(future: _f326, past: _f637, current: 'esta hora'),
        narrow: RelativeUnit(future: _f133, past: _f134, current: 'esta hora'),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'dentro de {0} dias',
            one: 'dentro de {0} dia',
          ),
          past: _f638,
          beforePrevious: 'anteontem',
          previous: 'ontem',
          current: 'hoje',
          next: 'amanhã',
          afterNext: 'depois de amanhã',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} dias', one: '+{0} dia'),
          past: PluralForms(other: '-{0} dias', one: '-{0} dia'),
          beforePrevious: 'anteontem',
          previous: 'ontem',
          current: 'hoje',
          next: 'amanhã',
          afterNext: 'depois de amanhã',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: _f329,
          past: _f639,
          previous: 'semana passada',
          current: 'esta semana',
          next: 'próxima semana',
        ),
        short: RelativeUnit(
          future: _f331,
          past: _f640,
          previous: 'semana passada',
          current: 'esta semana',
          next: 'próxima semana',
        ),
        narrow: RelativeUnit(
          future: _f407,
          past: _f408,
          previous: 'semana passada',
          current: 'esta semana',
          next: 'próxima semana',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'dentro de {0} meses',
            one: 'dentro de {0} mês',
          ),
          past: _f641,
          previous: 'mês passado',
          current: 'este mês',
          next: 'próximo mês',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} meses', one: '+{0} mês'),
          past: PluralForms(other: '-{0} meses', one: '-{0} mês'),
          previous: 'mês passado',
          current: 'este mês',
          next: 'próximo mês',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: _f335,
          past: _f642,
          previous: 'trimestre passado',
          current: 'este trimestre',
          next: 'próximo trimestre',
        ),
        short: RelativeUnit(
          future: _f337,
          past: _f643,
          previous: 'trim. passado',
          current: 'este trim.',
          next: 'próximo trim.',
        ),
        narrow: RelativeUnit(
          future: _f156,
          past: _f157,
          previous: 'trim. passado',
          current: 'este trim.',
          next: 'próximo trim.',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'dentro de {0} anos',
            one: 'dentro de {0} ano',
          ),
          past: _f644,
          previous: 'ano passado',
          current: 'este ano',
          next: 'próximo ano',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} anos', one: '+{0} ano'),
          past: PluralForms(other: '-{0} anos', one: '-{0} ano'),
          previous: 'ano passado',
          current: 'este ano',
          next: 'próximo ano',
        ),
      ),
    ),
    units: UnitData(
      second: _s261,
      minute: _s262,
      hour: _s263,
      day: _s326,
      week: _s264,
      month: _s327,
      year: _s328,
      byte: ByStyle(long: _f225, short: _f147, narrow: _f6),
      kilobyte: _s102,
      megabyte: _s103,
      gigabyte: _s104,
      terabyte: _s105,
      petabyte: _s106,
      meter: _s265,
      kilometer: _s266,
      foot: _s329,
      mile: _s330,
      gram: ByStyle(long: _f645, short: _f23),
      kilogram: ByStyle(long: _f646, short: _f25),
      ounce: _s331,
      pound: _s267,
      celsius: ByStyle(long: _f233, short: _f27, narrow: _f78),
      fahrenheit: _s332,
      kilometerPerHour: _s268,
      milePerHour: ByStyle(long: _f647, short: _f148),
      milliliter: _s233,
      liter: _s269,
      cubicMeter: _s270,
      fluidOunce: ByStyle(long: _f648, short: _f46),
      gallon: _s333,
      fluidOunceImperial: ByStyle(
        long: _f649,
        short: PluralForms(
          other: '{0} onças fluidas imp.',
          one: '{0} onça fluida imp.',
        ),
      ),
      gallonImperial: ByStyle(long: _f650, short: _f184),
      squareMeter: _s334,
      hectare: _s335,
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} quilómetros quadrados',
          one: '{0} quilómetro quadrado',
        ),
        short: _f40,
      ),
      squareFoot: _s336,
      acre: _s271,
      squareMile: _s337,
    ),
    unitLists: _s260,
    pluralRule: _plural7,
  ),
  'ro': CldrLocaleData(
    locale: 'ro',
    source: 'ro',
    region: 'RO',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'peste {0} de secunde',
            one: 'peste {0} secundă',
            few: 'peste {0} secunde',
          ),
          past: PluralForms(
            other: 'acum {0} de secunde',
            one: 'acum {0} secundă',
            few: 'acum {0} secunde',
          ),
          current: 'acum',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'peste {0} sec.'),
          past: PluralForms(other: 'acum {0} sec.'),
          current: 'acum',
        ),
        narrow: RelativeUnit(future: _f129, past: _f130, current: 'acum'),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'peste {0} de minute',
            one: 'peste {0} minut',
            few: 'peste {0} minute',
          ),
          past: PluralForms(
            other: 'acum {0} de minute',
            one: 'acum {0} minut',
            few: 'acum {0} minute',
          ),
          current: 'minutul acesta',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'peste {0} min.'),
          past: PluralForms(other: 'acum {0} min.'),
          current: 'minutul acesta',
        ),
        narrow: RelativeUnit(
          future: _f137,
          past: _f138,
          current: 'minutul acesta',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'peste {0} de ore',
            one: 'peste {0} oră',
            few: 'peste {0} ore',
          ),
          past: PluralForms(
            other: 'acum {0} de ore',
            one: 'acum {0} oră',
            few: 'acum {0} ore',
          ),
          current: 'ora aceasta',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'peste {0} h'),
          past: PluralForms(other: 'acum {0} h'),
          current: 'ora aceasta',
        ),
        narrow: RelativeUnit(
          future: _f133,
          past: _f134,
          current: 'ora aceasta',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'peste {0} de zile',
            one: 'peste {0} zi',
            few: 'peste {0} zile',
          ),
          past: PluralForms(
            other: 'acum {0} de zile',
            one: 'acum {0} zi',
            few: 'acum {0} zile',
          ),
          beforePrevious: 'alaltăieri',
          previous: 'ieri',
          current: 'azi',
          next: 'mâine',
          afterNext: 'poimâine',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} zile', one: '+{0} zi'),
          past: PluralForms(other: '-{0} zile', one: '-{0} zi'),
          beforePrevious: 'alaltăieri',
          previous: 'ieri',
          current: 'azi',
          next: 'mâine',
          afterNext: 'poimâine',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'peste {0} de săptămâni',
            one: 'peste {0} săptămână',
            few: 'peste {0} săptămâni',
          ),
          past: PluralForms(
            other: 'acum {0} de săptămâni',
            one: 'acum {0} săptămână',
            few: 'acum {0} săptămâni',
          ),
          previous: 'săptămâna trecută',
          current: 'săptămâna aceasta',
          next: 'săptămâna viitoare',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'peste {0} săpt.'),
          past: PluralForms(other: 'acum {0} săpt.'),
          previous: 'săpt. trecută',
          current: 'săpt. aceasta',
          next: 'săpt. viitoare',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} săpt.'),
          past: PluralForms(other: '-{0} săpt.'),
          previous: 'săpt. trecută',
          current: 'săpt. aceasta',
          next: 'săpt. viitoare',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'peste {0} de luni',
            one: 'peste {0} lună',
            few: 'peste {0} luni',
          ),
          past: PluralForms(
            other: 'acum {0} de luni',
            one: 'acum {0} lună',
            few: 'acum {0} luni',
          ),
          previous: 'luna trecută',
          current: 'luna aceasta',
          next: 'luna viitoare',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} luni', one: '+{0} lună'),
          past: PluralForms(other: '-{0} luni', one: '-{0} lună'),
          previous: 'luna trecută',
          current: 'luna aceasta',
          next: 'luna viitoare',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'peste {0} de trimestre',
            one: 'peste {0} trimestru',
            few: 'peste {0} trimestre',
          ),
          past: PluralForms(
            other: 'acum {0} de trimestre',
            one: 'acum {0} trimestru',
            few: 'acum {0} trimestre',
          ),
          previous: 'trimestrul trecut',
          current: 'trimestrul acesta',
          next: 'trimestrul viitor',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'peste {0} trim.'),
          past: PluralForms(other: 'acum {0} trim.'),
          previous: 'trim. trecut',
          current: 'trim. acesta',
          next: 'trim. viitor',
        ),
        narrow: RelativeUnit(
          future: _f156,
          past: _f157,
          previous: 'trim. trecut',
          current: 'trim. acesta',
          next: 'trim. viitor',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'peste {0} de ani',
            one: 'peste {0} an',
            few: 'peste {0} ani',
          ),
          past: PluralForms(
            other: 'acum {0} de ani',
            one: 'acum {0} an',
            few: 'acum {0} ani',
          ),
          previous: 'anul trecut',
          current: 'anul acesta',
          next: 'anul viitor',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} ani', one: '+{0} an'),
          past: PluralForms(other: '-{0} ani', one: '-{0} an'),
          previous: 'anul trecut',
          current: 'anul acesta',
          next: 'anul viitor',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(
          other: '{0} de secunde',
          one: '{0} secundă',
          few: '{0} secunde',
        ),
        short: _f141,
      ),
      minute: ByStyle(
        long: PluralForms(
          other: '{0} de minute',
          one: '{0} minut',
          few: '{0} minute',
        ),
        short: _f0,
        narrow: _f18,
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} de ore', one: '{0} oră', few: '{0} ore'),
        short: PluralForms(other: '{0} ore', one: '{0} oră'),
        narrow: _f143,
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} de zile', one: '{0} zi', few: '{0} zile'),
        short: PluralForms(other: '{0} zile', one: '{0} zi'),
        narrow: PluralForms(other: '{0} z'),
      ),
      week: ByStyle(
        long: PluralForms(
          other: '{0} de săptămâni',
          one: '{0} săptămână',
          few: '{0} săptămâni',
        ),
        short: PluralForms(other: '{0} săpt.'),
      ),
      month: ByStyle(
        long: PluralForms(
          other: '{0} de luni',
          one: '{0} lună',
          few: '{0} luni',
        ),
        short: PluralForms(other: '{0} luni', one: '{0} lună'),
        narrow: _f36,
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} de ani', one: '{0} an', few: '{0} ani'),
        short: PluralForms(other: '{0} ani', one: '{0} an'),
        narrow: _f351,
      ),
      byte: ByStyle(
        long: PluralForms(
          other: '{0} de byți',
          one: '{0} byte',
          few: '{0} byți',
        ),
        short: _f6,
      ),
      kilobyte: ByStyle(
        long: PluralForms(
          other: '{0} de kilobyți',
          one: '{0} kilobyte',
          few: '{0} kilobyți',
        ),
        short: _f7,
      ),
      megabyte: ByStyle(
        long: PluralForms(
          other: '{0} de megabyți',
          one: '{0} megabyte',
          few: '{0} megabyți',
        ),
        short: _f9,
      ),
      gigabyte: ByStyle(
        long: PluralForms(
          other: '{0} de gigabyți',
          one: '{0} gigabyte',
          few: '{0} gigabyți',
        ),
        short: _f11,
      ),
      terabyte: ByStyle(
        long: PluralForms(
          other: '{0} de terabyți',
          one: '{0} terabyte',
          few: '{0} terabyți',
        ),
        short: _f13,
      ),
      petabyte: ByStyle(
        long: PluralForms(
          other: '{0} de petabyți',
          one: '{0} petabyte',
          few: '{0} petabyți',
        ),
        short: _f15,
      ),
      meter: ByStyle(
        long: PluralForms(
          other: '{0} de metri',
          one: '{0} metru',
          few: '{0} metri',
        ),
        short: _f18,
      ),
      kilometer: ByStyle(
        long: PluralForms(
          other: '{0} de kilometri',
          one: '{0} kilometru',
          few: '{0} kilometri',
        ),
        short: _f20,
      ),
      foot: ByStyle(
        long: PluralForms(
          other: '{0} de picioare',
          one: '{0} picior',
          few: '{0} picioare',
        ),
        short: _f72,
      ),
      mile: ByStyle(
        long: PluralForms(
          other: '{0} de mile',
          one: '{0} milă',
          few: '{0} mile',
        ),
        short: _f122,
      ),
      gram: ByStyle(
        long: PluralForms(
          other: '{0} de grame',
          one: '{0} gram',
          few: '{0} grame',
        ),
        short: _f23,
      ),
      kilogram: ByStyle(
        long: PluralForms(
          other: '{0} de kilograme',
          one: '{0} kilogram',
          few: '{0} kilograme',
        ),
        short: _f25,
      ),
      ounce: ByStyle(
        long: PluralForms(
          other: '{0} de uncii',
          one: '{0} uncie',
          few: '{0} uncii',
        ),
        short: _f75,
      ),
      pound: ByStyle(
        long: PluralForms(
          other: '{0} de livre',
          one: '{0} livră',
          few: '{0} livre',
        ),
        short: _f77,
      ),
      celsius: ByStyle(
        long: PluralForms(
          other: '{0} de grade Celsius',
          one: '{0} grad Celsius',
          few: '{0} grade Celsius',
        ),
        short: _f27,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} de grade Fahrenheit',
          one: '{0} grad Fahrenheit',
          few: '{0} grade Fahrenheit',
        ),
        short: _f28,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} de kilometri pe oră',
          one: '{0} kilometru pe oră',
          few: '{0} kilometri pe oră',
        ),
        short: _f31,
      ),
      milePerHour: ByStyle(
        long: PluralForms(
          other: '{0} de mile pe oră',
          one: '{0} milă pe oră',
          few: '{0} mile pe oră',
        ),
        short: _f148,
      ),
      milliliter: ByStyle(
        long: PluralForms(
          other: '{0} de mililitri',
          one: '{0} mililitru',
          few: '{0} mililitri',
        ),
        short: _f34,
      ),
      liter: ByStyle(
        long: PluralForms(
          other: '{0} de litri',
          one: '{0} litru',
          few: '{0} litri',
        ),
        short: _f36,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(
          other: '{0} de metri cubi',
          one: '{0} metru cub',
          few: '{0} metri cubi',
        ),
        short: _f37,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(
          other: '{0} de uncii lichide',
          one: '{0} uncie lichidă',
          few: '{0} uncii lichide',
        ),
        short: _f46,
      ),
      gallon: ByStyle(
        long: PluralForms(
          other: '{0} de galoane',
          one: '{0} galon',
          few: '{0} galoane',
        ),
        short: _f154,
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} de uncii lichide imperiale',
          one: '{0} uncie lichidă imperială',
          few: '{0} uncii lichide imperiale',
        ),
        short: _f183,
        narrow: PluralForms(other: '{0} fl oz im'),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(
          other: '{0} de galoane imperiale',
          one: '{0} galon imperial',
          few: '{0} galoane imperiale',
        ),
        short: _f184,
        narrow: PluralForms(other: '{0} gal im'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(
          other: '{0} de metri pătrați',
          one: '{0} metru pătrat',
          few: '{0} metri pătrați',
        ),
        short: _f38,
      ),
      hectare: ByStyle(
        long: PluralForms(
          other: '{0} de hectare',
          one: '{0} hectar',
          few: '{0} hectare',
        ),
        short: _f39,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} de kilometri pătrați',
          one: '{0} kilometru pătrat',
          few: '{0} kilometri pătrați',
        ),
        short: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(
          other: '{0} de picioare pătrate',
          one: '{0} picior pătrat',
          few: '{0} picioare pătrate',
        ),
        short: _f89,
      ),
      acre: ByStyle(
        long: PluralForms(
          other: '{0} de acri',
          one: '{0} acru',
          few: '{0} acri',
        ),
        short: PluralForms(other: '{0} ac.'),
      ),
      squareMile: ByStyle(
        long: PluralForms(
          other: '{0} de mile pătrate',
          one: '{0} milă pătrată',
          few: '{0} mile pătrate',
        ),
        short: _f128,
      ),
    ),
    unitLists: ByStyle(
      long: ListPattern(
        two: '{0} și {1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0}, {1}',
      ),
      short: _l0,
    ),
    pluralRule: _plural25,
  ),
  'ru': CldrLocaleData(
    locale: 'ru',
    source: 'ru',
    region: 'RU',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'через {0} секунды',
            one: 'через {0} секунду',
            many: 'через {0} секунд',
          ),
          past: PluralForms(
            other: '{0} секунды назад',
            one: '{0} секунду назад',
            many: '{0} секунд назад',
          ),
          current: 'сейчас',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'через {0}\u{A0}сек.'),
          past: PluralForms(other: '{0} сек. назад'),
          current: 'сейчас',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} с'),
          past: PluralForms(other: '-{0} с'),
          current: 'сейчас',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'через {0} минуты',
            one: 'через {0} минуту',
            many: 'через {0} минут',
          ),
          past: PluralForms(
            other: '{0} минуты назад',
            one: '{0} минуту назад',
            many: '{0} минут назад',
          ),
          current: 'в эту минуту',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'через {0} мин.'),
          past: PluralForms(other: '{0} мин. назад'),
          current: 'в эту минуту',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} мин'),
          past: PluralForms(other: '-{0} мин'),
          current: 'в эту минуту',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'через {0} часа',
            one: 'через {0} час',
            many: 'через {0} часов',
          ),
          past: PluralForms(
            other: '{0} часа назад',
            one: '{0} час назад',
            many: '{0} часов назад',
          ),
          current: 'в этот час',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'через {0} ч'),
          past: PluralForms(other: '{0} ч назад'),
          current: 'в этот час',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} ч'),
          past: PluralForms(other: '-{0} ч'),
          current: 'в этот час',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'через {0} дня',
            one: 'через {0} день',
            many: 'через {0} дней',
          ),
          past: PluralForms(
            other: '{0} дня назад',
            one: '{0} день назад',
            many: '{0} дней назад',
          ),
          beforePrevious: 'позавчера',
          previous: 'вчера',
          current: 'сегодня',
          next: 'завтра',
          afterNext: 'послезавтра',
        ),
        short: RelativeUnit(
          future: _f651,
          past: PluralForms(other: '{0} дн. назад'),
          beforePrevious: 'позавчера',
          previous: 'вчера',
          current: 'сегодня',
          next: 'завтра',
          afterNext: 'послезавтра',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} дн.'),
          past: PluralForms(other: '-{0} дн.'),
          beforePrevious: 'позавчера',
          previous: 'вчера',
          current: 'сегодня',
          next: 'завтра',
          afterNext: 'послезавтра',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'через {0} недели',
            one: 'через {0} неделю',
            many: 'через {0} недель',
          ),
          past: PluralForms(
            other: '{0} недели назад',
            one: '{0} неделю назад',
            many: '{0} недель назад',
          ),
          previous: 'на прошлой неделе',
          current: 'на этой неделе',
          next: 'на следующей неделе',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'через {0} нед.'),
          past: PluralForms(other: '{0} нед. назад'),
          previous: 'на прошлой нед.',
          current: 'на этой нед.',
          next: 'на следующей нед.',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} нед.'),
          past: PluralForms(other: '-{0} нед.'),
          previous: 'на пр. нед.',
          current: 'на эт. нед.',
          next: 'на след. нед.',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'через {0} месяца',
            one: 'через {0} месяц',
            many: 'через {0} месяцев',
          ),
          past: PluralForms(
            other: '{0} месяца назад',
            one: '{0} месяц назад',
            many: '{0} месяцев назад',
          ),
          previous: 'в прошлом месяце',
          current: 'в этом месяце',
          next: 'в следующем месяце',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'через {0} мес.'),
          past: PluralForms(other: '{0} мес. назад'),
          previous: 'в прошлом мес.',
          current: 'в этом мес.',
          next: 'в следующем мес.',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} мес.'),
          past: PluralForms(other: '-{0} мес.'),
          previous: 'в пр. мес.',
          current: 'в эт. мес.',
          next: 'в след. мес.',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'через {0} квартала',
            one: 'через {0} квартал',
            many: 'через {0} кварталов',
          ),
          past: PluralForms(
            other: '{0} квартала назад',
            one: '{0} квартал назад',
            many: '{0} кварталов назад',
          ),
          previous: 'в прошлом квартале',
          current: 'в текущем квартале',
          next: 'в следующем квартале',
        ),
        short: RelativeUnit(
          future: _f652,
          past: PluralForms(other: '{0} кв. назад'),
          previous: 'последний кв.',
          current: 'текущий кв.',
          next: 'следующий кв.',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} кв.'),
          past: PluralForms(other: '-{0} кв.'),
          previous: 'посл. кв.',
          current: 'тек. кв.',
          next: 'след. кв.',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'через {0} года',
            one: 'через {0} год',
            many: 'через {0} лет',
          ),
          past: PluralForms(
            other: '{0} года назад',
            one: '{0} год назад',
            many: '{0} лет назад',
          ),
          previous: 'в прошлом году',
          current: 'в этом году',
          next: 'в следующем году',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'через {0} г.', many: 'через {0} л.'),
          past: PluralForms(other: '{0} г. назад', many: '{0} л. назад'),
          previous: 'в прошлом г.',
          current: 'в этом г.',
          next: 'в след. г.',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} г.', many: '+{0} л.'),
          past: PluralForms(other: '-{0} г.', many: '-{0} л.'),
          previous: 'в пр. г.',
          current: 'в эт. г.',
          next: 'в сл. г.',
        ),
      ),
    ),
    units: UnitData(
      second: _s24,
      minute: ByStyle(
        long: PluralForms(
          other: '{0} минуты',
          one: '{0} минута',
          many: '{0} минут',
        ),
        short: _f117,
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} часа', one: '{0} час', many: '{0} часов'),
        short: _f119,
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} дня', one: '{0} день', many: '{0} дней'),
        short: _f653,
        narrow: _f580,
      ),
      week: ByStyle(
        long: PluralForms(
          other: '{0} недели',
          one: '{0} неделя',
          many: '{0} недель',
        ),
        short: _f654,
        narrow: PluralForms(other: '{0} н.'),
      ),
      month: ByStyle(
        long: PluralForms(
          other: '{0} месяца',
          one: '{0} месяц',
          many: '{0} месяцев',
        ),
        short: _f95,
        narrow: _f579,
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} года', one: '{0} год', many: '{0} лет'),
        short: PluralForms(other: '{0} г.', many: '{0} л.'),
      ),
      byte: ByStyle(
        long: PluralForms(
          other: '{0} байта',
          one: '{0} байт',
          many: '{0} байт',
        ),
        short: _f655,
      ),
      kilobyte: ByStyle(
        long: PluralForms(
          other: '{0} килобайта',
          one: '{0} килобайт',
          many: '{0} килобайт',
        ),
        short: _f544,
      ),
      megabyte: ByStyle(
        long: PluralForms(
          other: '{0} мегабайта',
          one: '{0} мегабайт',
          many: '{0} мегабайт',
        ),
        short: _f97,
      ),
      gigabyte: ByStyle(
        long: PluralForms(
          other: '{0} гигабайта',
          one: '{0} гигабайт',
          many: '{0} гигабайт',
        ),
        short: _f98,
      ),
      terabyte: ByStyle(
        long: PluralForms(
          other: '{0} терабайта',
          one: '{0} терабайт',
          many: '{0} терабайт',
        ),
        short: _f99,
      ),
      petabyte: ByStyle(
        long: PluralForms(
          other: '{0} петабайта',
          one: '{0} петабайт',
          many: '{0} петабайт',
        ),
        short: _f100,
      ),
      meter: ByStyle(
        long: PluralForms(
          other: '{0} метра',
          one: '{0} метр',
          many: '{0} метров',
        ),
        short: _f101,
      ),
      kilometer: ByStyle(
        long: PluralForms(
          other: '{0} километра',
          one: '{0} километр',
          many: '{0} километров',
        ),
        short: _f102,
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} фута', one: '{0} фут', many: '{0} футов'),
        short: _f103,
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} мили', one: '{0} миля', many: '{0} миль'),
        short: _f582,
      ),
      gram: ByStyle(
        long: PluralForms(
          other: '{0} грамма',
          one: '{0} грамм',
          many: '{0} грамм',
        ),
        short: _f104,
      ),
      kilogram: ByStyle(
        long: PluralForms(
          other: '{0} килограмма',
          one: '{0} килограмм',
          many: '{0} килограмм',
        ),
        short: _f105,
      ),
      ounce: ByStyle(
        long: PluralForms(
          other: '{0} унции',
          one: '{0} унция',
          many: '{0} унций',
        ),
        short: _f106,
      ),
      pound: ByStyle(
        long: PluralForms(
          other: '{0} фунта',
          one: '{0} фунт',
          many: '{0} фунтов',
        ),
        short: _f656,
      ),
      celsius: ByStyle(
        long: PluralForms(
          other: '{0} градуса Цельсия',
          one: '{0} градус Цельсия',
          many: '{0} градусов Цельсия',
        ),
        short: _f27,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} градуса Фаренгейта',
          one: '{0} градус Фаренгейта',
          many: '{0} градусов Фаренгейта',
        ),
        short: _f28,
        narrow: PluralForms(other: '{0}°F', few: '{0} °F'),
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} километра в час',
          one: '{0} километр в час',
          many: '{0} километров в час',
        ),
        short: PluralForms(other: '{0} км/ч'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(
          other: '{0} мили в час',
          one: '{0} миля в час',
          many: '{0} миль в час',
        ),
        short: PluralForms(other: '{0} ми/ч'),
      ),
      milliliter: ByStyle(
        long: PluralForms(
          other: '{0} миллилитра',
          one: '{0} миллилитр',
          many: '{0} миллилитров',
        ),
        short: _f107,
      ),
      liter: ByStyle(
        long: PluralForms(
          other: '{0} литра',
          one: '{0} литр',
          many: '{0} литров',
        ),
        short: _f108,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(
          other: '{0} кубического метра',
          one: '{0} кубический метр',
          few: '{0} кубических метра',
          many: '{0} кубических метров',
        ),
        short: _f109,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(
          other: '{0} амер. жидкой унции',
          one: '{0} амер. жидкая унция',
          few: '{0} амер. жидкие унции',
          many: '{0} амер. жидких унций',
        ),
        short: PluralForms(other: '{0} ам. жидк. унц.'),
      ),
      gallon: ByStyle(
        long: PluralForms(
          other: '{0} амер. галлона',
          one: '{0} амер. галлон',
          many: '{0} амер. галлонов',
        ),
        short: PluralForms(other: '{0} ам. гал.'),
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} имп. жидкой унции',
          one: '{0} имп. жидкая унция',
          few: '{0} имп. жидкие унции',
          many: '{0} имп. жидких унций',
        ),
        short: PluralForms(other: '{0} имп. жидк. унц.'),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(
          other: '{0} имп. галлона',
          one: '{0} имп. галлон',
          many: '{0} имп. галлонов',
        ),
        short: PluralForms(other: '{0} имп. гал.'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(
          other: '{0} квадратного метра',
          one: '{0} квадратный метр',
          few: '{0} квадратных метра',
          many: '{0} квадратных метров',
        ),
        short: _f111,
      ),
      hectare: ByStyle(
        long: PluralForms(
          other: '{0} гектара',
          one: '{0} гектар',
          many: '{0} гектаров',
        ),
        short: _f112,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} квадратного километра',
          one: '{0} квадратный километр',
          few: '{0} квадратных километра',
          many: '{0} квадратных километров',
        ),
        short: _f113,
      ),
      squareFoot: ByStyle(
        long: PluralForms(
          other: '{0} квадратного фута',
          one: '{0} квадратный фут',
          few: '{0} квадратных фута',
          many: '{0} квадратных футов',
        ),
        short: _f583,
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} акра', one: '{0} акр', many: '{0} акров'),
        short: PluralForms(other: '{0} акр.', one: '{0} акр'),
      ),
      squareMile: ByStyle(
        long: PluralForms(
          other: '{0} квадратной мили',
          one: '{0} квадратная миля',
          few: '{0} квадратные мили',
          many: '{0} квадратных миль',
        ),
        short: _f572,
      ),
    ),
    unitLists: _s25,
    pluralRule: _plural26,
  ),
  'si': CldrLocaleData(
    locale: 'si',
    source: 'si',
    region: 'LK',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'තත්පර {0}කින්'),
          past: PluralForms(other: 'තත්පර {0}කට පෙර'),
          current: 'දැන්',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'මිනිත්තු {0}කින්'),
          past: PluralForms(other: 'මිනිත්තු {0}කට පෙර'),
          current: 'මෙම මිනිත්තුව',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'පැය {0}කින්'),
          past: PluralForms(other: 'පැය {0}කට පෙර'),
          current: 'මෙම පැය',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'දින {0}න්'),
          past: PluralForms(other: 'දින {0}කට පෙර'),
          beforePrevious: 'පෙරේදා',
          previous: 'ඊයේ',
          current: 'අද',
          next: 'හෙට',
          afterNext: 'අනිද්දා',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: _f657,
          past: _f658,
          previous: 'පසුගිය සතිය',
          current: 'මෙම සතිය',
          next: 'ඊළඟ සතිය',
        ),
        short: RelativeUnit(
          future: _f657,
          past: _f658,
          previous: 'පසුගිය සති.',
          current: 'මෙම සති.',
          next: 'ඊළඟ සති.',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: _f659,
          past: _f660,
          previous: 'පසුගිය මාසය',
          current: 'මෙම මාසය',
          next: 'ඊළඟ මාසය',
        ),
        short: RelativeUnit(
          future: _f659,
          past: _f660,
          previous: 'පසුගිය මාස.',
          current: 'මෙම මාස.',
          next: 'ඊළඟ මාස.',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'කාර්තු {0}කින්'),
          past: PluralForms(other: 'කාර්තු {0}කට පෙර'),
          previous: 'පසුගිය කාර්තුව',
          current: 'මෙම කාර්තුව',
          next: 'ඊළඟ කාර්තුව',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'කාර්. {0}කින්'),
          past: PluralForms(other: 'කාර්. {0}කට පෙර'),
          previous: 'පසුගිය කාර්.',
          current: 'මෙම කාර්.',
          next: 'ඊළඟ කාර්.',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'වසර {0}කින්'),
          past: PluralForms(other: 'වසර {0}කට පෙර'),
          previous: 'පසුගිය වසර',
          current: 'මෙම වසර',
          next: 'ඊළඟ වසර',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: 'තත්පර {0}'),
        short: PluralForms(other: 'තත් {0}'),
        narrow: PluralForms(other: 'ත {0}'),
      ),
      minute: ByStyle(
        long: PluralForms(other: 'මිනිත්තු {0}'),
        short: PluralForms(other: 'මිනි {0}'),
        narrow: PluralForms(other: 'මි {0}'),
      ),
      hour: ByStyle(long: PluralForms(other: 'පැය {0}')),
      day: ByStyle(
        long: PluralForms(other: 'දින {0}'),
        narrow: PluralForms(other: 'දි {0}'),
      ),
      week: ByStyle(
        long: PluralForms(other: 'සති {0}'),
        narrow: PluralForms(other: 'ස {0}'),
      ),
      month: ByStyle(
        long: PluralForms(other: 'මාස {0}'),
        narrow: PluralForms(other: 'මා {0}'),
      ),
      year: ByStyle(
        long: PluralForms(other: 'වසර {0}'),
        narrow: PluralForms(other: 'ව {0}'),
      ),
      byte: ByStyle(long: PluralForms(other: 'බයිට් {0}')),
      kilobyte: ByStyle(
        long: PluralForms(other: 'කිලෝබයිට් {0}'),
        short: PluralForms(other: 'කිබ {0}'),
      ),
      megabyte: ByStyle(
        long: PluralForms(other: 'මෙගාබයිට් {0}'),
        short: PluralForms(other: 'මෙබ {0}'),
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: 'ගිගාබයිට්\u{200C} {0}'),
        short: PluralForms(other: 'ගිබ {0}'),
      ),
      terabyte: ByStyle(
        long: PluralForms(other: 'ටෙරාබයිට් {0}'),
        short: PluralForms(other: 'ටෙබ {0}'),
      ),
      petabyte: ByStyle(
        long: PluralForms(other: 'පෙටාබයිට් {0}'),
        short: PluralForms(other: 'පෙබ {0}'),
      ),
      meter: ByStyle(
        long: PluralForms(other: 'මීටර් {0}'),
        short: PluralForms(other: 'මී {0}'),
      ),
      kilometer: ByStyle(
        long: PluralForms(other: 'කිලෝමීටර් {0}'),
        short: PluralForms(other: 'කි.මී {0}'),
      ),
      foot: ByStyle(
        long: PluralForms(other: 'අඩි {0}'),
        narrow: _f592,
      ),
      mile: ByStyle(
        long: PluralForms(other: 'සැතපුම් {0}'),
        short: PluralForms(other: 'සැත {0}'),
      ),
      gram: ByStyle(
        long: PluralForms(other: 'ග්\u{200D}රෑම් {0}'),
        short: PluralForms(other: 'ග්\u{200D}රෑ. {0}'),
      ),
      kilogram: ByStyle(
        long: PluralForms(other: 'කිලෝග්\u{200D}රෑම් {0}'),
        short: PluralForms(other: 'කි.ග්\u{200D}රෑ. {0}'),
        narrow: PluralForms(other: 'කිග්\u{200D}රෑ{0}'),
      ),
      ounce: ByStyle(
        long: PluralForms(other: 'අවුන්ස {0}'),
        short: PluralForms(other: 'අවුස {0}'),
        narrow: PluralForms(other: 'අවුස{0}'),
      ),
      pound: ByStyle(
        long: PluralForms(other: 'රාත්තල් {0}'),
        short: PluralForms(other: 'රා {0}'),
        narrow: PluralForms(other: 'රා{0}'),
      ),
      celsius: ByStyle(
        long: PluralForms(other: 'සෙල්සියස් අංශක {0}'),
        short: PluralForms(other: 'සෙල්. {0}°'),
        narrow: _f29,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: 'ෆැරන්හයිට් අංශක {0}'),
        short: PluralForms(other: 'ෆැර. {0}°'),
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: 'පැයට කිලෝමීටර් {0}'),
        short: PluralForms(other: 'කිමී/පැ {0}'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: 'පැයට සැතපුම් {0}'),
        short: PluralForms(other: 'පැ/සැ {0}'),
        narrow: PluralForms(other: 'පැසැ {0}'),
      ),
      milliliter: ByStyle(
        long: PluralForms(other: 'මිලිලීටර් {0}'),
        short: PluralForms(other: 'මිලී {0}'),
      ),
      liter: ByStyle(
        long: PluralForms(other: 'ලීටර් {0}'),
        short: PluralForms(other: 'ලී {0}'),
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: 'ඝන මීටර {0}'),
        short: PluralForms(other: 'මී³ {0}'),
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: 'ද්\u{200D}රව අවුන්ස {0}'),
        short: PluralForms(other: 'ද්\u{200D}රව අවු {0}'),
      ),
      gallon: ByStyle(
        long: PluralForms(other: 'ගැලුම් {0}'),
        short: PluralForms(other: 'ගැලු {0}'),
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} අධිරා. තරල අවුන්ස'),
        short: PluralForms(other: '{0} තර අවු අධිරා.'),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} ඉම්පී. ගැලුම්', one: '{0} ඉම්පී. ගැලුම'),
        short: PluralForms(other: '{0} ගැ ඉම්පී.'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: 'වර්ග මීටර් {0}'),
        short: PluralForms(other: 'ව.මී {0}'),
      ),
      hectare: ByStyle(
        long: PluralForms(other: 'හෙක්ටයාර් {0}'),
        short: PluralForms(other: 'හෙක් {0}'),
        narrow: PluralForms(other: '{0} ha', one: 'හෙක් {0}'),
      ),
      squareKilometer: ByStyle(
        long: PluralForms(other: 'වර්ග කිලෝමීටර් {0}'),
        short: PluralForms(other: 'ව.කී {0}'),
        narrow: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: 'වර්ග අඩි {0}'),
        narrow: PluralForms(other: '{0}වඅ²'),
      ),
      acre: ByStyle(long: PluralForms(other: 'අක්කර {0}')),
      squareMile: ByStyle(
        long: PluralForms(other: 'වර්ග සැතපුම් {0}'),
        short: PluralForms(other: 'ව.සැ {0}'),
        narrow: PluralForms(other: 'ව.සැ{0}'),
      ),
    ),
    unitLists: ByStyle(
      long: ListPattern(
        two: '{0} සහ {1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0}, සහ {1}',
      ),
    ),
    pluralRule: _plural27,
  ),
  'sk': CldrLocaleData(
    locale: 'sk',
    source: 'sk',
    region: 'SK',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'o {0} sekúnd',
            one: 'o {0} sekundu',
            few: 'o {0} sekundy',
            many: 'o {0} sekundy',
          ),
          past: PluralForms(
            other: 'pred {0} sekundami',
            one: 'pred {0} sekundou',
            many: 'pred {0} sekundy',
          ),
          current: 'teraz',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'o {0} s'),
          past: _f661,
          current: 'teraz',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'o {0} minút',
            one: 'o {0} minútu',
            few: 'o {0} minúty',
            many: 'o {0} minúty',
          ),
          past: PluralForms(
            other: 'pred {0} minútami',
            one: 'pred {0} minútou',
            many: 'pred {0} minúty',
          ),
          current: 'v tejto minúte',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'o {0} min'),
          past: _f662,
          current: 'v tejto minúte',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'o {0} hodín',
            one: 'o {0} hodinu',
            few: 'o {0} hodiny',
            many: 'o {0} hodiny',
          ),
          past: PluralForms(
            other: 'pred {0} hodinami',
            one: 'pred {0} hodinou',
            many: 'pred {0} hodinou',
          ),
          current: 'v tejto hodine',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'o {0} h'),
          past: _f663,
          current: 'v tejto hodine',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'o {0} dní',
            one: 'o {0} deň',
            few: 'o {0} dni',
            many: 'o {0} dňa',
          ),
          past: PluralForms(
            other: 'pred {0} dňami',
            one: 'pred {0} dňom',
            many: 'pred {0} dňa',
          ),
          beforePrevious: 'predvčerom',
          previous: 'včera',
          current: 'dnes',
          next: 'zajtra',
          afterNext: 'pozajtra',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'o {0} d.'),
          past: PluralForms(other: 'pred {0} d.'),
          beforePrevious: 'predvčerom',
          previous: 'včera',
          current: 'dnes',
          next: 'zajtra',
          afterNext: 'pozajtra',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'o {0} týždňov',
            one: 'o {0} týždeň',
            few: 'o {0} týždne',
            many: 'o {0} týždňa',
          ),
          past: PluralForms(
            other: 'pred {0} týždňami',
            one: 'pred {0} týždňom',
            many: 'pred {0} týždňa',
          ),
          previous: 'minulý týždeň',
          current: 'tento týždeň',
          next: 'budúci týždeň',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'o {0} týž.'),
          past: PluralForms(other: 'pred {0} týž.'),
          previous: 'minulý týž.',
          current: 'tento týž.',
          next: 'budúci týž.',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'o {0} mesiacov',
            one: 'o {0} mesiac',
            few: 'o {0} mesiace',
            many: 'o {0} mesiaca',
          ),
          past: PluralForms(
            other: 'pred {0} mesiacmi',
            one: 'pred {0} mesiacom',
            many: 'pred {0} mesiaca',
          ),
          previous: 'minulý mesiac',
          current: 'tento mesiac',
          next: 'budúci mesiac',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'o {0} mes.'),
          past: _f664,
          previous: 'minulý mes.',
          current: 'tento mes.',
          next: 'budúci mes.',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'o {0} štvrťrokov',
            one: 'o {0} štvrťrok',
            few: 'o {0} štvrťroky',
            many: 'o {0} štvrťroka',
          ),
          past: PluralForms(
            other: 'pred {0} štvrťrokmi',
            one: 'pred {0} štvrťrokom',
            many: 'pred {0} štvrťroka',
          ),
          previous: 'minulý štvrťrok',
          current: 'tento štvrťrok',
          next: 'budúci štvrťrok',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'o {0} štvrťr.'),
          past: PluralForms(other: 'pred {0} štvrťr.'),
          previous: 'minulý štvrťr.',
          current: 'tento štvrťr.',
          next: 'budúci štvrťr.',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'o {0} rokov',
            one: 'o {0} rok',
            few: 'o {0} roky',
            many: 'o {0} roka',
          ),
          past: PluralForms(
            other: 'pred {0} rokmi',
            one: 'pred {0} rokom',
            many: 'pred {0} roka',
          ),
          previous: 'minulý rok',
          current: 'tento rok',
          next: 'budúci rok',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'o {0} r.'),
          past: PluralForms(other: 'pred {0} r.'),
          previous: 'minulý rok',
          current: 'tento rok',
          next: 'budúci rok',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(
          other: '{0} sekúnd',
          one: '{0} sekunda',
          few: '{0} sekundy',
          many: '{0} sekundy',
        ),
        short: _f141,
      ),
      minute: ByStyle(
        long: PluralForms(
          other: '{0} minút',
          one: '{0} minúta',
          few: '{0} minúty',
          many: '{0} minúty',
        ),
        short: _f142,
      ),
      hour: ByStyle(
        long: PluralForms(
          other: '{0} hodín',
          one: '{0} hodina',
          few: '{0} hodiny',
          many: '{0} hodiny',
        ),
        short: _f143,
      ),
      day: ByStyle(
        long: PluralForms(
          other: '{0} dní',
          one: '{0} deň',
          few: '{0} dni',
          many: '{0} dňa',
        ),
        narrow: _f3,
      ),
      week: ByStyle(
        long: PluralForms(
          other: '{0} týždňov',
          one: '{0} týždeň',
          few: '{0} týždne',
          many: '{0} týždňa',
        ),
        short: PluralForms(other: '{0} týž.'),
        narrow: _f247,
      ),
      month: ByStyle(
        long: PluralForms(
          other: '{0} mesiacov',
          one: '{0} mesiac',
          few: '{0} mesiace',
          many: '{0} mesiaca',
        ),
        short: _f665,
        narrow: _f162,
      ),
      year: ByStyle(
        long: PluralForms(
          other: '{0} rokov',
          one: '{0} rok',
          few: '{0} roky',
          many: '{0} roka',
        ),
        short: PluralForms(other: '{0} r.'),
      ),
      byte: ByStyle(
        long: PluralForms(
          other: '{0} bajtov',
          one: '{0} bajt',
          few: '{0} bajty',
          many: '{0} bajtu',
        ),
        short: _f6,
      ),
      kilobyte: ByStyle(
        long: PluralForms(
          other: '{0} kilobajtov',
          one: '{0} kilobajt',
          few: '{0} kilobajty',
          many: '{0} kilobajtu',
        ),
        short: _f7,
      ),
      megabyte: ByStyle(
        long: PluralForms(
          other: '{0} megabajtov',
          one: '{0} megabajt',
          few: '{0} megabajty',
          many: '{0} megabajtu',
        ),
        short: _f9,
      ),
      gigabyte: ByStyle(
        long: PluralForms(
          other: '{0} gigabajtov',
          one: '{0} gigabajt',
          few: '{0} gigabajty',
          many: '{0} gigabajtu',
        ),
        short: _f11,
      ),
      terabyte: ByStyle(
        long: PluralForms(
          other: '{0} terabajtov',
          one: '{0} terabajt',
          few: '{0} terabajty',
          many: '{0} terabajtu',
        ),
        short: _f13,
      ),
      petabyte: ByStyle(
        long: PluralForms(
          other: '{0} petabajtov',
          one: '{0} petabajt',
          few: '{0} petabajty',
          many: '{0} petabajtu',
        ),
        short: _f15,
      ),
      meter: ByStyle(
        long: PluralForms(
          other: '{0} metrov',
          one: '{0} meter',
          few: '{0} metre',
          many: '{0} metra',
        ),
        short: _f18,
      ),
      kilometer: ByStyle(
        long: PluralForms(
          other: '{0} kilometrov',
          one: '{0} kilometer',
          few: '{0} kilometre',
          many: '{0} kilometra',
        ),
        short: _f20,
      ),
      foot: ByStyle(
        long: PluralForms(
          other: '{0} stôp',
          one: '{0} stopa',
          few: '{0} stopy',
          many: '{0} stopy',
        ),
        short: _f72,
        narrow: _f170,
      ),
      mile: ByStyle(
        long: PluralForms(
          other: '{0} míľ',
          one: '{0} míľa',
          few: '{0} míle',
          many: '{0} míle',
        ),
        short: _f122,
      ),
      gram: ByStyle(
        long: PluralForms(
          other: '{0} gramov',
          one: '{0} gram',
          few: '{0} gramy',
          many: '{0} gramu',
        ),
        short: _f23,
      ),
      kilogram: ByStyle(
        long: PluralForms(
          other: '{0} kilogramov',
          one: '{0} kilogram',
          few: '{0} kilogramy',
          many: '{0} kilogramu',
        ),
        short: _f25,
      ),
      ounce: ByStyle(
        long: PluralForms(
          other: '{0} uncí',
          one: '{0} unca',
          few: '{0} unce',
          many: '{0} unce',
        ),
        short: _f75,
      ),
      pound: ByStyle(
        long: PluralForms(
          other: '{0} libier',
          one: '{0} libra',
          few: '{0} libry',
          many: '{0} libry',
        ),
        short: _f77,
      ),
      celsius: ByStyle(
        long: PluralForms(
          other: '{0} stupňov Celzia',
          one: '{0} stupeň Celzia',
          few: '{0} stupne Celzia',
          many: '{0} stupňa Celzia',
        ),
        short: _f27,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} stupňov Fahrenheita',
          one: '{0} stupeň Fahrenheita',
          few: '{0} stupne Fahrenheita',
          many: '{0} stupňa Fahrenheita',
        ),
        short: _f28,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} kilometrov za hodinu',
          one: '{0} kilometer za hodinu',
          few: '{0} kilometre za hodinu',
          many: '{0} kilometra za hodinu',
        ),
        short: _f31,
      ),
      milePerHour: ByStyle(
        long: PluralForms(
          other: '{0} míľ za hodinu',
          one: '{0} míľa za hodinu',
          few: '{0} míle za hodinu',
          many: '{0} míle za hodinu',
        ),
        short: _f148,
      ),
      milliliter: ByStyle(
        long: PluralForms(
          other: '{0} mililitrov',
          one: '{0} mililiter',
          few: '{0} mililitre',
          many: '{0} mililitra',
        ),
        short: _f34,
      ),
      liter: ByStyle(
        long: PluralForms(
          other: '{0} litrov',
          one: '{0} liter',
          few: '{0} litre',
          many: '{0} litra',
        ),
        short: _f36,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(
          other: '{0} kubických metrov',
          one: '{0} kubický meter',
          few: '{0} kubické metre',
          many: '{0} kubického metra',
        ),
        short: _f37,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(
          other: '{0} tekutých uncí',
          one: '{0} tekutá unca',
          few: '{0} tekuté unce',
          many: '{0} tekutej unce',
        ),
        short: _f46,
      ),
      gallon: ByStyle(
        long: PluralForms(
          other: '{0} galónov',
          one: '{0} galón',
          few: '{0} galóny',
          many: '{0} galónu',
        ),
        short: _f154,
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} britských tekutých uncí',
          one: '{0} britská tekutá unca',
          few: '{0} britské tekuté unce',
          many: '{0} britskej tekutej unce',
        ),
        short: PluralForms(other: '{0} brit. fl oz'),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(
          other: '{0} britských galónov',
          one: '{0} britský galón',
          few: '{0} britské galóny',
          many: '{0} britského galónu',
        ),
        short: PluralForms(other: '{0} brit. gal.'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(
          other: '{0} metrov štvorcových',
          one: '{0} meter štvorcový',
          few: '{0} metre štvorcové',
          many: '{0} metra štvorcového',
        ),
        short: _f38,
      ),
      hectare: ByStyle(
        long: PluralForms(
          other: '{0} hektárov',
          one: '{0} hektár',
          few: '{0} hektáre',
          many: '{0} hektára',
        ),
        short: _f39,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} kilometrov štvorcových',
          one: '{0} kilometer štvorcový',
          few: '{0} kilometre štvorcové',
          many: '{0} kilometra štvorcového',
        ),
        short: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(
          other: '{0} štvorcových stôp',
          one: '{0} štvorcová stopa',
          few: '{0} štvorcové stopy',
          many: '{0} štvorcovej stopy',
        ),
        short: _f89,
      ),
      acre: ByStyle(
        long: PluralForms(
          other: '{0} akrov',
          one: '{0} aker',
          few: '{0} akre',
          many: '{0} akra',
        ),
        short: _f149,
      ),
      squareMile: ByStyle(
        long: PluralForms(
          other: '{0} míľ štvorcových',
          one: '{0} míľa štvorcová',
          few: '{0} míle štvorcové',
          many: '{0} míle štvorcovej',
        ),
        short: _f128,
      ),
    ),
    unitLists: _s23,
    pluralRule: _plural8,
  ),
  'sl': CldrLocaleData(
    locale: 'sl',
    source: 'sl',
    region: 'SI',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'čez {0} sekund',
            one: 'čez {0} sekundo',
            two: 'čez {0} sekundi',
            few: 'čez {0} sekunde',
          ),
          past: PluralForms(
            other: 'pred {0} sekundami',
            one: 'pred {0} sekundo',
            two: 'pred {0} sekundama',
          ),
          current: 'zdaj',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'čez {0} s'),
          past: _f661,
          current: 'zdaj',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'čez {0} minut',
            one: 'čez {0} minuto',
            two: 'čez {0} minuti',
            few: 'čez {0} minute',
          ),
          past: PluralForms(
            other: 'pred {0} minutami',
            one: 'pred {0} minuto',
            two: 'pred {0} minutama',
          ),
          current: 'to minuto',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'čez {0} min.'),
          past: PluralForms(other: 'pred {0} min.'),
          current: 'to minuto',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'čez {0} min'),
          past: _f662,
          current: 'to minuto',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'čez {0} ur',
            one: 'čez {0} uro',
            two: 'čez {0} uri',
            few: 'čez {0} ure',
          ),
          past: PluralForms(
            other: 'pred {0} urami',
            one: 'pred {0} uro',
            two: 'pred {0} urama',
          ),
          current: 'v tej uri',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'čez {0} h'),
          past: _f663,
          current: 'v tej uri',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'čez {0} dni',
            one: 'čez {0} dan',
            two: 'čez {0} dneva',
          ),
          past: PluralForms(
            other: 'pred {0} dnevi',
            one: 'pred {0} dnevom',
            two: 'pred {0} dnevoma',
          ),
          beforePrevious: 'predvčerajšnjim',
          previous: 'včeraj',
          current: 'danes',
          next: 'jutri',
          afterNext: 'pojutrišnjem',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'čez {0} tednov',
            one: 'čez {0} teden',
            two: 'čez {0} tedna',
            few: 'čez {0} tedne',
          ),
          past: PluralForms(
            other: 'pred {0} tedni',
            one: 'pred {0} tednom',
            two: 'pred {0} tednoma',
          ),
          previous: 'prejšnji teden',
          current: 'ta teden',
          next: 'naslednji teden',
        ),
        short: RelativeUnit(
          future: _f666,
          past: _f667,
          previous: 'prejšnji ted.',
          current: 'ta ted.',
          next: 'naslednji ted.',
        ),
        narrow: RelativeUnit(
          future: _f666,
          past: _f667,
          previous: 'prej. ted.',
          current: 'ta ted.',
          next: 'nasl. ted.',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'čez {0} mesecev',
            one: 'čez {0} mesec',
            two: 'čez {0} meseca',
            few: 'čez {0} mesece',
          ),
          past: PluralForms(
            other: 'pred {0} meseci',
            one: 'pred {0} mesecem',
            two: 'pred {0} mesecema',
          ),
          previous: 'prejšnji mesec',
          current: 'ta mesec',
          next: 'naslednji mesec',
        ),
        short: RelativeUnit(
          future: _f668,
          past: _f664,
          previous: 'prejšnji mes.',
          current: 'ta mes.',
          next: 'naslednji mes.',
        ),
        narrow: RelativeUnit(
          future: _f668,
          past: _f664,
          previous: 'prej. mes.',
          current: 'ta mes.',
          next: 'nasl. mes.',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'čez {0} četrtletij',
            one: 'čez {0} četrtletje',
            two: 'čez {0} četrtletji',
            few: 'čez {0} četrtletja',
          ),
          past: PluralForms(
            other: 'pred {0} četrtletji',
            one: 'pred {0} četrtletjem',
            two: 'pred {0} četrtletjema',
          ),
          previous: 'zadnje četrtletje',
          current: 'to četrtletje',
          next: 'naslednje četrtletje',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'čez {0} četrtl.'),
          past: PluralForms(other: 'pred {0} četrtl.'),
          previous: 'zadnje četrtletje',
          current: 'to četrtletje',
          next: 'naslednje četrtletje',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'čez {0} četr.'),
          past: PluralForms(other: 'pred {0} četr.'),
          previous: 'zadnje četrtletje',
          current: 'to četrtletje',
          next: 'naslednje četrtletje',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: _f669,
          past: PluralForms(
            other: 'pred {0} leti',
            one: 'pred {0} letom',
            two: 'pred {0} letoma',
          ),
          previous: 'lani',
          current: 'letos',
          next: 'naslednje leto',
        ),
        short: RelativeUnit(
          future: _f669,
          past: PluralForms(
            other: 'pred {0} leti',
            one: 'pred {0} l.',
            two: 'pred {0} l.',
          ),
          previous: 'lani',
          current: 'letos',
          next: 'nasl. leto',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'čez {0} l.'),
          past: PluralForms(other: 'pred {0} l.'),
          previous: 'lani',
          current: 'letos',
          next: 'nasl. l.',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(
          other: '{0} sekund',
          one: '{0} sekunda',
          two: '{0} sekundi',
          few: '{0} sekunde',
        ),
        short: _f204,
        narrow: _f141,
      ),
      minute: ByStyle(
        long: PluralForms(
          other: '{0} minut',
          one: '{0} minuta',
          two: '{0} minuti',
          few: '{0} minute',
        ),
        short: _f142,
      ),
      hour: ByStyle(
        long: PluralForms(
          other: '{0} ur',
          one: '{0} ura',
          two: '{0} uri',
          few: '{0} ure',
        ),
        short: _f143,
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} dni', one: '{0} dan', two: '{0} dneva'),
        short: _f144,
      ),
      week: ByStyle(
        long: PluralForms(
          other: '{0} tednov',
          one: '{0} teden',
          two: '{0} tedna',
          few: '{0} tedni',
        ),
        short: _f271,
      ),
      month: ByStyle(
        long: PluralForms(
          other: '{0} mesecev',
          one: '{0} mesec',
          two: '{0} meseca',
          few: '{0} meseci',
        ),
        short: _f18,
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} let', one: '{0} leto', two: '{0} leti'),
        short: _f36,
      ),
      byte: ByStyle(
        long: PluralForms(
          other: '{0} bajtov',
          one: '{0} bajt',
          two: '{0} bajta',
          few: '{0} bajti',
        ),
        narrow: PluralForms(
          other: '{0} B',
          one: '{0} bajt',
          two: '{0} bajta',
          few: '{0} bajti',
        ),
      ),
      kilobyte: ByStyle(
        long: PluralForms(
          other: '{0} kilobajtov',
          one: '{0} kilobajt',
          two: '{0} kilobajta',
          few: '{0} kilobajti',
        ),
        short: _f7,
      ),
      megabyte: ByStyle(
        long: PluralForms(
          other: '{0} megabajtov',
          one: '{0} megabajt',
          two: '{0} megabajta',
          few: '{0} megabajti',
        ),
        short: _f9,
      ),
      gigabyte: ByStyle(
        long: PluralForms(
          other: '{0} gigabajtov',
          one: '{0} gigabajt',
          two: '{0} gigabajta',
          few: '{0} gigabajti',
        ),
        short: _f11,
      ),
      terabyte: ByStyle(
        long: PluralForms(
          other: '{0} terabajtov',
          one: '{0} terabajt',
          two: '{0} terabajta',
          few: '{0} terabajti',
        ),
        short: _f13,
      ),
      petabyte: ByStyle(
        long: PluralForms(
          other: '{0} petabajtov',
          one: '{0} petabajt',
          two: '{0} petabajta',
          few: '{0} petabajti',
        ),
        short: _f15,
      ),
      meter: ByStyle(
        long: PluralForms(
          other: '{0} metrov',
          one: '{0} meter',
          two: '{0} metra',
          few: '{0} metri',
        ),
        short: _f18,
      ),
      kilometer: ByStyle(
        long: PluralForms(
          other: '{0} kilometrov',
          one: '{0} kilometer',
          two: '{0} kilometra',
          few: '{0} kilometri',
        ),
        short: _f20,
      ),
      foot: ByStyle(
        long: PluralForms(
          other: '{0} čevljev',
          one: '{0} čevelj',
          two: '{0} čevlja',
          few: '{0} čevlji',
        ),
        short: _f72,
      ),
      mile: ByStyle(
        long: PluralForms(
          other: '{0} milj',
          one: '{0} milja',
          two: '{0} milji',
          few: '{0} milje',
        ),
        short: _f122,
      ),
      gram: ByStyle(
        long: PluralForms(
          other: '{0} gramov',
          one: '{0} gram',
          two: '{0} grama',
          few: '{0} grami',
        ),
        short: _f23,
      ),
      kilogram: ByStyle(
        long: PluralForms(
          other: '{0} kilogramov',
          one: '{0} kilogram',
          two: '{0} kilograma',
          few: '{0} kilogrami',
        ),
        short: _f25,
      ),
      ounce: ByStyle(
        long: PluralForms(
          other: '{0} unč',
          one: '{0} unča',
          two: '{0} unči',
          few: '{0} unče',
        ),
        short: _f75,
      ),
      pound: ByStyle(
        long: PluralForms(
          other: '{0} funtov',
          one: '{0} funt',
          two: '{0} funta',
          few: '{0} funti',
        ),
        short: _f77,
      ),
      celsius: ByStyle(
        long: PluralForms(
          other: '{0} stopinj Celzija',
          one: '{0} stopinja Celzija',
          two: '{0} stopinji Celzija',
          few: '{0} stopinje Celzija',
        ),
        short: _f27,
        narrow: PluralForms(other: '{0} °'),
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} stopinj Farenheita',
          one: '{0} stopinja Farenheita',
          two: '{0} stopinji Farenheita',
          few: '{0} stopinje Farenheita',
        ),
        short: _f28,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} kilometrov na uro',
          one: '{0} kilometer na uro',
          two: '{0} kilometra na uro',
          few: '{0} kilometri na uro',
        ),
        short: _f31,
      ),
      milePerHour: ByStyle(
        long: PluralForms(
          other: '{0} milj na uro',
          one: '{0} milja na uro',
          two: '{0} milji na uro',
          few: '{0} milje na uro',
        ),
        short: _f148,
      ),
      milliliter: ByStyle(
        long: PluralForms(
          other: '{0} militrov',
          one: '{0} mililiter',
          two: '{0} mililitra',
          few: '{0} mililitri',
        ),
        short: _f34,
      ),
      liter: ByStyle(
        long: PluralForms(
          other: '{0} litrov',
          one: '{0} liter',
          two: '{0} litra',
          few: '{0} litri',
        ),
        short: _f36,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(
          other: '{0} kubičnih metrov',
          one: '{0} kubični meter',
          two: '{0} kubična metra',
          few: '{0} kubični metri',
        ),
        short: _f37,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(
          other: '{0} tekočih unč',
          one: '{0} tekoča unča',
          two: '{0} tekoči unči',
          few: '{0} tekoče unče',
        ),
        short: _f46,
      ),
      gallon: ByStyle(
        long: PluralForms(
          other: '{0} galon',
          one: '{0} galona',
          two: '{0} galoni',
          few: '{0} galone',
        ),
        short: _f154,
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} imperialnih tekočinskih unč',
          one: '{0} imperialna tekočinska unča',
          two: '{0} imperialni tekočinski unči',
          few: '{0} imperialne tekočinske unče',
        ),
        short: PluralForms(other: '{0} imp. fl. oz.'),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(
          other: '{0} imperialnih galon',
          one: '{0} imperialna galona',
          two: '{0} imperialni galoni',
          few: '{0} imperialne galone',
        ),
        short: _f621,
      ),
      squareMeter: ByStyle(
        long: PluralForms(
          other: '{0} kvadratnih metrov',
          one: '{0} kvadratni meter',
          two: '{0} kvadratna metra',
          few: '{0} kvadratni metri',
        ),
        short: _f38,
      ),
      hectare: ByStyle(
        long: PluralForms(
          other: '{0} hektarov',
          one: '{0} hektar',
          two: '{0} hektara',
          few: '{0} hektari',
        ),
        short: _f39,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} kvadratnih kilometrov',
          one: '{0} kvadratni kilometer',
          two: '{0} kvadratna kilometra',
          few: '{0} kvadratni kilometri',
        ),
        short: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(
          other: '{0} kvadratnih čevljev',
          one: '{0} kvadratni čevelj',
          two: '{0} kvadratna čevlja',
          few: '{0} kvadratni čevlji',
        ),
        short: _f89,
      ),
      acre: ByStyle(
        long: PluralForms(
          other: '{0} akrov',
          one: '{0} aker',
          two: '{0} akra',
          few: '{0} akri',
        ),
        short: _f149,
      ),
      squareMile: ByStyle(
        long: PluralForms(
          other: '{0} kvadratnih milj',
          one: '{0} kvadratna milja',
          two: '{0} kvadratni milji',
          few: '{0} kvadratne milje',
        ),
        short: _f128,
      ),
    ),
    unitLists: ByStyle(
      long: ListPattern(
        two: '{0} in {1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0} in {1}',
      ),
    ),
    pluralRule: _plural28,
  ),
  'sq': CldrLocaleData(
    locale: 'sq',
    source: 'sq',
    region: 'AL',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'pas {0} sekondash',
            one: 'pas {0} sekonde',
          ),
          past: PluralForms(
            other: '{0} sekonda më parë',
            one: '{0} sekondë më parë',
          ),
          current: 'tani',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'pas {0} sek'),
          past: PluralForms(other: '{0} sek më parë'),
          current: 'tani',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'pas {0} minutash', one: 'pas {0} minute'),
          past: PluralForms(
            other: '{0} minuta më parë',
            one: '{0} minutë më parë',
          ),
          current: 'këtë minutë',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'pas {0} min'),
          past: PluralForms(other: '{0} min më parë'),
          current: 'këtë minutë',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'pas {0} orësh', one: 'pas {0} ore'),
          past: PluralForms(other: '{0} orë më parë'),
          current: 'këtë orë',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'pas {0} ditësh', one: 'pas {0} dite'),
          past: PluralForms(other: '{0} ditë më parë'),
          previous: 'dje',
          current: 'sot',
          next: 'nesër',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'pas {0} javësh', one: 'pas {0} jave'),
          past: PluralForms(other: '{0} javë më parë'),
          previous: 'javën e kaluar',
          current: 'këtë javë',
          next: 'javën e ardhshme',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'pas {0} muajsh', one: 'pas {0} muaji'),
          past: PluralForms(other: '{0} muaj më parë'),
          previous: 'muajin e kaluar',
          current: 'këtë muaj',
          next: 'muajin e ardhshëm',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'pas {0} tremujorësh',
            one: 'pas {0} tremujori',
          ),
          past: PluralForms(
            other: '{0} tremujorë më parë',
            one: '{0} tremujor më parë',
          ),
          previous: 'tremujorin e kaluar',
          current: 'këtë tremujor',
          next: 'tremujorin e ardhshëm',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: _f670,
          past: _f671,
          previous: 'vjet',
          current: 'sivjet',
          next: 'mot',
        ),
        short: RelativeUnit(
          future: _f670,
          past: _f671,
          previous: 'vitin e kaluar',
          current: 'këtë vit',
          next: 'vitin e ardhshëm',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} sekonda', one: '{0} sekondë'),
        short: _f204,
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} minuta', one: '{0} minutë'),
        short: _f0,
      ),
      hour: ByStyle(long: PluralForms(other: '{0} orë')),
      day: ByStyle(long: PluralForms(other: '{0} ditë')),
      week: ByStyle(long: PluralForms(other: '{0} javë')),
      month: ByStyle(long: PluralForms(other: '{0} muaj')),
      year: ByStyle(
        long: PluralForms(other: '{0} vjet', one: '{0} vit'),
      ),
      byte: ByStyle(long: _f210),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0} kilobajt'),
        short: _f7,
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0} megabajt'),
        short: _f9,
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} gigabajt'),
        short: _f11,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} terabajt'),
        short: _f13,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} petabajt'),
        short: _f15,
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} metra', one: '{0} metër'),
        short: _f18,
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} kilometra', one: '{0} kilometër'),
        short: _f20,
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} këmbë'),
        short: _f72,
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} milje'),
        short: _f122,
      ),
      gram: ByStyle(
        long: PluralForms(other: '{0} gramë', one: '{0} gram'),
        short: _f23,
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} kilogramë', one: '{0} kilogram'),
        short: _f25,
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} onsë', one: '{0} ons'),
        short: _f75,
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} paund'),
        short: _f77,
      ),
      celsius: ByStyle(
        long: PluralForms(other: '{0} gradë Celsius'),
        short: PluralForms(other: '{0} gradë C'),
        narrow: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} gradë Farenhait'),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} kilometra në orë',
          one: '{0} kilomentër në orë',
        ),
        short: PluralForms(other: '{0} km/orë'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} milje në orë'),
        short: _f148,
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} mililitra', one: '{0} mililitër'),
        short: _f82,
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} litra', one: '{0} litër'),
        short: _f242,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} metra kub', one: '{0} metër kub'),
        short: _f37,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(
          other: '{0} onsë të lëngshëm',
          one: '{0} ons i lëngshëm',
        ),
        short: _f46,
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0} gallonë', one: '{0} gallon'),
        short: _f154,
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} onsë të lëngshëm imperial',
          one: '{0} ons i lëngshëm imperial',
        ),
        short: _f47,
      ),
      gallonImperial: ByStyle(
        long: PluralForms(
          other: '{0} gallonë imperial',
          one: '{0} gallon imperial',
        ),
        short: _f48,
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} metra katrore', one: '{0} metër katror'),
        short: _f38,
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} hektarë', one: '{0} hektar'),
        short: _f39,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} kilometra katrore',
          one: '{0} kilometër katror',
        ),
        short: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} këmbë katrore', one: '{0} këmbë katror'),
        short: _f89,
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} akra', one: '{0} akër'),
        short: _f149,
      ),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} milje katrore', one: '{0} milje katror'),
        short: _f128,
      ),
    ),
    unitLists: _s260,
    pluralRule: _plural0,
  ),
  'sr': CldrLocaleData(
    locale: 'sr',
    source: 'sr',
    region: 'RS',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'за {0} секунди',
            one: 'за {0} секунду',
            few: 'за {0} секунде',
          ),
          past: PluralForms(
            other: 'пре {0} секунди',
            one: 'пре {0} секунде',
            few: 'пре {0} секунде',
          ),
          current: 'сада',
        ),
        short: RelativeUnit(
          future: _f575,
          past: PluralForms(other: 'пре {0} сек.'),
          current: 'сада',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'за {0} с.'),
          past: PluralForms(other: 'пре {0} с.'),
          current: 'сада',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'за {0} минута', one: 'за {0} минут'),
          past: PluralForms(other: 'пре {0} минута'),
          current: 'овог минута',
        ),
        short: RelativeUnit(
          future: _f576,
          past: PluralForms(other: 'пре {0} мин.'),
          current: 'овог минута',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'за {0} сати',
            one: 'за {0} сат',
            few: 'за {0} сата',
          ),
          past: PluralForms(
            other: 'пре {0} сати',
            one: 'пре {0} сата',
            few: 'пре {0} сата',
          ),
          current: 'овог сата',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'за {0} ч.'),
          past: PluralForms(other: 'пре {0} ч.'),
          current: 'овог сата',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'за {0} дана', one: 'за {0} дан'),
          past: PluralForms(other: 'пре {0} дана'),
          beforePrevious: 'прекјуче',
          previous: 'јуче',
          current: 'данас',
          next: 'сутра',
          afterNext: 'прекосутра',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'за {0} д.'),
          past: PluralForms(other: 'пре {0} д.'),
          beforePrevious: 'прекјуче',
          previous: 'јуче',
          current: 'данас',
          next: 'сутра',
          afterNext: 'прекосутра',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'за {0} недеља',
            one: 'за {0} недељу',
            few: 'за {0} недеље',
          ),
          past: PluralForms(
            other: 'пре {0} недеља',
            one: 'пре {0} недеље',
            few: 'пре {0} недеље',
          ),
          previous: 'прошле недеље',
          current: 'ове недеље',
          next: 'следеће недеље',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'за {0} нед.'),
          past: PluralForms(other: 'пре {0} нед.'),
          previous: 'прошле нед.',
          current: 'ове нед.',
          next: 'следеће нед.',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'за {0} н.'),
          past: PluralForms(other: 'пре {0} н.'),
          previous: 'прошле н.',
          current: 'ове н.',
          next: 'следеће н.',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'за {0} месеци',
            one: 'за {0} месец',
            few: 'за {0} месеца',
          ),
          past: PluralForms(
            other: 'пре {0} месеци',
            one: 'пре {0} месеца',
            few: 'пре {0} месеца',
          ),
          previous: 'прошлог месеца',
          current: 'овог месеца',
          next: 'следећег месеца',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'за {0} мес.'),
          past: PluralForms(other: 'пре {0} мес.'),
          previous: 'прошлог мес.',
          current: 'овог мес.',
          next: 'следећег мес.',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'за {0} м.'),
          past: PluralForms(other: 'пре {0} м.'),
          previous: 'прошлог мес.',
          current: 'овог мес.',
          next: 'следећег мес.',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'за {0} квартала', one: 'за {0} квартал'),
          past: PluralForms(other: 'пре {0} квартала'),
          previous: 'прошлог квартала',
          current: 'овог квартала',
          next: 'следећег квартала',
        ),
        short: RelativeUnit(
          future: _f672,
          past: PluralForms(other: 'пре {0} кв.'),
          previous: 'прошлог квартала',
          current: 'овог квартала',
          next: 'следећег квартала',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'за {0} година',
            one: 'за {0} годину',
            few: 'за {0} године',
          ),
          past: PluralForms(
            other: 'пре {0} година',
            one: 'пре {0} године',
            few: 'пре {0} године',
          ),
          previous: 'прошле године',
          current: 'ове године',
          next: 'следеће године',
        ),
        short: RelativeUnit(
          future: _f577,
          past: PluralForms(other: 'пре {0} год.'),
          previous: 'прошле год.',
          current: 'ове год.',
          next: 'следеће год.',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'за {0} г.'),
          past: PluralForms(other: 'пре {0} г.'),
          previous: 'прошле г.',
          current: 'ове г.',
          next: 'следеће г.',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(
          other: '{0} секунди',
          one: '{0} секунда',
          few: '{0} секунде',
        ),
        short: _f115,
        narrow: _f93,
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} минута', one: '{0} минут'),
        short: _f117,
        narrow: _f101,
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} сати', one: '{0} сат', few: '{0} сата'),
        narrow: _f119,
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} дана', one: '{0} дан'),
        narrow: _f120,
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} недеља', few: '{0} недеље'),
        short: _f654,
        narrow: PluralForms(other: '{0} н'),
      ),
      month: ByStyle(
        long: PluralForms(
          other: '{0} месеци',
          one: '{0} месец',
          few: '{0} месеца',
        ),
        short: _f95,
        narrow: _f101,
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} година', few: '{0} године'),
        short: PluralForms(other: '{0} год.', one: '{0} год'),
        narrow: _f104,
      ),
      byte: ByStyle(
        long: PluralForms(
          other: '{0} бајтова',
          one: '{0} бајт',
          few: '{0} бајта',
        ),
        short: _f6,
      ),
      kilobyte: ByStyle(
        long: PluralForms(
          other: '{0} килобајтова',
          one: '{0} килобајт',
          few: '{0} килобајта',
        ),
        short: _f7,
      ),
      megabyte: ByStyle(
        long: PluralForms(
          other: '{0} мегабајтова',
          one: '{0} мегабајт',
          few: '{0} мегабајта',
        ),
        short: _f9,
      ),
      gigabyte: ByStyle(
        long: PluralForms(
          other: '{0} гигабајтова',
          one: '{0} гигабајт',
          few: '{0} гигабајта',
        ),
        short: _f11,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} терабајта', one: '{0} терабајт'),
        short: _f13,
      ),
      petabyte: ByStyle(
        long: PluralForms(
          other: '{0} петабајтова',
          one: '{0} петабајт',
          few: '{0} петабајта',
        ),
        short: _f15,
      ),
      meter: ByStyle(
        long: PluralForms(
          other: '{0} метара',
          one: '{0} метар',
          few: '{0} метра',
        ),
        short: _f18,
      ),
      kilometer: ByStyle(
        long: PluralForms(
          other: '{0} километара',
          one: '{0} километар',
          few: '{0} километра',
        ),
        short: _f20,
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} стопа', few: '{0} стопе'),
        short: _f72,
      ),
      mile: ByStyle(long: _f673, short: _f122, narrow: _f673),
      gram: _s27,
      kilogram: _s28,
      ounce: ByStyle(long: _f674, short: _f75, narrow: _f674),
      pound: ByStyle(
        long: PluralForms(
          other: '{0} фунти',
          one: '{0} фунта',
          few: '{0} фунте',
        ),
        short: _f77,
      ),
      celsius: ByStyle(
        long: PluralForms(
          other: '{0} степени Целзијуса',
          one: '{0} степен Целзијуса',
          few: '{0} степена Целзијуса',
        ),
        short: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} степени Фаренхајта',
          one: '{0} степен Фаренхајта',
          few: '{0} степена Фаренхајта',
        ),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} километара на сат',
          one: '{0} километар на сат',
          few: '{0} километра на сат',
        ),
        short: _f31,
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} миља на сат', few: '{0} миље на сат'),
        short: _f148,
      ),
      milliliter: ByStyle(
        long: PluralForms(
          other: '{0} милилитара',
          one: '{0} милилитар',
          few: '{0} милилитра',
        ),
        short: _f82,
      ),
      liter: ByStyle(
        long: PluralForms(
          other: '{0} литара',
          one: '{0} литар',
          few: '{0} литра',
        ),
        short: _f36,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(
          other: '{0} кубних метара',
          one: '{0} кубни метар',
          few: '{0} кубна метра',
        ),
        short: _f37,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(
          other: '{0} унци течности',
          one: '{0} унца течности',
          few: '{0} унце течности',
        ),
        short: _f46,
      ),
      gallon: ByStyle(long: _f125, short: _f154),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} империјских унци течности',
          one: '{0} империјска унца течности',
          few: '{0} империјске унце течности',
        ),
        short: _f47,
        narrow: _f394,
      ),
      gallonImperial: ByStyle(long: _f127, short: _f48, narrow: _f675),
      squareMeter: ByStyle(
        long: PluralForms(
          other: '{0} квадратних метара',
          one: '{0} квадратни метар',
          few: '{0} квадратна метра',
        ),
        short: _f38,
      ),
      hectare: _s29,
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} квадратних километара',
          one: '{0} квадратни километар',
          few: '{0} квадратна километра',
        ),
        short: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(
          other: '{0} квадратних стопа',
          one: '{0} квадратна стопа',
          few: '{0} квадратне стопе',
        ),
        short: _f89,
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} акера', one: '{0} акер'),
        short: _f149,
      ),
      squareMile: ByStyle(
        long: PluralForms(
          other: '{0} квадратних миља',
          one: '{0} квадратна миља',
          few: '{0} квадратне миље',
        ),
        short: _f128,
      ),
    ),
    unitLists: _s314,
    pluralRule: _plural6,
  ),
  'sr_Latn': CldrLocaleData(
    locale: 'sr_Latn',
    source: 'sr-Latn',
    region: 'RS',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: _f190,
          past: PluralForms(
            other: 'pre {0} sekundi',
            one: 'pre {0} sekunde',
            few: 'pre {0} sekunde',
          ),
          current: 'sada',
        ),
        short: RelativeUnit(
          future: _f192,
          past: PluralForms(other: 'pre {0} sek.'),
          current: 'sada',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'za {0} s.'),
          past: PluralForms(other: 'pre {0} s.'),
          current: 'sada',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'za {0} minuta', one: 'za {0} minut'),
          past: PluralForms(other: 'pre {0} minuta'),
          current: 'ovog minuta',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'za {0} min.'),
          past: PluralForms(other: 'pre {0} min.'),
          current: 'ovog minuta',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: _f194,
          past: PluralForms(
            other: 'pre {0} sati',
            one: 'pre {0} sata',
            few: 'pre {0} sata',
          ),
          current: 'ovog sata',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'za {0} č.'),
          past: PluralForms(other: 'pre {0} č.'),
          current: 'ovog sata',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: _f195,
          past: PluralForms(other: 'pre {0} dana'),
          beforePrevious: 'prekjuče',
          previous: 'juče',
          current: 'danas',
          next: 'sutra',
          afterNext: 'prekosutra',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'za {0} d.'),
          past: PluralForms(other: 'pre {0} d.'),
          beforePrevious: 'prekjuče',
          previous: 'juče',
          current: 'danas',
          next: 'sutra',
          afterNext: 'prekosutra',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'za {0} nedelja',
            one: 'za {0} nedelju',
            few: 'za {0} nedelje',
          ),
          past: PluralForms(
            other: 'pre {0} nedelja',
            one: 'pre {0} nedelje',
            few: 'pre {0} nedelje',
          ),
          previous: 'prošle nedelje',
          current: 'ove nedelje',
          next: 'sledeće nedelje',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'za {0} ned.'),
          past: PluralForms(other: 'pre {0} ned.'),
          previous: 'prošle ned.',
          current: 'ove ned.',
          next: 'sledeće ned.',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'za {0} n.'),
          past: PluralForms(other: 'pre {0} n.'),
          previous: 'prošle n.',
          current: 'ove n.',
          next: 'sledeće n.',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'za {0} meseci',
            one: 'za {0} mesec',
            few: 'za {0} meseca',
          ),
          past: PluralForms(
            other: 'pre {0} meseci',
            one: 'pre {0} meseca',
            few: 'pre {0} meseca',
          ),
          previous: 'prošlog meseca',
          current: 'ovog meseca',
          next: 'sledećeg meseca',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'za {0} mes.'),
          past: PluralForms(other: 'pre {0} mes.'),
          previous: 'prošlog mes.',
          current: 'ovog mes.',
          next: 'sledećeg mes.',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'za {0} m.'),
          past: PluralForms(other: 'pre {0} m.'),
          previous: 'prošlog mes.',
          current: 'ovog mes.',
          next: 'sledećeg mes.',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: _f196,
          past: PluralForms(other: 'pre {0} kvartala'),
          previous: 'prošlog kvartala',
          current: 'ovog kvartala',
          next: 'sledećeg kvartala',
        ),
        short: RelativeUnit(
          future: _f197,
          past: PluralForms(other: 'pre {0} kv.'),
          previous: 'prošlog kvartala',
          current: 'ovog kvartala',
          next: 'sledećeg kvartala',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: _f199,
          past: PluralForms(
            other: 'pre {0} godina',
            one: 'pre {0} godine',
            few: 'pre {0} godine',
          ),
          previous: 'prošle godine',
          current: 'ove godine',
          next: 'sledeće godine',
        ),
        short: RelativeUnit(
          future: _f200,
          past: PluralForms(other: 'pre {0} god.'),
          previous: 'prošle god.',
          current: 'ove god.',
          next: 'sledeće god.',
        ),
        narrow: RelativeUnit(
          future: _f201,
          past: PluralForms(other: 'pre {0} g.'),
          previous: 'prošle g.',
          current: 'ove g.',
          next: 'sledeće g.',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(long: _f203, short: _f382, narrow: _f141),
      minute: ByStyle(
        long: PluralForms(other: '{0} minuta', one: '{0} minut'),
        short: _f142,
        narrow: _f18,
      ),
      hour: ByStyle(
        long: _f206,
        narrow: PluralForms(other: '{0} č'),
      ),
      day: ByStyle(long: _f207, narrow: _f144),
      week: ByStyle(
        long: PluralForms(other: '{0} nedelja', few: '{0} nedelje'),
        short: _f574,
        narrow: _f384,
      ),
      month: ByStyle(
        long: PluralForms(
          other: '{0} meseci',
          one: '{0} mesec',
          few: '{0} meseca',
        ),
        short: _f665,
        narrow: _f18,
      ),
      year: ByStyle(
        long: _f208,
        short: PluralForms(other: '{0} god.', one: '{0} god'),
        narrow: _f23,
      ),
      byte: ByStyle(long: _f209, short: _f6),
      kilobyte: ByStyle(
        long: PluralForms(
          other: '{0} kilobajtova',
          one: '{0} kilobajt',
          few: '{0} kilobajta',
        ),
        short: _f7,
      ),
      megabyte: ByStyle(
        long: PluralForms(
          other: '{0} megabajtova',
          one: '{0} megabajt',
          few: '{0} megabajta',
        ),
        short: _f9,
      ),
      gigabyte: ByStyle(
        long: PluralForms(
          other: '{0} gigabajtova',
          one: '{0} gigabajt',
          few: '{0} gigabajta',
        ),
        short: _f11,
      ),
      terabyte: _s81,
      petabyte: ByStyle(
        long: PluralForms(
          other: '{0} petabajtova',
          one: '{0} petabajt',
          few: '{0} petabajta',
        ),
        short: _f15,
      ),
      meter: _s83,
      kilometer: _s84,
      foot: _s85,
      mile: ByStyle(long: _f212, short: _f122, narrow: _f212),
      gram: _s87,
      kilogram: _s88,
      ounce: ByStyle(long: _f213, short: _f75, narrow: _f213),
      pound: _s272,
      celsius: ByStyle(long: _f215, short: _f78),
      fahrenheit: ByStyle(long: _f216, short: _f79),
      kilometerPerHour: _s90,
      milePerHour: _s91,
      milliliter: ByStyle(long: _f217, short: _f82),
      liter: ByStyle(long: _f218, short: _f36),
      cubicMeter: _s93,
      fluidOunce: ByStyle(
        long: PluralForms(
          other: '{0} unci tečnosti',
          one: '{0} unca tečnosti',
          few: '{0} unce tečnosti',
        ),
        short: _f46,
      ),
      gallon: _s94,
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} imperijskih unci tečnosti',
          one: '{0} imperijska unca tečnosti',
          few: '{0} imperijske unce tečnosti',
        ),
        short: _f47,
        narrow: _f394,
      ),
      gallonImperial: ByStyle(long: _f481, short: _f48, narrow: _f675),
      squareMeter: _s95,
      hectare: _s96,
      squareKilometer: _s97,
      squareFoot: _s98,
      acre: ByStyle(
        long: PluralForms(other: '{0} akera', one: '{0} aker'),
        short: _f149,
      ),
      squareMile: _s99,
    ),
    unitLists: _s100,
    pluralRule: _plural6,
  ),
  'sv': CldrLocaleData(
    locale: 'sv',
    source: 'sv',
    region: 'SE',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: _f257,
          past: PluralForms(
            other: 'för {0} sekunder sedan',
            one: 'för {0} sekund sedan',
          ),
          current: 'nu',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'om {0} sek', one: 'om\u{A0}{0} sek'),
          past: PluralForms(other: 'för {0} s sen'),
          current: 'nu',
        ),
        narrow: RelativeUnit(
          future: _f129,
          past: PluralForms(other: '−{0} s'),
          current: 'nu',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'om {0} minuter', one: 'om {0} minut'),
          past: PluralForms(
            other: 'för {0} minuter sedan',
            one: 'för {0} minut sedan',
          ),
          current: 'denna minut',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'om\u{A0}{0} min'),
          past: PluralForms(other: 'för {0} min sen'),
          current: 'denna minut',
        ),
        narrow: RelativeUnit(
          future: _f131,
          past: PluralForms(other: '−{0} min'),
          current: 'denna minut',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'om {0} timmar', one: 'om {0} timme'),
          past: PluralForms(
            other: 'för {0} timmar sedan',
            one: 'för {0} timme sedan',
          ),
          current: 'denna timme',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'om {0} tim'),
          past: PluralForms(other: 'för {0} tim sedan'),
          current: 'denna timme',
        ),
        narrow: RelativeUnit(
          future: _f133,
          past: PluralForms(other: '−{0} h'),
          current: 'denna timme',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'om {0} dagar', one: 'om {0} dag'),
          past: PluralForms(
            other: 'för {0} dagar sedan',
            one: 'för {0} dag sedan',
          ),
          beforePrevious: 'i förrgår',
          previous: 'i går',
          current: 'i dag',
          next: 'i morgon',
          afterNext: 'i övermorgon',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'om {0} d'),
          past: PluralForms(
            other: 'för\u{A0}{0}\u{A0}d sedan',
            one: 'för {0} d sedan',
          ),
          beforePrevious: 'i förrgår',
          previous: 'i går',
          current: 'i dag',
          next: 'i morgon',
          afterNext: 'i övermorgon',
        ),
        narrow: RelativeUnit(
          future: _f135,
          past: PluralForms(other: '−{0} d'),
          beforePrevious: 'i förrgår',
          previous: 'igår',
          current: 'idag',
          next: 'imorgon',
          afterNext: 'i övermorgon',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'om {0} veckor', one: 'om {0} vecka'),
          past: PluralForms(
            other: 'för {0} veckor sedan',
            one: 'för {0} vecka sedan',
          ),
          previous: 'förra veckan',
          current: 'denna vecka',
          next: 'nästa vecka',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'om {0} v.'),
          past: PluralForms(other: 'för {0} v. sedan'),
          previous: 'förra v.',
          current: 'denna v.',
          next: 'nästa v.',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} v.'),
          past: PluralForms(other: '−{0} v'),
          previous: 'förra v.',
          current: 'denna v.',
          next: 'nästa v.',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'om {0} månader', one: 'om {0} månad'),
          past: PluralForms(
            other: 'för {0} månader sedan',
            one: 'för {0} månad sedan',
          ),
          previous: 'förra månaden',
          current: 'den här månaden',
          next: 'nästa månad',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'om {0} mån.'),
          past: PluralForms(other: 'för {0} mån. sen'),
          previous: 'förra mån.',
          current: 'denna mån.',
          next: 'nästa mån.',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0} mån.'),
          past: PluralForms(other: '−{0} mån'),
          previous: 'förra mån.',
          current: 'denna mån.',
          next: 'nästa mån.',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'om {0} kvartal'),
          past: PluralForms(other: 'för {0} kvartal sedan'),
          previous: 'förra kvartalet',
          current: 'detta kvartal',
          next: 'nästa kvartal',
        ),
        short: RelativeUnit(
          future: _f609,
          past: PluralForms(other: 'för {0} kv. sen'),
          previous: 'förra kv.',
          current: 'detta kv.',
          next: 'nästa kv.',
        ),
        narrow: RelativeUnit(
          future: _f610,
          past: PluralForms(other: '−{0} kv'),
          previous: 'förra kv.',
          current: 'detta kv.',
          next: 'nästa kv.',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: _f267,
          past: PluralForms(other: 'för {0} år sedan'),
          previous: 'förra året',
          current: 'i år',
          next: 'nästa år',
        ),
        short: RelativeUnit(
          future: _f267,
          past: PluralForms(other: 'för {0} år sen'),
          previous: 'förra året',
          current: 'i år',
          next: 'nästa år',
        ),
        narrow: RelativeUnit(
          future: _f611,
          past: PluralForms(other: '−{0} år'),
          previous: 'förra året',
          current: 'i år',
          next: 'nästa år',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(long: _f269, short: _f141, narrow: _f158),
      minute: ByStyle(
        long: PluralForms(other: '{0} minuter', one: '{0} minut'),
        short: _f142,
        narrow: _f163,
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} timmar', one: '{0} timme'),
        short: PluralForms(other: '{0} tim'),
        narrow: _f160,
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} dygn'),
        short: _f144,
        narrow: _f161,
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} veckor', one: '{0} vecka'),
        short: _f397,
        narrow: _f398,
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} månader', one: '{0} månad'),
        short: PluralForms(other: '{0} mån'),
        narrow: _f163,
      ),
      year: _s317,
      byte: _s318,
      kilobyte: _s285,
      megabyte: _s286,
      gigabyte: _s287,
      terabyte: _s288,
      petabyte: _s289,
      meter: _s319,
      kilometer: _s320,
      foot: ByStyle(
        long: _f612,
        narrow: PluralForms(other: '{0}fot'),
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} mile'),
        short: _f122,
        narrow: _f171,
      ),
      gram: _s321,
      kilogram: _s322,
      ounce: ByStyle(
        long: PluralForms(other: '{0} uns'),
        narrow: PluralForms(other: '{0}uns'),
      ),
      pound: ByStyle(long: _f277, narrow: _f175),
      celsius: ByStyle(
        long: PluralForms(other: '{0} grader Celsius', one: '{0} grad Celsius'),
        short: _f27,
        narrow: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} grader Fahrenheit',
          one: '{0} grad Fahrenheit',
        ),
        short: _f28,
        narrow: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} kilometer per timme'),
        short: _f31,
        narrow: _f176,
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} mile per timme'),
        short: _f148,
        narrow: _f177,
      ),
      milliliter: _s323,
      liter: _s324,
      cubicMeter: _s110,
      fluidOunce: _s176,
      gallon: ByStyle(long: _f491, short: _f154, narrow: _f182),
      fluidOunceImperial: _s111,
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} br. gallon'),
        short: _f399,
        narrow: _f400,
      ),
      squareMeter: _s112,
      hectare: _s113,
      squareKilometer: _s114,
      squareFoot: ByStyle(
        long: _f613,
        short: PluralForms(other: '{0} kv.fot'),
        narrow: _f614,
      ),
      acre: ByStyle(
        long: PluralForms(
          other: '{0} engelska tunnland',
          one: '{0} engelskt tunnland',
        ),
        short: _f149,
        narrow: _f43,
      ),
      squareMile: ByStyle(
        long: _f615,
        short: PluralForms(other: '{0} kv.mile'),
        narrow: _f189,
      ),
    ),
    unitLists: _s7,
    pluralRule: _plural11,
  ),
  'sw': CldrLocaleData(
    locale: 'sw',
    source: 'sw',
    region: 'TZ',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'baada ya sekunde {0}'),
          past: PluralForms(
            other: 'Sekunde {0} zilizopita',
            one: 'Sekunde {0} iliyopita',
          ),
          current: 'sasa hivi',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'baada ya dakika {0}'),
          past: PluralForms(
            other: 'dakika {0} zilizopita',
            one: 'dakika {0} iliyopita',
          ),
          current: 'dakika hii',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: _f676,
          past: PluralForms(
            other: 'saa {0} zilizopita',
            one: 'saa {0} iliyopita',
          ),
          current: 'saa hii',
        ),
        narrow: RelativeUnit(
          future: _f676,
          past: PluralForms(
            other: 'Saa {0} zilizopita',
            one: 'Saa {0} iliyopita',
          ),
          current: 'saa hii',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'baada ya siku {0}'),
          past: PluralForms(
            other: 'siku {0} zilizopita',
            one: 'siku {0} iliyopita',
          ),
          beforePrevious: 'juzi',
          previous: 'jana',
          current: 'leo',
          next: 'kesho',
          afterNext: 'kesho kutwa',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'baada ya wiki {0}'),
          past: PluralForms(
            other: 'wiki {0} zilizopita',
            one: 'wiki {0} iliyopita',
          ),
          previous: 'wiki iliyopita',
          current: 'wiki hii',
          next: 'wiki ijayo',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'baada ya miezi {0}',
            one: 'baada ya mwezi {0}',
          ),
          past: PluralForms(
            other: 'miezi {0} iliyopita',
            one: 'mwezi {0} uliopita',
          ),
          previous: 'mwezi uliopita',
          current: 'mwezi huu',
          next: 'mwezi ujao',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'baada ya robo {0}'),
          past: PluralForms(
            other: 'robo {0} zilizopita',
            one: 'robo {0} iliyopita',
          ),
          previous: 'robo ya mwaka iliyopita',
          current: 'robo hii ya mwaka',
          next: 'robo ya mwaka inayofuata',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'baada ya miaka {0}',
            one: 'baada ya mwaka {0}',
          ),
          past: PluralForms(
            other: 'miaka {0} iliyopita',
            one: 'mwaka {0} uliopita',
          ),
          previous: 'mwaka uliopita',
          current: 'mwaka huu',
          next: 'mwaka ujao',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: 'sekunde {0}'),
        narrow: PluralForms(other: 'sek {0}'),
      ),
      minute: ByStyle(
        long: PluralForms(other: 'dakika {0}'),
        narrow: PluralForms(other: 'dak {0}'),
      ),
      hour: ByStyle(long: PluralForms(other: 'saa {0}')),
      day: ByStyle(long: PluralForms(other: 'siku {0}')),
      week: ByStyle(long: PluralForms(other: 'wiki {0}')),
      month: ByStyle(
        long: PluralForms(other: 'miezi {0}', one: 'mwezi {0}'),
      ),
      year: ByStyle(
        long: PluralForms(other: 'miaka {0}', one: 'mwaka {0}'),
      ),
      byte: ByStyle(long: PluralForms(other: 'baiti {0}')),
      kilobyte: ByStyle(long: PluralForms(other: 'kilobaiti {0}')),
      megabyte: ByStyle(
        long: PluralForms(other: 'megabaiti {0}'),
        short: PluralForms(other: 'MB {0}'),
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: 'gigabaiti {0}'),
        short: PluralForms(other: 'GB {0}'),
      ),
      terabyte: ByStyle(long: PluralForms(other: 'terabaiti {0}')),
      petabyte: ByStyle(
        long: PluralForms(other: 'petabaiti {0}'),
        short: PluralForms(other: 'PB {0}'),
      ),
      meter: ByStyle(long: PluralForms(other: 'mita {0}')),
      kilometer: ByStyle(
        long: PluralForms(other: 'kilomita {0}'),
        short: PluralForms(other: 'km {0}'),
      ),
      foot: ByStyle(long: PluralForms(other: 'futi {0}')),
      mile: ByStyle(long: PluralForms(other: 'maili {0}')),
      gram: ByStyle(long: PluralForms(other: 'gramu {0}')),
      kilogram: ByStyle(
        long: PluralForms(other: 'kilogramu {0}'),
        short: PluralForms(other: 'kg {0}'),
      ),
      ounce: ByStyle(
        long: PluralForms(other: 'aunsi {0}'),
        narrow: PluralForms(other: 'Aunsi {0}'),
      ),
      pound: ByStyle(
        long: PluralForms(other: 'ratili {0}'),
        narrow: PluralForms(other: 'Ratili {0}'),
      ),
      celsius: ByStyle(
        long: PluralForms(other: 'nyuzi {0}'),
        short: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: 'nyuzi za farenheiti {0}'),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: 'kilomita {0} kwa saa'),
        short: PluralForms(other: 'km {0}/saa'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: 'maili {0} kwa saa'),
        short: PluralForms(other: 'mph {0}'),
        narrow: PluralForms(other: 'mi {0}/saa'),
      ),
      milliliter: ByStyle(long: PluralForms(other: 'mililita {0}')),
      liter: ByStyle(long: PluralForms(other: 'lita {0}')),
      cubicMeter: ByStyle(
        long: PluralForms(other: 'mita {0} za ujazo', one: 'mita {0} ya ujazo'),
        short: PluralForms(other: 'mita {0} za ujazo', one: 'm³ {0}'),
      ),
      fluidOunce: ByStyle(
        long: PluralForms(
          other: 'aunsi {0} za ujazo',
          one: 'aunsi {0} ya ujazo',
        ),
        short: PluralForms(other: 'fl oz {0}'),
      ),
      gallon: ByStyle(long: PluralForms(other: 'galoni {0}')),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: 'aunsi {0} za ujazo za Uingereza',
          one: 'aunsi {0} ya ujazo ya Uingereza',
        ),
        short: PluralForms(other: 'fl oz Imp. {0}'),
      ),
      gallonImperial: ByStyle(long: PluralForms(other: 'gal Imp. {0}')),
      squareMeter: ByStyle(
        long: PluralForms(other: 'mita {0} za mraba', one: 'mita {0} ya mraba'),
        short: PluralForms(other: 'm² {0}'),
      ),
      hectare: ByStyle(
        long: PluralForms(other: 'hekta {0}'),
        narrow: PluralForms(other: 'ha {0}'),
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: 'kilomita {0} za mraba',
          one: 'kilomita {0} ya mraba',
        ),
        short: PluralForms(other: 'km² {0}'),
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: 'futi {0} za mraba', one: 'futi {0} ya mraba'),
        short: PluralForms(other: 'ft² {0}'),
      ),
      acre: ByStyle(
        long: PluralForms(other: 'ekari {0}'),
        narrow: PluralForms(other: 'Ekari {0}'),
      ),
      squareMile: ByStyle(
        long: PluralForms(
          other: 'maili {0} za mraba',
          one: 'maili {0} ya mraba',
        ),
        short: PluralForms(other: 'sq mi {0}'),
        narrow: PluralForms(other: 'mi² {0}'),
      ),
    ),
    unitLists: ByStyle(
      long: ListPattern(
        two: '{0} na {1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0} na {1}',
      ),
    ),
    pluralRule: _plural11,
  ),
  'ta': CldrLocaleData(
    locale: 'ta',
    source: 'ta',
    region: 'IN',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: _f677,
          past: PluralForms(
            other: '{0} விநாடிகளுக்கு முன்',
            one: '{0} விநாடிக்கு முன்',
          ),
          current: 'இப்போது',
        ),
        short: RelativeUnit(future: _f677, past: _f678, current: 'இப்போது'),
        narrow: RelativeUnit(future: _f679, past: _f678, current: 'இப்போது'),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: '{0} நிமிடங்களில்',
            one: '{0} நிமிடத்தில்',
          ),
          past: PluralForms(
            other: '{0} நிமிடங்களுக்கு முன்',
            one: '{0} நிமிடத்திற்கு முன்',
          ),
          current: 'இந்த ஒரு நிமிடத்தில்',
        ),
        short: RelativeUnit(
          future: _f680,
          past: PluralForms(other: '{0} நிமி. முன்'),
          current: 'இந்த ஒரு நிமிடத்தில்',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} நி.'),
          past: PluralForms(other: '{0} நி. முன்'),
          current: 'இந்த ஒரு நிமிடத்தில்',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: _f681,
          past: PluralForms(other: '{0} மணிநேரம் முன்'),
          current: 'இந்த ஒரு மணிநேரத்தில்',
        ),
        short: RelativeUnit(
          future: _f681,
          past: _f682,
          current: 'இந்த ஒரு மணிநேரத்தில்',
        ),
        narrow: RelativeUnit(
          future: _f683,
          past: _f682,
          current: 'இந்த ஒரு மணிநேரத்தில்',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} நாட்களில்', one: '{0} நாளில்'),
          past: PluralForms(
            other: '{0} நாட்களுக்கு முன்',
            one: '{0} நாளுக்கு முன்',
          ),
          beforePrevious: 'நேற்று முன்தினம்',
          previous: 'நேற்று',
          current: 'இன்று',
          next: 'நாளை',
          afterNext: 'நாளை மறுநாள்',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} நா.'),
          past: PluralForms(other: '{0} நா. முன்'),
          beforePrevious: 'நேற்று முன்தினம்',
          previous: 'நேற்று',
          current: 'இன்று',
          next: 'நாளை',
          afterNext: 'நாளை மறுநாள்',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} வாரங்களில்', one: '{0} வாரத்தில்'),
          past: PluralForms(
            other: '{0} வாரங்களுக்கு முன்',
            one: '{0} வாரத்திற்கு முன்',
          ),
          previous: 'கடந்த வாரம்',
          current: 'இந்த வாரம்',
          next: 'அடுத்த வாரம்',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} வார.'),
          past: PluralForms(other: '{0} வார. முன்'),
          previous: 'கடந்த வாரம்',
          current: 'இந்த வாரம்',
          next: 'அடுத்த வாரம்',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} வா.'),
          past: PluralForms(other: '{0} வா. முன்'),
          previous: 'கடந்த வாரம்',
          current: 'இந்த வாரம்',
          next: 'அடுத்த வாரம்',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} மாதங்களில்', one: '{0} மாதத்தில்'),
          past: PluralForms(
            other: '{0} மாதங்களுக்கு முன்',
            one: '{0} மாதத்துக்கு முன்',
          ),
          previous: 'கடந்த மாதம்',
          current: 'இந்த மாதம்',
          next: 'அடுத்த மாதம்',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} மாத.'),
          past: PluralForms(other: '{0} மாத. முன்'),
          previous: 'கடந்த மாதம்',
          current: 'இந்த மாதம்',
          next: 'அடுத்த மாதம்',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} மா.'),
          past: PluralForms(other: '{0} மா. முன்'),
          previous: 'கடந்த மாதம்',
          current: 'இந்த மாதம்',
          next: 'அடுத்த மாதம்',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: _f684,
          past: PluralForms(
            other: '{0} காலாண்டுகளுக்கு முன்',
            one: '{0} காலாண்டுக்கு முன்',
          ),
          previous: 'கடந்த காலாண்டு',
          current: 'இந்த காலாண்டு',
          next: 'அடுத்த காலாண்டு',
        ),
        short: RelativeUnit(
          future: _f684,
          past: _f685,
          previous: 'இறுதி காலாண்டு',
          current: 'இந்த காலாண்டு',
          next: 'அடுத்த காலாண்டு',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} கா.'),
          past: _f685,
          previous: 'இறுதி காலாண்டு',
          current: 'இந்த காலாண்டு',
          next: 'அடுத்த காலாண்டு',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} ஆண்டுகளில்', one: '{0} ஆண்டில்'),
          past: PluralForms(
            other: '{0} ஆண்டுகளுக்கு முன்',
            one: '{0} ஆண்டிற்கு முன்',
          ),
          previous: 'கடந்த ஆண்டு',
          current: 'இந்த ஆண்டு',
          next: 'அடுத்த ஆண்டு',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} ஆ.'),
          past: PluralForms(other: '{0} ஆ. முன்'),
          previous: 'கடந்த ஆண்டு',
          current: 'இந்த ஆண்டு',
          next: 'அடுத்த ஆண்டு',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} விநாடிகள்', one: '{0} விநாடி'),
        short: PluralForms(other: '{0} விநாடி'),
        narrow: _f679,
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} நிமிடங்கள்', one: '{0} நிமிடம்'),
        short: _f680,
        narrow: PluralForms(other: '{0}நி.'),
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} மணிநேரம்'),
        short: _f683,
        narrow: PluralForms(other: '{0}ம.'),
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} நாட்கள்', one: '{0} நாள்'),
        narrow: PluralForms(other: '{0} நா'),
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} வாரங்கள்', one: '{0} வாரம்'),
        short: PluralForms(other: '{0} வார.', one: '{0} வாரம்'),
        narrow: PluralForms(other: '{0} வா'),
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} மாதங்கள்', one: '{0} மாதம்'),
        short: PluralForms(other: '{0} மாத.', one: '{0} மாதம்'),
        narrow: PluralForms(other: '{0} மா'),
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} ஆண்டுகள்', one: '{0} ஆண்டு'),
        short: PluralForms(other: '{0} ஆண்டு.', one: '{0} ஆண்டு'),
        narrow: PluralForms(other: '{0} ஆ'),
      ),
      byte: ByStyle(
        long: PluralForms(other: '{0} பைட்கள்', one: '{0} பைட்'),
        short: PluralForms(other: '{0} பைட்'),
        narrow: _f239,
      ),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0} கிலோபைட்கள்', one: '{0} கிலோபைட்'),
        short: _f7,
        narrow: _f8,
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0} மெகாபைட்கள்', one: '{0} மெகாபைட்'),
        short: _f9,
        narrow: _f10,
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} கிகாபைட்கள்', one: '{0} கிகாபைட்'),
        short: _f11,
        narrow: _f12,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} டெராபைட்கள்', one: '{0} டெராபைட்'),
        short: _f13,
        narrow: _f14,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} பெடாபைட்கள்', one: '{0} பெடாபைட்'),
        short: _f15,
        narrow: _f16,
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} மீட்டர்கள்', one: '{0} மீட்டர்'),
        short: _f18,
        narrow: _f163,
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} கிலோமீட்டர்கள்', one: '{0} கிலோமீட்டர்'),
        short: _f20,
        narrow: _f375,
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} அடி'),
        narrow: _f170,
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} மைல்கள்', one: '{0} மைல்'),
        short: _f122,
      ),
      gram: ByStyle(
        long: PluralForms(other: '{0} கிராம்கள்', one: '{0} கிராம்'),
        short: _f23,
        narrow: _f172,
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} கிலோகிராம்கள்', one: '{0} கிலோகிராம்'),
        short: _f25,
        narrow: _f173,
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} அவுன்ஸ்கள்', one: '{0} அவுன்ஸ்'),
        short: _f75,
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} பவுண்டுகள்', one: '{0} பவுண்டு'),
        short: _f77,
      ),
      celsius: ByStyle(
        long: PluralForms(other: '{0} டிகிரி செல்சியஸ்'),
        short: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} டிகிரி ஃபாரன்ஹீட்'),
        short: _f79,
        narrow: _f29,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} கிலோமீட்டர்கள்/மணிநேரம்',
          one: '{0} கிலோமீட்டர்/மணிநேரம்',
        ),
        short: _f31,
        narrow: _f176,
      ),
      milePerHour: ByStyle(
        long: PluralForms(
          other: '{0} மைல்கள்/மணிநேரம்',
          one: '{0} மைல்/மணிநேரம்',
        ),
        short: _f123,
        narrow: _f32,
      ),
      milliliter: ByStyle(
        long: PluralForms(
          other: '{0} மில்லிலிட்டர்கள்',
          one: '{0} மில்லிலிட்டர்',
        ),
        short: _f82,
        narrow: _f241,
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} லிட்டர்கள்', one: '{0} லிட்டர்'),
        short: _f242,
        narrow: _f243,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} கன மீட்டர்கள்', one: '{0} கன மீட்டர்'),
        short: _f37,
        narrow: _f180,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(
          other: '{0} திரவ அவுன்ஸ்கள்',
          one: '{0} திரவ அவுன்ஸ்',
        ),
        short: PluralForms(other: '{0} தி. அவு.'),
        narrow: PluralForms(other: '{0}தி.அவு.'),
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0} கேலன்கள்', one: '{0} கேலன்'),
        short: PluralForms(other: '{0} கேல.'),
        narrow: PluralForms(other: '{0}கேல.'),
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} இம்பீரியல் திரவ அவுன்ஸ்கள்',
          one: '{0} இம்பீரியல் திரவ அவுன்ஸ்',
        ),
        short: PluralForms(other: '{0} தி. அவு. இம்பீ.'),
        narrow: PluralForms(other: '{0}தி. அ. இ.'),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(
          other: '{0} இம்பீ. கேலன்கள்',
          one: '{0} இம்பீ. கேலன்',
        ),
        short: PluralForms(other: '{0} கேல. இம்.'),
        narrow: PluralForms(other: '{0}கே.இம்.'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(
          other: '{0} சதுர மீட்டர்கள்',
          one: '{0} சதுர மீட்டர்',
        ),
        short: _f38,
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} ஹெக்டேர்கள்', one: '{0} ஹெக்டேர்'),
        short: _f39,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} சதுர கிலோமீட்டர்கள்',
          one: '{0} சதுர கிலோமீட்டர்',
        ),
        short: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} சதுர அடி'),
        short: PluralForms(other: '{0} ச.அ.'),
        narrow: _f89,
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} ஏக்கர்'),
        short: PluralForms(other: '{0} ஏக்.'),
      ),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} சதுர மைல்கள்', one: '{0} சதுர மைல்'),
        short: PluralForms(other: '{0} ச. மை.'),
        narrow: _f128,
      ),
    ),
    unitLists: _s7,
    pluralRule: _plural0,
  ),
  'te': CldrLocaleData(
    locale: 'te',
    source: 'te',
    region: 'IN',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: _f686,
          past: PluralForms(
            other: '{0} సెకన్ల క్రితం',
            one: '{0} సెకను క్రితం',
          ),
          current: 'ప్రస్తుతం',
        ),
        short: RelativeUnit(future: _f686, past: _f687, current: 'ప్రస్తుతం'),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} సెక. లో', one: '{0} సెక.లో'),
          past: _f687,
          current: 'ప్రస్తుతం',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} నిమిషాల్లో', one: '{0} నిమిషంలో'),
          past: PluralForms(
            other: '{0} నిమిషాల క్రితం',
            one: '{0} నిమిషం క్రితం',
          ),
          current: 'ఈ నిమిషం',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} నిమి.లో'),
          past: PluralForms(other: '{0} నిమి. క్రితం'),
          current: 'ఈ నిమిషం',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} గంటల్లో', one: '{0} గంటలో'),
          past: PluralForms(other: '{0} గంటల క్రితం', one: '{0} గంట క్రితం'),
          current: 'ఈ గంట',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} గం.లో'),
          past: PluralForms(other: '{0} గం. క్రితం'),
          current: 'ఈ గంట',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} రోజుల్లో', one: '{0} రోజులో'),
          past: PluralForms(other: '{0} రోజుల క్రితం', one: '{0} రోజు క్రితం'),
          beforePrevious: 'మొన్న',
          previous: 'నిన్న',
          current: 'ఈ రోజు',
          next: 'రేపు',
          afterNext: 'ఎల్లుండి',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} వారాల్లో', one: '{0} వారంలో'),
          past: PluralForms(other: '{0} వారాల క్రితం', one: '{0} వారం క్రితం'),
          previous: 'గత వారం',
          current: 'ఈ వారం',
          next: 'తదుపరి వారం',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} నెలల్లో', one: '{0} నెలలో'),
          past: PluralForms(other: '{0} నెలల క్రితం', one: '{0} నెల క్రితం'),
          previous: 'గత నెల',
          current: 'ఈ నెల',
          next: 'తదుపరి నెల',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: _f688,
          past: PluralForms(
            other: '{0} త్రైమాసికాల క్రితం',
            one: '{0} త్రైమాసికం క్రితం',
          ),
          previous: 'గత త్రైమాసికం',
          current: 'ఈ త్రైమాసికం',
          next: 'తదుపరి త్రైమాసికం',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} త్రైమా.ల్లో', one: '{0} త్రైమా.లో'),
          past: _f689,
          previous: 'గత త్రైమాసికం',
          current: 'ఈ త్రైమాసికం',
          next: 'తదుపరి త్రైమాసికం',
        ),
        narrow: RelativeUnit(
          future: _f688,
          past: _f689,
          previous: 'గత త్రైమాసికం',
          current: 'ఈ త్రైమాసికం',
          next: 'తదుపరి త్రైమాసికం',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} సంవత్సరాల్లో', one: '{0} సంవత్సరంలో'),
          past: PluralForms(
            other: '{0} సంవత్సరాల క్రితం',
            one: '{0} సంవత్సరం క్రితం',
          ),
          previous: 'గత సంవత్సరం',
          current: 'ఈ సంవత్సరం',
          next: 'తదుపరి సంవత్సరం',
        ),
        short: RelativeUnit(
          future: _f690,
          past: _f691,
          previous: 'గత సంవ.',
          current: 'ఈ సంవ.',
          next: 'తదుపరి సంవ.',
        ),
        narrow: RelativeUnit(
          future: _f690,
          past: _f691,
          previous: 'గత సం.',
          current: 'ఈ సం.',
          next: 'తదుపరి సం.',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} సెకన్లు', one: '{0} సెకను'),
        short: PluralForms(other: '{0} సెక.', one: '{0} సె.'),
        narrow: PluralForms(other: '{0}సె'),
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} నిమిషాలు', one: '{0} నిమిషం'),
        short: PluralForms(other: '{0} నిమి.'),
        narrow: PluralForms(other: '{0}ని'),
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} గంటలు', one: '{0} గంట'),
        short: PluralForms(other: '{0} గం.'),
        narrow: PluralForms(other: '{0}గం'),
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} రోజులు', one: '{0} రోజు'),
        narrow: PluralForms(other: '{0}రో'),
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} వారాలు', one: '{0} వారం'),
        short: PluralForms(other: '{0} వా.'),
        narrow: PluralForms(other: '{0}వా'),
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} నెలలు', one: '{0} నెల'),
        short: PluralForms(other: '{0} నె.'),
        narrow: PluralForms(other: '{0}నె'),
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} సంవత్సరాలు', one: '{0} సంవత్సరం'),
        short: PluralForms(other: '{0} సం.'),
        narrow: PluralForms(other: '{0}సం'),
      ),
      byte: ByStyle(
        long: PluralForms(other: '{0} బైట్\u{200C}లు', one: '{0} బైట్'),
        short: PluralForms(other: '{0} బై'),
      ),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0} కిలోబైట్లు', one: '{0} కిలోబైట్'),
        short: PluralForms(other: '{0} కేబీ'),
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0} మెగాబైట్లు', one: '{0} మెగాబైట్'),
        short: PluralForms(other: '{0} ఎమ్\u{200C}బి'),
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} గిగాబైట్లు', one: '{0} గిగాబైట్'),
        short: PluralForms(other: '{0} జీబీ'),
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} టెరాబైట్లు', one: '{0} టెరాబైట్'),
        short: PluralForms(other: '{0} టీబీ'),
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} పెటాబైట్లు', one: '{0} పెటాబైట్'),
        short: PluralForms(other: '{0} పీబీ'),
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} మీటర్లు', one: '{0} మీటరు'),
        short: PluralForms(other: '{0} మీ.'),
        narrow: PluralForms(other: '{0}మీ'),
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} కిలోమీటర్లు', one: '{0} కిలోమీటరు'),
        short: PluralForms(other: '{0} కి.మీ.'),
        narrow: PluralForms(other: '{0}కి.మీ'),
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} అడుగులు', one: '{0} అడుగు'),
        short: PluralForms(other: '{0} అ.'),
        narrow: _f170,
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} మైళ్లు', one: '{0} మైలు'),
        short: PluralForms(other: '{0} మై.'),
        narrow: PluralForms(other: '{0} మై'),
      ),
      gram: ByStyle(
        long: PluralForms(other: '{0} గ్రాములు', one: '{0} గ్రాము'),
        short: PluralForms(other: '{0} గ్రా.'),
        narrow: PluralForms(other: '{0}గ్రా'),
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} కిలోగ్రాములు', one: '{0} కిలోగ్రాము'),
        short: PluralForms(other: '{0} కి.గ్రా.'),
        narrow: PluralForms(other: '{0}కి.గ్రా'),
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} ఔన్సులు', one: '{0} ఔన్సు'),
        short: PluralForms(other: '{0} ఔ.'),
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} పౌండ్లు', one: '{0} పౌండు'),
        short: PluralForms(other: '{0} పౌ.'),
      ),
      celsius: ByStyle(
        long: PluralForms(
          other: '{0} డిగ్రీల సెల్సియస్',
          one: '{0} డిగ్రీ సెల్సియస్',
        ),
        short: PluralForms(other: '{0}°సెల్సి'),
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} డిగ్రీల ఫారెన్\u{200C}హీట్'),
        short: PluralForms(other: '{0}°ఫా'),
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: 'గంటకు {0} కిలోమీటర్లు',
          one: 'గంటకు {0} కిలోమీటరు',
        ),
        short: PluralForms(other: '{0} కి.మీ/గం'),
        narrow: PluralForms(other: '{0}కి.మీ/గం'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: 'గంటకు {0} మైళ్లు', one: 'గంటకు {0} మైలు'),
        short: PluralForms(other: '{0} మై/గం'),
        narrow: PluralForms(other: '{0} మై/గం.'),
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} మిల్లీలీటర్లు', one: '{0} మిల్లీలీటరు'),
        short: PluralForms(other: '{0} మి.లీ.'),
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} లీటర్లు', one: '{0} లీటరు'),
        short: PluralForms(other: '{0} లీ.'),
        narrow: PluralForms(other: '{0}లీ'),
      ),
      cubicMeter: ByStyle(
        long: PluralForms(
          other: '{0} క్యూబిక్ మీటర్లు',
          one: '{0} క్యూబిక్ మీటరు',
        ),
        short: PluralForms(other: '{0} మీ³'),
      ),
      fluidOunce: ByStyle(
        long: PluralForms(
          other: '{0} ద్రవరూప ఔన్సులు',
          one: '{0} ద్రవరూప ఔన్సు',
        ),
        short: PluralForms(other: '{0} ద్ర.ఔ.'),
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0} గ్యాలన్లు', one: '{0} గ్యాలన్'),
        short: PluralForms(other: '{0} గ్యా.'),
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} ఇంపీ. ద్రవ ఔన్సులు',
          one: '{0} ఇంపీ. ద్రవ ఔన్సు',
        ),
        short: _f47,
        narrow: PluralForms(other: '{0}ద.ఔ.ఇం.'),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(
          other: '{0} ఇంపీరియల్ గ్యాలన్లు',
          one: '{0} ఇంపీరియల్ గ్యాలన్',
        ),
        short: PluralForms(other: '{0} గ్యా. ఇంపీరియల్'),
        narrow: _f155,
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} చదరపు మీటర్లు', one: '{0} చదరపు మీటరు'),
        short: PluralForms(other: '{0} మీ²'),
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} హెక్టార్లు', one: '{0} హెక్టారు'),
        short: PluralForms(other: '{0} హె.'),
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} చదరపు కిలోమీటర్లు',
          one: '{0} చదరపు కిలోమీటరు',
        ),
        short: PluralForms(other: '{0} కి.మీ²'),
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} చదరపు అడుగులు', one: '{0} చదరపు అడుగు'),
        short: PluralForms(other: '{0} చద. అ.'),
        narrow: PluralForms(other: '{0} అ²'),
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} ఎకరాలు', one: '{0} ఎకరం'),
        short: PluralForms(other: '{0} ఎక.'),
      ),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} చదరపు మైళ్లు', one: '{0} చదరపు మైలు'),
        short: PluralForms(other: '{0} చద. మై.'),
        narrow: PluralForms(other: '{0} మై²'),
      ),
    ),
    unitLists: _s23,
    pluralRule: _plural0,
  ),
  'th': CldrLocaleData(
    locale: 'th',
    source: 'th',
    region: 'TH',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ในอีก {0} วินาที'),
          past: PluralForms(other: '{0} วินาทีที่ผ่านมา'),
          current: 'ขณะนี้',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'ใน {0} วินาที'),
          past: PluralForms(other: '{0} วินาทีที่แล้ว'),
          current: 'ขณะนี้',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ในอีก {0} นาที'),
          past: PluralForms(other: '{0} นาทีที่ผ่านมา'),
          current: 'นาทีนี้',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'ใน {0} นาที'),
          past: PluralForms(other: '{0} นาทีที่แล้ว'),
          current: 'นาทีนี้',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ในอีก {0} ชั่วโมง'),
          past: PluralForms(other: '{0} ชั่วโมงที่ผ่านมา'),
          current: 'ชั่วโมงนี้',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'ใน {0} ชม.'),
          past: PluralForms(other: '{0} ชม. ที่แล้ว'),
          current: 'ชั่วโมงนี้',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ในอีก {0} วัน'),
          past: PluralForms(other: '{0} วันที่ผ่านมา'),
          beforePrevious: 'เมื่อวานซืน',
          previous: 'เมื่อวาน',
          current: 'วันนี้',
          next: 'พรุ่งนี้',
          afterNext: 'มะรืนนี้',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'ใน {0} วัน'),
          past: PluralForms(other: '{0} วันที่แล้ว'),
          beforePrevious: 'เมื่อวานซืน',
          previous: 'เมื่อวาน',
          current: 'วันนี้',
          next: 'พรุ่งนี้',
          afterNext: 'มะรืนนี้',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ในอีก {0} สัปดาห์'),
          past: PluralForms(other: '{0} สัปดาห์ที่ผ่านมา'),
          previous: 'สัปดาห์ที่แล้ว',
          current: 'สัปดาห์นี้',
          next: 'สัปดาห์หน้า',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'ใน {0} สัปดาห์'),
          past: PluralForms(other: '{0} สัปดาห์ที่แล้ว'),
          previous: 'สัปดาห์ที่แล้ว',
          current: 'สัปดาห์นี้',
          next: 'สัปดาห์หน้า',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ในอีก {0} เดือน'),
          past: PluralForms(other: '{0} เดือนที่ผ่านมา'),
          previous: 'เดือนที่แล้ว',
          current: 'เดือนนี้',
          next: 'เดือนหน้า',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'ใน {0} เดือน'),
          past: PluralForms(other: '{0} เดือนที่แล้ว'),
          previous: 'เดือนที่แล้ว',
          current: 'เดือนนี้',
          next: 'เดือนหน้า',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ในอีก {0} ไตรมาส'),
          past: _f692,
          previous: 'ไตรมาสที่แล้ว',
          current: 'ไตรมาสนี้',
          next: 'ไตรมาสหน้า',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'ใน {0} ไตรมาส'),
          past: _f692,
          previous: 'ไตรมาสที่แล้ว',
          current: 'ไตรมาสนี้',
          next: 'ไตรมาสหน้า',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'ในอีก {0} ปี'),
          past: _f693,
          previous: 'ปีที่แล้ว',
          current: 'ปีนี้',
          next: 'ปีหน้า',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'ใน {0} ปี'),
          past: _f693,
          previous: 'ปีที่แล้ว',
          current: 'ปีนี้',
          next: 'ปีหน้า',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} วินาที'),
        short: PluralForms(other: '{0} วิ'),
        narrow: PluralForms(other: '{0}วิ'),
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} นาที'),
        narrow: PluralForms(other: '{0}นาที'),
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} ชั่วโมง'),
        short: PluralForms(other: '{0} ชม.'),
        narrow: PluralForms(other: '{0}ชม.'),
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} วัน'),
        narrow: PluralForms(other: '{0}วัน'),
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} สัปดาห์'),
        narrow: PluralForms(other: '{0}สัปดาห์'),
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} เดือน'),
        narrow: PluralForms(other: '{0}เดือน'),
      ),
      year: ByStyle(
        long: PluralForms(other: '{0} ปี'),
        narrow: PluralForms(other: '{0}ปี'),
      ),
      byte: ByStyle(
        long: PluralForms(other: '{0} ไบต์'),
        narrow: PluralForms(other: '{0}ไบต์'),
      ),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0} กิโลไบต์'),
        short: _f7,
        narrow: _f8,
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0} เมกะไบต์'),
        short: _f9,
        narrow: _f10,
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} กิกะไบต์'),
        short: _f11,
        narrow: _f12,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} เทราไบต์'),
        short: _f13,
        narrow: _f14,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} เพตะไบต์'),
        short: _f15,
        narrow: _f16,
      ),
      meter: ByStyle(
        long: PluralForms(other: '{0} เมตร'),
        short: PluralForms(other: '{0} ม.'),
        narrow: PluralForms(other: '{0}ม.'),
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} กิโลเมตร'),
        short: PluralForms(other: '{0} กม.'),
        narrow: PluralForms(other: '{0}กม.'),
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} ฟุต'),
        narrow: _f170,
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} ไมล์'),
        narrow: PluralForms(other: '{0}ไมล์'),
      ),
      gram: ByStyle(
        long: PluralForms(other: '{0} กรัม'),
        short: PluralForms(other: '{0} ก.'),
        narrow: PluralForms(other: '{0}ก.'),
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} กิโลกรัม'),
        short: PluralForms(other: '{0} กก.'),
        narrow: PluralForms(other: '{0}กก.'),
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} ออนซ์'),
        narrow: PluralForms(other: '{0}ออนซ์'),
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} ปอนด์'),
        narrow: _f240,
      ),
      celsius: ByStyle(
        long: PluralForms(other: '{0} องศาเซลเซียส'),
        short: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} องศาฟาเรนไฮต์'),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} กิโลเมตรต่อชั่วโมง'),
        short: PluralForms(other: '{0} กม./ชม.'),
        narrow: PluralForms(other: '{0}กม./ชม.'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} ไมล์ต่อชั่วโมง'),
        short: PluralForms(other: '{0} ไมล์/ชม.'),
        narrow: PluralForms(other: '{0}ไมล์/ชม.'),
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} มิลลิลิตร'),
        short: PluralForms(other: '{0} มล.'),
        narrow: PluralForms(other: '{0}มล.'),
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} ลิตร'),
        short: PluralForms(other: '{0} ล.'),
        narrow: PluralForms(other: '{0}ล.'),
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} ลูกบาศก์เมตร'),
        short: PluralForms(other: '{0} ลบ.ม.'),
        narrow: PluralForms(other: '{0}ลบ.ม.'),
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} ฟลูอิดออนซ์'),
        narrow: _f181,
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0} แกลลอน'),
        narrow: PluralForms(other: '{0}แกลลอน'),
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} ฟลูอิดออนซ์ระบบอิมพีเรียล'),
        short: _f47,
        narrow: _f84,
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} แกลลอนอังกฤษ'),
        narrow: _f395,
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} ตารางเมตร'),
        short: PluralForms(other: '{0} ตร.ม.'),
        narrow: PluralForms(other: '{0}ตร.ม.'),
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} เฮกตาร์'),
        narrow: PluralForms(other: '{0}เฮกตาร์'),
      ),
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} ตารางกิโลเมตร'),
        short: PluralForms(other: '{0} ตร.กม.'),
        narrow: PluralForms(other: '{0}ตร.กม.'),
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} ตารางฟุต'),
        short: PluralForms(other: '{0} ตร.ฟุต'),
        narrow: PluralForms(other: '{0}ตร.ฟุต'),
      ),
      acre: ByStyle(
        long: PluralForms(other: '{0} เอเคอร์'),
        narrow: PluralForms(other: '{0}เอเคอร์'),
      ),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} ตารางไมล์'),
        short: PluralForms(other: '{0} ตร.ไมล์'),
        narrow: PluralForms(other: '{0}ตร.ไมล์'),
      ),
    ),
    unitLists: ByStyle(
      long: ListPattern(
        two: '{0} และ {1}',
        start: '{0} {1}',
        middle: '{0} {1}',
        end: '{0} และ {1}',
      ),
      short: ListPattern(
        two: '{0} {1}',
        start: '{0} {1}',
        middle: '{0} {1}',
        end: '{0} และ {1}',
      ),
      narrow: _l1,
    ),
    pluralRule: _plural4,
  ),
  'tl': CldrLocaleData(
    locale: 'tl',
    source: 'fil',
    region: 'PH',
    relative: _t5,
    units: _d6,
    unitLists: _s7,
    pluralRule: _plural13,
  ),
  'tr': CldrLocaleData(
    locale: 'tr',
    source: 'tr',
    region: 'TR',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} saniye sonra'),
          past: PluralForms(other: '{0} saniye önce'),
          current: 'şimdi',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} sn. sonra'),
          past: PluralForms(other: '{0} sn. önce'),
          current: 'şimdi',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} dakika sonra'),
          past: PluralForms(other: '{0} dakika önce'),
          current: 'bu dakika',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} dk. sonra'),
          past: PluralForms(other: '{0} dk. önce'),
          current: 'bu dakika',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: _f65,
          past: PluralForms(other: '{0} saat önce'),
          current: 'bu saat',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} sa. sonra'),
          past: PluralForms(other: '{0} sa. önce'),
          current: 'bu saat',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: _f66,
          past: PluralForms(other: '{0} gün önce'),
          beforePrevious: 'evvelsi gün',
          previous: 'dün',
          current: 'bugün',
          next: 'yarın',
          afterNext: 'öbür gün',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} hafta sonra'),
          past: PluralForms(other: '{0} hafta önce'),
          previous: 'geçen hafta',
          current: 'bu hafta',
          next: 'gelecek hafta',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} hf. sonra'),
          past: PluralForms(other: '{0} hf. önce'),
          previous: 'geçen hf.',
          current: 'bu hf.',
          next: 'gelecek hf.',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: _f67,
          past: PluralForms(other: '{0} ay önce'),
          previous: 'geçen ay',
          current: 'bu ay',
          next: 'gelecek ay',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} çeyrek sonra'),
          past: PluralForms(other: '{0} çeyrek önce'),
          previous: 'geçen çeyrek',
          current: 'bu çeyrek',
          next: 'gelecek çeyrek',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} çyr. sonra'),
          past: PluralForms(other: '{0} çyr. önce'),
          previous: 'geçen çyr.',
          current: 'bu çyr.',
          next: 'gelecek çyr.',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} yıl sonra'),
          past: PluralForms(other: '{0} yıl önce'),
          previous: 'geçen yıl',
          current: 'bu yıl',
          next: 'gelecek yıl',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} saniye'),
        short: PluralForms(other: '{0} sn.'),
        narrow: PluralForms(other: '{0}sn'),
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} dakika'),
        short: PluralForms(other: '{0} dk.'),
        narrow: _f161,
      ),
      hour: ByStyle(
        long: _f68,
        short: PluralForms(other: '{0} sa.'),
        narrow: PluralForms(other: '{0}s', one: '{0} sa'),
      ),
      day: ByStyle(long: _f69, narrow: _f172),
      week: ByStyle(
        long: _f694,
        short: PluralForms(other: '{0} hf.'),
        narrow: _f160,
      ),
      month: ByStyle(long: _f70, narrow: _f352),
      year: ByStyle(
        long: PluralForms(other: '{0} yıl'),
        narrow: _f304,
      ),
      byte: _s14,
      kilobyte: _s15,
      megabyte: _s338,
      gigabyte: _s339,
      terabyte: _s16,
      petabyte: _s17,
      meter: ByStyle(
        long: PluralForms(other: '{0} metre'),
        short: _f18,
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} kilometre'),
        short: _f20,
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} fit'),
        narrow: _f170,
      ),
      mile: _s20,
      gram: _s108,
      kilogram: _s109,
      ounce: ByStyle(
        long: PluralForms(other: '{0} ons'),
        short: _f75,
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} libre'),
        short: _f77,
      ),
      celsius: ByStyle(
        long: PluralForms(other: '{0} santigrat derece'),
        short: PluralForms(other: '{0}°C', one: '{0} °C'),
        narrow: PluralForms(other: '{0} °C', one: '{0}°C'),
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} fahrenhayt derece'),
        short: PluralForms(other: '{0}°F', one: '{0} °F'),
        narrow: _f28,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} kilometre/saat'),
        short: PluralForms(other: '{0} km/sa'),
      ),
      milePerHour: ByStyle(
        long: _f80,
        short: PluralForms(other: '{0} mil/sa'),
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} mililitre'),
        short: _f34,
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} litre'),
        short: _f36,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} metreküp'),
        short: _f37,
      ),
      fluidOunce: ByStyle(long: PluralForms(other: '{0} sıvı ons')),
      gallon: ByStyle(long: _f509, short: _f154, narrow: _f509),
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} İng. sıvı ons'),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} İng. galonu'),
        short: PluralForms(other: '{0} İng. gal'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} metrekare'),
        short: _f38,
      ),
      hectare: _s22,
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} kilometrekare'),
        short: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} fit kare'),
        short: _f89,
      ),
      acre: ByStyle(long: _f390, short: _f149),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} mil kare'),
        short: _f128,
      ),
    ),
    unitLists: _s25,
    pluralRule: _plural0,
  ),
  'uk': CldrLocaleData(
    locale: 'uk',
    source: 'uk',
    region: 'UA',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'через {0} секунди',
            one: 'через {0} секунду',
            many: 'через {0} секунд',
          ),
          past: PluralForms(
            other: '{0} секунди тому',
            one: '{0} секунду тому',
            many: '{0} секунд тому',
          ),
          current: 'зараз',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'через {0} с'),
          past: _f695,
          current: 'зараз',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'за {0} с'),
          past: _f695,
          current: 'зараз',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'через {0} хвилини',
            one: 'через {0} хвилину',
            many: 'через {0} хвилин',
          ),
          past: PluralForms(
            other: '{0} хвилини тому',
            one: '{0} хвилину тому',
            many: '{0} хвилин тому',
          ),
          current: 'цієї хвилини',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'через {0} хв'),
          past: _f696,
          current: 'цієї хвилини',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'за {0} хв'),
          past: _f696,
          current: 'цієї хвилини',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'через {0} години',
            one: 'через {0} годину',
            many: 'через {0} годин',
          ),
          past: PluralForms(
            other: '{0} години тому',
            one: '{0} годину тому',
            many: '{0} годин тому',
          ),
          current: 'цієї години',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'через {0} год'),
          past: _f697,
          current: 'цієї години',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'за {0} год'),
          past: _f697,
          current: 'цієї години',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'через {0} дня',
            one: 'через {0} день',
            few: 'через {0} дні',
            many: 'через {0} днів',
          ),
          past: PluralForms(
            other: '{0} дня тому',
            one: '{0} день тому',
            few: '{0} дні тому',
            many: '{0} днів тому',
          ),
          beforePrevious: 'позавчора',
          previous: 'учора',
          current: 'сьогодні',
          next: 'завтра',
          afterNext: 'післязавтра',
        ),
        short: RelativeUnit(
          future: _f651,
          past: _f698,
          beforePrevious: 'позавчора',
          previous: 'учора',
          current: 'сьогодні',
          next: 'завтра',
          afterNext: 'післязавтра',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'за {0} дн.'),
          past: _f698,
          beforePrevious: 'позавчора',
          previous: 'учора',
          current: 'сьогодні',
          next: 'завтра',
          afterNext: 'післязавтра',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'через {0} тижня',
            one: 'через {0} тиждень',
            few: 'через {0} тижні',
            many: 'через {0} тижнів',
          ),
          past: PluralForms(
            other: '{0} тижня тому',
            one: '{0} тиждень тому',
            few: '{0} тижні тому',
            many: '{0} тижнів тому',
          ),
          previous: 'минулого тижня',
          current: 'цього тижня',
          next: 'наступного тижня',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'через {0} тиж.'),
          past: _f699,
          previous: 'мин. тижня',
          current: 'цього тижня',
          next: 'наст. тижня',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'за {0} тиж.'),
          past: _f699,
          previous: 'минулого тижня',
          current: 'цього тижня',
          next: 'наступного тижня',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'через {0} місяця',
            one: 'через {0} місяць',
            few: 'через {0} місяці',
            many: 'через {0} місяців',
          ),
          past: PluralForms(
            other: '{0} місяця тому',
            one: '{0} місяць тому',
            few: '{0} місяці тому',
            many: '{0} місяців тому',
          ),
          previous: 'минулого місяця',
          current: 'цього місяця',
          next: 'наступного місяця',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'через {0} міс.'),
          past: _f700,
          previous: 'минулого місяця',
          current: 'цього місяця',
          next: 'наступного місяця',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'за {0} міс.'),
          past: _f700,
          previous: 'мин. міс.',
          current: 'цього міс.',
          next: 'наст. міс.',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'через {0} кварталу',
            one: 'через {0} квартал',
            few: 'через {0} квартали',
            many: 'через {0} кварталів',
          ),
          past: PluralForms(
            other: '{0} кварталу тому',
            one: '{0} квартал тому',
            few: '{0} квартали тому',
            many: '{0} кварталів тому',
          ),
          previous: 'минулого кварталу',
          current: 'цього кварталу',
          next: 'наступного кварталу',
        ),
        short: RelativeUnit(
          future: _f652,
          past: _f701,
          previous: 'минулого кв.',
          current: 'цього кв.',
          next: 'наступного кв.',
        ),
        narrow: RelativeUnit(
          future: _f672,
          past: _f701,
          previous: 'минулого кв.',
          current: 'цього кв.',
          next: 'наступного кв.',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(
            other: 'через {0} року',
            one: 'через {0} рік',
            few: 'через {0} роки',
            many: 'через {0} років',
          ),
          past: PluralForms(
            other: '{0} року тому',
            one: '{0} рік тому',
            few: '{0} роки тому',
            many: '{0} років тому',
          ),
          previous: 'минулого року',
          current: 'цього року',
          next: 'наступного року',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'через {0} р.'),
          past: _f702,
          previous: 'торік',
          current: 'цьогоріч',
          next: 'наст. року',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'за {0} р.'),
          past: _f702,
          previous: 'торік',
          current: 'цього року',
          next: 'наст. р.',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(
          other: '{0} секунди',
          one: '{0} секунда',
          many: '{0} секунд',
        ),
        short: _f93,
        narrow: _f581,
      ),
      minute: ByStyle(
        long: PluralForms(
          other: '{0} хвилини',
          one: '{0} хвилина',
          many: '{0} хвилин',
        ),
        short: _f94,
        narrow: PluralForms(other: '{0}х'),
      ),
      hour: ByStyle(
        long: PluralForms(
          other: '{0} години',
          one: '{0} година',
          many: '{0} годин',
        ),
        short: PluralForms(other: '{0} год'),
        narrow: _f703,
      ),
      day: ByStyle(
        long: PluralForms(
          other: '{0} дня',
          one: '{0} день',
          few: '{0} дні',
          many: '{0} днів',
        ),
        short: _f653,
        narrow: PluralForms(other: '{0}д'),
      ),
      week: ByStyle(
        long: PluralForms(
          other: '{0} тижня',
          one: '{0} тиждень',
          few: '{0} тижні',
          many: '{0} тижнів',
        ),
        short: PluralForms(other: '{0} тиж.'),
        narrow: PluralForms(other: '{0}т'),
      ),
      month: ByStyle(
        long: PluralForms(
          other: '{0} місяця',
          one: '{0} місяць',
          few: '{0} місяці',
          many: '{0} місяців',
        ),
        short: PluralForms(other: '{0} міс.'),
        narrow: _f571,
      ),
      year: ByStyle(
        long: PluralForms(
          other: '{0} року',
          one: '{0} рік',
          few: '{0} роки',
          many: '{0} років',
        ),
        short: PluralForms(other: '{0} р.'),
        narrow: PluralForms(other: '{0}р'),
      ),
      byte: ByStyle(
        long: PluralForms(
          other: '{0} байта',
          one: '{0} байт',
          few: '{0} байти',
          many: '{0} байтів',
        ),
        short: _f655,
        narrow: PluralForms(other: '{0}Б'),
      ),
      kilobyte: ByStyle(
        long: PluralForms(
          other: '{0} кілобайта',
          one: '{0} кілобайт',
          few: '{0} кілобайти',
          many: '{0} кілобайтів',
        ),
        short: _f544,
        narrow: PluralForms(other: '{0}кБ'),
      ),
      megabyte: ByStyle(
        long: PluralForms(
          other: '{0} мегабайта',
          one: '{0} мегабайт',
          few: '{0} мегабайти',
          many: '{0} мегабайтів',
        ),
        short: _f97,
        narrow: PluralForms(other: '{0}МБ'),
      ),
      gigabyte: ByStyle(
        long: PluralForms(
          other: '{0} гігабайта',
          one: '{0} гігабайт',
          few: '{0} гігабайти',
          many: '{0} гігабайтів',
        ),
        short: _f98,
        narrow: PluralForms(other: '{0}ГБ'),
      ),
      terabyte: ByStyle(
        long: PluralForms(
          other: '{0} терабайта',
          one: '{0} терабайт',
          few: '{0} терабайти',
          many: '{0} терабайтів',
        ),
        short: _f99,
        narrow: PluralForms(other: '{0}ТБ'),
      ),
      petabyte: ByStyle(
        long: PluralForms(
          other: '{0} петабайта',
          one: '{0} петабайт',
          few: '{0} петабайти',
          many: '{0} петабайтів',
        ),
        short: _f100,
        narrow: PluralForms(other: '{0}ПБ'),
      ),
      meter: ByStyle(
        long: PluralForms(
          other: '{0} метра',
          one: '{0} метр',
          few: '{0} метри',
          many: '{0} метрів',
        ),
        short: _f101,
        narrow: _f571,
      ),
      kilometer: ByStyle(
        long: PluralForms(
          other: '{0} кілометра',
          one: '{0} кілометр',
          few: '{0} кілометри',
          many: '{0} кілометрів',
        ),
        short: _f102,
        narrow: PluralForms(other: '{0}км'),
      ),
      foot: ByStyle(
        long: PluralForms(
          other: '{0} фута',
          one: '{0} фут',
          few: '{0} фути',
          many: '{0} футів',
        ),
        short: _f103,
        narrow: PluralForms(other: '{0}фт'),
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} милі', one: '{0} миля', many: '{0} миль'),
        narrow: _f704,
      ),
      gram: ByStyle(
        long: PluralForms(
          other: '{0} грама',
          one: '{0} грам',
          few: '{0} грами',
          many: '{0} грамів',
        ),
        short: _f104,
        narrow: _f703,
      ),
      kilogram: ByStyle(
        long: PluralForms(
          other: '{0} кілограма',
          one: '{0} кілограм',
          few: '{0} кілограми',
          many: '{0} кілограмів',
        ),
        short: _f105,
        narrow: PluralForms(other: '{0}кг'),
      ),
      ounce: ByStyle(
        long: PluralForms(
          other: '{0} унції',
          one: '{0} унція',
          many: '{0} унцій',
        ),
        short: _f106,
        narrow: PluralForms(other: '{0}ун.'),
      ),
      pound: ByStyle(
        long: PluralForms(
          other: '{0} фунта',
          one: '{0} фунт',
          few: '{0} фунти',
          many: '{0} фунтів',
        ),
        short: _f656,
        narrow: PluralForms(other: '{0}фнт'),
      ),
      celsius: ByStyle(
        long: PluralForms(
          other: '{0} градуса Цельсія',
          one: '{0} градус Цельсія',
          few: '{0} градуси Цельсія',
          many: '{0} градусів Цельсія',
        ),
        short: _f443,
        narrow: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(
          other: '{0} градуса Фаренгейта',
          one: '{0} градус Фаренгейта',
          few: '{0} градуси Фаренгейта',
          many: '{0} градусів Фаренгейта',
        ),
        short: _f444,
        narrow: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(
          other: '{0} кілометра за годину',
          one: '{0} кілометр за годину',
          few: '{0} кілометри за годину',
          many: '{0} кілометрів за годину',
        ),
        short: PluralForms(other: '{0} км/год'),
        narrow: PluralForms(other: '{0}км/год'),
      ),
      milePerHour: ByStyle(
        long: PluralForms(
          other: '{0} милі за годину',
          one: '{0} миля за годину',
          many: '{0} миль за годину',
        ),
        short: PluralForms(
          other: '{0} милі/год',
          one: '{0} миля/год',
          many: '{0} миль/год',
        ),
        narrow: PluralForms(other: '{0}мл/год'),
      ),
      milliliter: ByStyle(
        long: PluralForms(
          other: '{0} мілілітра',
          one: '{0} мілілітр',
          few: '{0} мілілітри',
          many: '{0} мілілітрів',
        ),
        short: _f107,
        narrow: _f704,
      ),
      liter: ByStyle(
        long: PluralForms(
          other: '{0} літра',
          one: '{0} літр',
          few: '{0} літри',
          many: '{0} літрів',
        ),
        short: _f108,
        narrow: PluralForms(other: '{0}л'),
      ),
      cubicMeter: ByStyle(
        long: PluralForms(
          other: '{0} кубічного метра',
          one: '{0} кубічний метр',
          few: '{0} кубічні метри',
          many: '{0} кубічних метрів',
        ),
        short: _f109,
        narrow: PluralForms(other: '{0}м³'),
      ),
      fluidOunce: ByStyle(
        long: PluralForms(
          other: '{0} рідинної унції',
          one: '{0} рідинна унція',
          few: '{0} рідинні унції',
          many: '{0} рідинних унцій',
        ),
        short: PluralForms(
          other: '{0} рід. унції',
          one: '{0} рід. унція',
          many: '{0} рід. унцій',
        ),
        narrow: PluralForms(other: '{0}рід.ун.'),
      ),
      gallon: ByStyle(
        long: PluralForms(
          other: '{0} галона',
          one: '{0} галон',
          few: '{0} галони',
          many: '{0} галонів',
        ),
        short: _f554,
        narrow: PluralForms(other: '{0}гал.'),
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(
          other: '{0} англійської рідинної унції',
          one: '{0} англійська рідинна унція',
          few: '{0} англійські рідинні унції',
          many: '{0} англійських рідинних унцій',
        ),
        short: PluralForms(
          other: '{0} англ. рід. унції',
          one: '{0} англ. рід. унція',
          many: '{0} англ. рід. унцій',
        ),
        narrow: PluralForms(other: '{0}англ.рід.ун.'),
      ),
      gallonImperial: ByStyle(
        long: PluralForms(
          other: '{0} англійського галона',
          one: '{0} англійський галон',
          few: '{0} англійські галони',
          many: '{0} англійських галонів',
        ),
        short: PluralForms(
          other: '{0} англ. галона',
          one: '{0} англ. галон',
          few: '{0} англ. галони',
          many: '{0} англ. галонів',
        ),
        narrow: PluralForms(other: '{0}англ.гал.'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(
          other: '{0} квадратного метра',
          one: '{0} квадратний метр',
          few: '{0} квадратні метри',
          many: '{0} квадратних метрів',
        ),
        short: _f111,
        narrow: PluralForms(other: '{0}м²'),
      ),
      hectare: ByStyle(
        long: PluralForms(
          other: '{0} гектара',
          one: '{0} гектар',
          few: '{0} гектари',
          many: '{0} гектарів',
        ),
        short: _f112,
        narrow: PluralForms(other: '{0}га'),
      ),
      squareKilometer: ByStyle(
        long: PluralForms(
          other: '{0} квадратного кілометра',
          one: '{0} квадратний кілометр',
          few: '{0} квадратні кілометри',
          many: '{0} квадратних кілометрів',
        ),
        short: _f113,
        narrow: PluralForms(other: '{0}км²'),
      ),
      squareFoot: ByStyle(
        long: PluralForms(
          other: '{0} квадратного фута',
          one: '{0} квадратний фут',
          few: '{0} квадратні фути',
          many: '{0} квадратних футів',
        ),
        short: PluralForms(
          other: '{0} фута²',
          one: '{0} фут²',
          few: '{0} фути²',
          many: '{0} футів²',
        ),
        narrow: PluralForms(other: '{0}фт²'),
      ),
      acre: ByStyle(
        long: PluralForms(
          other: '{0} акра',
          one: '{0} акр',
          few: '{0} акри',
          many: '{0} акрів',
        ),
        narrow: PluralForms(other: '{0}акр'),
      ),
      squareMile: ByStyle(
        long: PluralForms(
          other: '{0} квадратної милі',
          one: '{0} квадратна миля',
          few: '{0} квадратні милі',
          many: '{0} квадратних миль',
        ),
        short: PluralForms(
          other: '{0} милі²',
          one: '{0} миля²',
          many: '{0} миль²',
        ),
        narrow: PluralForms(other: '{0}мл²'),
      ),
    ),
    unitLists: ByStyle(
      long: ListPattern(
        two: '{0} і {1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0} і {1}',
      ),
    ),
    pluralRule: _plural26,
  ),
  'ur': CldrLocaleData(
    locale: 'ur',
    source: 'ur',
    region: 'PK',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} سیکنڈ میں'),
          past: PluralForms(other: '{0} سیکنڈ پہلے'),
          current: 'اب',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} منٹ میں'),
          past: PluralForms(other: '{0} منٹ پہلے'),
          current: 'اس منٹ',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(future: _f705, past: _f706, current: 'اس گھنٹے'),
        short: RelativeUnit(
          future: _f705,
          past: PluralForms(other: '{0} گھنٹے پہلے'),
          current: 'اس گھنٹے',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0} گھنٹوں میں', one: '{0} گھنٹے میں'),
          past: _f706,
          current: 'اس گھنٹے',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: _f707,
          past: PluralForms(other: '{0} دنوں پہلے', one: '{0} دن پہلے'),
          beforePrevious: 'گزشتہ پرسوں',
          previous: 'کل',
          current: 'آج',
          next: 'آئندہ کل',
          afterNext: 'آنے والا پرسوں',
        ),
        short: RelativeUnit(
          future: _f707,
          past: PluralForms(other: '{0} دن پہلے'),
          beforePrevious: 'گزشتہ پرسوں',
          previous: 'کل',
          current: 'آج',
          next: 'آئندہ کل',
          afterNext: 'آنے والا پرسوں',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: _f708,
          past: _f709,
          previous: 'گزشتہ ہفتے',
          current: 'اس ہفتہ',
          next: 'اگلے ہفتے',
        ),
        short: RelativeUnit(
          future: PluralForms(other: '{0} ہفتے میں'),
          past: PluralForms(other: '{0} ہفتے پہلے'),
          previous: 'پچھلے ہفتہ',
          current: 'اس ہفتہ',
          next: 'اگلے ہفتہ',
        ),
        narrow: RelativeUnit(
          future: _f708,
          past: _f709,
          previous: 'پچھلے ہفتہ',
          current: 'اس ہفتہ',
          next: 'اگلے ہفتہ',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} مہینے میں', one: '{0} مہینہ میں'),
          past: PluralForms(other: '{0} مہینے پہلے', one: '{0} مہینہ پہلے'),
          previous: 'گزشتہ ماہ',
          current: 'اس ماہ',
          next: 'اگلا مہینہ',
        ),
        short: RelativeUnit(
          future: _f710,
          past: PluralForms(other: '{0} ماہ قبل'),
          previous: 'پچھلے مہینہ',
          current: 'اس مہینہ',
          next: 'اگلے مہینہ',
        ),
        narrow: RelativeUnit(
          future: _f710,
          past: PluralForms(other: '{0} ماہ پہلے'),
          previous: 'گزشتہ ماہ',
          current: 'اس ماہ',
          next: 'اگلے ماہ',
        ),
      ),
      quarter: ByStyle(
        long: _r31,
        short: RelativeUnit(
          future: _f711,
          past: PluralForms(other: '{0} سہ ماہی قبل'),
          previous: 'گزشتہ سہ ماہی',
          current: 'اس سہ ماہی',
          next: 'اگلے سہ ماہی',
        ),
        narrow: _r31,
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} سال میں'),
          past: PluralForms(other: '{0} سال پہلے'),
          previous: 'گزشتہ سال',
          current: 'اس سال',
          next: 'اگلے سال',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(long: PluralForms(other: '{0} سیکنڈ')),
      minute: ByStyle(long: PluralForms(other: '{0} منٹ')),
      hour: ByStyle(
        long: PluralForms(other: '{0} گھنٹے', one: '{0} گھنٹہ'),
      ),
      day: ByStyle(long: PluralForms(other: '{0} دن')),
      week: ByStyle(
        long: PluralForms(other: '{0} ہفتے', one: '{0} ہفتہ'),
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} مہینے', one: '{0} مہینہ'),
      ),
      year: _s252,
      byte: ByStyle(
        long: PluralForms(other: '{0} بائٹس', one: '{0} بائٹ'),
        short: _f147,
        narrow: _f239,
      ),
      kilobyte: ByStyle(
        long: PluralForms(other: '{0} کلوبائٹس', one: '{0} کلوبائٹ'),
        short: _f7,
      ),
      megabyte: ByStyle(
        long: PluralForms(other: '{0} ميگابائٹس', one: '{0} میگابائٹ'),
        short: _f9,
      ),
      gigabyte: ByStyle(
        long: PluralForms(other: '{0} گیگابائٹ'),
        short: _f11,
      ),
      terabyte: ByStyle(
        long: PluralForms(other: '{0} ٹیرابائٹ'),
        short: _f13,
      ),
      petabyte: ByStyle(
        long: PluralForms(other: '{0} پیٹا بائٹس', one: '{0} پیٹا بائٹ'),
        short: PluralForms(other: '{0} پی بی'),
      ),
      meter: ByStyle(long: PluralForms(other: '{0} میٹر')),
      kilometer: ByStyle(long: PluralForms(other: '{0} کلو میٹر')),
      foot: ByStyle(
        long: PluralForms(other: '{0} فیٹ'),
        narrow: _f170,
      ),
      mile: ByStyle(long: PluralForms(other: '{0} میل')),
      gram: ByStyle(long: _f712, short: _f23, narrow: _f712),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} کلو گرام'),
        short: _f25,
        narrow: _f173,
      ),
      ounce: ByStyle(
        long: _f393,
        short: _f75,
        narrow: PluralForms(other: '{0} ونس'),
      ),
      pound: ByStyle(long: _f713, short: _f77, narrow: _f713),
      celsius: ByStyle(
        long: PluralForms(other: '{0} ڈگری سیلسیس'),
        short: PluralForms(other: '{0}\u{200E}°C'),
        narrow: PluralForms(other: '{0}\u{200E}°'),
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} ڈگری فارن ہائیٹ'),
        short: PluralForms(other: '{0}\u{200E}°F'),
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} کلومیٹر فی گھنٹہ'),
        short: _f319,
        narrow: _f153,
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} میل فی گھنٹہ'),
        short: _f123,
        narrow: _f32,
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} ملی لیٹر'),
        short: _f82,
      ),
      liter: ByStyle(long: PluralForms(other: '{0} لیٹر')),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} کیوبک میٹر'),
        short: _f37,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} فلوئڈ اونس'),
        short: _f46,
      ),
      gallon: ByStyle(
        long: PluralForms(other: '{0} گیلن'),
        short: _f154,
      ),
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} امپیریئل فلوئڈ اونس'),
        short: _f47,
        narrow: _f84,
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} امپیریل گیلن'),
        short: _f48,
        narrow: _f395,
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} مربع میٹر'),
        short: _f38,
      ),
      hectare: ByStyle(long: PluralForms(other: '{0} ہیکٹر')),
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} مربع کلو میٹر'),
        short: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} مربع فٹ'),
        short: _f244,
        narrow: _f188,
      ),
      acre: ByStyle(long: PluralForms(other: '{0} ایکڑ')),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} مربع میل'),
        short: _f309,
        narrow: _f189,
      ),
    ),
    unitLists: ByStyle(
      long: ListPattern(
        two: '{0}، {1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0}، اور {1}',
      ),
      short: ListPattern(
        two: '{0} اور {1}',
        start: '{0}، {1}',
        middle: '{0}، {1}',
        end: '{0}، اور {1}',
      ),
    ),
    pluralRule: _plural11,
  ),
  'uz': CldrLocaleData(
    locale: 'uz',
    source: 'uz',
    region: 'UZ',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} soniyadan keyin'),
          past: PluralForms(other: '{0} soniya oldin'),
          current: 'hozir',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} daqiqadan keyin'),
          past: PluralForms(other: '{0} daqiqa oldin'),
          current: 'shu daqiqada',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} soatdan keyin'),
          past: PluralForms(other: '{0} soat oldin'),
          current: 'shu soatda',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} kundan keyin'),
          past: PluralForms(other: '{0} kun oldin'),
          previous: 'kecha',
          current: 'bugun',
          next: 'ertaga',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: _f714,
          past: _f715,
          previous: 'o‘tgan hafta',
          current: 'shu hafta',
          next: 'keyingi hafta',
        ),
        short: RelativeUnit(
          future: _f714,
          past: _f715,
          previous: 'o‘tgan hafta',
          current: 'bu hafta',
          next: 'keyingi hafta',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: _f716,
          past: _f717,
          previous: 'o‘tgan oy',
          current: 'shu oy',
          next: 'keyingi oy',
        ),
        short: RelativeUnit(
          future: _f716,
          past: _f717,
          previous: 'o‘tgan oy',
          current: 'bu oy',
          next: 'keyingi oy',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} chorakdan keyin'),
          past: PluralForms(other: '{0} chorak oldin'),
          previous: 'o‘tgan chorak',
          current: 'shu chorak',
          next: 'keyingi chorak',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: _f718,
          past: _f719,
          previous: 'o‘tgan yil',
          current: 'shu yil',
          next: 'keyingi yil',
        ),
        short: RelativeUnit(
          future: _f718,
          past: _f719,
          previous: 'o‘ʻtgan yil',
          current: 'bu yil',
          next: 'keyingi yil',
        ),
        narrow: RelativeUnit(
          future: _f718,
          past: _f719,
          previous: 'o‘tgan yil',
          current: 'bu yil',
          next: 'keyingi yil',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} soniya'),
        short: PluralForms(other: '{0} son.'),
        narrow: _f141,
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} daqiqa'),
        short: PluralForms(other: '{0} daq.'),
      ),
      hour: ByStyle(long: PluralForms(other: '{0} soat')),
      day: ByStyle(long: PluralForms(other: '{0} kun')),
      week: ByStyle(long: _f694),
      month: ByStyle(long: PluralForms(other: '{0} oy')),
      year: ByStyle(long: PluralForms(other: '{0} yil')),
      byte: _s14,
      kilobyte: _s15,
      megabyte: _s338,
      gigabyte: _s339,
      terabyte: _s16,
      petabyte: _s17,
      meter: _s18,
      kilometer: _s19,
      foot: ByStyle(long: _f71),
      mile: _s20,
      gram: _s273,
      kilogram: _s274,
      ounce: ByStyle(long: _f74),
      pound: ByStyle(long: _f76),
      celsius: ByStyle(
        long: PluralForms(other: '{0} Selsiy darajasi'),
        short: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} Farengeyt darajasi'),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(long: PluralForms(other: '{0} km/soat')),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} mil/soat'),
        narrow: _f148,
      ),
      milliliter: ByStyle(long: _f81, short: _f82),
      liter: ByStyle(long: _f83, short: _f242, narrow: _f243),
      cubicMeter: _s21,
      fluidOunce: ByStyle(long: PluralForms(other: '{0} suyuq unsiya')),
      gallon: _s275,
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} ingliz suyuq unsiyasi'),
        short: PluralForms(other: '{0} ing. suyuq uns.'),
      ),
      gallonImperial: ByStyle(long: _f620, short: _f482),
      squareMeter: ByStyle(long: _f85, short: _f38),
      hectare: ByStyle(
        long: PluralForms(other: '{0} gektar'),
        short: PluralForms(other: '{0} ga'),
        narrow: _f39,
      ),
      squareKilometer: ByStyle(long: _f87, short: _f40),
      squareFoot: ByStyle(
        long: _f88,
        short: PluralForms(other: '{0} kv. fut'),
        narrow: _f89,
      ),
      acre: ByStyle(long: _f90),
      squareMile: ByStyle(
        long: _f92,
        short: PluralForms(other: '{0} kv. mil'),
        narrow: _f128,
      ),
    ),
    unitLists: _s25,
    pluralRule: _plural0,
  ),
  'vi': CldrLocaleData(
    locale: 'vi',
    source: 'vi',
    region: 'VN',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'sau {0} giây nữa'),
          past: PluralForms(other: '{0} giây trước'),
          current: 'bây giờ',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'sau {0} phút nữa'),
          past: PluralForms(other: '{0} phút trước'),
          current: 'phút này',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'sau {0} giờ nữa'),
          past: PluralForms(other: '{0} giờ trước'),
          current: 'giờ này',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'sau {0} ngày nữa'),
          past: PluralForms(other: '{0} ngày trước'),
          beforePrevious: 'hôm kia',
          previous: 'hôm qua',
          current: 'hôm nay',
          next: 'ngày mai',
          afterNext: 'ngày kia',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'sau {0} tuần nữa'),
          past: PluralForms(other: '{0} tuần trước'),
          previous: 'tuần trước',
          current: 'tuần này',
          next: 'tuần sau',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'sau {0} tháng nữa'),
          past: PluralForms(other: '{0} tháng trước'),
          previous: 'tháng trước',
          current: 'tháng này',
          next: 'tháng sau',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'sau {0} quý nữa'),
          past: PluralForms(other: '{0} quý trước'),
          previous: 'quý trước',
          current: 'quý này',
          next: 'quý sau',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'sau {0} năm nữa'),
          past: PluralForms(other: '{0} năm trước'),
          previous: 'năm ngoái',
          current: 'năm nay',
          next: 'năm sau',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(long: PluralForms(other: '{0} giây')),
      minute: ByStyle(long: PluralForms(other: '{0} phút')),
      hour: ByStyle(long: PluralForms(other: '{0} tiếng')),
      day: ByStyle(long: PluralForms(other: '{0} ngày')),
      week: ByStyle(long: PluralForms(other: '{0} tuần')),
      month: ByStyle(long: PluralForms(other: '{0} tháng')),
      year: ByStyle(long: PluralForms(other: '{0} năm')),
      byte: _s279,
      kilobyte: _s153,
      megabyte: _s154,
      gigabyte: _s155,
      terabyte: _s156,
      petabyte: _s157,
      meter: ByStyle(
        long: PluralForms(other: '{0} mét'),
        short: _f18,
        narrow: _f163,
      ),
      kilometer: ByStyle(
        long: PluralForms(other: '{0} kilômét'),
        short: _f20,
        narrow: _f169,
      ),
      foot: ByStyle(
        long: PluralForms(other: '{0} feet'),
        short: _f72,
        narrow: _f592,
      ),
      mile: ByStyle(long: PluralForms(other: '{0} dặm')),
      gram: ByStyle(
        long: PluralForms(other: '{0} gam'),
        short: _f23,
      ),
      kilogram: ByStyle(
        long: PluralForms(other: '{0} kilôgam'),
        short: _f25,
      ),
      ounce: ByStyle(
        long: PluralForms(other: '{0} aoxơ'),
        short: _f75,
      ),
      pound: ByStyle(
        long: PluralForms(other: '{0} pao'),
        short: _f77,
        narrow: _f175,
      ),
      celsius: ByStyle(
        long: PluralForms(other: '{0} độ C'),
        short: _f78,
      ),
      fahrenheit: ByStyle(
        long: PluralForms(other: '{0} độ F'),
        short: _f79,
      ),
      kilometerPerHour: ByStyle(
        long: PluralForms(other: '{0} kilômét/giờ'),
        short: _f31,
      ),
      milePerHour: ByStyle(
        long: PluralForms(other: '{0} dặm/giờ'),
        short: _f123,
      ),
      milliliter: ByStyle(
        long: PluralForms(other: '{0} mililít'),
        short: _f82,
      ),
      liter: ByStyle(
        long: PluralForms(other: '{0} lít'),
        short: _f242,
        narrow: _f243,
      ),
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} mét khối'),
        short: _f37,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} aoxơ chất lỏng'),
        short: _f46,
      ),
      gallon: _s275,
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} Aoxơ chất lỏng theo hệ đo lường Anh'),
        short: PluralForms(other: '{0} fl oz Anh'),
        narrow: _f619,
      ),
      gallonImperial: ByStyle(
        long: PluralForms(other: '{0} gallon Anh'),
        short: PluralForms(other: '{0} gal Anh'),
      ),
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} mét vuông'),
        short: _f38,
      ),
      hectare: ByStyle(
        long: PluralForms(other: '{0} héc-ta'),
        short: _f39,
        narrow: _f186,
      ),
      squareKilometer: ByStyle(
        long: PluralForms(other: '{0} kilômét vuông'),
        short: _f40,
      ),
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} feet vuông'),
        short: _f89,
      ),
      acre: ByStyle(long: PluralForms(other: '{0} mẫu')),
      squareMile: ByStyle(
        long: PluralForms(other: '{0} dặm vuông'),
        short: _f128,
      ),
    ),
    unitLists: _s7,
    pluralRule: _plural1,
  ),
  'zh': CldrLocaleData(
    locale: 'zh',
    source: 'zh',
    region: 'CN',
    relative: _t12,
    units: _d13,
    unitLists: _s340,
    pluralRule: _plural4,
  ),
  'zh_CN': CldrLocaleData(
    locale: 'zh_CN',
    source: 'zh-Hans',
    region: 'CN',
    relative: _t12,
    units: _d13,
    unitLists: _s340,
    pluralRule: _plural4,
  ),
  'zh_HK': CldrLocaleData(
    locale: 'zh_HK',
    source: 'zh-Hant-HK',
    region: 'HK',
    relative: RelativeTimeData(
      second: ByStyle(
        long: _r32,
        narrow: RelativeUnit(future: _f515, past: _f516, current: '現在'),
      ),
      minute: ByStyle(
        long: RelativeUnit(future: _f734, past: _f735, current: '這分鐘'),
        narrow: RelativeUnit(future: _f517, past: _f518, current: '這分鐘'),
      ),
      hour: ByStyle(
        long: RelativeUnit(future: _f736, past: _f737, current: '這個小時'),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0}小時後'),
          past: PluralForms(other: '{0}小時前'),
          current: '這個小時',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: _f519,
          past: _f520,
          beforePrevious: '前日',
          previous: '昨日',
          current: '今日',
          next: '明日',
          afterNext: '後日',
        ),
        narrow: RelativeUnit(
          future: _f521,
          past: _f522,
          beforePrevious: '前日',
          previous: '昨日',
          current: '今日',
          next: '明日',
          afterNext: '後日',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} 星期後'),
          past: PluralForms(other: '{0} 星期前'),
          previous: '上星期',
          current: '本星期',
          next: '下星期',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '{0}星期後'),
          past: PluralForms(other: '{0}星期前'),
          previous: '上星期',
          current: '本星期',
          next: '下星期',
        ),
      ),
      month: ByStyle(
        long: _r33,
        narrow: RelativeUnit(
          future: PluralForms(other: '{0}個月後'),
          past: PluralForms(other: '{0}個月前'),
          previous: '上個月',
          current: '本月',
          next: '下個月',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: _f738,
          past: _f739,
          previous: '上一季',
          current: '今季',
          next: '下一季',
        ),
        short: RelativeUnit(
          future: _f738,
          past: _f739,
          previous: '上季',
          current: '今季',
          next: '下季',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: '+{0}Q'),
          past: PluralForms(other: '-{0}Q'),
          previous: '上季',
          current: '今季',
          next: '下季',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: _f523,
          past: _f524,
          previous: '上年',
          current: '今年',
          next: '下年',
        ),
        narrow: RelativeUnit(
          future: _f525,
          past: _f526,
          previous: '上年',
          current: '今年',
          next: '下年',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(long: _f527, narrow: _f720),
      minute: ByStyle(
        long: _f740,
        narrow: PluralForms(other: '{0}分'),
      ),
      hour: ByStyle(
        long: _f741,
        narrow: PluralForms(other: '{0}小時'),
      ),
      day: ByStyle(
        long: _f528,
        narrow: PluralForms(other: '{0}日'),
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} 星期'),
        narrow: PluralForms(other: '{0}週'),
      ),
      month: ByStyle(
        long: _f742,
        narrow: PluralForms(other: '{0}個月'),
      ),
      year: ByStyle(long: _f529, narrow: _f721),
      byte: ByStyle(
        long: PluralForms(other: '{0} 位元組'),
        short: _f147,
        narrow: _f565,
      ),
      kilobyte: _s341,
      megabyte: _s342,
      gigabyte: _s343,
      terabyte: _s344,
      petabyte: _s345,
      meter: ByStyle(
        long: PluralForms(other: '{0} 米'),
        narrow: _f722,
      ),
      kilometer: _s346,
      foot: ByStyle(
        long: PluralForms(other: '{0} 呎'),
        short: _f724,
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} 哩'),
        narrow: PluralForms(other: '{0}哩'),
      ),
      gram: _s347,
      kilogram: _s348,
      ounce: ByStyle(long: PluralForms(other: '{0} 安士')),
      pound: _s349,
      celsius: _s350,
      fahrenheit: _s291,
      kilometerPerHour: ByStyle(
        long: _f743,
        short: PluralForms(other: '{0} 公里每小時'),
        narrow: _f153,
      ),
      milePerHour: ByStyle(
        long: _f744,
        short: PluralForms(other: '{0} 英里每小時'),
        narrow: _f32,
      ),
      milliliter: _s351,
      liter: _s352,
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} 立方米'),
        narrow: _f745,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} 液安士'),
        narrow: _f731,
      ),
      gallon: _s353,
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} 英制液安士'),
        narrow: PluralForms(other: '{0}英液安士'),
      ),
      gallonImperial: _s354,
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} 平方米'),
        narrow: _f185,
      ),
      hectare: _s355,
      squareKilometer: _s356,
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} 平方呎'),
        narrow: _f188,
      ),
      acre: _s357,
      squareMile: ByStyle(long: _f746, narrow: _f189),
    ),
    unitLists: _s292,
    pluralRule: _plural4,
  ),
  'zh_TW': CldrLocaleData(
    locale: 'zh_TW',
    source: 'zh-Hant',
    region: 'TW',
    relative: RelativeTimeData(
      second: ByStyle(long: _r32),
      minute: ByStyle(
        long: RelativeUnit(future: _f734, past: _f735, current: '這一分鐘'),
      ),
      hour: ByStyle(
        long: RelativeUnit(future: _f736, past: _f737, current: '這一小時'),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} 天後'),
          past: PluralForms(other: '{0} 天前'),
          beforePrevious: '前天',
          previous: '昨天',
          current: '今天',
          next: '明天',
          afterNext: '後天',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: '{0} 週後'),
          past: PluralForms(other: '{0} 週前'),
          previous: '上週',
          current: '本週',
          next: '下週',
        ),
      ),
      month: ByStyle(long: _r33),
      quarter: ByStyle(
        long: RelativeUnit(
          future: _f738,
          past: _f739,
          previous: '上一季',
          current: '這一季',
          next: '下一季',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: _f523,
          past: _f524,
          previous: '去年',
          current: '今年',
          next: '明年',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(long: _f527),
      minute: ByStyle(long: _f740),
      hour: ByStyle(long: _f741),
      day: ByStyle(long: PluralForms(other: '{0} 天')),
      week: ByStyle(long: PluralForms(other: '{0} 週')),
      month: ByStyle(long: _f742),
      year: ByStyle(long: _f529),
      byte: ByStyle(long: _f147, narrow: _f565),
      kilobyte: _s341,
      megabyte: _s342,
      gigabyte: _s343,
      terabyte: _s344,
      petabyte: _s345,
      meter: ByStyle(
        long: PluralForms(other: '{0} 公尺'),
        narrow: PluralForms(other: '{0}公尺'),
      ),
      kilometer: _s346,
      foot: ByStyle(
        long: PluralForms(other: '{0} 英尺'),
        short: _f724,
      ),
      mile: ByStyle(
        long: PluralForms(other: '{0} 英里'),
        narrow: _f725,
      ),
      gram: _s347,
      kilogram: _s348,
      ounce: ByStyle(
        long: PluralForms(other: '{0} 盎司'),
        narrow: _f727,
      ),
      pound: _s349,
      celsius: _s350,
      fahrenheit: _s291,
      kilometerPerHour: ByStyle(
        long: _f743,
        short: PluralForms(other: '{0} 公里/小時'),
        narrow: PluralForms(other: '{0}公里/小時'),
      ),
      milePerHour: ByStyle(
        long: _f744,
        short: PluralForms(other: '{0} 英里/小時'),
        narrow: PluralForms(other: '{0}英里/小時'),
      ),
      milliliter: _s351,
      liter: _s352,
      cubicMeter: ByStyle(
        long: PluralForms(other: '{0} 立方公尺'),
        narrow: _f745,
      ),
      fluidOunce: ByStyle(
        long: PluralForms(other: '{0} 液盎司'),
        narrow: _f731,
      ),
      gallon: _s353,
      fluidOunceImperial: ByStyle(
        long: PluralForms(other: '{0} 英液盎司'),
        narrow: PluralForms(other: '{0}英液盎司'),
      ),
      gallonImperial: _s354,
      squareMeter: ByStyle(
        long: PluralForms(other: '{0} 平方公尺'),
        narrow: _f185,
      ),
      hectare: _s355,
      squareKilometer: _s356,
      squareFoot: ByStyle(
        long: PluralForms(other: '{0} 平方英尺'),
        narrow: _f732,
      ),
      acre: _s357,
      squareMile: ByStyle(long: _f746, narrow: _f733),
    ),
    unitLists: _s292,
    pluralRule: _plural4,
  ),
  'zu': CldrLocaleData(
    locale: 'zu',
    source: 'zu',
    region: 'ZA',
    relative: RelativeTimeData(
      second: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'kumasekhondi angu-{0} ezayo'),
          past: PluralForms(other: '{0} amasekhondi edlule'),
          current: 'manje',
        ),
      ),
      minute: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'kumaminithi angu-{0} ezayo'),
          past: _f747,
          current: 'leli minithi',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'kumaminithi angu-{0}'),
          past: _f747,
          current: 'leli minithi',
        ),
      ),
      hour: ByStyle(
        long: RelativeUnit(
          future: _f748,
          past: PluralForms(other: 'emahoreni angu-{0} edlule'),
          current: 'leli hora',
        ),
        narrow: RelativeUnit(
          future: _f748,
          past: PluralForms(
            other: '{0} amahora edlule',
            one: '{0} amphora edlule',
          ),
          current: 'leli hora',
        ),
      ),
      day: ByStyle(
        long: RelativeUnit(
          future: _f749,
          past: PluralForms(other: 'ezinsukwini ezingu-{0} ezedlule.'),
          beforePrevious: 'usuku olwandulela olwayizolo',
          previous: 'izolo',
          current: 'namhlanje',
          next: 'kusasa',
          afterNext: 'usuku olulandela olwakusasa',
        ),
        short: RelativeUnit(
          future: _f749,
          past: PluralForms(other: '{0} izinsuku ezedlule'),
          beforePrevious: 'usuku olwandulela olwayizolo',
          previous: 'izolo',
          current: 'namhlanje',
          next: 'kusasa',
          afterNext: 'usuku olulandela olwakusasa',
        ),
      ),
      week: ByStyle(
        long: RelativeUnit(
          future: PluralForms(other: 'emavikini angu-{0}'),
          past: _f750,
          previous: 'iviki eledlule',
          current: 'leli viki',
          next: 'iviki elizayo',
        ),
        short: RelativeUnit(
          future: PluralForms(other: 'emavikini angu-{0} ezayo'),
          past: _f750,
          previous: 'iviki eledlule',
          current: 'leli viki',
          next: 'iviki elizayo',
        ),
      ),
      month: ByStyle(
        long: RelativeUnit(
          future: _f751,
          past: PluralForms(
            other: '{0} izinyanga ezedlule',
            one: '{0} inyanga edlule',
          ),
          previous: 'inyanga edlule',
          current: 'le nyanga',
          next: 'inyanga ezayo',
        ),
        short: RelativeUnit(
          future: _f751,
          past: _f752,
          previous: 'inyanga edlule',
          current: 'le nyanga',
          next: 'inyanga ezayo',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'enyangeni engu-{0} ezayo'),
          past: _f752,
          previous: 'inyanga edlule',
          current: 'le nyanga',
          next: 'inyanga ezayo',
        ),
      ),
      quarter: ByStyle(
        long: RelativeUnit(
          future: _f753,
          past: PluralForms(other: '{0} amakota adlule'),
          previous: 'ikota edlule',
          current: 'le kota',
          next: 'ikota ezayo',
        ),
        short: RelativeUnit(
          future: _f753,
          past: _f754,
          previous: 'ikota edlule',
          current: 'le kota',
          next: 'ikota ezayo',
        ),
        narrow: RelativeUnit(
          future: PluralForms(other: 'kumakota angu-{0}'),
          past: _f754,
          previous: 'ikota edlule',
          current: 'le kota',
          next: 'ikota ezayo',
        ),
      ),
      year: ByStyle(
        long: RelativeUnit(
          future: _f755,
          past: PluralForms(other: '{0} iminyaka edlule'),
          previous: 'onyakeni odlule',
          current: 'kulo nyaka',
          next: 'unyaka ozayo',
        ),
        short: RelativeUnit(
          future: _f755,
          past: PluralForms(
            other: '{0} unyaka odlule',
            one: '{0} iminyaka edlule',
          ),
          previous: 'onyakeni odlule',
          current: 'kulo nyaka',
          next: 'unyaka ozayo',
        ),
      ),
    ),
    units: UnitData(
      second: ByStyle(
        long: PluralForms(other: '{0} amasekhondi', one: '{0} isekhondi'),
        short: _f298,
        narrow: _f141,
      ),
      minute: ByStyle(
        long: PluralForms(other: '{0} amaminithi', one: '{0} iminithi'),
        short: PluralForms(other: '{0} iminithi'),
        narrow: PluralForms(other: '{0} umzuzu'),
      ),
      hour: ByStyle(
        long: PluralForms(other: '{0} amahora', one: '{0} ihora'),
        short: PluralForms(other: '{0} hr', one: '{0} hora'),
        narrow: PluralForms(other: '{0} hora'),
      ),
      day: ByStyle(
        long: PluralForms(other: '{0} izinsuku', one: '{0} usuku'),
        narrow: PluralForms(other: '{0} suku', one: '{0} usuku'),
      ),
      week: ByStyle(
        long: PluralForms(other: '{0} amaviki', one: '{0} iviki'),
        short: PluralForms(other: '{0} amaviki', one: '{0} viki'),
        narrow: _f145,
      ),
      month: ByStyle(
        long: PluralForms(other: '{0} izinyanga', one: '{0} inyanga'),
        short: PluralForms(other: '{0} izinyanga', one: '{0} nyanga'),
        narrow: _f18,
      ),
      year: _s43,
      byte: ByStyle(
        long: PluralForms(other: '{0} ama-bytes', one: '{0} i-byte'),
        short: _f147,
        narrow: _f239,
      ),
      kilobyte: ByStyle(
        long: _f7,
        narrow: PluralForms(other: '{0} kB', one: '{0}Mb'),
      ),
      megabyte: _s342,
      gigabyte: _s343,
      terabyte: _s344,
      petabyte: _s345,
      meter: _s42,
      kilometer: _s50,
      foot: ByStyle(
        long: _f72,
        narrow: PluralForms(other: '{0} ft', one: '{0}′'),
      ),
      mile: ByStyle(long: _f122, narrow: _f171),
      gram: _s53,
      kilogram: _s54,
      ounce: ByStyle(long: _f75, narrow: _f174),
      pound: ByStyle(long: _f77, narrow: _f240),
      celsius: ByStyle(long: _f78, narrow: _f29),
      fahrenheit: _s58,
      kilometerPerHour: ByStyle(
        long: _f31,
        narrow: PluralForms(other: '{0} km/h', one: '{0}kph'),
      ),
      milePerHour: ByStyle(long: _f148, narrow: _f32),
      milliliter: ByStyle(
        long: _f82,
        narrow: PluralForms(other: '{0}cL'),
      ),
      liter: _s62,
      cubicMeter: ByStyle(long: _f37, narrow: _f180),
      fluidOunce: _s8,
      gallon: ByStyle(long: _f154, narrow: _f182),
      fluidOunceImperial: _s315,
      gallonImperial: _s316,
      squareMeter: ByStyle(
        long: _f38,
        narrow: PluralForms(other: '{0}m²', one: '{0} m²'),
      ),
      hectare: ByStyle(long: _f39, narrow: _f186),
      squareKilometer: ByStyle(long: _f40, narrow: _f187),
      squareFoot: _s70,
      acre: ByStyle(long: _f149, narrow: _f185),
      squareMile: ByStyle(
        long: _f128,
        narrow: PluralForms(other: '{0}dunam'),
      ),
    ),
    unitLists: ByStyle(
      long: _l0,
      narrow: ListPattern(
        two: '{0}, {1}',
        start: '{0}, {1}',
        middle: '{0}, {1}',
        end: '{0} {1}',
      ),
    ),
    pluralRule: _plural1,
  ),
};
const PluralForms _f0 = PluralForms(other: '{0} min.');
const PluralForms _f1 = PluralForms(other: '{0} uur');
const PluralForms _f2 = PluralForms(other: '{0} u.');
const PluralForms _f3 = PluralForms(other: '{0} d.');
const PluralForms _f4 = PluralForms(other: '{0} md.');
const PluralForms _f5 = PluralForms(other: '{0} jaar');
const PluralForms _f6 = PluralForms(other: '{0} B');
const PluralForms _f7 = PluralForms(other: '{0} kB');
const PluralForms _f8 = PluralForms(other: '{0}kB');
const PluralForms _f9 = PluralForms(other: '{0} MB');
const PluralForms _f10 = PluralForms(other: '{0}MB');
const PluralForms _f11 = PluralForms(other: '{0} GB');
const PluralForms _f12 = PluralForms(other: '{0}GB');
const PluralForms _f13 = PluralForms(other: '{0} TB');
const PluralForms _f14 = PluralForms(other: '{0}TB');
const PluralForms _f15 = PluralForms(other: '{0} PB');
const PluralForms _f16 = PluralForms(other: '{0}PB');
const PluralForms _f17 = PluralForms(other: '{0} meter');
const PluralForms _f18 = PluralForms(other: '{0} m');
const ByStyle<PluralForms> _s0 = ByStyle(long: _f17, short: _f18);
const PluralForms _f19 = PluralForms(other: '{0} kilometer');
const PluralForms _f20 = PluralForms(other: '{0} km');
const ByStyle<PluralForms> _s1 = ByStyle(long: _f19, short: _f20);
const PluralForms _f21 = PluralForms(other: '{0} voet');
const PluralForms _f22 = PluralForms(other: '{0} gram');
const PluralForms _f23 = PluralForms(other: '{0} g');
const PluralForms _f24 = PluralForms(other: '{0} kilogram');
const PluralForms _f25 = PluralForms(other: '{0} kg');
const PluralForms _f26 = PluralForms(other: '{0}\u{A0}kg');
const PluralForms _f27 = PluralForms(other: '{0} °C');
const PluralForms _f28 = PluralForms(other: '{0} °F');
const PluralForms _f29 = PluralForms(other: '{0}°');
const PluralForms _f30 = PluralForms(other: '{0} kilometer per uur');
const PluralForms _f31 = PluralForms(other: '{0} km/h');
const PluralForms _f32 = PluralForms(other: '{0}mph');
const PluralForms _f33 = PluralForms(other: '{0} milliliter');
const PluralForms _f34 = PluralForms(other: '{0} ml');
const ByStyle<PluralForms> _s2 = ByStyle(long: _f33, short: _f34);
const PluralForms _f35 = PluralForms(other: '{0} liter');
const PluralForms _f36 = PluralForms(other: '{0} l');
const ByStyle<PluralForms> _s3 = ByStyle(long: _f35, short: _f36);
const PluralForms _f37 = PluralForms(other: '{0} m³');
const ByStyle<PluralForms> _s4 = ByStyle(
  long: PluralForms(other: '{0} kubieke meter'),
  short: _f37,
);
const PluralForms _f38 = PluralForms(other: '{0} m²');
const ByStyle<PluralForms> _s5 = ByStyle(
  long: PluralForms(other: '{0} vierkante meter'),
  short: _f38,
);
const PluralForms _f39 = PluralForms(other: '{0} ha');
const PluralForms _f40 = PluralForms(other: '{0} km²');
const ByStyle<PluralForms> _s6 = ByStyle(
  long: PluralForms(other: '{0} vierkante kilometer'),
  short: _f40,
);
const PluralForms _f41 = PluralForms(other: '{0} vierkante voet');
const PluralForms _f42 = PluralForms(other: '{0} acre');
const PluralForms _f43 = PluralForms(other: '{0}ac');
const ListPattern _l0 = ListPattern(
  two: '{0}, {1}',
  start: '{0}, {1}',
  middle: '{0}, {1}',
  end: '{0}, {1}',
);
const ListPattern _l1 = ListPattern(
  two: '{0} {1}',
  start: '{0} {1}',
  middle: '{0} {1}',
  end: '{0} {1}',
);
const ByStyle<ListPattern> _s7 = ByStyle(long: _l0, narrow: _l1);
const PluralForms _f44 = PluralForms(other: 'በ{0} ዓመታት ውስጥ');
const PluralForms _f45 = PluralForms(other: '{0} ሰ');
const PluralForms _f46 = PluralForms(other: '{0} fl oz');
const ByStyle<PluralForms> _s8 = ByStyle(long: _f46);
const PluralForms _f47 = PluralForms(other: '{0} fl oz Imp.');
const PluralForms _f48 = PluralForms(other: '{0} gal Imp.');
const ByStyle<PluralForms> _s9 = ByStyle(long: _f48);
const PluralForms _f49 = PluralForms(
  other: 'خلال {0} ثانية',
  one: 'خلال ثانية واحدة',
  two: 'خلال ثانيتين',
  few: 'خلال {0} ثوانٍ',
);
const PluralForms _f50 = PluralForms(
  other: 'قبل {0} أسبوع',
  one: 'قبل أسبوع واحد',
  two: 'قبل أسبوعين',
  few: 'قبل {0} أسابيع',
  many: 'قبل {0} أسبوعًا',
);
const RelativeUnit _r0 = RelativeUnit(
  future: PluralForms(
    other: 'خلال {0} أسبوع',
    one: 'خلال أسبوع واحد',
    two: 'خلال أسبوعين',
    few: 'خلال {0} أسابيع',
    many: 'خلال {0} أسبوعًا',
  ),
  past: _f50,
  previous: 'الأسبوع الماضي',
  current: 'هذا الأسبوع',
  next: 'الأسبوع القادم',
);
const PluralForms _f51 = PluralForms(
  other: 'خلال {0} شهر',
  one: 'خلال شهر واحد',
  two: 'خلال شهرين',
  few: 'خلال {0} أشهر',
  many: 'خلال {0} شهرًا',
);
const RelativeUnit _r1 = RelativeUnit(
  future: _f51,
  past: PluralForms(
    other: 'قبل {0} شهر',
    one: 'قبل شهر واحد',
    two: 'قبل شهرين',
    few: 'قبل {0} أشهر',
    many: 'قبل {0} شهرًا',
  ),
  previous: 'الشهر الماضي',
  current: 'هذا الشهر',
  next: 'الشهر القادم',
);
const RelativeTimeData _t0 = RelativeTimeData(
  second: ByStyle(
    long: RelativeUnit(
      future: _f49,
      past: PluralForms(
        other: 'قبل {0} ثانية',
        one: 'قبل ثانية واحدة',
        two: 'قبل ثانيتين',
        few: 'قبل {0} ثوانِ',
      ),
      current: 'الآن',
    ),
    short: RelativeUnit(
      future: _f49,
      past: PluralForms(
        other: 'قبل {0} ثانية',
        one: 'قبل ثانية واحدة',
        two: 'قبل ثانيتين',
        few: 'قبل {0} ثوانٍ',
      ),
      current: 'الآن',
    ),
  ),
  minute: ByStyle(
    long: RelativeUnit(
      future: PluralForms(
        other: 'خلال {0} دقيقة',
        one: 'خلال دقيقة واحدة',
        two: 'خلال دقيقتين',
        few: 'خلال {0} دقائق',
      ),
      past: PluralForms(
        other: 'قبل {0} دقيقة',
        one: 'قبل دقيقة واحدة',
        two: 'قبل دقيقتين',
        few: 'قبل {0} دقائق',
      ),
      current: 'هذه الدقيقة',
    ),
  ),
  hour: ByStyle(
    long: RelativeUnit(
      future: PluralForms(
        other: 'خلال {0} ساعة',
        one: 'خلال ساعة واحدة',
        two: 'خلال ساعتين',
        few: 'خلال {0} ساعات',
      ),
      past: PluralForms(
        other: 'قبل {0} ساعة',
        one: 'قبل ساعة واحدة',
        two: 'قبل ساعتين',
        few: 'قبل {0} ساعات',
      ),
      current: 'الساعة الحالية',
    ),
  ),
  day: ByStyle(
    long: RelativeUnit(
      future: PluralForms(
        other: 'خلال {0} يوم',
        one: 'خلال يوم واحد',
        two: 'خلال يومين',
        few: 'خلال {0} أيام',
        many: 'خلال {0} يومًا',
      ),
      past: PluralForms(
        other: 'قبل {0} يوم',
        one: 'قبل يوم واحد',
        two: 'قبل يومين',
        few: 'قبل {0} أيام',
        many: 'قبل {0} يومًا',
      ),
      beforePrevious: 'أول أمس',
      previous: 'أمس',
      current: 'اليوم',
      next: 'غدًا',
      afterNext: 'بعد الغد',
    ),
  ),
  week: ByStyle(
    long: _r0,
    short: RelativeUnit(
      future: PluralForms(
        other: 'خلال {0} أسبوع',
        one: 'خلال أسبوع واحد',
        two: 'خلال {0} أسبوعين',
        few: 'خلال {0} أسابيع',
        many: 'خلال {0} أسبوعًا',
      ),
      past: _f50,
      previous: 'الأسبوع الماضي',
      current: 'هذا الأسبوع',
      next: 'الأسبوع القادم',
    ),
    narrow: _r0,
  ),
  month: ByStyle(
    long: _r1,
    short: RelativeUnit(
      future: _f51,
      past: PluralForms(
        other: 'قبل {0} شهر',
        one: 'قبل شهر واحد',
        two: 'قبل شهرين',
        few: 'خلال {0} أشهر',
        many: 'قبل {0} شهرًا',
      ),
      previous: 'الشهر الماضي',
      current: 'هذا الشهر',
      next: 'الشهر القادم',
    ),
    narrow: _r1,
  ),
  quarter: ByStyle(
    long: RelativeUnit(
      future: PluralForms(
        other: 'خلال {0} ربع سنة',
        one: 'خلال ربع سنة واحد',
        two: 'خلال ربعي سنة',
        few: 'خلال {0} أرباع سنة',
      ),
      past: PluralForms(
        other: 'قبل {0} ربع سنة',
        one: 'قبل ربع سنة واحد',
        two: 'قبل ربعي سنة',
        few: 'قبل {0} أرباع سنة',
      ),
      previous: 'الربع الأخير',
      current: 'هذا الربع',
      next: 'الربع القادم',
    ),
  ),
  year: ByStyle(
    long: RelativeUnit(
      future: PluralForms(
        other: 'خلال {0} سنة',
        one: 'خلال سنة واحدة',
        two: 'خلال سنتين',
        few: 'خلال {0} سنوات',
      ),
      past: PluralForms(
        other: 'قبل {0} سنة',
        one: 'قبل سنة واحدة',
        two: 'قبل سنتين',
        few: 'قبل {0} سنوات',
      ),
      previous: 'السنة الماضية',
      current: 'السنة الحالية',
      next: 'السنة القادمة',
    ),
  ),
);
const PluralForms _f52 = PluralForms(other: '{0} متر مربع');
const UnitData _d0 = UnitData(
  second: ByStyle(
    long: PluralForms(
      other: '{0} ثانية',
      one: 'ثانية',
      two: 'ثانيتان',
      few: '{0} ثوان',
    ),
    short: PluralForms(other: '{0} ث'),
  ),
  minute: ByStyle(
    long: PluralForms(
      other: '{0} دقيقة',
      one: 'دقيقة',
      two: 'دقيقتان',
      few: '{0} دقائق',
    ),
    short: PluralForms(other: '{0} د'),
  ),
  hour: ByStyle(
    long: PluralForms(
      other: '{0} ساعة',
      one: 'ساعة',
      two: 'ساعتان',
      few: '{0} ساعات',
    ),
    short: PluralForms(other: '{0} س'),
  ),
  day: ByStyle(
    long: PluralForms(
      other: '{0} يوم',
      one: 'يوم',
      two: 'يومان',
      few: '{0} أيام',
      many: '{0} يومًا',
    ),
    narrow: PluralForms(other: '{0} ي'),
  ),
  week: ByStyle(
    long: PluralForms(
      other: '{0} أسبوع',
      one: 'أسبوع',
      two: 'أسبوعان',
      few: '{0} أسابيع',
      many: '{0} أسبوعًا',
    ),
    narrow: PluralForms(other: '{0} أ'),
  ),
  month: ByStyle(
    long: PluralForms(
      other: '{0} شهر',
      one: 'شهر',
      two: 'شهران',
      few: '{0} أشهر',
      many: '{0} شهرًا',
    ),
  ),
  year: ByStyle(
    long: PluralForms(
      other: '{0} سنة',
      one: 'سنة',
      two: 'سنتان',
      few: '{0} سنوات',
    ),
    short: PluralForms(
      other: '{0} سنة',
      one: 'سنة واحدة',
      two: 'سنتان',
      few: '{0} سنوات',
    ),
    narrow: PluralForms(other: '{0} سنة'),
  ),
  byte: ByStyle(
    long: PluralForms(other: '{0} بايت'),
    narrow: PluralForms(other: '{0} ب'),
  ),
  kilobyte: ByStyle(
    long: PluralForms(other: '{0} كيلوبايت'),
    narrow: PluralForms(other: '{0} ك.ب'),
  ),
  megabyte: ByStyle(
    long: PluralForms(other: '{0} ميغابايت'),
    short: PluralForms(other: '{0} م.ب'),
  ),
  gigabyte: ByStyle(
    long: PluralForms(other: '{0} غيغابايت'),
    short: PluralForms(other: '{0} غ.ب'),
  ),
  terabyte: ByStyle(
    long: PluralForms(other: '{0} تيرابايت'),
    narrow: PluralForms(other: '{0} ت.ب'),
  ),
  petabyte: ByStyle(long: PluralForms(other: '{0} بيتابايت')),
  meter: ByStyle(
    long: PluralForms(
      other: '{0} متر',
      one: 'متر',
      few: '{0} أمتار',
      many: '{0} مترًا',
    ),
    short: PluralForms(
      other: '{0} متر',
      one: 'متر',
      two: 'متران',
      few: '{0} أمتار',
      many: '{0} مترًا',
    ),
    narrow: PluralForms(other: '{0} م'),
  ),
  kilometer: ByStyle(
    long: PluralForms(
      other: '{0} كيلومتر',
      few: '{0} كيلومترات',
      many: '{0} كيلومترًا',
    ),
    short: PluralForms(other: '{0} كم'),
  ),
  foot: ByStyle(
    long: PluralForms(other: '{0} قدم', one: 'قدم'),
    narrow: PluralForms(other: '{0} قدم', one: 'قدم', many: '{0} قدمًا'),
  ),
  mile: ByStyle(
    long: PluralForms(
      other: '{0} ميل',
      one: 'ميل',
      two: 'ميلان',
      few: '{0} أميال',
      many: '{0} ميلاً',
    ),
    short: PluralForms(other: '{0} ميل', one: 'ميل'),
    narrow: PluralForms(other: '{0} ميل', few: '{0} أميال', many: '{0} ميلاً'),
  ),
  gram: ByStyle(
    long: PluralForms(
      other: '{0} غرام',
      one: 'غرام',
      two: 'غرامان',
      few: '{0} غرامات',
      many: '{0} غرامًا',
    ),
    short: PluralForms(other: '{0} غرام', one: 'غرام'),
    narrow: PluralForms(other: '{0} غ'),
  ),
  kilogram: ByStyle(
    long: PluralForms(other: '{0} كيلوغرام'),
    short: PluralForms(other: '{0} كغم'),
    narrow: PluralForms(other: '{0} كغ'),
  ),
  ounce: ByStyle(
    long: PluralForms(other: '{0} أونصة'),
    short: PluralForms(other: '{0} أونصة', one: 'أونصة'),
  ),
  pound: ByStyle(
    long: PluralForms(other: '{0} رطل', two: 'رطلان', many: '{0} رطلًا'),
    short: PluralForms(other: '{0} رطل'),
  ),
  celsius: ByStyle(
    long: PluralForms(other: '{0} درجة مئوية'),
    short: PluralForms(other: '{0}°م'),
  ),
  fahrenheit: ByStyle(
    long: PluralForms(other: '{0} درجة فهرنهايت'),
    short: PluralForms(other: '{0}°ف'),
  ),
  kilometerPerHour: ByStyle(
    long: PluralForms(other: '{0} كيلومتر في الساعة'),
    short: PluralForms(other: '{0} كم/س'),
  ),
  milePerHour: ByStyle(
    long: PluralForms(other: '{0} ميل في الساعة'),
    short: PluralForms(other: '{0} ميل/س'),
  ),
  milliliter: ByStyle(
    long: PluralForms(other: '{0} مليلتر'),
    short: PluralForms(other: '{0} ملتر'),
  ),
  liter: ByStyle(
    long: PluralForms(other: '{0} لتر', one: 'لتر'),
    narrow: PluralForms(other: '{0} ل'),
  ),
  cubicMeter: ByStyle(
    long: PluralForms(other: '{0} متر مكعب'),
    short: PluralForms(other: '{0} م³'),
  ),
  fluidOunce: ByStyle(
    long: PluralForms(
      other: '{0} أونصة سائلة',
      one: 'أونصة سائلة',
      two: 'أونصتان سائلتان',
    ),
    short: PluralForms(
      other: '{0} أونصة سائلة',
      one: 'أونصة س',
      two: '{0} أونصة س',
      few: '{0} أونصات سائلة',
      many: '{0} أونصة س',
    ),
    narrow: PluralForms(other: '{0} أونصة س', one: 'أونصة س'),
  ),
  gallon: ByStyle(
    long: PluralForms(other: '{0} غالون', one: 'غالون'),
  ),
  fluidOunceImperial: ByStyle(
    long: PluralForms(
      other: '{0} أونصة سائلة إمبراطورية',
      two: 'أونصتان سائلتان إمبراطوريتان',
      few: '{0} أونصات سائلة إمبراطورية',
    ),
    short: PluralForms(
      other: '{0} أونصة سائلة إمبراطورية',
      one: 'أونصة سائلة إمبراطورية',
    ),
    narrow: PluralForms(
      other: '{0} أونصة س إمبراطورية',
      one: 'أونصة س إمبراطورية',
    ),
  ),
  gallonImperial: ByStyle(
    long: PluralForms(other: '{0} غالون إمبراطوري', one: 'غالون إمبراطوري'),
    short: PluralForms(other: '{0} غالون إمبراطوري'),
  ),
  squareMeter: ByStyle(
    long: _f52,
    short: PluralForms(other: '{0} م²'),
  ),
  hectare: ByStyle(long: PluralForms(other: '{0} هكتار')),
  squareKilometer: ByStyle(
    long: PluralForms(other: '{0} كيلومتر مربع'),
    short: PluralForms(other: '{0} كم²'),
  ),
  squareFoot: ByStyle(
    long: PluralForms(other: '{0} قدم مربعة', one: 'قدم مربعة'),
    short: PluralForms(other: '{0} قدم²'),
  ),
  acre: ByStyle(
    long: PluralForms(other: '{0} فدان', one: 'فدان'),
  ),
  squareMile: ByStyle(
    long: PluralForms(other: '{0} ميل مربع'),
    short: PluralForms(other: '{0} ميل²'),
  ),
);
const ByStyle<ListPattern> _s10 = ByStyle(
  long: ListPattern(
    two: '{0} و{1}',
    start: '{0}، و{1}',
    middle: '{0}، و{1}',
    end: '{0}، و{1}',
  ),
  narrow: ListPattern(
    two: '{0} و{1}',
    start: '{0} و{1}',
    middle: '{0} و{1}',
    end: '{0} و{1}',
  ),
);
const PluralForms _f53 = PluralForms(other: '{0} মাহত');
const PluralForms _f54 = PluralForms(other: '{0} মাহ পূৰ্বে');
const PluralForms _f55 = PluralForms(other: '{0} মিনিট');
const PluralForms _f56 = PluralForms(other: '{0} ঘণ্টা');
const ByStyle<PluralForms> _s11 = ByStyle(long: PluralForms(other: '{0} দিন'));
const ByStyle<PluralForms> _s12 = ByStyle(
  long: PluralForms(other: '{0} সপ্তাহ'),
);
const PluralForms _f57 = PluralForms(other: '{0} বাইট');
const PluralForms _f58 = PluralForms(other: '{0} কিলোবাইট');
const PluralForms _f59 = PluralForms(other: '{0} মেগাবাইট');
const PluralForms _f60 = PluralForms(other: '{0} গিগাবাইট');
const PluralForms _f61 = PluralForms(other: '{0} মিঃ');
const PluralForms _f62 = PluralForms(other: '{0} ফুট');
const PluralForms _f63 = PluralForms(other: '{0} মাইল');
const ByStyle<PluralForms> _s13 = ByStyle(
  long: PluralForms(other: '{0} আউন্স'),
);
const PluralForms _f64 = PluralForms(other: '{0} ফ্লুইড আউন্স');
const PluralForms _f65 = PluralForms(other: '{0} saat sonra');
const PluralForms _f66 = PluralForms(other: '{0} gün sonra');
const PluralForms _f67 = PluralForms(other: '{0} ay sonra');
const PluralForms _f68 = PluralForms(other: '{0} saat');
const PluralForms _f69 = PluralForms(other: '{0} gün');
const PluralForms _f70 = PluralForms(other: '{0} ay');
const ByStyle<PluralForms> _s14 = ByStyle(long: PluralForms(other: '{0} bayt'));
const ByStyle<PluralForms> _s15 = ByStyle(
  long: PluralForms(other: '{0} kilobayt'),
  short: _f7,
);
const ByStyle<PluralForms> _s16 = ByStyle(
  long: PluralForms(other: '{0} terabayt'),
  short: _f13,
);
const ByStyle<PluralForms> _s17 = ByStyle(
  long: PluralForms(other: '{0} petabayt'),
  short: _f15,
);
const ByStyle<PluralForms> _s18 = ByStyle(
  long: PluralForms(other: '{0} metr'),
  short: _f18,
);
const ByStyle<PluralForms> _s19 = ByStyle(
  long: PluralForms(other: '{0} kilometr'),
  short: _f20,
);
const PluralForms _f71 = PluralForms(other: '{0} fut');
const PluralForms _f72 = PluralForms(other: '{0} ft');
const PluralForms _f73 = PluralForms(other: '{0} mil');
const ByStyle<PluralForms> _s20 = ByStyle(long: _f73);
const PluralForms _f74 = PluralForms(other: '{0} unsiya');
const PluralForms _f75 = PluralForms(other: '{0} oz');
const PluralForms _f76 = PluralForms(other: '{0} funt');
const PluralForms _f77 = PluralForms(other: '{0} lb');
const PluralForms _f78 = PluralForms(other: '{0}°C');
const PluralForms _f79 = PluralForms(other: '{0}°F');
const PluralForms _f80 = PluralForms(other: '{0} mil/saat');
const PluralForms _f81 = PluralForms(other: '{0} millilitr');
const PluralForms _f82 = PluralForms(other: '{0} mL');
const PluralForms _f83 = PluralForms(other: '{0} litr');
const ByStyle<PluralForms> _s21 = ByStyle(
  long: PluralForms(other: '{0} kub metr'),
  short: _f37,
);
const PluralForms _f84 = PluralForms(other: '{0}fl oz Im');
const PluralForms _f85 = PluralForms(other: '{0} kvadrat metr');
const PluralForms _f86 = PluralForms(other: '{0} hektar');
const ByStyle<PluralForms> _s22 = ByStyle(long: _f86, short: _f39);
const PluralForms _f87 = PluralForms(other: '{0} kvadrat kilometr');
const PluralForms _f88 = PluralForms(other: '{0} kvadrat fut');
const PluralForms _f89 = PluralForms(other: '{0} ft²');
const PluralForms _f90 = PluralForms(other: '{0} akr');
const PluralForms _f91 = PluralForms(other: '{0} ak');
const PluralForms _f92 = PluralForms(other: '{0} kvadrat mil');
const ByStyle<ListPattern> _s23 = ByStyle(long: _l0);
const PluralForms _f93 = PluralForms(other: '{0} с');
const ByStyle<PluralForms> _s24 = ByStyle(
  long: PluralForms(
    other: '{0} секунды',
    one: '{0} секунда',
    many: '{0} секунд',
  ),
  short: _f93,
);
const PluralForms _f94 = PluralForms(other: '{0} хв');
const PluralForms _f95 = PluralForms(other: '{0} мес.');
const PluralForms _f96 = PluralForms(other: '{0} г.');
const PluralForms _f97 = PluralForms(other: '{0} МБ');
const PluralForms _f98 = PluralForms(other: '{0} ГБ');
const PluralForms _f99 = PluralForms(other: '{0} ТБ');
const PluralForms _f100 = PluralForms(other: '{0} ПБ');
const PluralForms _f101 = PluralForms(other: '{0} м');
const PluralForms _f102 = PluralForms(other: '{0} км');
const PluralForms _f103 = PluralForms(other: '{0} фт');
const PluralForms _f104 = PluralForms(other: '{0} г');
const PluralForms _f105 = PluralForms(other: '{0} кг');
const PluralForms _f106 = PluralForms(other: '{0} унц.');
const PluralForms _f107 = PluralForms(other: '{0} мл');
const PluralForms _f108 = PluralForms(other: '{0} л');
const PluralForms _f109 = PluralForms(other: '{0} м³');
const PluralForms _f110 = PluralForms(other: '{0} гал');
const PluralForms _f111 = PluralForms(other: '{0} м²');
const PluralForms _f112 = PluralForms(other: '{0} га');
const PluralForms _f113 = PluralForms(other: '{0} км²');
const ByStyle<ListPattern> _s25 = ByStyle(long: _l1);
const PluralForms _f114 = PluralForms(other: '{0} секунди', one: '{0} секунда');
const PluralForms _f115 = PluralForms(other: '{0} сек');
const PluralForms _f116 = PluralForms(other: '{0} минути', one: '{0} минута');
const PluralForms _f117 = PluralForms(other: '{0} мин');
const PluralForms _f118 = PluralForms(other: '{0} часа', one: '{0} час');
const PluralForms _f119 = PluralForms(other: '{0} ч');
const PluralForms _f120 = PluralForms(other: '{0} д');
const PluralForms _f121 = PluralForms(other: '{0} седмици', one: '{0} седмица');
const ByStyle<PluralForms> _s26 = ByStyle(
  long: PluralForms(other: '{0} години', one: '{0} година'),
  short: PluralForms(other: '{0} год.'),
  narrow: _f96,
);
const PluralForms _f122 = PluralForms(other: '{0} mi');
const ByStyle<PluralForms> _s27 = ByStyle(
  long: PluralForms(other: '{0} грама', one: '{0} грам'),
  short: _f23,
);
const ByStyle<PluralForms> _s28 = ByStyle(
  long: PluralForms(other: '{0} килограма', one: '{0} килограм'),
  short: _f25,
);
const PluralForms _f123 = PluralForms(other: '{0} mph');
const PluralForms _f124 = PluralForms(other: '{0} fl oz US');
const PluralForms _f125 = PluralForms(other: '{0} галона', one: '{0} галон');
const PluralForms _f126 = PluralForms(other: '{0} gal US');
const PluralForms _f127 = PluralForms(
  other: '{0} имп. галона',
  one: '{0} имп. галон',
);
const ByStyle<PluralForms> _s29 = ByStyle(
  long: PluralForms(other: '{0} хектара', one: '{0} хектар'),
  short: _f39,
);
const PluralForms _f128 = PluralForms(other: '{0} mi²');
const ListPattern _l2 = ListPattern(
  two: '{0} и {1}',
  start: '{0}, {1}',
  middle: '{0}, {1}',
  end: '{0} и {1}',
);
const PluralForms _f129 = PluralForms(other: '+{0} s');
const PluralForms _f130 = PluralForms(other: '-{0} s');
const ByStyle<RelativeUnit> _s30 = ByStyle(
  long: RelativeUnit(future: _f129, past: _f130, current: 'now'),
);
const PluralForms _f131 = PluralForms(other: '+{0} min');
const PluralForms _f132 = PluralForms(other: '-{0} min');
const ByStyle<RelativeUnit> _s31 = ByStyle(
  long: RelativeUnit(future: _f131, past: _f132, current: 'this minute'),
);
const PluralForms _f133 = PluralForms(other: '+{0} h');
const PluralForms _f134 = PluralForms(other: '-{0} h');
const ByStyle<RelativeUnit> _s32 = ByStyle(
  long: RelativeUnit(future: _f133, past: _f134, current: 'this hour'),
);
const PluralForms _f135 = PluralForms(other: '+{0} d');
const PluralForms _f136 = PluralForms(other: '-{0} d');
const ByStyle<RelativeUnit> _s33 = ByStyle(
  long: RelativeUnit(
    future: PluralForms(other: '+{0} w'),
    past: PluralForms(other: '-{0} w'),
    previous: 'last week',
    current: 'this week',
    next: 'next week',
  ),
);
const PluralForms _f137 = PluralForms(other: '+{0} m');
const PluralForms _f138 = PluralForms(other: '-{0} m');
const ByStyle<RelativeUnit> _s34 = ByStyle(
  long: RelativeUnit(
    future: _f137,
    past: _f138,
    previous: 'last month',
    current: 'this month',
    next: 'next month',
  ),
);
const PluralForms _f139 = PluralForms(other: '+{0} Q');
const PluralForms _f140 = PluralForms(other: '-{0} Q');
const ByStyle<RelativeUnit> _s35 = ByStyle(
  long: RelativeUnit(
    future: _f139,
    past: _f140,
    previous: 'last quarter',
    current: 'this quarter',
    next: 'next quarter',
  ),
);
const ByStyle<RelativeUnit> _s36 = ByStyle(
  long: RelativeUnit(
    future: PluralForms(other: '+{0} y'),
    past: PluralForms(other: '-{0} y'),
    previous: 'last year',
    current: 'this year',
    next: 'next year',
  ),
);
const PluralForms _f141 = PluralForms(other: '{0} s');
const ByStyle<PluralForms> _s37 = ByStyle(long: _f141);
const PluralForms _f142 = PluralForms(other: '{0} min');
const ByStyle<PluralForms> _s38 = ByStyle(long: _f142);
const PluralForms _f143 = PluralForms(other: '{0} h');
const ByStyle<PluralForms> _s39 = ByStyle(long: _f143);
const PluralForms _f144 = PluralForms(other: '{0} d');
const ByStyle<PluralForms> _s40 = ByStyle(long: _f144);
const PluralForms _f145 = PluralForms(other: '{0} w');
const ByStyle<PluralForms> _s41 = ByStyle(long: _f145);
const ByStyle<PluralForms> _s42 = ByStyle(long: _f18);
const PluralForms _f146 = PluralForms(other: '{0} y');
const ByStyle<PluralForms> _s43 = ByStyle(long: _f146);
const PluralForms _f147 = PluralForms(other: '{0} byte');
const ByStyle<PluralForms> _s44 = ByStyle(long: _f147);
const ByStyle<PluralForms> _s45 = ByStyle(long: _f7);
const ByStyle<PluralForms> _s46 = ByStyle(long: _f9);
const ByStyle<PluralForms> _s47 = ByStyle(long: _f11);
const ByStyle<PluralForms> _s48 = ByStyle(long: _f13);
const ByStyle<PluralForms> _s49 = ByStyle(long: _f15);
const ByStyle<PluralForms> _s50 = ByStyle(long: _f20);
const ByStyle<PluralForms> _s51 = ByStyle(long: _f72);
const ByStyle<PluralForms> _s52 = ByStyle(long: _f122);
const ByStyle<PluralForms> _s53 = ByStyle(long: _f23);
const ByStyle<PluralForms> _s54 = ByStyle(long: _f25);
const ByStyle<PluralForms> _s55 = ByStyle(long: _f75);
const ByStyle<PluralForms> _s56 = ByStyle(long: _f77);
const ByStyle<PluralForms> _s57 = ByStyle(long: _f78);
const ByStyle<PluralForms> _s58 = ByStyle(long: _f79);
const ByStyle<PluralForms> _s59 = ByStyle(long: _f31);
const PluralForms _f148 = PluralForms(other: '{0} mi/h');
const ByStyle<PluralForms> _s60 = ByStyle(long: _f148);
const ByStyle<PluralForms> _s61 = ByStyle(long: _f82);
const ByStyle<PluralForms> _s62 = ByStyle(long: _f36);
const ByStyle<PluralForms> _s63 = ByStyle(long: _f37);
const ByStyle<PluralForms> _s64 = ByStyle(long: _f124);
const ByStyle<PluralForms> _s65 = ByStyle(long: _f126);
const ByStyle<PluralForms> _s66 = ByStyle(long: _f47);
const ByStyle<PluralForms> _s67 = ByStyle(long: _f38);
const ByStyle<PluralForms> _s68 = ByStyle(long: _f39);
const ByStyle<PluralForms> _s69 = ByStyle(long: _f40);
const ByStyle<PluralForms> _s70 = ByStyle(long: _f89);
const PluralForms _f149 = PluralForms(other: '{0} ac');
const ByStyle<PluralForms> _s71 = ByStyle(long: _f149);
const ByStyle<PluralForms> _s72 = ByStyle(long: _f128);
const UnitData _d1 = UnitData(
  second: _s37,
  minute: _s38,
  hour: _s39,
  day: _s40,
  week: _s41,
  month: _s42,
  year: _s43,
  byte: _s44,
  kilobyte: _s45,
  megabyte: _s46,
  gigabyte: _s47,
  terabyte: _s48,
  petabyte: _s49,
  meter: _s42,
  kilometer: _s50,
  foot: _s51,
  mile: _s52,
  gram: _s53,
  kilogram: _s54,
  ounce: _s55,
  pound: _s56,
  celsius: _s57,
  fahrenheit: _s58,
  kilometerPerHour: _s59,
  milePerHour: _s60,
  milliliter: _s61,
  liter: _s62,
  cubicMeter: _s63,
  fluidOunce: _s64,
  gallon: _s65,
  fluidOunceImperial: _s66,
  gallonImperial: _s9,
  squareMeter: _s67,
  hectare: _s68,
  squareKilometer: _s69,
  squareFoot: _s70,
  acre: _s71,
  squareMile: _s72,
);
const PluralForms _f150 = PluralForms(other: '{0} বছরে');
const PluralForms _f151 = PluralForms(other: '{0} গ্রাম');
const PluralForms _f152 = PluralForms(other: '{0} পাউন্ড');
const PluralForms _f153 = PluralForms(other: '{0}kph');
const PluralForms _f154 = PluralForms(other: '{0} gal');
const PluralForms _f155 = PluralForms(other: '{0}gal-Im');
const PluralForms _f156 = PluralForms(other: '+{0} trim.');
const PluralForms _f157 = PluralForms(other: '-{0} trim.');
const PluralForms _f158 = PluralForms(other: '{0}s');
const PluralForms _f159 = PluralForms(other: '{0}min');
const PluralForms _f160 = PluralForms(other: '{0}h');
const PluralForms _f161 = PluralForms(other: '{0}d');
const PluralForms _f162 = PluralForms(other: '{0} m.');
const PluralForms _f163 = PluralForms(other: '{0}m');
const PluralForms _f164 = PluralForms(other: '{0}ko');
const PluralForms _f165 = PluralForms(other: '{0}Mo');
const PluralForms _f166 = PluralForms(other: '{0}Go');
const PluralForms _f167 = PluralForms(other: '{0}To');
const PluralForms _f168 = PluralForms(other: '{0}Po');
const PluralForms _f169 = PluralForms(other: '{0}km');
const PluralForms _f170 = PluralForms(other: '{0}′');
const PluralForms _f171 = PluralForms(other: '{0}mi');
const PluralForms _f172 = PluralForms(other: '{0}g');
const PluralForms _f173 = PluralForms(other: '{0}kg');
const PluralForms _f174 = PluralForms(other: '{0}oz');
const PluralForms _f175 = PluralForms(other: '{0}lb');
const PluralForms _f176 = PluralForms(other: '{0}km/h');
const PluralForms _f177 = PluralForms(other: '{0}mi/h');
const PluralForms _f178 = PluralForms(other: '{0}ml');
const PluralForms _f179 = PluralForms(other: '{0}l');
const PluralForms _f180 = PluralForms(other: '{0}m³');
const PluralForms _f181 = PluralForms(other: '{0}fl oz');
const PluralForms _f182 = PluralForms(other: '{0}gal');
const PluralForms _f183 = PluralForms(other: '{0} fl oz imp.');
const PluralForms _f184 = PluralForms(other: '{0} gal imp.');
const PluralForms _f185 = PluralForms(other: '{0}m²');
const PluralForms _f186 = PluralForms(other: '{0}ha');
const PluralForms _f187 = PluralForms(other: '{0}km²');
const PluralForms _f188 = PluralForms(other: '{0}ft²');
const PluralForms _f189 = PluralForms(other: '{0}mi²');
const PluralForms _f190 = PluralForms(
  other: 'za {0} sekundi',
  one: 'za {0} sekundu',
  few: 'za {0} sekunde',
);
const PluralForms _f191 = PluralForms(
  other: 'prije {0} sekundi',
  one: 'prije {0} sekundu',
  few: 'prije {0} sekunde',
);
const PluralForms _f192 = PluralForms(other: 'za {0} sek.');
const PluralForms _f193 = PluralForms(other: 'za {0} min');
const ByStyle<RelativeUnit> _s73 = ByStyle(
  long: RelativeUnit(
    future: PluralForms(
      other: 'za {0} minuta',
      one: 'za {0} minutu',
      few: 'za {0} minute',
    ),
    past: PluralForms(
      other: 'prije {0} minuta',
      one: 'prije {0} minutu',
      few: 'prije {0} minute',
    ),
    current: 'ova minuta',
  ),
  short: RelativeUnit(
    future: _f193,
    past: PluralForms(other: 'prije {0} min'),
    current: 'ova minuta',
  ),
);
const PluralForms _f194 = PluralForms(
  other: 'za {0} sati',
  one: 'za {0} sat',
  few: 'za {0} sata',
);
const RelativeUnit _r2 = RelativeUnit(
  future: _f194,
  past: PluralForms(
    other: 'prije {0} sati',
    one: 'prije {0} sat',
    few: 'prije {0} sata',
  ),
  current: 'ovaj sat',
);
const PluralForms _f195 = PluralForms(other: 'za {0} dana', one: 'za {0} dan');
const RelativeUnit _r3 = RelativeUnit(
  future: _f195,
  past: PluralForms(other: 'prije {0} dana', one: 'prije {0} dan'),
  beforePrevious: 'prekjučer',
  previous: 'jučer',
  current: 'danas',
  next: 'sutra',
  afterNext: 'prekosutra',
);
const ByStyle<RelativeUnit> _s74 = ByStyle(
  long: RelativeUnit(
    future: PluralForms(
      other: 'za {0} mjeseci',
      one: 'za {0} mjesec',
      few: 'za {0} mjeseca',
    ),
    past: PluralForms(
      other: 'prije {0} mjeseci',
      one: 'prije {0} mjesec',
      few: 'prije {0} mjeseca',
    ),
    previous: 'prošli mjesec',
    current: 'ovaj mjesec',
    next: 'sljedeći mjesec',
  ),
  short: RelativeUnit(
    future: PluralForms(other: 'za {0} mj.'),
    past: PluralForms(other: 'prije {0} mj.'),
    previous: 'prošli mj.',
    current: 'ovaj mj.',
    next: 'sljedeći mj.',
  ),
);
const PluralForms _f196 = PluralForms(
  other: 'za {0} kvartala',
  one: 'za {0} kvartal',
);
const PluralForms _f197 = PluralForms(other: 'za {0} kv.');
const PluralForms _f198 = PluralForms(other: 'prije {0} kv.');
const PluralForms _f199 = PluralForms(
  other: 'za {0} godina',
  one: 'za {0} godinu',
  few: 'za {0} godine',
);
const RelativeUnit _r4 = RelativeUnit(
  future: _f199,
  past: PluralForms(
    other: 'prije {0} godina',
    one: 'prije {0} godinu',
    few: 'prije {0} godine',
  ),
  previous: 'prošle godine',
  current: 'ove godine',
  next: 'sljedeće godine',
);
const PluralForms _f200 = PluralForms(other: 'za {0} god.');
const PluralForms _f201 = PluralForms(other: 'za {0} g.');
const PluralForms _f202 = PluralForms(other: 'prije {0} g.');
const PluralForms _f203 = PluralForms(
  other: '{0} sekundi',
  one: '{0} sekunda',
  few: '{0} sekunde',
);
const PluralForms _f204 = PluralForms(other: '{0} sek.');
const PluralForms _f205 = PluralForms(other: '{0} minuta', few: '{0} minute');
const PluralForms _f206 = PluralForms(
  other: '{0} sati',
  one: '{0} sat',
  few: '{0} sata',
);
const ByStyle<PluralForms> _s75 = ByStyle(long: _f206, short: _f143);
const PluralForms _f207 = PluralForms(other: '{0} dana', one: '{0} dan');
const ByStyle<PluralForms> _s76 = ByStyle(long: _f207, narrow: _f3);
const ByStyle<PluralForms> _s77 = ByStyle(
  long: PluralForms(
    other: '{0} mjeseci',
    one: '{0} mjesec',
    few: '{0} mjeseca',
  ),
  short: PluralForms(other: '{0} mj.'),
);
const PluralForms _f208 = PluralForms(other: '{0} godina', few: '{0} godine');
const PluralForms _f209 = PluralForms(
  other: '{0} bajtova',
  one: '{0} bajt',
  few: '{0} bajta',
);
const PluralForms _f210 = PluralForms(other: '{0} bajt');
const ByStyle<PluralForms> _s78 = ByStyle(
  long: PluralForms(other: '{0} kilobajta', one: '{0} kilobajt'),
  short: _f7,
);
const ByStyle<PluralForms> _s79 = ByStyle(
  long: PluralForms(other: '{0} megabajta', one: '{0} megabajt'),
  short: _f9,
);
const ByStyle<PluralForms> _s80 = ByStyle(
  long: PluralForms(other: '{0} gigabajta', one: '{0} gigabajt'),
  short: _f11,
);
const ByStyle<PluralForms> _s81 = ByStyle(
  long: PluralForms(other: '{0} terabajta', one: '{0} terabajt'),
  short: _f13,
);
const ByStyle<PluralForms> _s82 = ByStyle(
  long: PluralForms(other: '{0} petabajta', one: '{0} petabajt'),
  short: _f15,
);
const ByStyle<PluralForms> _s83 = ByStyle(
  long: PluralForms(other: '{0} metara', one: '{0} metar', few: '{0} metra'),
  short: _f18,
);
const ByStyle<PluralForms> _s84 = ByStyle(
  long: PluralForms(
    other: '{0} kilometara',
    one: '{0} kilometar',
    few: '{0} kilometra',
  ),
  short: _f20,
);
const PluralForms _f211 = PluralForms(other: '{0} stopa', few: '{0} stope');
const ByStyle<PluralForms> _s85 = ByStyle(long: _f211, short: _f72);
const PluralForms _f212 = PluralForms(other: '{0} milja', few: '{0} milje');
const ByStyle<PluralForms> _s86 = ByStyle(long: _f212, short: _f122);
const ByStyle<PluralForms> _s87 = ByStyle(
  long: PluralForms(other: '{0} grama', one: '{0} gram'),
  short: _f23,
);
const ByStyle<PluralForms> _s88 = ByStyle(
  long: PluralForms(other: '{0} kilograma', one: '{0} kilogram'),
  short: _f25,
);
const PluralForms _f213 = PluralForms(
  other: '{0} unci',
  one: '{0} unca',
  few: '{0} unce',
);
const ByStyle<PluralForms> _s89 = ByStyle(long: _f213, short: _f75);
const PluralForms _f214 = PluralForms(
  other: '{0} funti',
  one: '{0} funta',
  few: '{0} funte',
);
const PluralForms _f215 = PluralForms(
  other: '{0} stepeni Celzijusa',
  one: '{0} stepen Celzijusa',
  few: '{0} stepena Celzijusa',
);
const PluralForms _f216 = PluralForms(
  other: '{0} stepeni Farenhajta',
  one: '{0} stepen Farenhajta',
  few: '{0} stepena Farenhajta',
);
const ByStyle<PluralForms> _s90 = ByStyle(
  long: PluralForms(
    other: '{0} kilometara na sat',
    one: '{0} kilometar na sat',
    few: '{0} kilometra na sat',
  ),
  short: _f31,
);
const ByStyle<PluralForms> _s91 = ByStyle(
  long: PluralForms(other: '{0} milja na sat', few: '{0} milje na sat'),
  short: _f148,
);
const PluralForms _f217 = PluralForms(
  other: '{0} mililitara',
  one: '{0} mililitar',
  few: '{0} mililitra',
);
const ByStyle<PluralForms> _s92 = ByStyle(long: _f217, short: _f34);
const PluralForms _f218 = PluralForms(
  other: '{0} litara',
  one: '{0} litar',
  few: '{0} litra',
);
const ByStyle<PluralForms> _s93 = ByStyle(
  long: PluralForms(
    other: '{0} kubnih metara',
    one: '{0} kubni metar',
    few: '{0} kubna metra',
  ),
  short: _f37,
);
const ByStyle<PluralForms> _s94 = ByStyle(
  long: PluralForms(other: '{0} galona', one: '{0} galon'),
  short: _f154,
);
const PluralForms _f219 = PluralForms(
  other: '{0} imp. tekućih unci',
  one: '{0} imp. tekuća unca',
  few: '{0} imp. tekuće unce',
);
const PluralForms _f220 = PluralForms(other: '{0} imp. fl oz');
const ByStyle<PluralForms> _s95 = ByStyle(
  long: PluralForms(
    other: '{0} kvadratnih metara',
    one: '{0} kvadratni metar',
    few: '{0} kvadratna metra',
  ),
  short: _f38,
);
const ByStyle<PluralForms> _s96 = ByStyle(
  long: PluralForms(other: '{0} hektara', one: '{0} hektar'),
  short: _f39,
);
const ByStyle<PluralForms> _s97 = ByStyle(
  long: PluralForms(
    other: '{0} kvadratnih kilometara',
    one: '{0} kvadratni kilometar',
    few: '{0} kvadratna kilometra',
  ),
  short: _f40,
);
const ByStyle<PluralForms> _s98 = ByStyle(
  long: PluralForms(
    other: '{0} kvadratnih stopa',
    one: '{0} kvadratna stopa',
    few: '{0} kvadratne stope',
  ),
  short: _f89,
);
const PluralForms _f221 = PluralForms(
  other: '{0} katastarskih jutara',
  one: '{0} katastarsko jutro',
  few: '{0} katastarska jutra',
);
const ByStyle<PluralForms> _s99 = ByStyle(
  long: PluralForms(
    other: '{0} kvadratnih milja',
    one: '{0} kvadratna milja',
    few: '{0} kvadratne milje',
  ),
  short: _f128,
);
const ListPattern _l3 = ListPattern(
  two: '{0} i {1}',
  start: '{0}, {1}',
  middle: '{0}, {1}',
  end: '{0} i {1}',
);
const ByStyle<ListPattern> _s100 = ByStyle(long: _l3);
const PluralForms _f222 = PluralForms(other: 'fa {0} h');
const PluralForms _f223 = PluralForms(other: 'd’aquí a {0} trim.');
const PluralForms _f224 = PluralForms(other: 'fa {0} trim.');
const PluralForms _f225 = PluralForms(other: '{0} bytes', one: '{0} byte');
const ByStyle<PluralForms> _s101 = ByStyle(long: _f225, short: _f6);
const PluralForms _f226 = PluralForms(
  other: '{0} kilobytes',
  one: '{0} kilobyte',
);
const ByStyle<PluralForms> _s102 = ByStyle(long: _f226, short: _f7);
const PluralForms _f227 = PluralForms(
  other: '{0} megabytes',
  one: '{0} megabyte',
);
const ByStyle<PluralForms> _s103 = ByStyle(long: _f227, short: _f9);
const PluralForms _f228 = PluralForms(
  other: '{0} gigabytes',
  one: '{0} gigabyte',
);
const ByStyle<PluralForms> _s104 = ByStyle(long: _f228, short: _f11);
const PluralForms _f229 = PluralForms(
  other: '{0} terabytes',
  one: '{0} terabyte',
);
const ByStyle<PluralForms> _s105 = ByStyle(long: _f229, short: _f13);
const PluralForms _f230 = PluralForms(
  other: '{0} petabytes',
  one: '{0} petabyte',
);
const ByStyle<PluralForms> _s106 = ByStyle(long: _f230, short: _f15);
const PluralForms _f231 = PluralForms(other: '{0} metres', one: '{0} metre');
const PluralForms _f232 = PluralForms(other: '{0} grams', one: '{0} gram');
const PluralForms _f233 = PluralForms(
  other: '{0} graus Celsius',
  one: '{0} grau Celsius',
);
const ByStyle<PluralForms> _s107 = ByStyle(long: _f233, short: _f27);
const PluralForms _f234 = PluralForms(
  other: '{0} graus Fahrenheit',
  one: '{0} grau Fahrenheit',
);
const PluralForms _f235 = PluralForms(other: '{0} litres', one: '{0} litre');
const PluralForms _f236 = PluralForms(other: '{0} acres', one: '{0} acre');
const PluralForms _f237 = PluralForms(other: '{0}Ꭲ');
const PluralForms _f238 = PluralForms(other: '{0} ᎢᏳᏟᎶᏓ', one: '{0} ᏑᏟᎶᏓ');
const PluralForms _f239 = PluralForms(other: '{0}B');
const PluralForms _f240 = PluralForms(other: '{0}#');
const PluralForms _f241 = PluralForms(other: '{0}mL');
const PluralForms _f242 = PluralForms(other: '{0} L');
const PluralForms _f243 = PluralForms(other: '{0}L');
const PluralForms _f244 = PluralForms(other: '{0} sq ft');
const PluralForms _f245 = PluralForms(other: 'za {0} s');
const PluralForms _f246 = PluralForms(other: 'za {0} h');
const PluralForms _f247 = PluralForms(other: '{0} t.');
const PluralForms _f248 = PluralForms(other: '{0} fl oz Im');
const PluralForms _f249 = PluralForms(other: '{0} galIm');
const RelativeUnit _r5 = RelativeUnit(
  future: PluralForms(other: 'ymhen {0} eiliad'),
  past: PluralForms(other: '{0} eiliad yn ôl'),
  current: 'nawr',
);
const PluralForms _f250 = PluralForms(other: 'ymhen {0} awr', one: 'ymhen awr');
const PluralForms _f251 = PluralForms(other: '{0} awr yn ôl');
const PluralForms _f252 = PluralForms(
  other: '{0} diwrnod yn ôl',
  two: '{0} ddiwrnod yn ôl',
);
const PluralForms _f253 = PluralForms(
  other: 'ymhen {0} mis',
  one: 'ymhen mis',
  two: 'ymhen deufis',
);
const RelativeUnit _r6 = RelativeUnit(
  future: _f253,
  past: PluralForms(other: '{0} mis yn ôl', two: '{0} fis yn ôl'),
  previous: 'mis diwethaf',
  current: 'y mis hwn',
  next: 'mis nesaf',
);
const PluralForms _f254 = PluralForms(
  other: '{0} o flynyddoedd yn ôl',
  one: 'blwyddyn yn ôl',
  two: '{0} flynedd yn ôl',
);
const PluralForms _f255 = PluralForms(other: '{0} bl');
const PluralForms _f256 = PluralForms(other: '{0} tr²');
const PluralForms _f257 = PluralForms(
  other: 'om {0} sekunder',
  one: 'om {0} sekund',
);
const PluralForms _f258 = PluralForms(
  other: 'for {0} sekunder siden',
  one: 'for {0} sekund siden',
);
const PluralForms _f259 = PluralForms(
  other: 'om {0} timer',
  one: 'om {0} time',
);
const PluralForms _f260 = PluralForms(
  other: 'for {0} timer siden',
  one: 'for {0} time siden',
);
const PluralForms _f261 = PluralForms(other: 'om {0} dage', one: 'om {0} dag');
const PluralForms _f262 = PluralForms(other: 'om {0} uger', one: 'om {0} uge');
const PluralForms _f263 = PluralForms(
  other: 'om {0} måneder',
  one: 'om {0} måned',
);
const PluralForms _f264 = PluralForms(
  other: 'for {0} måneder siden',
  one: 'for {0} måned siden',
);
const PluralForms _f265 = PluralForms(
  other: 'om {0} kvartaler',
  one: 'om {0} kvartal',
);
const PluralForms _f266 = PluralForms(
  other: 'for {0} kvartaler siden',
  one: 'for {0} kvartal siden',
);
const PluralForms _f267 = PluralForms(other: 'om {0} år');
const PluralForms _f268 = PluralForms(other: 'for {0} år siden');
const PluralForms _f269 = PluralForms(other: '{0} sekunder', one: '{0} sekund');
const PluralForms _f270 = PluralForms(other: '{0} timer', one: '{0} time');
const PluralForms _f271 = PluralForms(other: '{0} t');
const PluralForms _f272 = PluralForms(other: '{0} u');
const PluralForms _f273 = PluralForms(other: '{0} måneder', one: '{0} måned');
const PluralForms _f274 = PluralForms(other: '{0} år');
const PluralForms _f275 = PluralForms(other: '{0} miles', one: '{0} mile');
const ByStyle<PluralForms> _s108 = ByStyle(long: _f22, short: _f23);
const ByStyle<PluralForms> _s109 = ByStyle(long: _f24, short: _f25);
const PluralForms _f276 = PluralForms(other: '{0} ounces', one: '{0} ounce');
const PluralForms _f277 = PluralForms(other: '{0} pund');
const PluralForms _f278 = PluralForms(
  other: '{0} grader celsius',
  one: '{0} grad celsius',
);
const PluralForms _f279 = PluralForms(
  other: '{0} grader fahrenheit',
  one: '{0} grad fahrenheit',
);
const PluralForms _f280 = PluralForms(other: '{0} km/t');
const ByStyle<PluralForms> _s110 = ByStyle(
  long: PluralForms(other: '{0} kubikmeter'),
  short: _f37,
  narrow: _f180,
);
const PluralForms _f281 = PluralForms(other: '{0} gallons', one: '{0} gallon');
const ByStyle<PluralForms> _s111 = ByStyle(
  long: PluralForms(
    other: '{0} Imp. fluid ounces',
    one: '{0} Imp. fluid ounce',
  ),
  short: _f47,
  narrow: _f84,
);
const ByStyle<PluralForms> _s112 = ByStyle(
  long: PluralForms(other: '{0} kvadratmeter'),
  short: _f38,
  narrow: _f185,
);
const ByStyle<PluralForms> _s113 = ByStyle(
  long: _f86,
  short: _f39,
  narrow: _f186,
);
const ByStyle<PluralForms> _s114 = ByStyle(
  long: PluralForms(other: '{0} kvadratkilometer'),
  short: _f40,
  narrow: _f187,
);
const ByStyle<PluralForms> _s115 = ByStyle(
  long: _f236,
  short: _f149,
  narrow: _f43,
);
const ListPattern _l4 = ListPattern(
  two: '{0} og {1}',
  start: '{0}, {1}',
  middle: '{0}, {1}',
  end: '{0} og {1}',
);
const PluralForms _f282 = PluralForms(
  other: 'in {0} Monaten',
  one: 'in {0} Monat',
);
const RelativeTimeData _t1 = RelativeTimeData(
  second: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'in {0} Sekunden', one: 'in {0} Sekunde'),
      past: PluralForms(other: 'vor {0} Sekunden', one: 'vor {0} Sekunde'),
      current: 'jetzt',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'in {0} Sek.'),
      past: PluralForms(other: 'vor {0} Sek.'),
      current: 'jetzt',
    ),
    narrow: RelativeUnit(
      future: PluralForms(other: 'in {0} s'),
      past: PluralForms(other: 'vor {0} s'),
      current: 'jetzt',
    ),
  ),
  minute: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'in {0} Minuten', one: 'in {0} Minute'),
      past: PluralForms(other: 'vor {0} Minuten', one: 'vor {0} Minute'),
      current: 'in dieser Minute',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'in {0} Min.'),
      past: PluralForms(other: 'vor {0} Min.'),
      current: 'in dieser Minute',
    ),
    narrow: RelativeUnit(
      future: PluralForms(other: 'in {0} m'),
      past: PluralForms(other: 'vor {0} m'),
      current: 'in dieser Minute',
    ),
  ),
  hour: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'in {0} Stunden', one: 'in {0} Stunde'),
      past: PluralForms(other: 'vor {0} Stunden', one: 'vor {0} Stunde'),
      current: 'in dieser Stunde',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'in {0} Std.'),
      past: PluralForms(other: 'vor {0} Std.'),
      current: 'in dieser Stunde',
    ),
  ),
  day: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'in {0} Tagen', one: 'in {0} Tag'),
      past: PluralForms(other: 'vor {0} Tagen', one: 'vor {0} Tag'),
      beforePrevious: 'vorgestern',
      previous: 'gestern',
      current: 'heute',
      next: 'morgen',
      afterNext: 'übermorgen',
    ),
  ),
  week: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'in {0} Wochen', one: 'in {0} Woche'),
      past: PluralForms(other: 'vor {0} Wochen', one: 'vor {0} Woche'),
      previous: 'letzte Woche',
      current: 'diese Woche',
      next: 'nächste Woche',
    ),
    narrow: RelativeUnit(
      future: PluralForms(other: 'in {0} Wo.'),
      past: PluralForms(other: 'vor {0} Wo.'),
      previous: 'letzte Woche',
      current: 'diese Woche',
      next: 'nächste Woche',
    ),
  ),
  month: ByStyle(
    long: RelativeUnit(
      future: _f282,
      past: PluralForms(other: 'vor {0} Monaten', one: 'vor {0} Monat'),
      previous: 'letzten Monat',
      current: 'diesen Monat',
      next: 'nächsten Monat',
    ),
    short: RelativeUnit(
      future: _f282,
      past: PluralForms(other: 'vor {0}\u{A0}Monaten', one: 'vor {0} Monat'),
      previous: 'letzten Monat',
      current: 'diesen Monat',
      next: 'nächsten Monat',
    ),
    narrow: RelativeUnit(
      future: _f282,
      past: PluralForms(other: 'vor {0} Monaten', one: 'vor {0}\u{A0}Monat'),
      previous: 'letzten Monat',
      current: 'diesen Monat',
      next: 'nächsten Monat',
    ),
  ),
  quarter: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'in {0} Quartalen', one: 'in {0} Quartal'),
      past: PluralForms(other: 'vor {0} Quartalen', one: 'vor {0} Quartal'),
      previous: 'letztes Quartal',
      current: 'dieses Quartal',
      next: 'nächstes Quartal',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'in {0} Quart.'),
      past: PluralForms(other: 'vor {0} Quart.'),
      previous: 'letztes Quartal',
      current: 'dieses Quartal',
      next: 'nächstes Quartal',
    ),
    narrow: RelativeUnit(
      future: PluralForms(other: 'in {0} Q'),
      past: PluralForms(other: 'vor {0} Q'),
      previous: 'letztes Quartal',
      current: 'dieses Quartal',
      next: 'nächstes Quartal',
    ),
  ),
  year: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'in {0} Jahren', one: 'in {0} Jahr'),
      past: PluralForms(other: 'vor {0} Jahren', one: 'vor {0} Jahr'),
      previous: 'letztes Jahr',
      current: 'dieses Jahr',
      next: 'nächstes Jahr',
    ),
  ),
);
const ByStyle<PluralForms> _s116 = ByStyle(
  long: PluralForms(other: '{0} Sekunden', one: '{0} Sekunde'),
  short: PluralForms(other: '{0} Sek.'),
);
const ByStyle<PluralForms> _s117 = ByStyle(
  long: PluralForms(other: '{0} Minuten', one: '{0} Minute'),
  short: PluralForms(other: '{0} Min.'),
);
const ByStyle<PluralForms> _s118 = ByStyle(
  long: PluralForms(other: '{0} Stunden', one: '{0} Stunde'),
  short: PluralForms(other: '{0} Std.'),
  narrow: _f160,
);
const ByStyle<PluralForms> _s119 = ByStyle(
  long: PluralForms(other: '{0} Tage', one: '{0} Tag'),
  short: PluralForms(other: '{0} Tg.'),
  narrow: PluralForms(other: '{0} T'),
);
const ByStyle<PluralForms> _s120 = ByStyle(
  long: PluralForms(other: '{0} Wochen', one: '{0} Woche'),
  short: PluralForms(other: '{0} Wo.'),
  narrow: PluralForms(other: '{0} W'),
);
const ByStyle<PluralForms> _s121 = ByStyle(
  long: PluralForms(other: '{0} Monate', one: '{0} Monat'),
  short: PluralForms(other: '{0} Mon.'),
  narrow: PluralForms(other: '{0} M'),
);
const ByStyle<PluralForms> _s122 = ByStyle(
  long: PluralForms(other: '{0} Jahre', one: '{0} Jahr'),
  short: PluralForms(other: '{0} J'),
);
const ByStyle<PluralForms> _s123 = ByStyle(
  long: PluralForms(other: '{0} Byte', one: '{0}\u{A0}Byte'),
  narrow: _f6,
);
const ByStyle<PluralForms> _s124 = ByStyle(
  long: PluralForms(other: '{0} Kilobyte', one: '{0}\u{A0}Kilobyte'),
  short: _f7,
);
const ByStyle<PluralForms> _s125 = ByStyle(
  long: PluralForms(other: '{0} Megabyte', one: '{0}\u{A0}Megabyte'),
  short: _f9,
);
const ByStyle<PluralForms> _s126 = ByStyle(
  long: PluralForms(other: '{0} Gigabyte', one: '{0}\u{A0}Gigabyte'),
  short: PluralForms(other: '{0}\u{A0}GB'),
);
const ByStyle<PluralForms> _s127 = ByStyle(
  long: PluralForms(other: '{0} Terabyte', one: '{0}\u{A0}Terabyte'),
  short: _f13,
);
const ByStyle<PluralForms> _s128 = ByStyle(
  long: PluralForms(other: '{0} Petabyte'),
  short: _f15,
);
const ByStyle<PluralForms> _s129 = ByStyle(
  long: PluralForms(other: '{0} Meter'),
  short: _f18,
);
const ByStyle<PluralForms> _s130 = ByStyle(
  long: PluralForms(other: '{0} Kilometer'),
  short: _f20,
);
const ByStyle<PluralForms> _s131 = ByStyle(
  long: PluralForms(other: '{0} Meilen', one: '{0} Meile'),
  short: _f122,
);
const ByStyle<PluralForms> _s132 = ByStyle(
  long: PluralForms(other: '{0} Gramm'),
  short: _f23,
);
const ByStyle<PluralForms> _s133 = ByStyle(
  long: PluralForms(other: '{0} Kilogramm'),
  short: _f25,
);
const ByStyle<PluralForms> _s134 = ByStyle(
  long: PluralForms(other: '{0} Unzen', one: '{0} Unze'),
  short: _f75,
);
const ByStyle<PluralForms> _s135 = ByStyle(
  long: PluralForms(other: '{0} Pfund'),
  short: _f77,
);
const ByStyle<PluralForms> _s136 = ByStyle(
  long: PluralForms(other: '{0} Grad Celsius'),
  short: _f27,
);
const ByStyle<PluralForms> _s137 = ByStyle(
  long: PluralForms(other: '{0} Grad Fahrenheit'),
  short: _f28,
  narrow: _f79,
);
const ByStyle<PluralForms> _s138 = ByStyle(
  long: PluralForms(other: '{0} Kilometer pro Stunde'),
  short: _f31,
);
const ByStyle<PluralForms> _s139 = ByStyle(
  long: PluralForms(
    other: '{0} Meilen pro Stunde',
    one: '{0} Meile pro Stunde',
  ),
  short: _f148,
);
const PluralForms _f283 = PluralForms(other: '{0}\u{A0}ml');
const ByStyle<PluralForms> _s140 = ByStyle(
  long: PluralForms(other: '{0}\u{A0}Milliliter'),
  short: _f283,
);
const ByStyle<PluralForms> _s141 = ByStyle(
  long: PluralForms(other: '{0} Liter'),
  short: _f36,
);
const ByStyle<PluralForms> _s142 = ByStyle(
  long: PluralForms(other: '{0}\u{A0}Kubikmeter'),
  short: _f37,
);
const ByStyle<PluralForms> _s143 = ByStyle(
  long: PluralForms(
    other: '{0}\u{A0}Flüssigunzen',
    one: '{0}\u{A0}Flüssigunze',
  ),
  short: PluralForms(other: '{0} fl oz', one: '{0} fl.oz.'),
);
const ByStyle<PluralForms> _s144 = ByStyle(
  long: PluralForms(other: '{0}\u{A0}Gallonen', one: '{0}\u{A0}Gallone'),
  short: _f154,
);
const ByStyle<PluralForms> _s145 = ByStyle(
  long: PluralForms(
    other: '{0}\u{A0}Imp. Flüssigunzen',
    one: '{0}\u{A0}Imp. Flüssigunze',
  ),
  short: PluralForms(other: '{0} Imp.fl.oz.'),
  narrow: PluralForms(other: '{0} Im.fl.oz'),
);
const ByStyle<PluralForms> _s146 = ByStyle(
  long: PluralForms(
    other: '{0}\u{A0}Imp. Gallonen',
    one: '{0}\u{A0}Imp. Gallone',
  ),
  short: PluralForms(other: '{0} Imp. gal'),
  narrow: PluralForms(other: '{0} Imp.gal'),
);
const ByStyle<PluralForms> _s147 = ByStyle(
  long: PluralForms(other: '{0} Quadratmeter'),
  short: _f38,
);
const ByStyle<PluralForms> _s148 = ByStyle(
  long: PluralForms(other: '{0} Hektar'),
  short: _f39,
);
const ByStyle<PluralForms> _s149 = ByStyle(
  long: PluralForms(other: '{0} Quadratkilometer'),
  short: _f40,
);
const ByStyle<PluralForms> _s150 = ByStyle(
  long: PluralForms(other: '{0} Acres', one: '{0} Acre'),
  short: _f149,
);
const ByStyle<PluralForms> _s151 = ByStyle(
  long: PluralForms(other: '{0} Quadratmeilen', one: '{0} Quadratmeile'),
  short: _f128,
);
const UnitData _d2 = UnitData(
  second: _s116,
  minute: _s117,
  hour: _s118,
  day: _s119,
  week: _s120,
  month: _s121,
  year: _s122,
  byte: _s123,
  kilobyte: _s124,
  megabyte: _s125,
  gigabyte: _s126,
  terabyte: _s127,
  petabyte: _s128,
  meter: _s129,
  kilometer: _s130,
  foot: ByStyle(
    long: PluralForms(other: '{0} Fuß'),
    short: _f72,
  ),
  mile: _s131,
  gram: _s132,
  kilogram: _s133,
  ounce: _s134,
  pound: _s135,
  celsius: _s136,
  fahrenheit: _s137,
  kilometerPerHour: _s138,
  milePerHour: _s139,
  milliliter: _s140,
  liter: _s141,
  cubicMeter: _s142,
  fluidOunce: _s143,
  gallon: _s144,
  fluidOunceImperial: _s145,
  gallonImperial: _s146,
  squareMeter: _s147,
  hectare: _s148,
  squareKilometer: _s149,
  squareFoot: ByStyle(
    long: PluralForms(other: '{0} Quadratfuß'),
    short: _f89,
  ),
  acre: _s150,
  squareMile: _s151,
);
const ByStyle<ListPattern> _s152 = ByStyle(
  long: ListPattern(
    two: '{0}, {1}',
    start: '{0}, {1}',
    middle: '{0}, {1}',
    end: '{0} und {1}',
  ),
);
const PluralForms _f284 = PluralForms(other: 'σε {0} ώ.');
const PluralForms _f285 = PluralForms(other: 'σε {0} ημ.');
const PluralForms _f286 = PluralForms(other: 'σε {0} εβδ.');
const PluralForms _f287 = PluralForms(
  other: 'σε {0} μήνες',
  one: 'σε {0} μήνα',
);
const PluralForms _f288 = PluralForms(
  other: 'πριν από {0} μήνες',
  one: 'πριν από {0} μήνα',
);
const PluralForms _f289 = PluralForms(other: 'σε {0} τρίμ.');
const PluralForms _f290 = PluralForms(other: 'σε {0} έτη', one: 'σε {0} έτος');
const PluralForms _f291 = PluralForms(other: '{0} λ.');
const PluralForms _f292 = PluralForms(other: '{0} kilobyte');
const ByStyle<PluralForms> _s153 = ByStyle(long: _f292, short: _f7);
const PluralForms _f293 = PluralForms(other: '{0} megabyte');
const ByStyle<PluralForms> _s154 = ByStyle(long: _f293, short: _f9);
const PluralForms _f294 = PluralForms(other: '{0} gigabyte');
const ByStyle<PluralForms> _s155 = ByStyle(long: _f294, short: _f11);
const PluralForms _f295 = PluralForms(other: '{0} terabyte');
const ByStyle<PluralForms> _s156 = ByStyle(long: _f295, short: _f13);
const PluralForms _f296 = PluralForms(other: '{0} petabyte');
const ByStyle<PluralForms> _s157 = ByStyle(long: _f296, short: _f15);
const RelativeUnit _r7 = RelativeUnit(
  future: PluralForms(other: 'in {0} seconds', one: 'in {0} second'),
  past: PluralForms(other: '{0} seconds ago', one: '{0} second ago'),
  current: 'now',
);
const RelativeUnit _r8 = RelativeUnit(
  future: PluralForms(other: 'in {0} minutes', one: 'in {0} minute'),
  past: PluralForms(other: '{0} minutes ago', one: '{0} minute ago'),
  current: 'this minute',
);
const RelativeUnit _r9 = RelativeUnit(
  future: PluralForms(other: 'in {0} hours', one: 'in {0} hour'),
  past: PluralForms(other: '{0} hours ago', one: '{0} hour ago'),
  current: 'this hour',
);
const RelativeUnit _r10 = RelativeUnit(
  future: PluralForms(other: 'in {0} days', one: 'in {0} day'),
  past: PluralForms(other: '{0} days ago', one: '{0} day ago'),
  previous: 'yesterday',
  current: 'today',
  next: 'tomorrow',
);
const ByStyle<RelativeUnit> _s158 = ByStyle(
  long: _r10,
  narrow: RelativeUnit(
    future: PluralForms(other: 'in {0}d'),
    past: PluralForms(other: '{0}d ago'),
    previous: 'yesterday',
    current: 'today',
    next: 'tomorrow',
  ),
);
const RelativeUnit _r11 = RelativeUnit(
  future: PluralForms(other: 'in {0} weeks', one: 'in {0} week'),
  past: PluralForms(other: '{0} weeks ago', one: '{0} week ago'),
  previous: 'last week',
  current: 'this week',
  next: 'next week',
);
const RelativeUnit _r12 = RelativeUnit(
  future: PluralForms(other: 'in {0} months', one: 'in {0} month'),
  past: PluralForms(other: '{0} months ago', one: '{0} month ago'),
  previous: 'last month',
  current: 'this month',
  next: 'next month',
);
const RelativeUnit _r13 = RelativeUnit(
  future: PluralForms(other: 'in {0} quarters', one: 'in {0} quarter'),
  past: PluralForms(other: '{0} quarters ago', one: '{0} quarter ago'),
  previous: 'last quarter',
  current: 'this quarter',
  next: 'next quarter',
);
const RelativeUnit _r14 = RelativeUnit(
  future: PluralForms(other: 'in {0} years', one: 'in {0} year'),
  past: PluralForms(other: '{0} years ago', one: '{0} year ago'),
  previous: 'last year',
  current: 'this year',
  next: 'next year',
);
const RelativeTimeData _t2 = RelativeTimeData(
  second: ByStyle(
    long: _r7,
    short: RelativeUnit(
      future: PluralForms(other: 'in {0} sec.'),
      past: PluralForms(other: '{0} sec. ago'),
      current: 'now',
    ),
    narrow: RelativeUnit(
      future: PluralForms(other: 'in {0}s'),
      past: PluralForms(other: '{0}s ago'),
      current: 'now',
    ),
  ),
  minute: ByStyle(
    long: _r8,
    short: RelativeUnit(
      future: PluralForms(other: 'in {0} min.'),
      past: PluralForms(other: '{0} min. ago'),
      current: 'this minute',
    ),
    narrow: RelativeUnit(
      future: PluralForms(other: 'in {0}m'),
      past: PluralForms(other: '{0}m ago'),
      current: 'this minute',
    ),
  ),
  hour: ByStyle(
    long: _r9,
    short: RelativeUnit(
      future: PluralForms(other: 'in {0} hr.'),
      past: PluralForms(other: '{0} hr. ago'),
      current: 'this hour',
    ),
    narrow: RelativeUnit(
      future: PluralForms(other: 'in {0}h'),
      past: PluralForms(other: '{0}h ago'),
      current: 'this hour',
    ),
  ),
  day: _s158,
  week: ByStyle(
    long: _r11,
    short: RelativeUnit(
      future: PluralForms(other: 'in {0} wk.'),
      past: PluralForms(other: '{0} wk. ago'),
      previous: 'last wk.',
      current: 'this wk.',
      next: 'next wk.',
    ),
    narrow: RelativeUnit(
      future: PluralForms(other: 'in {0}w'),
      past: PluralForms(other: '{0}w ago'),
      previous: 'last wk.',
      current: 'this wk.',
      next: 'next wk.',
    ),
  ),
  month: ByStyle(
    long: _r12,
    short: RelativeUnit(
      future: PluralForms(other: 'in {0} mo.'),
      past: PluralForms(other: '{0} mo. ago'),
      previous: 'last mo.',
      current: 'this mo.',
      next: 'next mo.',
    ),
    narrow: RelativeUnit(
      future: PluralForms(other: 'in {0}mo'),
      past: PluralForms(other: '{0}mo ago'),
      previous: 'last mo.',
      current: 'this mo.',
      next: 'next mo.',
    ),
  ),
  quarter: ByStyle(
    long: _r13,
    short: RelativeUnit(
      future: PluralForms(other: 'in {0} qtrs.', one: 'in {0} qtr.'),
      past: PluralForms(other: '{0} qtrs. ago', one: '{0} qtr. ago'),
      previous: 'last qtr.',
      current: 'this qtr.',
      next: 'next qtr.',
    ),
    narrow: RelativeUnit(
      future: PluralForms(other: 'in {0}q'),
      past: PluralForms(other: '{0}q ago'),
      previous: 'last qtr.',
      current: 'this qtr.',
      next: 'next qtr.',
    ),
  ),
  year: ByStyle(
    long: _r14,
    short: RelativeUnit(
      future: PluralForms(other: 'in {0} yr.'),
      past: PluralForms(other: '{0} yr. ago'),
      previous: 'last yr.',
      current: 'this yr.',
      next: 'next yr.',
    ),
    narrow: RelativeUnit(
      future: PluralForms(other: 'in {0}y'),
      past: PluralForms(other: '{0}y ago'),
      previous: 'last yr.',
      current: 'this yr.',
      next: 'next yr.',
    ),
  ),
);
const PluralForms _f297 = PluralForms(other: '{0} seconds', one: '{0} second');
const PluralForms _f298 = PluralForms(other: '{0} sec');
const PluralForms _f299 = PluralForms(other: '{0} minutes', one: '{0} minute');
const PluralForms _f300 = PluralForms(other: '{0} hours', one: '{0} hour');
const PluralForms _f301 = PluralForms(other: '{0} hr');
const ByStyle<PluralForms> _s159 = ByStyle(
  long: PluralForms(other: '{0} days', one: '{0} day'),
  narrow: _f161,
);
const PluralForms _f302 = PluralForms(other: '{0}w');
const ByStyle<PluralForms> _s160 = ByStyle(
  long: PluralForms(other: '{0} weeks', one: '{0} week'),
  short: PluralForms(other: '{0} wks', one: '{0} wk'),
  narrow: _f302,
);
const PluralForms _f303 = PluralForms(other: '{0} months', one: '{0} month');
const ByStyle<PluralForms> _s161 = ByStyle(
  long: _f303,
  short: PluralForms(other: '{0} mths', one: '{0} mth'),
  narrow: _f163,
);
const PluralForms _f304 = PluralForms(other: '{0}y');
const ByStyle<PluralForms> _s162 = ByStyle(
  long: PluralForms(other: '{0} years', one: '{0} year'),
  short: PluralForms(other: '{0} yrs', one: '{0} yr'),
  narrow: _f304,
);
const ByStyle<PluralForms> _s163 = ByStyle(
  long: _f225,
  short: _f147,
  narrow: _f239,
);
const ByStyle<PluralForms> _s164 = ByStyle(
  long: _f226,
  short: _f7,
  narrow: _f8,
);
const ByStyle<PluralForms> _s165 = ByStyle(
  long: _f227,
  short: _f9,
  narrow: _f10,
);
const ByStyle<PluralForms> _s166 = ByStyle(
  long: _f228,
  short: _f11,
  narrow: _f12,
);
const ByStyle<PluralForms> _s167 = ByStyle(
  long: _f229,
  short: _f13,
  narrow: _f14,
);
const ByStyle<PluralForms> _s168 = ByStyle(
  long: _f230,
  short: _f15,
  narrow: _f16,
);
const ByStyle<PluralForms> _s169 = ByStyle(
  long: PluralForms(other: '{0} feet', one: '{0} foot'),
  short: _f72,
  narrow: _f170,
);
const ByStyle<PluralForms> _s170 = ByStyle(
  long: _f275,
  short: _f122,
  narrow: _f171,
);
const ByStyle<PluralForms> _s171 = ByStyle(
  long: _f232,
  short: _f23,
  narrow: _f172,
);
const ByStyle<PluralForms> _s172 = ByStyle(
  long: PluralForms(other: '{0} kilograms', one: '{0} kilogram'),
  short: _f25,
  narrow: _f173,
);
const ByStyle<PluralForms> _s173 = ByStyle(
  long: _f276,
  short: _f75,
  narrow: _f174,
);
const PluralForms _f305 = PluralForms(other: '{0} pounds', one: '{0} pound');
const PluralForms _f306 = PluralForms(
  other: '{0} degrees Celsius',
  one: '{0} degree Celsius',
);
const ByStyle<PluralForms> _s174 = ByStyle(long: _f306, short: _f78);
const PluralForms _f307 = PluralForms(
  other: '{0} degrees Fahrenheit',
  one: '{0} degree Fahrenheit',
);
const ByStyle<PluralForms> _s175 = ByStyle(
  long: PluralForms(other: '{0} miles per hour', one: '{0} mile per hour'),
  short: _f123,
  narrow: _f32,
);
const ByStyle<PluralForms> _s176 = ByStyle(
  long: PluralForms(other: '{0} fluid ounces', one: '{0} fluid ounce'),
  short: _f46,
  narrow: _f181,
);
const ByStyle<PluralForms> _s177 = ByStyle(
  long: _f281,
  short: _f154,
  narrow: _f182,
);
const PluralForms _f308 = PluralForms(
  other: '{0} hectares',
  one: '{0} hectare',
);
const ByStyle<PluralForms> _s178 = ByStyle(
  long: _f308,
  short: _f39,
  narrow: _f186,
);
const ByStyle<PluralForms> _s179 = ByStyle(
  long: PluralForms(other: '{0} square feet', one: '{0} square foot'),
  short: _f244,
  narrow: _f188,
);
const PluralForms _f309 = PluralForms(other: '{0} sq mi');
const ByStyle<PluralForms> _s180 = ByStyle(
  long: PluralForms(other: '{0} square miles', one: '{0} square mile'),
  short: _f309,
  narrow: _f189,
);
const UnitData _d3 = UnitData(
  second: ByStyle(long: _f297, short: _f298, narrow: _f158),
  minute: ByStyle(long: _f299, short: _f142, narrow: _f163),
  hour: ByStyle(long: _f300, short: _f301, narrow: _f160),
  day: _s159,
  week: _s160,
  month: _s161,
  year: _s162,
  byte: _s163,
  kilobyte: _s164,
  megabyte: _s165,
  gigabyte: _s166,
  terabyte: _s167,
  petabyte: _s168,
  meter: ByStyle(
    long: PluralForms(other: '{0} meters', one: '{0} meter'),
    short: _f18,
    narrow: _f163,
  ),
  kilometer: ByStyle(
    long: PluralForms(other: '{0} kilometers', one: '{0} kilometer'),
    short: _f20,
    narrow: _f169,
  ),
  foot: _s169,
  mile: _s170,
  gram: _s171,
  kilogram: _s172,
  ounce: _s173,
  pound: ByStyle(long: _f305, short: _f77, narrow: _f240),
  celsius: _s174,
  fahrenheit: ByStyle(long: _f307, short: _f79, narrow: _f29),
  kilometerPerHour: ByStyle(
    long: PluralForms(
      other: '{0} kilometers per hour',
      one: '{0} kilometer per hour',
    ),
    short: _f31,
    narrow: _f176,
  ),
  milePerHour: _s175,
  milliliter: ByStyle(
    long: PluralForms(other: '{0} milliliters', one: '{0} milliliter'),
    short: _f82,
    narrow: _f241,
  ),
  liter: ByStyle(
    long: PluralForms(other: '{0} liters', one: '{0} liter'),
    short: _f242,
    narrow: _f243,
  ),
  cubicMeter: ByStyle(
    long: PluralForms(other: '{0} cubic meters', one: '{0} cubic meter'),
    short: _f37,
    narrow: _f180,
  ),
  fluidOunce: _s176,
  gallon: _s177,
  fluidOunceImperial: _s111,
  gallonImperial: ByStyle(
    long: PluralForms(other: '{0} Imp. gallons', one: '{0} Imp. gallon'),
    short: _f48,
    narrow: _f155,
  ),
  squareMeter: ByStyle(
    long: PluralForms(other: '{0} square meters', one: '{0} square meter'),
    short: _f38,
    narrow: _f185,
  ),
  hectare: _s178,
  squareKilometer: ByStyle(
    long: PluralForms(
      other: '{0} square kilometers',
      one: '{0} square kilometer',
    ),
    short: _f40,
    narrow: _f187,
  ),
  squareFoot: _s179,
  acre: _s115,
  squareMile: _s180,
);
const ByStyle<RelativeUnit> _s181 = ByStyle(
  long: _r7,
  short: RelativeUnit(
    future: PluralForms(other: 'in {0} secs', one: 'in {0} sec'),
    past: PluralForms(other: '{0} secs ago', one: '{0} sec ago'),
    current: 'now',
  ),
);
const ByStyle<RelativeUnit> _s182 = ByStyle(
  long: _r8,
  short: RelativeUnit(
    future: PluralForms(other: 'in {0} mins', one: 'in {0} min'),
    past: PluralForms(other: '{0} mins ago', one: '{0} min ago'),
    current: 'this minute',
  ),
);
const ByStyle<RelativeUnit> _s183 = ByStyle(
  long: _r9,
  short: RelativeUnit(
    future: PluralForms(other: 'in {0} hrs', one: 'in {0} hr'),
    past: PluralForms(other: '{0} hrs ago', one: '{0} hr ago'),
    current: 'this hour',
  ),
);
const ByStyle<RelativeUnit> _s184 = ByStyle(long: _r10);
const ByStyle<RelativeUnit> _s185 = ByStyle(
  long: _r11,
  short: RelativeUnit(
    future: PluralForms(other: 'in {0} wks', one: 'in {0} wk'),
    past: PluralForms(other: '{0} wks ago', one: '{0} wk ago'),
    previous: 'last wk',
    current: 'this wk',
    next: 'next wk',
  ),
);
const RelativeUnit _r15 = RelativeUnit(
  future: PluralForms(other: 'in {0} mo'),
  past: PluralForms(other: '{0} mo ago'),
  previous: 'last mo',
  current: 'this mo',
  next: 'next mo',
);
const ByStyle<RelativeUnit> _s186 = ByStyle(long: _r12, short: _r15);
const PluralForms _f310 = PluralForms(other: 'in {0} qtrs', one: 'in {0} qtr');
const PluralForms _f311 = PluralForms(
  other: '{0} qtrs ago',
  one: '{0} qtr ago',
);
const ByStyle<RelativeUnit> _s187 = ByStyle(
  long: _r13,
  short: RelativeUnit(
    future: _f310,
    past: _f311,
    previous: 'last qtr.',
    current: 'this qtr.',
    next: 'next qtr.',
  ),
);
const ByStyle<RelativeUnit> _s188 = ByStyle(
  long: _r14,
  short: RelativeUnit(
    future: PluralForms(other: 'in {0} yrs', one: 'in {0} yr'),
    past: PluralForms(other: '{0} yrs ago', one: '{0} yr ago'),
    previous: 'last yr',
    current: 'this yr',
    next: 'next yr',
  ),
);
const ByStyle<PluralForms> _s189 = ByStyle(
  long: _f297,
  short: PluralForms(other: '{0} secs', one: '{0} sec'),
  narrow: _f158,
);
const PluralForms _f312 = PluralForms(other: '{0} mins', one: '{0} min');
const ByStyle<PluralForms> _s190 = ByStyle(
  long: _f299,
  short: _f312,
  narrow: _f163,
);
const ByStyle<PluralForms> _s191 = ByStyle(
  long: _f300,
  short: PluralForms(other: '{0} hrs', one: '{0} hr'),
  narrow: _f160,
);
const ByStyle<PluralForms> _s192 = ByStyle(
  long: _f231,
  short: _f18,
  narrow: _f163,
);
const ByStyle<PluralForms> _s193 = ByStyle(
  long: PluralForms(other: '{0} kilometres', one: '{0} kilometre'),
  short: _f20,
  narrow: _f169,
);
const ByStyle<PluralForms> _s194 = ByStyle(
  long: _f305,
  short: _f77,
  narrow: _f175,
);
const ByStyle<PluralForms> _s195 = ByStyle(long: _f307, short: _f79);
const PluralForms _f313 = PluralForms(
  other: '{0} kilometres per hour',
  one: '{0} kilometre per hour',
);
const PluralForms _f314 = PluralForms(
  other: '{0} millilitres',
  one: '{0} millilitre',
);
const ByStyle<PluralForms> _s196 = ByStyle(
  long: _f314,
  short: _f82,
  narrow: _f241,
);
const ByStyle<PluralForms> _s197 = ByStyle(
  long: _f235,
  short: _f242,
  narrow: _f243,
);
const PluralForms _f315 = PluralForms(
  other: '{0} cubic metres',
  one: '{0} cubic metre',
);
const ByStyle<PluralForms> _s198 = ByStyle(
  long: _f315,
  short: _f37,
  narrow: _f180,
);
const ByStyle<PluralForms> _s199 = ByStyle(
  long: PluralForms(other: '{0} US fluid ounces', one: '{0} US fluid ounce'),
  short: PluralForms(other: '{0} US fl oz'),
  narrow: PluralForms(other: '{0}US fl oz'),
);
const PluralForms _f316 = PluralForms(
  other: '{0} US gallons',
  one: '{0} US gallon',
);
const ByStyle<PluralForms> _s200 = ByStyle(
  long: PluralForms(other: '{0} square metres', one: '{0} square metre'),
  short: _f38,
  narrow: _f185,
);
const ByStyle<PluralForms> _s201 = ByStyle(
  long: PluralForms(
    other: '{0} square kilometres',
    one: '{0} square kilometre',
  ),
  short: _f40,
  narrow: _f187,
);
const ByStyle<PluralForms> _s202 = ByStyle(
  long: _f313,
  short: _f31,
  narrow: _f176,
);
const ByStyle<PluralForms> _s203 = ByStyle(
  long: _f316,
  short: PluralForms(other: '{0} US gal'),
  narrow: PluralForms(other: '{0}USgal'),
);
const ByStyle<RelativeUnit> _s204 = ByStyle(
  long: _r7,
  short: RelativeUnit(
    future: PluralForms(other: 'in {0} sec'),
    past: PluralForms(other: '{0} sec ago'),
    current: 'now',
  ),
);
const ByStyle<RelativeUnit> _s205 = ByStyle(
  long: _r8,
  short: RelativeUnit(
    future: PluralForms(other: 'in {0} min'),
    past: PluralForms(other: '{0} min ago'),
    current: 'this minute',
  ),
);
const ByStyle<RelativeUnit> _s206 = ByStyle(
  long: _r9,
  short: RelativeUnit(
    future: PluralForms(other: 'in {0} hr'),
    past: PluralForms(other: '{0} hr ago'),
    current: 'this hour',
  ),
);
const ByStyle<RelativeUnit> _s207 = ByStyle(
  long: _r11,
  short: RelativeUnit(
    future: PluralForms(other: 'in {0} wk'),
    past: PluralForms(other: '{0} wk ago'),
    previous: 'last wk',
    current: 'this wk',
    next: 'next wk',
  ),
);
const PluralForms _f317 = PluralForms(other: 'in {0} qtr');
const PluralForms _f318 = PluralForms(other: '{0} qtr ago');
const ByStyle<RelativeUnit> _s208 = ByStyle(
  long: _r14,
  short: RelativeUnit(
    future: PluralForms(other: 'in {0} yr'),
    past: PluralForms(other: '{0} yr ago'),
    previous: 'last yr',
    current: 'this yr',
    next: 'next yr',
  ),
);
const RelativeTimeData _t3 = RelativeTimeData(
  second: _s204,
  minute: _s205,
  hour: _s206,
  day: _s184,
  week: _s207,
  month: _s186,
  quarter: ByStyle(
    long: _r13,
    short: RelativeUnit(
      future: _f317,
      past: _f318,
      previous: 'last qtr.',
      current: 'this qtr.',
      next: 'next qtr.',
    ),
  ),
  year: _s208,
);
const ByStyle<PluralForms> _s209 = ByStyle(
  long: _f314,
  short: _f34,
  narrow: _f178,
);
const ByStyle<PluralForms> _s210 = ByStyle(
  long: _f235,
  short: _f36,
  narrow: _f179,
);
const UnitData _d4 = UnitData(
  second: _s189,
  minute: _s190,
  hour: _s191,
  day: _s159,
  week: _s160,
  month: _s161,
  year: _s162,
  byte: _s163,
  kilobyte: _s164,
  megabyte: _s165,
  gigabyte: _s166,
  terabyte: _s167,
  petabyte: _s168,
  meter: _s192,
  kilometer: _s193,
  foot: _s169,
  mile: _s170,
  gram: _s171,
  kilogram: _s172,
  ounce: _s173,
  pound: _s194,
  celsius: _s174,
  fahrenheit: _s195,
  kilometerPerHour: _s202,
  milePerHour: _s175,
  milliliter: _s209,
  liter: _s210,
  cubicMeter: _s198,
  fluidOunce: _s199,
  gallon: _s203,
  fluidOunceImperial: _s176,
  gallonImperial: _s177,
  squareMeter: _s200,
  hectare: _s178,
  squareKilometer: _s201,
  squareFoot: _s179,
  acre: _s115,
  squareMile: _s180,
);
const PluralForms _f319 = PluralForms(other: '{0} kph');
const PluralForms _f320 = PluralForms(
  other: 'dentro de {0} segundos',
  one: 'dentro de {0} segundo',
);
const RelativeUnit _r16 = RelativeUnit(
  future: _f320,
  past: PluralForms(other: 'hace {0} segundos', one: 'hace {0} segundo'),
  current: 'ahora',
);
const PluralForms _f321 = PluralForms(other: 'dentro de {0} s');
const PluralForms _f322 = PluralForms(other: 'hace {0} s');
const ByStyle<RelativeUnit> _s211 = ByStyle(
  long: _r16,
  short: RelativeUnit(future: _f321, past: _f322, current: 'ahora'),
);
const PluralForms _f323 = PluralForms(
  other: 'dentro de {0} minutos',
  one: 'dentro de {0} minuto',
);
const PluralForms _f324 = PluralForms(other: 'dentro de {0} min');
const ByStyle<RelativeUnit> _s212 = ByStyle(
  long: RelativeUnit(
    future: _f323,
    past: PluralForms(other: 'hace {0} minutos', one: 'hace {0} minuto'),
    current: 'este minuto',
  ),
  short: RelativeUnit(
    future: _f324,
    past: PluralForms(other: 'hace {0} min'),
    current: 'este minuto',
  ),
);
const PluralForms _f325 = PluralForms(
  other: 'dentro de {0} horas',
  one: 'dentro de {0} hora',
);
const RelativeUnit _r17 = RelativeUnit(
  future: _f325,
  past: PluralForms(other: 'hace {0} horas', one: 'hace {0} hora'),
  current: 'esta hora',
);
const PluralForms _f326 = PluralForms(other: 'dentro de {0} h');
const PluralForms _f327 = PluralForms(other: 'hace {0} h');
const ByStyle<RelativeUnit> _s213 = ByStyle(
  long: _r17,
  short: RelativeUnit(future: _f326, past: _f327, current: 'esta hora'),
);
const PluralForms _f328 = PluralForms(
  other: 'hace {0} días',
  one: 'hace {0} día',
);
const RelativeUnit _r18 = RelativeUnit(
  future: PluralForms(other: 'dentro de {0} días', one: 'dentro de {0} día'),
  past: _f328,
  beforePrevious: 'anteayer',
  previous: 'ayer',
  current: 'hoy',
  next: 'mañana',
  afterNext: 'pasado mañana',
);
const PluralForms _f329 = PluralForms(
  other: 'dentro de {0} semanas',
  one: 'dentro de {0} semana',
);
const PluralForms _f330 = PluralForms(
  other: 'hace {0} semanas',
  one: 'hace {0} semana',
);
const RelativeUnit _r19 = RelativeUnit(
  future: _f329,
  past: _f330,
  previous: 'la semana pasada',
  current: 'esta semana',
  next: 'la próxima semana',
);
const PluralForms _f331 = PluralForms(other: 'dentro de {0} sem.');
const PluralForms _f332 = PluralForms(other: 'hace {0} sem.');
const PluralForms _f333 = PluralForms(
  other: 'hace {0} meses',
  one: 'hace {0} mes',
);
const PluralForms _f334 = PluralForms(other: 'hace {0} m');
const ByStyle<RelativeUnit> _s214 = ByStyle(
  long: RelativeUnit(
    future: PluralForms(other: 'dentro de {0} meses', one: 'dentro de {0} mes'),
    past: _f333,
    previous: 'el mes pasado',
    current: 'este mes',
    next: 'el próximo mes',
  ),
  short: RelativeUnit(
    future: PluralForms(other: 'dentro de {0} m'),
    past: _f334,
    previous: 'el mes pasado',
    current: 'este mes',
    next: 'el próximo mes',
  ),
);
const PluralForms _f335 = PluralForms(
  other: 'dentro de {0} trimestres',
  one: 'dentro de {0} trimestre',
);
const PluralForms _f336 = PluralForms(
  other: 'hace {0} trimestres',
  one: 'hace {0} trimestre',
);
const PluralForms _f337 = PluralForms(other: 'dentro de {0} trim.');
const PluralForms _f338 = PluralForms(other: 'hace {0} trim.');
const ByStyle<RelativeUnit> _s215 = ByStyle(
  long: RelativeUnit(
    future: _f335,
    past: _f336,
    previous: 'el trimestre pasado',
    current: 'este trimestre',
    next: 'el próximo trimestre',
  ),
  short: RelativeUnit(
    future: _f337,
    past: _f338,
    previous: 'el trimestre pasado',
    current: 'este trimestre',
    next: 'el próximo trimestre',
  ),
);
const PluralForms _f339 = PluralForms(
  other: 'dentro de {0} años',
  one: 'dentro de {0} año',
);
const PluralForms _f340 = PluralForms(
  other: 'hace {0} años',
  one: 'hace {0} año',
);
const PluralForms _f341 = PluralForms(other: 'hace {0} a');
const ByStyle<RelativeUnit> _s216 = ByStyle(
  long: RelativeUnit(
    future: _f339,
    past: _f340,
    previous: 'el año pasado',
    current: 'este año',
    next: 'el próximo año',
  ),
  short: RelativeUnit(
    future: PluralForms(other: 'dentro de {0} a'),
    past: _f341,
    previous: 'el año pasado',
    current: 'este año',
    next: 'el próximo año',
  ),
);
const RelativeTimeData _t4 = RelativeTimeData(
  second: _s211,
  minute: _s212,
  hour: _s213,
  day: ByStyle(
    long: _r18,
    short: RelativeUnit(
      future: PluralForms(other: 'dentro de {0} d'),
      past: PluralForms(other: 'hace {0} d'),
      beforePrevious: 'anteayer',
      previous: 'ayer',
      current: 'hoy',
      next: 'mañana',
      afterNext: 'pasado mañana',
    ),
  ),
  week: ByStyle(
    long: _r19,
    short: RelativeUnit(
      future: _f331,
      past: _f332,
      previous: 'sem. ant.',
      current: 'esta sem.',
      next: 'próx. sem.',
    ),
  ),
  month: _s214,
  quarter: _s215,
  year: _s216,
);
const PluralForms _f342 = PluralForms(
  other: '{0} segundos',
  one: '{0} segundo',
);
const ByStyle<PluralForms> _s217 = ByStyle(
  long: _f342,
  short: _f141,
  narrow: _f158,
);
const PluralForms _f343 = PluralForms(other: '{0} minutos', one: '{0} minuto');
const ByStyle<PluralForms> _s218 = ByStyle(
  long: _f343,
  short: _f142,
  narrow: _f159,
);
const PluralForms _f344 = PluralForms(other: '{0} horas', one: '{0} hora');
const ByStyle<PluralForms> _s219 = ByStyle(
  long: _f344,
  short: _f143,
  narrow: _f160,
);
const PluralForms _f345 = PluralForms(other: '{0} días', one: '{0} día');
const PluralForms _f346 = PluralForms(other: '{0} semanas', one: '{0} semana');
const PluralForms _f347 = PluralForms(other: '{0} sem.');
const PluralForms _f348 = PluralForms(other: '{0}sem');
const PluralForms _f349 = PluralForms(other: '{0} meses', one: '{0} mes');
const PluralForms _f350 = PluralForms(other: '{0} años', one: '{0} año');
const PluralForms _f351 = PluralForms(other: '{0} a');
const PluralForms _f352 = PluralForms(other: '{0}a');
const ByStyle<PluralForms> _s220 = ByStyle(
  long: _f350,
  short: _f351,
  narrow: _f352,
);
const PluralForms _f353 = PluralForms(other: '{0} metros', one: '{0} metro');
const ByStyle<PluralForms> _s221 = ByStyle(
  long: _f353,
  short: _f18,
  narrow: _f163,
);
const PluralForms _f354 = PluralForms(
  other: '{0} kilómetros',
  one: '{0} kilómetro',
);
const ByStyle<PluralForms> _s222 = ByStyle(
  long: _f354,
  short: _f20,
  narrow: _f169,
);
const PluralForms _f355 = PluralForms(other: '{0}ft');
const ByStyle<PluralForms> _s223 = ByStyle(
  long: PluralForms(other: '{0} pies', one: '{0} pie'),
  short: _f72,
  narrow: _f355,
);
const PluralForms _f356 = PluralForms(other: '{0} millas', one: '{0} milla');
const ByStyle<PluralForms> _s224 = ByStyle(
  long: _f356,
  short: _f122,
  narrow: _f171,
);
const PluralForms _f357 = PluralForms(other: '{0} gramos', one: '{0} gramo');
const ByStyle<PluralForms> _s225 = ByStyle(
  long: _f357,
  short: _f23,
  narrow: _f172,
);
const PluralForms _f358 = PluralForms(
  other: '{0} kilogramos',
  one: '{0} kilogramo',
);
const ByStyle<PluralForms> _s226 = ByStyle(
  long: _f358,
  short: _f25,
  narrow: _f173,
);
const PluralForms _f359 = PluralForms(other: '{0} onzas', one: '{0} onza');
const ByStyle<PluralForms> _s227 = ByStyle(
  long: _f359,
  short: _f75,
  narrow: _f174,
);
const PluralForms _f360 = PluralForms(other: '{0} libras', one: '{0} libra');
const ByStyle<PluralForms> _s228 = ByStyle(
  long: _f360,
  short: _f77,
  narrow: _f175,
);
const ByStyle<PluralForms> _s229 = ByStyle(
  long: PluralForms(other: '{0} grados Celsius', one: '{0} grado Celsius'),
  short: _f27,
  narrow: _f78,
);
const PluralForms _f361 = PluralForms(
  other: '{0} grados Fahrenheit',
  one: '{0} grado Fahrenheit',
);
const ByStyle<PluralForms> _s230 = ByStyle(
  long: _f361,
  short: _f28,
  narrow: _f79,
);
const ByStyle<PluralForms> _s231 = ByStyle(
  long: PluralForms(
    other: '{0} kilómetros por hora',
    one: '{0} kilómetro por hora',
  ),
  short: _f31,
  narrow: _f176,
);
const PluralForms _f362 = PluralForms(
  other: '{0} millas por hora',
  one: '{0} milla por hora',
);
const ByStyle<PluralForms> _s232 = ByStyle(
  long: _f362,
  short: _f148,
  narrow: _f177,
);
const PluralForms _f363 = PluralForms(
  other: '{0} mililitros',
  one: '{0} mililitro',
);
const ByStyle<PluralForms> _s233 = ByStyle(long: _f363, short: _f34);
const PluralForms _f364 = PluralForms(other: '{0} litros', one: '{0} litro');
const ByStyle<PluralForms> _s234 = ByStyle(
  long: _f364,
  short: _f36,
  narrow: _f179,
);
const PluralForms _f365 = PluralForms(
  other: '{0} metros cúbicos',
  one: '{0} metro cúbico',
);
const ByStyle<PluralForms> _s235 = ByStyle(
  long: _f365,
  short: _f37,
  narrow: _f180,
);
const PluralForms _f366 = PluralForms(
  other: '{0} onzas líquidas',
  one: '{0} onza líquida',
);
const ByStyle<PluralForms> _s236 = ByStyle(
  long: _f366,
  short: _f46,
  narrow: _f181,
);
const ByStyle<PluralForms> _s237 = ByStyle(
  long: PluralForms(other: '{0} galones', one: '{0} galón'),
  short: _f154,
  narrow: _f182,
);
const PluralForms _f367 = PluralForms(other: '{0}fl oz im');
const ByStyle<PluralForms> _s238 = ByStyle(
  long: PluralForms(
    other: '{0} onzas líquidas imperiales',
    one: '{0} onza líquida imperial',
  ),
  short: _f183,
  narrow: _f367,
);
const ByStyle<PluralForms> _s239 = ByStyle(
  long: PluralForms(other: '{0} galones imperiales', one: '{0} galón imperial'),
  short: _f184,
  narrow: PluralForms(other: '{0}gal imp'),
);
const ByStyle<PluralForms> _s240 = ByStyle(
  long: PluralForms(other: '{0} metros cuadrados', one: '{0} metro cuadrado'),
  short: _f38,
  narrow: _f185,
);
const PluralForms _f368 = PluralForms(
  other: '{0} hectáreas',
  one: '{0} hectárea',
);
const ByStyle<PluralForms> _s241 = ByStyle(
  long: _f368,
  short: _f39,
  narrow: _f186,
);
const ByStyle<PluralForms> _s242 = ByStyle(
  long: PluralForms(
    other: '{0} kilómetros cuadrados',
    one: '{0} kilómetro cuadrado',
  ),
  short: _f40,
  narrow: _f187,
);
const ByStyle<PluralForms> _s243 = ByStyle(
  long: PluralForms(other: '{0} pies cuadrados', one: '{0} pie cuadrado'),
  short: _f89,
  narrow: _f188,
);
const ByStyle<PluralForms> _s244 = ByStyle(
  long: PluralForms(other: '{0} millas cuadradas', one: '{0} milla cuadrada'),
  short: _f128,
  narrow: _f189,
);
const UnitData _d5 = UnitData(
  second: _s217,
  minute: _s218,
  hour: _s219,
  day: ByStyle(long: _f345, short: _f144, narrow: _f161),
  week: ByStyle(long: _f346, short: _f347, narrow: _f348),
  month: ByStyle(long: _f349, short: _f162, narrow: _f163),
  year: _s220,
  byte: ByStyle(long: _f225, short: _f6, narrow: _f239),
  kilobyte: _s164,
  megabyte: _s165,
  gigabyte: _s166,
  terabyte: _s167,
  petabyte: _s168,
  meter: _s221,
  kilometer: _s222,
  foot: _s223,
  mile: _s224,
  gram: _s225,
  kilogram: _s226,
  ounce: _s227,
  pound: _s228,
  celsius: _s229,
  fahrenheit: _s230,
  kilometerPerHour: _s231,
  milePerHour: _s232,
  milliliter: _s233,
  liter: _s234,
  cubicMeter: _s235,
  fluidOunce: _s236,
  gallon: _s237,
  fluidOunceImperial: _s238,
  gallonImperial: _s239,
  squareMeter: _s240,
  hectare: _s241,
  squareKilometer: _s242,
  squareFoot: _s243,
  acre: _s115,
  squareMile: _s244,
);
const ListPattern _l5 = ListPattern(
  two: '{0} y {1}',
  start: '{0}, {1}',
  middle: '{0}, {1}',
  end: '{0} y {1}',
);
const ByStyle<ListPattern> _s245 = ByStyle(
  long: _l5,
  short: ListPattern(
    two: '{0} y {1}',
    start: '{0}, {1}',
    middle: '{0}, {1}',
    end: '{0}, {1}',
  ),
  narrow: _l1,
);
const ByStyle<RelativeUnit> _s246 = ByStyle(long: _r18);
const ByStyle<PluralForms> _s247 = ByStyle(
  long: _f346,
  short: PluralForms(other: '{0} sems.', one: '{0} sem.'),
  narrow: PluralForms(other: '{0}sems.', one: '{0}sem.'),
);
const ByStyle<PluralForms> _s248 = ByStyle(
  long: _f363,
  short: _f34,
  narrow: _f178,
);
const ByStyle<PluralForms> _s249 = ByStyle(
  long: PluralForms(other: '{0} onzas fluidas', one: '{0} onza fluida'),
  short: _f46,
  narrow: _f181,
);
const PluralForms _f369 = PluralForms(other: 'en {0} s');
const PluralForms _f370 = PluralForms(other: 'en {0} h');
const PluralForms _f371 = PluralForms(other: 'en {0} días', one: 'en {0} día');
const PluralForms _f372 = PluralForms(other: 'en {0} sem.');
const PluralForms _f373 = PluralForms(other: 'en {0} meses', one: 'en {0} mes');
const PluralForms _f374 = PluralForms(other: 'en {0} trim.');
const ByStyle<PluralForms> _s250 = ByStyle(long: _f345, narrow: _f161);
const PluralForms _f375 = PluralForms(other: '{0}km', one: '{0} km');
const ByStyle<PluralForms> _s251 = ByStyle(
  long: _f354,
  short: _f20,
  narrow: _f375,
);
const PluralForms _f376 = PluralForms(other: '{0} näd pärast');
const PluralForms _f377 = PluralForms(other: '{0} näd eest');
const PluralForms _f378 = PluralForms(other: '{0} kuu pärast');
const PluralForms _f379 = PluralForms(other: '{0} kuu eest');
const PluralForms _f380 = PluralForms(other: '{0} a pärast');
const PluralForms _f381 = PluralForms(other: '{0} a eest');
const PluralForms _f382 = PluralForms(other: '{0} sek');
const PluralForms _f383 = PluralForms(other: '{0} p');
const PluralForms _f384 = PluralForms(other: '{0} n');
const PluralForms _f385 = PluralForms(other: '{0} hiruhileko barru');
const PluralForms _f386 = PluralForms(other: 'duela {0} hiruhileko');
const PluralForms _f387 = PluralForms(other: '{0} urte barru');
const PluralForms _f388 = PluralForms(other: 'duela {0} urte');
const PluralForms _f389 = PluralForms(other: '{0} mililitro');
const PluralForms _f390 = PluralForms(other: '{0} akre');
const PluralForms _f391 = PluralForms(other: '{0} روز پیش');
const PluralForms _f392 = PluralForms(other: '{0} دقیقه');
const ByStyle<PluralForms> _s252 = ByStyle(long: PluralForms(other: '{0} سال'));
const PluralForms _f393 = PluralForms(other: '{0} اونس');
const PluralForms _f394 = PluralForms(other: '{0} fl oz Imp');
const PluralForms _f395 = PluralForms(other: '{0}galIm');
const PluralForms _f396 = PluralForms(other: '{0}t');
const PluralForms _f397 = PluralForms(other: '{0} v');
const PluralForms _f398 = PluralForms(other: '{0}v');
const PluralForms _f399 = PluralForms(other: '{0} br. gal');
const PluralForms _f400 = PluralForms(other: '{0}br.gal');
const PluralForms _f401 = PluralForms(other: '{0} oras ang nakalipas');
const RelativeUnit _r20 = RelativeUnit(
  future: PluralForms(other: 'sa {0} oras'),
  past: _f401,
  current: 'ngayong oras',
);
const RelativeUnit _r21 = RelativeUnit(
  future: PluralForms(other: 'sa {0} araw'),
  past: PluralForms(other: '{0} araw ang nakalipas'),
  beforePrevious: 'Araw bago ang kahapon',
  previous: 'kahapon',
  current: 'ngayong araw',
  next: 'bukas',
  afterNext: 'Samakalawa',
);
const PluralForms _f402 = PluralForms(other: 'sa {0} linggo');
const PluralForms _f403 = PluralForms(other: '{0} linggo ang nakalipas');
const RelativeTimeData _t5 = RelativeTimeData(
  second: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'sa {0} segundo'),
      past: PluralForms(other: '{0} segundo ang nakalipas'),
      current: 'ngayon',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'sa {0} seg.'),
      past: PluralForms(other: '{0} seg. ang nakalipas'),
      current: 'ngayon',
    ),
  ),
  minute: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'sa {0} minuto'),
      past: PluralForms(other: '{0} minuto ang nakalipas'),
      current: 'sa minutong ito',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'sa {0} min.'),
      past: PluralForms(other: '{0} min. ang nakalipas'),
      current: 'sa minutong ito',
    ),
  ),
  hour: ByStyle(
    long: _r20,
    short: RelativeUnit(
      future: PluralForms(other: 'sa {0} (na) oras', one: 'sa {0} oras'),
      past: _f401,
      current: 'ngayong oras',
    ),
    narrow: _r20,
  ),
  day: ByStyle(
    long: _r21,
    short: RelativeUnit(
      future: PluralForms(other: 'sa {0} araw', one: 'sa {0} (na) araw'),
      past: PluralForms(
        other: '{0} (na) araw ang nakalipas',
        one: '{0} araw ang nakalipas',
      ),
      beforePrevious: 'Araw bago ang kahapon',
      previous: 'kahapon',
      current: 'ngayong araw',
      next: 'bukas',
      afterNext: 'Samakalawa',
    ),
    narrow: _r21,
  ),
  week: ByStyle(
    long: RelativeUnit(
      future: _f402,
      past: _f403,
      previous: 'nakalipas na linggo',
      current: 'sa linggong ito',
      next: 'susunod na linggo',
    ),
    short: RelativeUnit(
      future: _f402,
      past: PluralForms(
        other: '{0} (na) linggo ang nakalipas',
        one: '{0} linggo ang nakalipas',
      ),
      previous: 'nakaraang linggo',
      current: 'ngayong linggo',
      next: 'susunod na linggo',
    ),
    narrow: RelativeUnit(
      future: _f402,
      past: _f403,
      previous: 'nakaraang linggo',
      current: 'ngayong linggo',
      next: 'susunod na linggo',
    ),
  ),
  month: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'sa {0} buwan'),
      past: PluralForms(other: '{0} buwan ang nakalipas'),
      previous: 'nakaraang buwan',
      current: 'ngayong buwan',
      next: 'susunod na buwan',
    ),
  ),
  quarter: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'sa {0} quarter'),
      past: PluralForms(other: '{0} quarter ang nakalipas'),
      previous: 'nakaraang quarter',
      current: 'ngayong quarter',
      next: 'susunod na quarter',
    ),
  ),
  year: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'sa {0} taon'),
      past: PluralForms(other: '{0} taon ang nakalipas'),
      previous: 'nakaraang taon',
      current: 'ngayong taon',
      next: 'susunod na taon',
    ),
  ),
);
const PluralForms _f404 = PluralForms(other: '{0} na araw', one: '{0} araw');
const PluralForms _f405 = PluralForms(other: '{0} lbs', one: '{0} lb');
const PluralForms _f406 = PluralForms(other: '{0} Imp. fluid ounce');
const UnitData _d6 = UnitData(
  second: ByStyle(
    long: PluralForms(other: '{0} na segundo', one: '{0} segundo'),
    short: PluralForms(other: '{0} seg.'),
    narrow: _f158,
  ),
  minute: ByStyle(
    long: PluralForms(other: '{0} na minuto', one: '{0} minuto'),
    short: _f0,
    narrow: _f163,
  ),
  hour: ByStyle(
    long: PluralForms(other: '{0} na oras', one: '{0} oras'),
    narrow: PluralForms(other: '{0} oras'),
  ),
  day: ByStyle(
    long: _f404,
    short: PluralForms(other: '{0} araw'),
    narrow: _f404,
  ),
  week: ByStyle(
    long: PluralForms(other: '{0} na linggo', one: '{0} linggo'),
    narrow: PluralForms(other: '{0}linggo'),
  ),
  month: ByStyle(
    long: PluralForms(other: '{0} buwan'),
    narrow: PluralForms(other: '{0} buwan', one: '{0}buwan'),
  ),
  year: ByStyle(
    long: PluralForms(other: '{0} na taon', one: '{0} taon'),
    short: PluralForms(other: '{0} taon'),
    narrow: PluralForms(other: '{0}taon'),
  ),
  byte: ByStyle(
    long: PluralForms(other: '{0} na byte', one: '{0} byte'),
    short: _f147,
    narrow: _f6,
  ),
  kilobyte: ByStyle(
    long: PluralForms(other: '{0} na kilobyte', one: '{0} kilobyte'),
    short: _f7,
  ),
  megabyte: ByStyle(
    long: PluralForms(other: '{0} na megabyte', one: '{0} megabyte'),
    short: _f9,
  ),
  gigabyte: ByStyle(
    long: PluralForms(other: '{0} na gigabyte', one: '{0} gigabyte'),
    short: _f11,
  ),
  terabyte: ByStyle(
    long: PluralForms(other: '{0} na terabyte', one: '{0} terabyte'),
    short: _f13,
  ),
  petabyte: _s106,
  meter: ByStyle(
    long: PluralForms(other: '{0} na metro', one: '{0} metro'),
    short: _f18,
    narrow: _f163,
  ),
  kilometer: ByStyle(
    long: PluralForms(other: '{0} na kilometro', one: '{0} kilometro'),
    short: _f20,
    narrow: _f169,
  ),
  foot: ByStyle(
    long: PluralForms(other: '{0} na talampakan', one: '{0} talampakan'),
    short: _f72,
    narrow: _f170,
  ),
  mile: ByStyle(
    long: PluralForms(other: '{0} na milya', one: '{0} milya'),
    short: _f122,
    narrow: _f171,
  ),
  gram: ByStyle(
    long: PluralForms(other: '{0} na gramo', one: '{0} gramo'),
    short: _f23,
    narrow: _f172,
  ),
  kilogram: ByStyle(
    long: PluralForms(other: '{0} kilo'),
    short: _f25,
    narrow: _f173,
  ),
  ounce: ByStyle(
    long: PluralForms(other: '{0} na onsa', one: '{0} onsa'),
    short: _f75,
    narrow: _f174,
  ),
  pound: ByStyle(
    long: PluralForms(other: '{0} na libra', one: '{0} libra'),
    short: _f405,
    narrow: _f240,
  ),
  celsius: _s174,
  fahrenheit: _s195,
  kilometerPerHour: ByStyle(
    long: PluralForms(
      other: '{0} na kilometro kada oras',
      one: '{0} kilometro kada oras',
    ),
    short: _f319,
    narrow: _f153,
  ),
  milePerHour: ByStyle(
    long: PluralForms(other: '{0} milya kada oras'),
    short: _f123,
    narrow: _f32,
  ),
  milliliter: ByStyle(long: _f389, short: _f82),
  liter: ByStyle(
    long: PluralForms(other: '{0} na litro', one: '{0} litro'),
    short: _f242,
    narrow: _f243,
  ),
  cubicMeter: ByStyle(
    long: PluralForms(other: '{0} na metro kubiko', one: '{0} kubiko metro'),
    short: _f37,
  ),
  fluidOunce: ByStyle(
    long: PluralForms(other: '{0} na fluid ounce', one: '{0} fluid ounce'),
    short: _f46,
  ),
  gallon: ByStyle(
    long: PluralForms(other: '{0} na galon', one: '{0} galon'),
    short: PluralForms(other: '{0} na gal', one: '{0} gal'),
  ),
  fluidOunceImperial: ByStyle(long: _f406, short: _f47, narrow: _f84),
  gallonImperial: _s9,
  squareMeter: ByStyle(
    long: PluralForms(
      other: '{0} na metro kwadrado',
      one: '{0} metro kwadrado',
    ),
    short: _f38,
  ),
  hectare: ByStyle(
    long: PluralForms(other: '{0} na hektarya', one: '{0} hektarya'),
    short: _f39,
    narrow: _f186,
  ),
  squareKilometer: ByStyle(
    long: PluralForms(
      other: '{0} na kilometro kwadrado',
      one: '{0} kilometro kwadrado',
    ),
    short: _f40,
    narrow: _f187,
  ),
  squareFoot: ByStyle(
    long: PluralForms(
      other: '{0} na talampakan parisukat',
      one: '{0} talampakan parisukat',
    ),
    short: _f244,
    narrow: _f188,
  ),
  acre: _s115,
  squareMile: ByStyle(
    long: PluralForms(
      other: '{0} na milya kwadrado',
      one: '{0} milya kwadrado',
    ),
    short: _f309,
    narrow: _f189,
  ),
);
const RelativeUnit _r22 = RelativeUnit(
  future: PluralForms(other: 'dans {0} secondes', one: 'dans {0} seconde'),
  past: PluralForms(other: 'il y a {0} secondes', one: 'il y a {0} seconde'),
  current: 'maintenant',
);
const RelativeUnit _r23 = RelativeUnit(
  future: PluralForms(other: 'dans {0}\u{A0}s'),
  past: PluralForms(other: 'il y a {0}\u{A0}s'),
  current: 'maintenant',
);
const ByStyle<RelativeUnit> _s253 = ByStyle(
  long: RelativeUnit(
    future: PluralForms(other: 'dans {0} minutes', one: 'dans {0} minute'),
    past: PluralForms(other: 'il y a {0} minutes', one: 'il y a {0} minute'),
    current: 'cette minute-ci',
  ),
  short: RelativeUnit(
    future: PluralForms(other: 'dans {0}\u{A0}min'),
    past: PluralForms(other: 'il y a {0}\u{A0}min'),
    current: 'cette minute-ci',
  ),
  narrow: RelativeUnit(future: _f131, past: _f132, current: 'cette minute-ci'),
);
const ByStyle<RelativeUnit> _s254 = ByStyle(
  long: RelativeUnit(
    future: PluralForms(other: 'dans {0} heures', one: 'dans {0} heure'),
    past: PluralForms(other: 'il y a {0} heures', one: 'il y a {0} heure'),
    current: 'cette heure-ci',
  ),
  short: RelativeUnit(
    future: PluralForms(other: 'dans {0}\u{A0}h'),
    past: PluralForms(other: 'il y a {0}\u{A0}h'),
    current: 'cette heure-ci',
  ),
  narrow: RelativeUnit(future: _f133, past: _f134, current: 'cette heure-ci'),
);
const ByStyle<RelativeUnit> _s255 = ByStyle(
  long: RelativeUnit(
    future: PluralForms(other: 'dans {0} jours', one: 'dans {0} jour'),
    past: PluralForms(other: 'il y a {0} jours', one: 'il y a {0} jour'),
    beforePrevious: 'avant-hier',
    previous: 'hier',
    current: 'aujourd’hui',
    next: 'demain',
    afterNext: 'après-demain',
  ),
  short: RelativeUnit(
    future: PluralForms(other: 'dans {0}\u{A0}j'),
    past: PluralForms(other: 'il y a {0}\u{A0}j'),
    beforePrevious: 'avant-hier',
    previous: 'hier',
    current: 'aujourd’hui',
    next: 'demain',
    afterNext: 'après-demain',
  ),
  narrow: RelativeUnit(
    future: PluralForms(other: '+{0} j'),
    past: PluralForms(other: '-{0} j'),
    beforePrevious: 'avant-hier',
    previous: 'hier',
    current: 'aujourd’hui',
    next: 'demain',
    afterNext: 'après-demain',
  ),
);
const PluralForms _f407 = PluralForms(other: '+{0} sem.');
const PluralForms _f408 = PluralForms(other: '-{0} sem.');
const ByStyle<RelativeUnit> _s256 = ByStyle(
  long: RelativeUnit(
    future: PluralForms(other: 'dans {0} semaines', one: 'dans {0} semaine'),
    past: PluralForms(other: 'il y a {0} semaines', one: 'il y a {0} semaine'),
    previous: 'la semaine dernière',
    current: 'cette semaine',
    next: 'la semaine prochaine',
  ),
  short: RelativeUnit(
    future: PluralForms(other: 'dans {0} sem.'),
    past: PluralForms(other: 'il y a {0} sem.'),
    previous: 'la semaine dernière',
    current: 'cette semaine',
    next: 'la semaine prochaine',
  ),
  narrow: RelativeUnit(
    future: _f407,
    past: _f408,
    previous: 'la semaine dernière',
    current: 'cette semaine',
    next: 'la semaine prochaine',
  ),
);
const ByStyle<RelativeUnit> _s257 = ByStyle(
  long: RelativeUnit(
    future: PluralForms(other: 'dans {0} mois'),
    past: PluralForms(other: 'il y a {0} mois'),
    previous: 'le mois dernier',
    current: 'ce mois-ci',
    next: 'le mois prochain',
  ),
  short: RelativeUnit(
    future: PluralForms(other: 'dans {0} m.'),
    past: PluralForms(other: 'il y a {0} m.'),
    previous: 'le mois dernier',
    current: 'ce mois-ci',
    next: 'le mois prochain',
  ),
  narrow: RelativeUnit(
    future: PluralForms(other: '+{0} m.'),
    past: PluralForms(other: '-{0} m.'),
    previous: 'le mois dernier',
    current: 'ce mois-ci',
    next: 'le mois prochain',
  ),
);
const PluralForms _f409 = PluralForms(
  other: 'dans {0} trimestres',
  one: 'dans {0} trimestre',
);
const PluralForms _f410 = PluralForms(
  other: 'il y a {0} trimestres',
  one: 'il y a {0} trimestre',
);
const PluralForms _f411 = PluralForms(other: 'dans {0} trim.');
const PluralForms _f412 = PluralForms(other: 'il y a {0} trim.');
const ByStyle<RelativeUnit> _s258 = ByStyle(
  long: RelativeUnit(
    future: PluralForms(other: 'dans {0} ans', one: 'dans {0} an'),
    past: PluralForms(other: 'il y a {0} ans', one: 'il y a {0} an'),
    previous: 'l’année dernière',
    current: 'cette année',
    next: 'l’année prochaine',
  ),
  short: RelativeUnit(
    future: PluralForms(other: 'dans {0} a'),
    past: PluralForms(other: 'il y a {0} a'),
    previous: 'l’an dernier',
    current: 'cette année',
    next: 'l’an prochain',
  ),
  narrow: RelativeUnit(
    future: PluralForms(other: '+{0} a'),
    past: PluralForms(other: '-{0} a'),
    previous: 'l’an dernier',
    current: 'cette année',
    next: 'l’an prochain',
  ),
);
const RelativeTimeData _t6 = RelativeTimeData(
  second: ByStyle(
    long: _r22,
    short: _r23,
    narrow: RelativeUnit(future: _f129, past: _f130, current: 'maintenant'),
  ),
  minute: _s253,
  hour: _s254,
  day: _s255,
  week: _s256,
  month: _s257,
  quarter: ByStyle(
    long: RelativeUnit(
      future: _f409,
      past: _f410,
      previous: 'le trimestre dernier',
      current: 'ce trimestre',
      next: 'le trimestre prochain',
    ),
    short: RelativeUnit(
      future: _f411,
      past: _f412,
      previous: 'le trimestre dernier',
      current: 'ce trimestre',
      next: 'le trimestre prochain',
    ),
    narrow: RelativeUnit(
      future: _f156,
      past: _f157,
      previous: 'le trimestre dernier',
      current: 'ce trimestre',
      next: 'le trimestre prochain',
    ),
  ),
  year: _s258,
);
const PluralForms _f413 = PluralForms(other: '{0}\u{A0}min');
const PluralForms _f414 = PluralForms(
  other: '{0}\u{A0}heures',
  one: '{0}\u{A0}heure',
);
const PluralForms _f415 = PluralForms(
  other: '{0}\u{A0}jours',
  one: '{0}\u{A0}jour',
);
const PluralForms _f416 = PluralForms(other: '{0}j');
const PluralForms _f417 = PluralForms(
  other: '{0}\u{A0}semaines',
  one: '{0}\u{A0}semaine',
);
const PluralForms _f418 = PluralForms(other: '{0}\u{A0}mois');
const PluralForms _f419 = PluralForms(
  other: '{0}\u{A0}ans',
  one: '{0}\u{A0}an',
);
const PluralForms _f420 = PluralForms(
  other: '{0}\u{A0}octets',
  one: '{0}\u{A0}octet',
);
const PluralForms _f421 = PluralForms(other: '{0}o');
const PluralForms _f422 = PluralForms(
  other: '{0}\u{A0}kilooctets',
  one: '{0}\u{A0}kilooctet',
);
const PluralForms _f423 = PluralForms(
  other: '{0}\u{A0}mégaoctets',
  one: '{0}\u{A0}mégaoctet',
);
const PluralForms _f424 = PluralForms(
  other: '{0}\u{A0}gigaoctets',
  one: '{0}\u{A0}gigaoctet',
);
const PluralForms _f425 = PluralForms(
  other: '{0}\u{A0}téraoctets',
  one: '{0}\u{A0}téraoctet',
);
const PluralForms _f426 = PluralForms(
  other: '{0}\u{A0}pétaoctets',
  one: '{0}\u{A0}pétaoctet',
);
const PluralForms _f427 = PluralForms(
  other: '{0}\u{A0}mètres',
  one: '{0}\u{A0}mètre',
);
const PluralForms _f428 = PluralForms(
  other: '{0}\u{A0}kilomètres',
  one: '{0}\u{A0}kilomètre',
);
const PluralForms _f429 = PluralForms(
  other: '{0}\u{A0}kilogrammes',
  one: '{0}\u{A0}kilogramme',
);
const PluralForms _f430 = PluralForms(
  other: '{0}\u{A0}livres',
  one: '{0}\u{A0}livre',
);
const PluralForms _f431 = PluralForms(
  other: '{0}\u{A0}degrés Celsius',
  one: '{0}\u{A0}degré Celsius',
);
const PluralForms _f432 = PluralForms(
  other: '{0}\u{A0}degrés Fahrenheit',
  one: '{0}\u{A0}degré Fahrenheit',
);
const PluralForms _f433 = PluralForms(
  other: '{0}\u{A0}litres',
  one: '{0}\u{A0}litre',
);
const PluralForms _f434 = PluralForms(
  other: '{0}\u{A0}mètres cubes',
  one: '{0}\u{A0}mètre cube',
);
const PluralForms _f435 = PluralForms(
  other: '{0}\u{A0}onces liquides impériales',
  one: '{0}\u{A0}once liquide impériale',
);
const PluralForms _f436 = PluralForms(
  other: '{0} gallons impériaux',
  one: '{0} gallon impérial',
);
const PluralForms _f437 = PluralForms(
  other: '{0}\u{A0}mètres carrés',
  one: '{0}\u{A0}mètre carré',
);
const PluralForms _f438 = PluralForms(
  other: '{0}\u{A0}hectares',
  one: '{0}\u{A0}hectare',
);
const PluralForms _f439 = PluralForms(
  other: '{0}\u{A0}kilomètres carrés',
  one: '{0}\u{A0}kilomètre carré',
);
const PluralForms _f440 = PluralForms(
  other: '{0}\u{A0}pieds carrés',
  one: '{0}\u{A0}pied carré',
);
const PluralForms _f441 = PluralForms(other: '{0}pi²');
const PluralForms _f442 = PluralForms(
  other: '{0}\u{A0}milles carrés',
  one: '{0}\u{A0}mille carré',
);
const UnitData _d7 = UnitData(
  second: ByStyle(
    long: PluralForms(other: '{0}\u{A0}secondes', one: '{0}\u{A0}seconde'),
    short: PluralForms(other: '{0}\u{202F}s'),
    narrow: _f158,
  ),
  minute: ByStyle(long: _f299, short: _f413, narrow: _f159),
  hour: ByStyle(
    long: _f414,
    short: PluralForms(other: '{0}\u{202F}h'),
    narrow: _f160,
  ),
  day: ByStyle(
    long: _f415,
    short: PluralForms(other: '{0}\u{202F}j'),
    narrow: _f416,
  ),
  week: ByStyle(
    long: _f417,
    short: PluralForms(other: '{0}\u{202F}sem.'),
    narrow: PluralForms(other: '{0}sem.'),
  ),
  month: ByStyle(
    long: _f418,
    short: PluralForms(other: '{0}\u{202F}m.'),
    narrow: PluralForms(other: '{0}m.'),
  ),
  year: ByStyle(
    long: PluralForms(other: '{0} ans', one: '{0}\u{A0}an'),
    short: _f419,
    narrow: _f352,
  ),
  byte: ByStyle(
    long: _f420,
    short: PluralForms(other: '{0}\u{202F}o'),
    narrow: _f421,
  ),
  kilobyte: ByStyle(
    long: _f422,
    short: PluralForms(other: '{0}\u{202F}ko'),
    narrow: _f164,
  ),
  megabyte: ByStyle(
    long: _f423,
    short: PluralForms(other: '{0}\u{202F}Mo'),
    narrow: _f165,
  ),
  gigabyte: ByStyle(
    long: _f424,
    short: PluralForms(other: '{0}\u{202F}Go'),
    narrow: _f166,
  ),
  terabyte: ByStyle(
    long: _f425,
    short: PluralForms(other: '{0}\u{202F}To'),
    narrow: _f167,
  ),
  petabyte: ByStyle(
    long: _f426,
    short: PluralForms(other: '{0}\u{202F}Po'),
    narrow: _f168,
  ),
  meter: ByStyle(
    long: _f427,
    short: PluralForms(other: '{0}\u{202F}m'),
    narrow: _f163,
  ),
  kilometer: ByStyle(
    long: _f428,
    short: PluralForms(other: '{0}\u{202F}km'),
    narrow: _f169,
  ),
  foot: ByStyle(
    long: PluralForms(other: '{0} pieds', one: '{0}\u{A0}pied'),
    short: PluralForms(other: '{0}\u{202F}pi'),
    narrow: _f170,
  ),
  mile: ByStyle(
    long: PluralForms(other: '{0}\u{A0}miles', one: '{0}\u{A0}mile'),
    short: PluralForms(other: '{0}\u{202F}mi'),
    narrow: _f171,
  ),
  gram: ByStyle(
    long: PluralForms(other: '{0}\u{A0}grammes', one: '{0}\u{A0}gramme'),
    short: PluralForms(other: '{0}\u{202F}g'),
    narrow: _f172,
  ),
  kilogram: ByStyle(
    long: _f429,
    short: PluralForms(other: '{0}\u{202F}kg'),
    narrow: _f173,
  ),
  ounce: ByStyle(
    long: PluralForms(other: '{0}\u{A0}onces', one: '{0}\u{A0}once'),
    short: PluralForms(other: '{0}\u{202F}oz'),
    narrow: _f174,
  ),
  pound: ByStyle(
    long: _f430,
    short: PluralForms(other: '{0}\u{202F}lb'),
    narrow: _f175,
  ),
  celsius: ByStyle(
    long: _f431,
    short: PluralForms(other: '{0}\u{202F}°C'),
    narrow: _f78,
  ),
  fahrenheit: ByStyle(
    long: _f432,
    short: PluralForms(other: '{0}\u{202F}°F'),
    narrow: _f79,
  ),
  kilometerPerHour: ByStyle(
    long: PluralForms(
      other: '{0}\u{A0}kilomètres par heure',
      one: '{0}\u{A0}kilomètre par heure',
    ),
    short: PluralForms(other: '{0}\u{202F}km/h'),
    narrow: _f176,
  ),
  milePerHour: ByStyle(
    long: PluralForms(
      other: '{0}\u{A0}miles par heure',
      one: '{0}\u{A0}mile par heure',
    ),
    short: PluralForms(other: '{0}\u{202F}mi/h'),
  ),
  milliliter: _s209,
  liter: ByStyle(
    long: _f433,
    short: PluralForms(other: '{0}\u{202F}l'),
    narrow: _f179,
  ),
  cubicMeter: ByStyle(
    long: _f434,
    short: PluralForms(other: '{0}\u{202F}m³'),
    narrow: _f180,
  ),
  fluidOunce: ByStyle(
    long: PluralForms(other: '{0} onces liquides', one: '{0} once liquide'),
    short: _f46,
    narrow: _f181,
  ),
  gallon: _s177,
  fluidOunceImperial: ByStyle(
    long: _f435,
    short: PluralForms(other: '{0}\u{202F}fl oz imp.'),
    narrow: PluralForms(other: '{0}fl\u{202F}oz\u{202F}imp'),
  ),
  gallonImperial: ByStyle(
    long: _f436,
    short: _f184,
    narrow: PluralForms(other: '{0}gal imp.'),
  ),
  squareMeter: ByStyle(
    long: _f437,
    short: PluralForms(other: '{0}\u{202F}m²'),
    narrow: _f185,
  ),
  hectare: ByStyle(
    long: _f438,
    short: PluralForms(other: '{0}\u{202F}ha'),
    narrow: _f186,
  ),
  squareKilometer: ByStyle(
    long: _f439,
    short: PluralForms(other: '{0}\u{202F}km²'),
    narrow: _f187,
  ),
  squareFoot: ByStyle(
    long: _f440,
    short: PluralForms(other: '{0}\u{202F}pi²'),
    narrow: _f441,
  ),
  acre: ByStyle(
    long: PluralForms(
      other: '{0}\u{A0}acres anglo-saxonnes',
      one: '{0}\u{A0}acre anglo-saxonne',
    ),
    short: PluralForms(other: '{0}\u{202F}ac'),
    narrow: _f43,
  ),
  squareMile: ByStyle(
    long: _f442,
    short: PluralForms(other: '{0}\u{202F}mi²'),
    narrow: _f189,
  ),
);
const ByStyle<ListPattern> _s259 = ByStyle(
  long: ListPattern(
    two: '{0} et {1}',
    start: '{0}, {1}',
    middle: '{0}, {1}',
    end: '{0} et {1}',
  ),
  narrow: _l1,
);
const PluralForms _f443 = PluralForms(other: '{0}\u{A0}°C');
const PluralForms _f444 = PluralForms(other: '{0}\u{A0}°F');
const ListPattern _l6 = ListPattern(
  two: '{0} e {1}',
  start: '{0}, {1}',
  middle: '{0}, {1}',
  end: '{0} e {1}',
);
const ByStyle<ListPattern> _s260 = ByStyle(long: _l6);
const PluralForms _f445 = PluralForms(
  other: '{0} mí ó shin',
  one: '{0} mhí ó shin',
  two: '{0} mhí ó shin',
  few: '{0} mhí ó shin',
);
const PluralForms _f446 = PluralForms(
  other: '{0} míle',
  one: '{0} mhíle',
  two: '{0} mhíle',
  few: '{0} mhíle',
);
const PluralForms _f447 = PluralForms(other: '{0} km/u');
const PluralForms _f448 = PluralForms(other: 'hai {0} sem.');
const PluralForms _f449 = PluralForms(
  other: 'hai {0} meses',
  one: 'hai {0} mes',
);
const PluralForms _f450 = PluralForms(other: 'en {0} anos', one: 'en {0} ano');
const PluralForms _f451 = PluralForms(
  other: 'hai {0} anos',
  one: 'hai {0} ano',
);
const ByStyle<PluralForms> _s261 = ByStyle(long: _f342, short: _f141);
const ByStyle<PluralForms> _s262 = ByStyle(long: _f343, short: _f142);
const ByStyle<PluralForms> _s263 = ByStyle(long: _f344, short: _f143);
const ByStyle<PluralForms> _s264 = ByStyle(long: _f346, short: _f347);
const PluralForms _f452 = PluralForms(other: '{0} anos', one: '{0} ano');
const ByStyle<PluralForms> _s265 = ByStyle(long: _f353, short: _f18);
const ByStyle<PluralForms> _s266 = ByStyle(
  long: PluralForms(other: '{0} quilómetros', one: '{0} quilómetro'),
  short: _f20,
);
const PluralForms _f453 = PluralForms(other: '{0} pés', one: '{0} pé');
const ByStyle<PluralForms> _s267 = ByStyle(long: _f360, short: _f77);
const ByStyle<PluralForms> _s268 = ByStyle(
  long: PluralForms(
    other: '{0} quilómetros por hora',
    one: '{0} quilómetro por hora',
  ),
  short: _f31,
);
const ByStyle<PluralForms> _s269 = ByStyle(long: _f364, short: _f36);
const ByStyle<PluralForms> _s270 = ByStyle(long: _f365, short: _f37);
const ByStyle<PluralForms> _s271 = ByStyle(long: _f236);
const PluralForms _f454 = PluralForms(
  other: 'לפני {0} ימים',
  one: 'לפני יום אחד ({0})',
  two: 'לפני יומיים ({0})',
);
const PluralForms _f455 = PluralForms(
  other: 'לפני {0} שנים',
  one: 'לפני שנה ({0})',
  two: 'לפני שנתיים ({0})',
);
const RelativeTimeData _t7 = RelativeTimeData(
  second: ByStyle(
    long: RelativeUnit(
      future: PluralForms(
        other: 'בעוד {0} שניות',
        one: 'בעוד שנייה ({0})',
        two: 'בעוד שתי שניות',
      ),
      past: PluralForms(
        other: 'לפני {0} שניות',
        one: 'לפני שנייה',
        two: 'לפני שתי שניות',
      ),
      current: 'עכשיו',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'בעוד {0} שני׳', one: 'בעוד שני׳ ({0})'),
      past: PluralForms(
        other: 'לפני {0} שני׳',
        one: 'לפני שני׳ ({0})',
        two: 'לפני שתי שני׳',
      ),
      current: 'עכשיו',
    ),
  ),
  minute: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'בעוד {0} דקות', one: 'בעוד דקה ({0})'),
      past: PluralForms(other: 'לפני {0} דקות', one: 'לפני דקה ({0})'),
      current: 'בדקה זו',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'בעוד {0} דק׳', one: 'בעוד דק׳ ({0})'),
      past: PluralForms(other: 'לפני {0} דק׳', one: 'לפני דק׳ ({0})'),
      current: 'דקה זו',
    ),
  ),
  hour: ByStyle(
    long: RelativeUnit(
      future: PluralForms(
        other: 'בעוד {0} שעות',
        one: 'בעוד שעה ({0})',
        two: 'בעוד שעתיים ({0})',
      ),
      past: PluralForms(
        other: 'לפני {0} שעות',
        one: 'לפני שעה ({0})',
        two: 'לפני שעתיים ({0})',
      ),
      current: 'בשעה זו',
    ),
    short: RelativeUnit(
      future: PluralForms(
        other: 'בעוד {0} שע׳',
        one: 'בעוד שעה ({0})',
        two: 'בעוד שעתיים ({0})',
      ),
      past: PluralForms(
        other: 'לפני {0} שע׳',
        one: 'לפני שע׳ ({0})',
        two: 'לפני שעתיים ({0})',
      ),
      current: 'בשעה זו',
    ),
  ),
  day: ByStyle(
    long: RelativeUnit(
      future: PluralForms(
        other: 'בעוד {0} ימים',
        one: 'בעוד יום ({0})',
        two: 'בעוד יומיים ({0})',
      ),
      past: _f454,
      beforePrevious: 'שלשום',
      previous: 'אתמול',
      current: 'היום',
      next: 'מחר',
      afterNext: 'מחרתיים',
    ),
    short: RelativeUnit(
      future: PluralForms(
        other: 'בעוד {0} ימים',
        one: 'בעוד יום אחד ({0})',
        two: 'בעוד יומיים ({0})',
      ),
      past: _f454,
      beforePrevious: 'שלשום',
      previous: 'אתמול',
      current: 'היום',
      next: 'מחר',
      afterNext: 'מחרתיים',
    ),
  ),
  week: ByStyle(
    long: RelativeUnit(
      future: PluralForms(
        other: 'בעוד {0} שבועות',
        one: 'בעוד שבוע ({0})',
        two: 'בעוד שבועיים ({0})',
      ),
      past: PluralForms(
        other: 'לפני {0} שבועות',
        one: 'לפני שבוע ({0})',
        two: 'לפני שבועיים ({0})',
      ),
      previous: 'בשבוע שעבר',
      current: 'השבוע',
      next: 'בשבוע הבא',
    ),
    short: RelativeUnit(
      future: PluralForms(
        other: 'בעוד {0} שב׳',
        one: 'בעוד שב׳ ({0})',
        two: 'בעוד שבועיים ({0})',
      ),
      past: PluralForms(
        other: 'לפני {0} שב׳',
        one: 'לפני שב׳ ({0})',
        two: 'לפני שבועיים ({0})',
      ),
      previous: 'בשבוע שעבר',
      current: 'השבוע',
      next: 'בשבוע הבא',
    ),
  ),
  month: ByStyle(
    long: RelativeUnit(
      future: PluralForms(
        other: 'בעוד {0} חודשים',
        one: 'בעוד חודש ({0})',
        two: 'בעוד חודשיים ({0})',
      ),
      past: PluralForms(
        other: 'לפני {0} חודשים',
        one: 'לפני חודש ({0})',
        two: 'לפני חודשיים ({0})',
      ),
      previous: 'בחודש שעבר',
      current: 'החודש',
      next: 'בחודש הבא',
    ),
    narrow: RelativeUnit(
      future: PluralForms(
        other: 'בעוד {0} חו׳',
        one: 'בעוד חו׳',
        two: 'בעוד חודשיים ({0})',
      ),
      past: PluralForms(
        other: 'לפני {0} חו׳',
        one: 'לפני חו׳ ({0})',
        two: 'לפני חודשיים ({0})',
      ),
      previous: 'בחודש שעבר',
      current: 'החודש',
      next: 'בחודש הבא',
    ),
  ),
  quarter: ByStyle(
    long: RelativeUnit(
      future: PluralForms(
        other: 'בעוד {0} רבעונים',
        one: 'בעוד רבעון אחד ({0})',
        two: 'בעוד שני רבעונים',
      ),
      past: PluralForms(other: 'לפני {0} רבעונים', one: 'לפני רבעון אחד ({0})'),
      previous: 'הרבעון הקודם',
      current: 'הרבעון הזה',
      next: 'הרבעון הבא',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'בעוד {0} רבע׳', one: 'בעוד רבע׳ אחד ({0})'),
      past: PluralForms(other: 'לפני {0} רבע׳', one: 'לפני רבע׳ אחד ({0})'),
      previous: 'הרבעון הקודם',
      current: 'הרבעון הזה',
      next: 'הרבעון הבא',
    ),
  ),
  year: ByStyle(
    long: RelativeUnit(
      future: PluralForms(
        other: 'בעוד {0} שנים',
        one: 'בעוד שנה',
        two: 'בעוד שנתיים',
      ),
      past: PluralForms(
        other: 'לפני {0} שנים',
        one: 'לפני שנה',
        two: 'לפני שנתיים',
      ),
      previous: 'בשנה שעברה',
      current: 'השנה',
      next: 'בשנה הבאה',
    ),
    short: RelativeUnit(
      future: PluralForms(
        other: 'בעוד {0} שנים',
        one: 'בעוד שנה',
        two: 'בעוד שנתיים ({0})',
      ),
      past: _f455,
      previous: 'בשנה שעברה',
      current: 'השנה',
      next: 'בשנה הבאה',
    ),
    narrow: RelativeUnit(
      future: PluralForms(
        other: 'בעוד {0} שנים',
        one: 'בעוד שנה ({0})',
        two: 'בעוד שנתיים ({0})',
      ),
      past: _f455,
      previous: 'בשנה שעברה',
      current: 'השנה',
      next: 'בשנה הבאה',
    ),
  ),
);
const PluralForms _f456 = PluralForms(other: '{0} ש′');
const UnitData _d8 = UnitData(
  second: ByStyle(
    long: PluralForms(other: '{0} שניות', one: '{0} שניה', two: 'שתי שניות'),
    short: PluralForms(other: '{0} שנ׳'),
  ),
  minute: ByStyle(
    long: PluralForms(other: '{0} דקות', one: '{0} דקה', two: 'שתי דקות'),
    short: PluralForms(other: '{0} דק׳'),
  ),
  hour: ByStyle(
    long: PluralForms(other: '{0} שעות', one: '{0} שעה', two: 'שעתיים'),
    short: PluralForms(other: '{0} שע׳', one: '{0} שעה', two: 'שעתיים'),
    narrow: PluralForms(other: '{0} שע׳'),
  ),
  day: ByStyle(
    long: PluralForms(
      other: '{0} ימים',
      one: '{0} יום',
      two: 'יומיים',
      many: '{0} יום',
    ),
    short: PluralForms(other: '{0} ימ׳', one: '{0} יום', two: 'יומיים'),
    narrow: PluralForms(other: '{0} י׳'),
  ),
  week: ByStyle(
    long: PluralForms(other: '{0} שבועות', one: '{0} שבוע', two: 'שבועיים'),
    narrow: _f456,
  ),
  month: ByStyle(
    long: PluralForms(other: '{0} חודשים', one: '{0} חודש', two: 'חודשיים'),
    short: PluralForms(other: '{0} ח׳'),
  ),
  year: ByStyle(
    long: PluralForms(other: '{0} שנים', one: '{0} שנה'),
    narrow: _f456,
  ),
  byte: ByStyle(
    long: PluralForms(other: '{0} בייט'),
    narrow: PluralForms(other: 'B\u{200F}{0}'),
  ),
  kilobyte: ByStyle(
    long: PluralForms(other: '{0} קילו-בייט'),
    short: PluralForms(other: '{0} kB', one: 'kB\u{200F}{0}'),
  ),
  megabyte: ByStyle(
    long: PluralForms(other: '{0} מגה-בייט'),
    short: PluralForms(other: '{0} MB', one: 'MB\u{200F}{0}'),
  ),
  gigabyte: ByStyle(
    long: PluralForms(other: '{0} ג׳יגה-בייט'),
    short: PluralForms(other: '{0} GB', one: 'GB\u{200F}{0}'),
  ),
  terabyte: ByStyle(
    long: PluralForms(other: '{0} טרה-בייט'),
    short: PluralForms(other: '{0} TB', one: 'TB\u{200F}{0}'),
    narrow: PluralForms(other: 'TB\u{200F}{0}'),
  ),
  petabyte: ByStyle(
    long: PluralForms(other: '{0} פטה-בייט'),
    short: PluralForms(other: 'PB\u{200F}{0}'),
  ),
  meter: ByStyle(
    long: PluralForms(other: '{0} מטרים', one: '{0} מטר'),
    short: PluralForms(other: '{0} מ׳'),
  ),
  kilometer: ByStyle(
    long: PluralForms(other: '{0} קילומטרים', one: '{0} קילומטר'),
    short: PluralForms(other: '{0} ק״מ'),
  ),
  foot: ByStyle(
    long: PluralForms(other: '{0} רגל'),
    short: _f72,
  ),
  mile: ByStyle(long: PluralForms(other: '{0} מייל')),
  gram: ByStyle(
    long: PluralForms(other: '{0} גרם'),
    short: PluralForms(other: '{0} גר׳'),
    narrow: _f172,
  ),
  kilogram: ByStyle(
    long: PluralForms(other: '{0} קילוגרם'),
    short: PluralForms(other: '{0} ק״ג'),
    narrow: _f173,
  ),
  ounce: ByStyle(
    long: PluralForms(other: '{0} אונקיות', one: '{0} אונקיה'),
    short: _f75,
  ),
  pound: ByStyle(
    long: PluralForms(other: '{0} פאונד'),
    short: _f405,
  ),
  celsius: ByStyle(
    long: PluralForms(other: '{0} מעלות צלזיוס', one: '{0} מעלת צלזיוס'),
    short: _f78,
  ),
  fahrenheit: ByStyle(
    long: PluralForms(other: '{0} מעלות פרנהייט', one: '{0} מעלת פרנהייט'),
    short: _f79,
  ),
  kilometerPerHour: ByStyle(
    long: PluralForms(other: '{0} קילומטר לשעה'),
    short: PluralForms(other: '{0} קמ״ש'),
  ),
  milePerHour: ByStyle(
    long: PluralForms(other: '{0} מייל לשעה'),
    short: _f123,
  ),
  milliliter: ByStyle(
    long: PluralForms(other: '{0} מיליליטר'),
    short: PluralForms(other: '{0} מ״ל'),
  ),
  liter: ByStyle(
    long: PluralForms(other: '{0} ליטר'),
    short: PluralForms(other: '{0} ל׳'),
  ),
  cubicMeter: ByStyle(
    long: PluralForms(other: '{0} מטר מעוקב'),
    short: PluralForms(other: '{0} מ״ק'),
  ),
  fluidOunce: ByStyle(
    long: PluralForms(other: '{0} אונקיות נוזלים', one: '{0} אונקיית נוזלים'),
    short: _f46,
  ),
  gallon: ByStyle(
    long: PluralForms(other: '{0} גלונים', one: '{0} גלון'),
    short: PluralForms(other: '{0} גל׳'),
  ),
  fluidOunceImperial: ByStyle(
    long: PluralForms(other: '{0} אונקיית נוזלים אימפריאלית'),
    short: _f47,
  ),
  gallonImperial: ByStyle(
    long: PluralForms(other: '{0} גלון אימפריאלי'),
    short: PluralForms(other: '{0} גלון בריטי'),
    narrow: PluralForms(other: '{0}/galIm'),
  ),
  squareMeter: ByStyle(
    long: PluralForms(other: '{0} מטר רבוע'),
    short: PluralForms(other: '{0} מ״ר'),
  ),
  hectare: ByStyle(
    long: PluralForms(other: '{0} הקטאר'),
    short: _f39,
  ),
  squareKilometer: ByStyle(
    long: PluralForms(other: '{0} קילומטר רבוע'),
    short: PluralForms(other: '{0} קמ״ר'),
  ),
  squareFoot: ByStyle(
    long: PluralForms(other: '{0} רגל רבועה'),
    short: _f244,
  ),
  acre: ByStyle(long: PluralForms(other: '{0} אקר')),
  squareMile: ByStyle(
    long: PluralForms(other: '{0} מייל רבוע'),
    short: _f309,
  ),
);
const PluralForms _f457 = PluralForms(other: '{0} दिन में');
const PluralForms _f458 = PluralForms(other: '{0} दिन पहले');
const PluralForms _f459 = PluralForms(
  other: '{0} तिमाहियों में',
  one: '{0} तिमाही में',
);
const PluralForms _f460 = PluralForms(other: '{0} वर्ष में');
const PluralForms _f461 = PluralForms(other: '{0} वर्ष पहले');
const PluralForms _f462 = PluralForms(other: '{0} से');
const PluralForms _f463 = PluralForms(other: '{0} दिन');
const PluralForms _f464 = PluralForms(other: '{0} वर्ष');
const PluralForms _f465 = PluralForms(other: '{0} बाइट');
const PluralForms _f466 = PluralForms(other: '{0} किलोबाइट');
const PluralForms _f467 = PluralForms(other: '{0} मेगाबाइट');
const PluralForms _f468 = PluralForms(other: '{0} मीटर');
const PluralForms _f469 = PluralForms(other: '{0} मी');
const PluralForms _f470 = PluralForms(other: '{0} किलोमीटर');
const PluralForms _f471 = PluralForms(other: '{0} किमी');
const PluralForms _f472 = PluralForms(other: '{0} ग्राम');
const PluralForms _f473 = PluralForms(other: '{0} किलोग्राम');
const PluralForms _f474 = PluralForms(other: '{0} औंस');
const PluralForms _f475 = PluralForms(other: '{0} मिलीलीटर');
const PluralForms _f476 = PluralForms(other: '{0} मिली');
const PluralForms _f477 = PluralForms(other: '{0} लीटर');
const PluralForms _f478 = PluralForms(other: '{0} ली');
const PluralForms _f479 = PluralForms(other: '{0} घन मीटर');
const PluralForms _f480 = PluralForms(other: '{0} g.');
const ByStyle<PluralForms> _s272 = ByStyle(long: _f214, short: _f77);
const PluralForms _f481 = PluralForms(
  other: '{0} imp. galona',
  one: '{0} imp. galon',
);
const PluralForms _f482 = PluralForms(other: '{0} imp. gal.');
const PluralForms _f483 = PluralForms(other: '{0} másodperc múlva');
const PluralForms _f484 = PluralForms(other: '{0} perc múlva');
const PluralForms _f485 = PluralForms(other: '{0} óra múlva');
const PluralForms _f486 = PluralForms(other: '{0} nap múlva');
const PluralForms _f487 = PluralForms(other: '{0} hét múlva');
const PluralForms _f488 = PluralForms(other: '{0} hónap múlva');
const PluralForms _f489 = PluralForms(other: '{0} negyedévvel ezelőtt');
const PluralForms _f490 = PluralForms(other: '{0} év múlva');
const ByStyle<PluralForms> _s273 = ByStyle(
  long: PluralForms(other: '{0} gramm'),
  short: _f23,
);
const ByStyle<PluralForms> _s274 = ByStyle(
  long: PluralForms(other: '{0} kilogramm'),
  short: _f25,
);
const PluralForms _f491 = PluralForms(other: '{0} gallon');
const ByStyle<PluralForms> _s275 = ByStyle(long: _f491, short: _f154);
const PluralForms _f492 = PluralForms(other: '{0} օրից');
const PluralForms _f493 = PluralForms(other: '{0} օր առաջ');
const PluralForms _f494 = PluralForms(other: '{0} շաբ առաջ');
const PluralForms _f495 = PluralForms(other: '{0} տարուց');
const PluralForms _f496 = PluralForms(other: 'dalam {0} jam');
const PluralForms _f497 = PluralForms(other: '{0} jam lalu');
const RelativeUnit _r24 = RelativeUnit(
  future: _f496,
  past: _f497,
  current: 'jam ini',
);
const RelativeUnit _r25 = RelativeUnit(
  future: PluralForms(other: 'dlm {0} jam'),
  past: _f497,
  current: 'jam ini',
);
const PluralForms _f498 = PluralForms(other: 'dalam {0} hari');
const PluralForms _f499 = PluralForms(other: 'dalam {0} minggu');
const PluralForms _f500 = PluralForms(other: 'dalam {0} bulan');
const PluralForms _f501 = PluralForms(other: 'dlm {0} bln');
const PluralForms _f502 = PluralForms(other: '{0} bln lalu');
const PluralForms _f503 = PluralForms(other: 'dalam {0} tahun');
const PluralForms _f504 = PluralForms(other: '{0} thn lalu');
const RelativeTimeData _t8 = RelativeTimeData(
  second: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'dalam {0} detik'),
      past: PluralForms(other: '{0} detik yang lalu'),
      current: 'sekarang',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'dlm {0} dtk'),
      past: PluralForms(other: '{0} dtk lalu'),
      current: 'sekarang',
    ),
  ),
  minute: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'dalam {0} menit'),
      past: PluralForms(other: '{0} menit yang lalu'),
      current: 'menit ini',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'dlm {0} mnt'),
      past: PluralForms(other: '{0} mnt lalu'),
      current: 'mnt ini',
    ),
  ),
  hour: ByStyle(
    long: RelativeUnit(
      future: _f496,
      past: PluralForms(other: '{0} jam yang lalu'),
      current: 'jam ini',
    ),
    short: _r24,
    narrow: _r25,
  ),
  day: ByStyle(
    long: RelativeUnit(
      future: _f498,
      past: PluralForms(other: '{0} hari yang lalu'),
      beforePrevious: 'kemarin dulu',
      previous: 'kemarin',
      current: 'hari ini',
      next: 'besok',
      afterNext: 'lusa',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'dalam {0} h'),
      past: PluralForms(other: '{0} h lalu'),
      beforePrevious: 'selumbari',
      previous: 'kemarin',
      current: 'hari ini',
      next: 'besok',
      afterNext: 'lusa',
    ),
  ),
  week: ByStyle(
    long: RelativeUnit(
      future: _f499,
      past: PluralForms(other: '{0} minggu yang lalu'),
      previous: 'minggu lalu',
      current: 'minggu ini',
      next: 'minggu depan',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'dlm {0} mgg'),
      past: PluralForms(other: '{0} mgg lalu'),
      previous: 'mgg lalu',
      current: 'mgg ini',
      next: 'mgg depan',
    ),
  ),
  month: ByStyle(
    long: RelativeUnit(
      future: _f500,
      past: PluralForms(other: '{0} bulan yang lalu'),
      previous: 'bulan lalu',
      current: 'bulan ini',
      next: 'bulan depan',
    ),
    short: RelativeUnit(
      future: _f501,
      past: _f502,
      previous: 'bln lalu',
      current: 'bln ini',
      next: 'bln berikutnya',
    ),
  ),
  quarter: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'dalam {0} kuartal'),
      past: PluralForms(other: '{0} kuartal yang lalu'),
      previous: 'Kuartal lalu',
      current: 'kuartal ini',
      next: 'kuartal berikutnya',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'dlm {0} krtl.'),
      past: PluralForms(other: '{0} krtl. lalu'),
      previous: 'krtl lalu',
      current: 'krtl ini',
      next: 'krtl berikutnya',
    ),
  ),
  year: ByStyle(
    long: RelativeUnit(
      future: _f503,
      past: PluralForms(other: '{0} tahun yang lalu'),
      previous: 'tahun lalu',
      current: 'tahun ini',
      next: 'tahun depan',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'dlm {0} thn'),
      past: _f504,
      previous: 'thn lalu',
      current: 'thn ini',
      next: 'thn depan',
    ),
  ),
);
const ByStyle<PluralForms> _s276 = ByStyle(
  long: PluralForms(other: '{0} jam'),
  short: PluralForms(other: '{0} j'),
);
const PluralForms _f505 = PluralForms(other: '{0} hari');
const PluralForms _f506 = PluralForms(other: '{0} minggu');
const ByStyle<PluralForms> _s277 = ByStyle(
  long: PluralForms(other: '{0} bulan'),
  short: PluralForms(other: '{0} bln'),
);
const ByStyle<PluralForms> _s278 = ByStyle(
  long: PluralForms(other: '{0} tahun'),
  short: PluralForms(other: '{0} thn'),
);
const ByStyle<PluralForms> _s279 = ByStyle(long: _f147, narrow: _f6);
const PluralForms _f507 = PluralForms(other: '{0} kaki');
const ByStyle<PluralForms> _s280 = ByStyle(
  long: PluralForms(other: '{0} ounce'),
  short: _f75,
);
const PluralForms _f508 = PluralForms(other: '{0} pound');
const ByStyle<PluralForms> _s281 = ByStyle(
  long: PluralForms(other: '{0} mililiter'),
  short: _f82,
);
const ByStyle<PluralForms> _s282 = ByStyle(
  long: PluralForms(other: '{0} fluid ounce'),
  short: _f46,
);
const PluralForms _f509 = PluralForms(other: '{0} galon');
const ByStyle<PluralForms> _s283 = ByStyle(
  long: PluralForms(other: '{0} meter persegi'),
  short: _f38,
);
const ByStyle<PluralForms> _s284 = ByStyle(
  long: PluralForms(other: '{0} kilometer persegi'),
  short: _f40,
);
const PluralForms _f510 = PluralForms(other: '{0} kaki persegi');
const PluralForms _f511 = PluralForms(other: '{0} ekar');
const UnitData _d9 = UnitData(
  second: ByStyle(
    long: PluralForms(other: '{0} detik'),
    short: PluralForms(other: '{0} dtk'),
  ),
  minute: ByStyle(
    long: PluralForms(other: '{0} menit'),
    short: PluralForms(other: '{0} mnt'),
  ),
  hour: _s276,
  day: ByStyle(long: _f505, short: _f301),
  week: ByStyle(
    long: _f506,
    short: PluralForms(other: '{0} mgg'),
  ),
  month: _s277,
  year: _s278,
  byte: _s279,
  kilobyte: _s153,
  megabyte: _s154,
  gigabyte: _s155,
  terabyte: _s156,
  petabyte: _s157,
  meter: _s0,
  kilometer: _s1,
  foot: ByStyle(long: _f507, short: _f72, narrow: _f170),
  mile: ByStyle(long: _f73, short: _f122),
  gram: _s108,
  kilogram: _s109,
  ounce: _s280,
  pound: ByStyle(long: _f508, short: _f77, narrow: _f240),
  celsius: ByStyle(
    long: PluralForms(other: '{0} derajat Celsius'),
    short: _f78,
  ),
  fahrenheit: ByStyle(
    long: PluralForms(other: '{0} derajat Fahrenheit'),
    short: _f79,
    narrow: _f29,
  ),
  kilometerPerHour: ByStyle(
    long: PluralForms(other: '{0} kilometer per jam'),
    short: PluralForms(other: '{0} km/j'),
    narrow: PluralForms(other: '{0}km/j'),
  ),
  milePerHour: ByStyle(
    long: PluralForms(other: '{0} mil per jam'),
    short: PluralForms(other: '{0} mpj'),
  ),
  milliliter: _s281,
  liter: ByStyle(long: _f35, short: _f242),
  cubicMeter: ByStyle(
    long: PluralForms(other: '{0} meter kubik'),
    short: _f37,
  ),
  fluidOunce: _s282,
  gallon: ByStyle(long: _f509, short: _f154),
  fluidOunceImperial: ByStyle(long: _f406, short: _f47),
  gallonImperial: ByStyle(
    long: PluralForms(other: '{0} galon Imp.'),
    short: _f48,
    narrow: _f249,
  ),
  squareMeter: _s283,
  hectare: ByStyle(
    long: PluralForms(other: '{0} hektare'),
    short: _f39,
  ),
  squareKilometer: _s284,
  squareFoot: ByStyle(long: _f510, short: _f89),
  acre: ByStyle(long: _f511, short: _f149),
  squareMile: ByStyle(
    long: PluralForms(other: '{0} mil persegi'),
    short: _f128,
  ),
);
const PluralForms _f512 = PluralForms(other: '{0} únsur', one: '{0} únsa');
const RelativeTimeData _t9 = RelativeTimeData(
  second: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'tra {0} secondi', one: 'tra {0} secondo'),
      past: PluralForms(other: '{0} secondi fa', one: '{0} secondo fa'),
      current: 'ora',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'tra {0} sec.'),
      past: PluralForms(other: '{0} sec. fa'),
      current: 'ora',
    ),
    narrow: RelativeUnit(
      future: PluralForms(other: 'tra {0} s'),
      past: PluralForms(other: '{0} s fa'),
      current: 'ora',
    ),
  ),
  minute: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'tra {0} minuti', one: 'tra {0} minuto'),
      past: PluralForms(other: '{0} minuti fa', one: '{0} minuto fa'),
      current: 'questo minuto',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'tra {0} min'),
      past: PluralForms(other: '{0} min fa'),
      current: 'questo minuto',
    ),
  ),
  hour: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'tra {0} ore', one: 'tra {0} ora'),
      past: PluralForms(other: '{0} ore fa', one: '{0} ora fa'),
      current: 'quest’ora',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'tra {0} h'),
      past: PluralForms(other: '{0} h fa'),
      current: 'quest’ora',
    ),
  ),
  day: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'tra {0} giorni', one: 'tra {0} giorno'),
      past: PluralForms(other: '{0} giorni fa', one: '{0} giorno fa'),
      beforePrevious: 'l’altro ieri',
      previous: 'ieri',
      current: 'oggi',
      next: 'domani',
      afterNext: 'dopodomani',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'tra {0} gg', one: 'tra {0} g'),
      past: PluralForms(other: '{0} gg fa', one: '{0} g fa'),
      beforePrevious: 'l’altro ieri',
      previous: 'ieri',
      current: 'oggi',
      next: 'domani',
      afterNext: 'dopodomani',
    ),
  ),
  week: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'tra {0} settimane', one: 'tra {0} settimana'),
      past: PluralForms(other: '{0} settimane fa', one: '{0} settimana fa'),
      previous: 'settimana scorsa',
      current: 'questa settimana',
      next: 'settimana prossima',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'tra {0} sett.'),
      past: PluralForms(other: '{0} sett. fa'),
      previous: 'sett. scorsa',
      current: 'questa sett.',
      next: 'sett. prossima',
    ),
  ),
  month: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'tra {0} mesi', one: 'tra {0} mese'),
      past: PluralForms(other: '{0} mesi fa', one: '{0} mese fa'),
      previous: 'mese scorso',
      current: 'questo mese',
      next: 'mese prossimo',
    ),
  ),
  quarter: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'tra {0} trimestri', one: 'tra {0} trimestre'),
      past: PluralForms(other: '{0} trimestri fa', one: '{0} trimestre fa'),
      previous: 'trimestre scorso',
      current: 'questo trimestre',
      next: 'trimestre prossimo',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'tra {0} trim.'),
      past: PluralForms(other: '{0} trim. fa'),
      previous: 'trim. scorso',
      current: 'questo trim.',
      next: 'trim. prossimo',
    ),
  ),
  year: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'tra {0} anni', one: 'tra {0} anno'),
      past: PluralForms(other: '{0} anni fa', one: '{0} anno fa'),
      previous: 'anno scorso',
      current: 'quest’anno',
      next: 'anno prossimo',
    ),
  ),
);
const ByStyle<PluralForms> _s285 = ByStyle(
  long: _f292,
  short: _f7,
  narrow: _f8,
);
const ByStyle<PluralForms> _s286 = ByStyle(
  long: _f293,
  short: _f9,
  narrow: _f10,
);
const ByStyle<PluralForms> _s287 = ByStyle(
  long: _f294,
  short: _f11,
  narrow: _f12,
);
const ByStyle<PluralForms> _s288 = ByStyle(
  long: _f295,
  short: _f13,
  narrow: _f14,
);
const ByStyle<PluralForms> _s289 = ByStyle(
  long: _f296,
  short: _f15,
  narrow: _f16,
);
const UnitData _d10 = UnitData(
  second: ByStyle(
    long: PluralForms(other: '{0} secondi', one: '{0} secondo'),
    short: _f141,
    narrow: _f158,
  ),
  minute: ByStyle(
    long: PluralForms(other: '{0} minuti', one: '{0} minuto'),
    short: _f142,
    narrow: _f159,
  ),
  hour: ByStyle(
    long: PluralForms(other: '{0} ore', one: '{0} ora'),
    short: _f143,
    narrow: _f160,
  ),
  day: ByStyle(
    long: PluralForms(other: '{0} giorni', one: '{0} giorno'),
    narrow: PluralForms(other: '{0}gg', one: '{0}g'),
  ),
  week: ByStyle(
    long: PluralForms(other: '{0} settimane', one: '{0} settimana'),
    short: PluralForms(other: '{0} sett.'),
    narrow: PluralForms(other: '{0}sett.'),
  ),
  month: ByStyle(
    long: PluralForms(other: '{0} mesi', one: '{0} mese'),
  ),
  year: ByStyle(
    long: PluralForms(other: '{0} anni', one: '{0} anno'),
    narrow: PluralForms(other: '{0}anni', one: '{0}anno'),
  ),
  byte: ByStyle(long: _f147, narrow: _f239),
  kilobyte: _s285,
  megabyte: _s286,
  gigabyte: _s287,
  terabyte: _s288,
  petabyte: _s289,
  meter: ByStyle(
    long: PluralForms(other: '{0} metri', one: '{0} metro'),
    short: _f18,
    narrow: _f163,
  ),
  kilometer: ByStyle(
    long: PluralForms(other: '{0} chilometri', one: '{0} chilometro'),
    short: _f20,
    narrow: _f169,
  ),
  foot: ByStyle(
    long: PluralForms(other: '{0} piedi', one: '{0} piede'),
    short: _f72,
    narrow: _f355,
  ),
  mile: ByStyle(
    long: PluralForms(other: '{0} miglia', one: '{0} miglio'),
    short: _f122,
    narrow: _f171,
  ),
  gram: ByStyle(
    long: PluralForms(other: '{0} grammi', one: '{0} grammo'),
    short: _f23,
    narrow: _f172,
  ),
  kilogram: ByStyle(
    long: PluralForms(other: '{0} chilogrammi', one: '{0} chilogrammo'),
    short: _f25,
    narrow: _f173,
  ),
  ounce: ByStyle(
    long: PluralForms(other: '{0} once', one: '{0} oncia'),
    short: _f75,
    narrow: _f174,
  ),
  pound: ByStyle(
    long: PluralForms(other: '{0} libbre', one: '{0} libbra'),
    short: _f77,
    narrow: _f175,
  ),
  celsius: ByStyle(
    long: PluralForms(other: '{0} gradi Celsius', one: '{0} grado Celsius'),
    short: _f27,
    narrow: _f78,
  ),
  fahrenheit: ByStyle(
    long: PluralForms(
      other: '{0} gradi Fahrenheit',
      one: '{0} grado Fahrenheit',
    ),
    short: _f28,
    narrow: _f79,
  ),
  kilometerPerHour: ByStyle(
    long: PluralForms(
      other: '{0} chilometri orari',
      one: '{0} chilometro orario',
    ),
    short: _f31,
    narrow: _f176,
  ),
  milePerHour: ByStyle(
    long: PluralForms(other: '{0} miglia all’ora', one: '{0} miglio all’ora'),
    short: _f148,
    narrow: _f177,
  ),
  milliliter: ByStyle(
    long: PluralForms(other: '{0} millilitri', one: '{0} millilitro'),
    short: _f34,
    narrow: _f178,
  ),
  liter: ByStyle(
    long: PluralForms(other: '{0} litri', one: '{0} litro'),
    short: _f36,
    narrow: _f179,
  ),
  cubicMeter: ByStyle(
    long: PluralForms(other: '{0} metri cubi', one: '{0} metro cubo'),
    short: _f37,
    narrow: _f180,
  ),
  fluidOunce: ByStyle(
    long: PluralForms(other: '{0} once liquide', one: '{0} oncia liquida'),
    short: _f46,
    narrow: _f181,
  ),
  gallon: ByStyle(
    long: PluralForms(other: '{0} galloni', one: '{0} gallone'),
    short: _f154,
    narrow: _f182,
  ),
  fluidOunceImperial: ByStyle(
    long: PluralForms(
      other: '{0} once liquide imperiali',
      one: '{0} oncia liquida imperiale',
    ),
    short: _f183,
    narrow: _f367,
  ),
  gallonImperial: ByStyle(
    long: PluralForms(
      other: '{0} galloni imperiali',
      one: '{0} gallone imperiale',
    ),
    short: _f184,
    narrow: PluralForms(other: '{0}gal im'),
  ),
  squareMeter: ByStyle(
    long: PluralForms(other: '{0} metri quadrati', one: '{0} metro quadrato'),
    short: _f38,
    narrow: _f185,
  ),
  hectare: ByStyle(
    long: PluralForms(other: '{0} ettari', one: '{0} ettaro'),
    short: _f39,
    narrow: _f186,
  ),
  squareKilometer: ByStyle(
    long: PluralForms(
      other: '{0} chilometri quadrati',
      one: '{0} chilometro quadrato',
    ),
    short: _f40,
    narrow: _f187,
  ),
  squareFoot: ByStyle(
    long: PluralForms(other: '{0} piedi quadrati', one: '{0} piede quadrato'),
    short: _f89,
    narrow: _f188,
  ),
  acre: ByStyle(
    long: PluralForms(other: '{0} acri', one: '{0} acro'),
    short: _f149,
    narrow: _f43,
  ),
  squareMile: ByStyle(
    long: PluralForms(other: '{0} miglia quadrate', one: '{0} miglio quadrato'),
    short: _f128,
    narrow: _f189,
  ),
);
const ByStyle<ListPattern> _s290 = ByStyle(long: _l6, narrow: _l1);
const PluralForms _f513 = PluralForms(other: '{0} 秒後');
const PluralForms _f514 = PluralForms(other: '{0} 秒前');
const PluralForms _f515 = PluralForms(other: '{0}秒後');
const PluralForms _f516 = PluralForms(other: '{0}秒前');
const PluralForms _f517 = PluralForms(other: '{0}分後');
const PluralForms _f518 = PluralForms(other: '{0}分前');
const PluralForms _f519 = PluralForms(other: '{0} 日後');
const PluralForms _f520 = PluralForms(other: '{0} 日前');
const PluralForms _f521 = PluralForms(other: '{0}日後');
const PluralForms _f522 = PluralForms(other: '{0}日前');
const PluralForms _f523 = PluralForms(other: '{0} 年後');
const PluralForms _f524 = PluralForms(other: '{0} 年前');
const PluralForms _f525 = PluralForms(other: '{0}年後');
const PluralForms _f526 = PluralForms(other: '{0}年前');
const PluralForms _f527 = PluralForms(other: '{0} 秒');
const PluralForms _f528 = PluralForms(other: '{0} 日');
const PluralForms _f529 = PluralForms(other: '{0} 年');
const ByStyle<PluralForms> _s291 = ByStyle(
  long: PluralForms(other: '華氏 {0} 度'),
  short: _f79,
);
const PluralForms _f530 = PluralForms(other: '{0}gal Imp.');
const ListPattern _l7 = ListPattern(
  two: '{0}{1}',
  start: '{0}{1}',
  middle: '{0}{1}',
  end: '{0}{1}',
);
const ByStyle<ListPattern> _s292 = ByStyle(long: _l1, narrow: _l7);
const PluralForms _f531 = PluralForms(other: '{0} წამში');
const PluralForms _f532 = PluralForms(other: '{0} წუთში');
const PluralForms _f533 = PluralForms(other: '{0} საათში');
const PluralForms _f534 = PluralForms(other: '{0} კვირაში');
const RelativeUnit _r26 = RelativeUnit(
  future: _f534,
  past: PluralForms(other: '{0} კვირის წინ'),
  previous: 'გასულ კვირაში',
  current: 'ამ კვირაში',
  next: 'მომავალ კვირაში',
);
const PluralForms _f535 = PluralForms(other: '{0} კვარტალში');
const PluralForms _f536 = PluralForms(other: '{0} წლის წინ');
const PluralForms _f537 = PluralForms(other: '{0} күннен кейін');
const PluralForms _f538 = PluralForms(other: '{0} күн бұрын');
const PluralForms _f539 = PluralForms(other: '{0} секунд');
const ByStyle<PluralForms> _s293 = ByStyle(
  long: PluralForms(other: '{0} минут'),
  short: _f117,
);
const PluralForms _f540 = PluralForms(other: '{0} күн');
const PluralForms _f541 = PluralForms(other: '{0} апта');
const ByStyle<PluralForms> _s294 = ByStyle(long: PluralForms(other: '{0} ай'));
const PluralForms _f542 = PluralForms(other: '{0} жыл');
const PluralForms _f543 = PluralForms(other: '{0} ж.');
const ByStyle<PluralForms> _s295 = ByStyle(
  long: PluralForms(other: '{0} байт'),
);
const PluralForms _f544 = PluralForms(other: '{0} кБ');
const ByStyle<PluralForms> _s296 = ByStyle(
  long: PluralForms(other: '{0} килобайт'),
  short: _f544,
);
const PluralForms _f545 = PluralForms(other: '{0} мегабайт');
const ByStyle<PluralForms> _s297 = ByStyle(
  long: PluralForms(other: '{0} гигабайт'),
  short: _f98,
);
const PluralForms _f546 = PluralForms(other: '{0} терабайт');
const ByStyle<PluralForms> _s298 = ByStyle(
  long: PluralForms(other: '{0} петабайт'),
  short: _f100,
);
const PluralForms _f547 = PluralForms(other: '{0} метр');
const ByStyle<PluralForms> _s299 = ByStyle(long: _f547, short: _f101);
const ByStyle<PluralForms> _s300 = ByStyle(
  long: PluralForms(other: '{0} километр'),
  short: _f102,
);
const PluralForms _f548 = PluralForms(other: '{0} фут');
const ByStyle<PluralForms> _s301 = ByStyle(long: _f548);
const PluralForms _f549 = PluralForms(other: '{0} миль');
const PluralForms _f550 = PluralForms(other: '{0} грамм');
const ByStyle<PluralForms> _s302 = ByStyle(
  long: PluralForms(other: '{0} килограмм'),
  short: _f105,
);
const PluralForms _f551 = PluralForms(other: '{0} унция');
const PluralForms _f552 = PluralForms(other: '{0} фунт');
const ByStyle<PluralForms> _s303 = ByStyle(
  long: PluralForms(other: '{0} миллилитр'),
  short: _f107,
);
const ByStyle<PluralForms> _s304 = ByStyle(
  long: PluralForms(other: '{0} литр'),
  short: _f108,
);
const PluralForms _f553 = PluralForms(other: '{0} галлон');
const PluralForms _f554 = PluralForms(other: '{0} гал.');
const ByStyle<PluralForms> _s305 = ByStyle(
  long: PluralForms(other: '{0} гектар'),
  short: _f112,
);
const PluralForms _f555 = PluralForms(other: '{0} фут²');
const ByStyle<PluralForms> _s306 = ByStyle(long: PluralForms(other: '{0} акр'));
const PluralForms _f556 = PluralForms(other: '{0} миль²');
const PluralForms _f557 = PluralForms(other: '{0} នាទីទៀត');
const PluralForms _f558 = PluralForms(other: '{0} ម៉ោង\u{200B}មុន');
const PluralForms _f559 = PluralForms(other: '{0} ថ្ងៃទៀត');
const PluralForms _f560 = PluralForms(other: '{0} អា');
const PluralForms _f561 = PluralForms(
  other: '{0} ತಿಂಗಳುಗಳಲ್ಲಿ',
  one: '{0} ತಿಂಗಳಲ್ಲಿ',
);
const RelativeUnit _r27 = RelativeUnit(
  future: _f561,
  past: PluralForms(other: '{0} ತಿಂಗಳುಗಳ ಹಿಂದೆ', one: '{0} ತಿಂಗಳ ಹಿಂದೆ'),
  previous: 'ಕಳೆದ ತಿಂಗಳು',
  current: 'ಈ ತಿಂಗಳು',
  next: 'ಮುಂದಿನ ತಿಂಗಳು',
);
const PluralForms _f562 = PluralForms(
  other: '{0} ತ್ರೈಮಾಸಿಕಗಳ ಹಿಂದೆ',
  one: '{0} ತ್ರೈ.ಮಾ. ಹಿಂದೆ',
);
const PluralForms _f563 = PluralForms(
  other: '{0} ವರ್ಷಗಳಲ್ಲಿ',
  one: '{0} ವರ್ಷದಲ್ಲಿ',
);
const PluralForms _f564 = PluralForms(
  other: '{0} ವರ್ಷಗಳ ಹಿಂದೆ',
  one: '{0} ವರ್ಷದ ಹಿಂದೆ',
);
const ListPattern _l8 = ListPattern(
  two: '{0} {1}',
  start: '{0}, {1}',
  middle: '{0}, {1}',
  end: '{0}, {1}',
);
const PluralForms _f565 = PluralForms(other: '{0}byte');
const PluralForms _f566 = PluralForms(other: '{0} күн мурун');
const PluralForms _f567 = PluralForms(other: '{0} ай мурун');
const PluralForms _f568 = PluralForms(other: '{0} чейректен кийин');
const PluralForms _f569 = PluralForms(other: '{0} чейр. мурун');
const PluralForms _f570 = PluralForms(other: '{0} жыл мурун');
const ByStyle<PluralForms> _s307 = ByStyle(long: _f539, short: _f115);
const ByStyle<PluralForms> _s308 = ByStyle(long: _f545, short: _f97);
const ByStyle<PluralForms> _s309 = ByStyle(long: _f546, short: _f99);
const PluralForms _f571 = PluralForms(other: '{0}м');
const ByStyle<PluralForms> _s310 = ByStyle(
  long: _f550,
  short: PluralForms(other: '{0} гр'),
);
const ByStyle<PluralForms> _s311 = ByStyle(long: _f552, narrow: _f240);
const ByStyle<PluralForms> _s312 = ByStyle(
  long: PluralForms(other: '{0} куб метр'),
  short: _f109,
);
const ByStyle<PluralForms> _s313 = ByStyle(long: _f553, short: _f110);
const PluralForms _f572 = PluralForms(other: '{0} ми²');
const PluralForms _f573 = PluralForms(other: '{0} ປ');
const PluralForms _f574 = PluralForms(other: '{0} ned.');
const PluralForms _f575 = PluralForms(other: 'за {0} сек.');
const PluralForms _f576 = PluralForms(other: 'за {0} мин.');
const PluralForms _f577 = PluralForms(other: 'за {0} год.');
const PluralForms _f578 = PluralForms(other: '{0} с.');
const PluralForms _f579 = PluralForms(other: '{0} м.');
const PluralForms _f580 = PluralForms(other: '{0} д.');
const ByStyle<ListPattern> _s314 = ByStyle(long: _l2);
const ByStyle<PluralForms> _s315 = ByStyle(long: _f47, narrow: _f84);
const PluralForms _f581 = PluralForms(other: '{0}с');
const PluralForms _f582 = PluralForms(other: '{0} ми');
const PluralForms _f583 = PluralForms(other: '{0} фт²');
const PluralForms _f584 = PluralForms(other: '{0} से. पूर्वी');
const PluralForms _f585 = PluralForms(
  other: '{0} तासांपूर्वी',
  one: '{0} तासापूर्वी',
);
const PluralForms _f586 = PluralForms(
  other: '{0} दिवसांपूर्वी',
  one: '{0} दिवसापूर्वी',
);
const PluralForms _f587 = PluralForms(
  other: '{0} आठवड्यांपूर्वी',
  one: '{0} आठवड्यापूर्वी',
);
const PluralForms _f588 = PluralForms(
  other: '{0} महिन्यांपूर्वी',
  one: '{0} महिन्यापूर्वी',
);
const PluralForms _f589 = PluralForms(
  other: '{0} तिमाहींपूर्वी',
  one: '{0} तिमाहीपूर्वी',
);
const RelativeUnit _r28 = RelativeUnit(
  future: PluralForms(other: '{0} तिमाहींमध्ये', one: '{0} तिमाहीमध्ये'),
  past: _f589,
  previous: 'मागील तिमाही',
  current: 'ही तिमाही',
  next: 'पुढील तिमाही',
);
const PluralForms _f590 = PluralForms(
  other: '{0} वर्षांपूर्वी',
  one: '{0} वर्षापूर्वी',
);
const RelativeUnit _r29 = RelativeUnit(
  future: PluralForms(
    other: 'येत्या {0} वर्षांमध्ये',
    one: 'येत्या {0} वर्षामध्ये',
  ),
  past: _f590,
  previous: 'मागील वर्ष',
  current: 'हे वर्ष',
  next: 'पुढील वर्ष',
);
const PluralForms _f591 = PluralForms(other: '{0} मि.');
const PluralForms _f592 = PluralForms(other: '{0}\'');
const PluralForms _f593 = PluralForms(other: '{0}°से');
const PluralForms _f594 = PluralForms(other: '{0} हेक्टर');
const PluralForms _f595 = PluralForms(other: '{0} एकर');
const PluralForms _f596 = PluralForms(other: '{0} saat lalu');
const PluralForms _f597 = PluralForms(other: '{0} hari lalu');
const PluralForms _f598 = PluralForms(other: 'dlm {0} hari');
const PluralForms _f599 = PluralForms(other: '{0} bulan lalu');
const PluralForms _f600 = PluralForms(other: '{0} auns');
const PluralForms _f601 = PluralForms(other: '{0} paun');
const ByStyle<PluralForms> _s316 = ByStyle(long: _f48, narrow: _f395);
const PluralForms _f602 = PluralForms(
  other: '{0} min. ilu',
  one: 'min. ilu',
  many: '{0}-il min. ilu',
);
const PluralForms _f603 = PluralForms(
  other: '{0} ġurnata ilu',
  one: 'ġurnata ilu',
  two: 'jumejn ilu',
  few: '{0} ġranet ilu',
  many: '{0}-il ġurnata ilu',
);
const PluralForms _f604 = PluralForms(
  other: '{0} xahar ilu',
  one: 'xahar ilu',
  two: 'xahrejn ilu',
  few: '{0} xhur ilu',
  many: '{0}-il xahar ilu',
);
const PluralForms _f605 = PluralForms(
  other: 'sa {0} xahar oħra',
  one: 'sa xahar ieħor',
  two: 'sa xahrejn oħra',
  few: 'sa {0} xhur oħra',
  many: 'sa {0}-il xahar oħra',
);
const PluralForms _f606 = PluralForms(
  other: '{0} kwart ta’ sena ilu',
  one: 'fil-kwart tas-sena li għadda',
  two: '{0} kwarti ta’ sena ilu',
  few: '{0} kwarti ta’ sena ilu',
  many: '{0}-il kwart ta’ sena ilu',
);
const PluralForms _f607 = PluralForms(
  other: 'fi żmien {0} sena oħra',
  one: 'fi żmien sena',
  two: 'fi żmien sentejn oħra',
  few: 'fi żmien {0} snin oħra',
  many: 'fi żmien {0}-il sena oħra',
);
const RelativeUnit _r30 = RelativeUnit(
  future: _f607,
  past: PluralForms(
    other: '{0} sena ilu',
    one: 'sena ilu',
    two: 'sentejn ilu',
    few: '{0} snin ilu',
    many: '{0}-il sena ilu',
  ),
  previous: 'is-sena l-oħra',
  current: 'din is-sena',
  next: 'is-sena d-dieħla',
);
const PluralForms _f608 = PluralForms(
  other: 'ပြီးခဲ့သည့် သုံးလပတ်ကာလ {0} ခုအတွင်း',
);
const PluralForms _f609 = PluralForms(other: 'om {0} kv.');
const PluralForms _f610 = PluralForms(other: '+{0} kv.');
const PluralForms _f611 = PluralForms(other: '+{0} år');
const RelativeTimeData _t10 = RelativeTimeData(
  second: ByStyle(
    long: RelativeUnit(future: _f257, past: _f258, current: 'nå'),
    short: RelativeUnit(
      future: PluralForms(other: 'om {0} sek'),
      past: PluralForms(other: 'for {0} sek siden'),
      current: 'nå',
    ),
    narrow: RelativeUnit(future: _f129, past: _f130, current: 'nå'),
  ),
  minute: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'om {0} minutter', one: 'om {0} minutt'),
      past: PluralForms(
        other: 'for {0} minutter siden',
        one: 'for {0} minutt siden',
      ),
      current: 'dette minuttet',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'om {0} min'),
      past: PluralForms(other: 'for {0} min siden'),
      current: 'dette minuttet',
    ),
    narrow: RelativeUnit(future: _f131, past: _f132, current: 'dette minuttet'),
  ),
  hour: ByStyle(
    long: RelativeUnit(future: _f259, past: _f260, current: 'denne timen'),
    short: RelativeUnit(
      future: PluralForms(other: 'om {0} t'),
      past: PluralForms(other: 'for {0} t siden'),
      current: 'denne timen',
    ),
    narrow: RelativeUnit(
      future: PluralForms(other: '+{0} t'),
      past: PluralForms(other: '-{0} t'),
      current: 'denne timen',
    ),
  ),
  day: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'om {0} døgn'),
      past: PluralForms(other: 'for {0} døgn siden'),
      beforePrevious: 'i forgårs',
      previous: 'i går',
      current: 'i dag',
      next: 'i morgen',
      afterNext: 'i overmorgen',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'om {0} d.'),
      past: PluralForms(other: 'for {0} d. siden'),
      beforePrevious: 'i forgårs',
      previous: 'i går',
      current: 'i dag',
      next: 'i morgen',
      afterNext: 'i overmorgen',
    ),
    narrow: RelativeUnit(
      future: PluralForms(other: '+{0} d.'),
      past: PluralForms(other: '-{0} d.'),
      beforePrevious: '-2 d.',
      previous: 'i går',
      current: 'i dag',
      next: 'i morgen',
      afterNext: '+2 d.',
    ),
  ),
  week: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'om {0} uker', one: 'om {0} uke'),
      past: PluralForms(other: 'for {0} uker siden', one: 'for {0} uke siden'),
      previous: 'forrige uke',
      current: 'denne uken',
      next: 'neste uke',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'om {0} u.'),
      past: PluralForms(other: 'for {0} u. siden'),
      previous: 'forrige uke',
      current: 'denne uken',
      next: 'neste uke',
    ),
  ),
  month: ByStyle(
    long: RelativeUnit(
      future: _f263,
      past: _f264,
      previous: 'forrige måned',
      current: 'denne måneden',
      next: 'neste måned',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'om {0} md.'),
      past: PluralForms(other: 'for {0} md. siden'),
      previous: 'forrige md.',
      current: 'denne md.',
      next: 'neste md.',
    ),
    narrow: RelativeUnit(
      future: PluralForms(other: '+{0} md.'),
      past: PluralForms(other: '-{0} md.'),
      previous: 'forrige md.',
      current: 'denne md.',
      next: 'neste md.',
    ),
  ),
  quarter: ByStyle(
    long: RelativeUnit(
      future: _f265,
      past: _f266,
      previous: 'forrige kvartal',
      current: 'dette kvartalet',
      next: 'neste kvartal',
    ),
    short: RelativeUnit(
      future: _f609,
      past: PluralForms(other: 'for {0} kv. siden'),
      previous: 'forrige kv.',
      current: 'dette kv.',
      next: 'neste kv.',
    ),
    narrow: RelativeUnit(
      future: _f610,
      past: PluralForms(other: '-{0} kv.'),
      previous: 'forrige kv.',
      current: 'dette kv.',
      next: 'neste kv.',
    ),
  ),
  year: ByStyle(
    long: RelativeUnit(
      future: _f267,
      past: _f268,
      previous: 'i fjor',
      current: 'i år',
      next: 'neste år',
    ),
    narrow: RelativeUnit(
      future: _f611,
      past: PluralForms(other: '-{0} år'),
      previous: 'i fjor',
      current: 'i år',
      next: 'neste år',
    ),
  ),
);
const ByStyle<PluralForms> _s317 = ByStyle(
  long: _f274,
  narrow: PluralForms(other: '{0}å'),
);
const ByStyle<PluralForms> _s318 = ByStyle(
  long: _f147,
  short: _f6,
  narrow: _f239,
);
const ByStyle<PluralForms> _s319 = ByStyle(
  long: _f17,
  short: _f18,
  narrow: _f163,
);
const ByStyle<PluralForms> _s320 = ByStyle(
  long: _f19,
  short: _f20,
  narrow: _f169,
);
const PluralForms _f612 = PluralForms(other: '{0} fot');
const ByStyle<PluralForms> _s321 = ByStyle(
  long: _f22,
  short: _f23,
  narrow: _f172,
);
const ByStyle<PluralForms> _s322 = ByStyle(
  long: _f24,
  short: _f25,
  narrow: _f173,
);
const ByStyle<PluralForms> _s323 = ByStyle(
  long: _f33,
  short: _f34,
  narrow: _f178,
);
const ByStyle<PluralForms> _s324 = ByStyle(
  long: _f35,
  short: _f36,
  narrow: _f179,
);
const PluralForms _f613 = PluralForms(other: '{0} kvadratfot');
const PluralForms _f614 = PluralForms(other: '{0}fot²');
const PluralForms _f615 = PluralForms(other: '{0} kvadratmile');
const UnitData _d11 = UnitData(
  second: ByStyle(long: _f269, short: _f382, narrow: _f158),
  minute: ByStyle(
    long: PluralForms(other: '{0} minutter', one: '{0} minutt'),
    short: _f142,
    narrow: _f163,
  ),
  hour: ByStyle(long: _f270, short: _f271, narrow: _f396),
  day: ByStyle(
    long: PluralForms(other: '{0} døgn'),
    short: _f144,
    narrow: _f161,
  ),
  week: ByStyle(
    long: PluralForms(other: '{0} uker', one: '{0} uke'),
    short: _f272,
    narrow: PluralForms(other: '{0}u'),
  ),
  month: ByStyle(long: _f273, short: _f4, narrow: _f18),
  year: _s317,
  byte: _s318,
  kilobyte: _s285,
  megabyte: _s286,
  gigabyte: _s287,
  terabyte: _s288,
  petabyte: _s289,
  meter: _s319,
  kilometer: _s320,
  foot: ByStyle(long: _f612, narrow: _f355),
  mile: ByStyle(long: _f275, narrow: _f171),
  gram: _s321,
  kilogram: _s322,
  ounce: ByStyle(
    long: PluralForms(other: '{0} unser', one: '{0} unse'),
    narrow: _f174,
  ),
  pound: ByStyle(long: _f277),
  celsius: ByStyle(long: _f278, short: _f27),
  fahrenheit: ByStyle(long: _f279, short: _f28, narrow: _f79),
  kilometerPerHour: ByStyle(
    long: PluralForms(other: '{0} kilometer per time'),
    short: _f280,
    narrow: PluralForms(other: '{0}km/t'),
  ),
  milePerHour: ByStyle(
    long: PluralForms(
      other: '{0} engelske mil per time',
      one: '{0} engelsk mil per time',
    ),
    short: PluralForms(other: '{0} miles/t', one: '{0} mile/t'),
    narrow: PluralForms(other: '{0}mi/t'),
  ),
  milliliter: _s323,
  liter: _s324,
  cubicMeter: ByStyle(
    long: PluralForms(other: '{0} kubikkmeter'),
    short: _f37,
    narrow: _f180,
  ),
  fluidOunce: ByStyle(
    long: PluralForms(other: '{0} væskeunser', one: '{0} væskeunse'),
    short: _f46,
  ),
  gallon: _s275,
  fluidOunceImperial: ByStyle(
    long: PluralForms(
      other: '{0} britiske væskeunser',
      one: '{0} britisk væskeunse',
    ),
    short: _f220,
    narrow: _f248,
  ),
  gallonImperial: ByStyle(
    long: PluralForms(other: '{0} britiske gallon', one: '{0} britisk gallon'),
    short: PluralForms(other: '{0} brit. gal'),
  ),
  squareMeter: _s112,
  hectare: _s113,
  squareKilometer: _s114,
  squareFoot: ByStyle(
    long: _f613,
    short: PluralForms(other: '{0} fot²'),
    narrow: _f614,
  ),
  acre: ByStyle(long: _f42, short: _f149),
  squareMile: ByStyle(
    long: _f615,
    short: PluralForms(other: '{0} miles²', one: '{0} mile²'),
    narrow: _f189,
  ),
);
const ByStyle<ListPattern> _s325 = ByStyle(long: _l4, short: _l0);
const PluralForms _f616 = PluralForms(other: '{0} महिनामा');
const PluralForms _f617 = PluralForms(other: '{0} महिना पहिले');
const PluralForms _f618 = PluralForms(other: '{0}सत्र अघि');
const PluralForms _f619 = PluralForms(other: '{0} fl ozIm');
const PluralForms _f620 = PluralForms(other: '{0} imp. gallon');
const PluralForms _f621 = PluralForms(other: '{0} imp. gal');
const PluralForms _f622 = PluralForms(other: '{0} ତ୍ରୟ. ରେ');
const PluralForms _f623 = PluralForms(other: '{0} ତ୍ରୟ. ପୂର୍ବେ');
const PluralForms _f624 = PluralForms(
  other: '{0} ਤਿਮਾਹੀਆਂ ਵਿੱਚ',
  one: '{0} ਤਿਮਾਹੀ ਵਿੱਚ',
);
const PluralForms _f625 = PluralForms(
  other: '{0} ਤਿਮਾਹੀਆਂ ਪਹਿਲਾਂ',
  one: '{0} ਤਿਮਾਹੀ ਪਹਿਲਾਂ',
);
const PluralForms _f626 = PluralForms(
  other: 'za {0} dnia',
  one: 'za {0} dzień',
  few: 'za {0} dni',
  many: 'za {0} dni',
);
const PluralForms _f627 = PluralForms(
  other: '{0} dnia temu',
  one: '{0} dzień temu',
  few: '{0} dni temu',
  many: '{0} dni temu',
);
const PluralForms _f628 = PluralForms(
  other: 'په {0} ثانيو کې',
  one: 'په {0} ثانيه کې',
);
const PluralForms _f629 = PluralForms(
  other: 'په {0} دقيقو کې',
  one: 'په {0} دقيقه کې',
);
const PluralForms _f630 = PluralForms(
  other: 'په {0} اونيو کې',
  one: 'په {0} اونۍ کې',
);
const PluralForms _f631 = PluralForms(other: '{0} اونۍ مخکې');
const PluralForms _f632 = PluralForms(
  other: 'په {0} کالونو کې',
  one: 'په {0} کال کې',
);
const PluralForms _f633 = PluralForms(
  other: '{0} کاله مخکې',
  one: '{0} کال مخکې',
);
const PluralForms _f634 = PluralForms(
  other: 'há {0} segundos',
  one: 'há {0} segundo',
);
const PluralForms _f635 = PluralForms(
  other: 'há {0} minutos',
  one: 'há {0} minuto',
);
const PluralForms _f636 = PluralForms(
  other: 'há {0} horas',
  one: 'há {0} hora',
);
const PluralForms _f637 = PluralForms(other: 'há {0} h');
const PluralForms _f638 = PluralForms(other: 'há {0} dias', one: 'há {0} dia');
const PluralForms _f639 = PluralForms(
  other: 'há {0} semanas',
  one: 'há {0} semana',
);
const PluralForms _f640 = PluralForms(other: 'há {0} sem.');
const PluralForms _f641 = PluralForms(other: 'há {0} meses', one: 'há {0} mês');
const PluralForms _f642 = PluralForms(
  other: 'há {0} trimestres',
  one: 'há {0} trimestre',
);
const PluralForms _f643 = PluralForms(other: 'há {0} trim.');
const PluralForms _f644 = PluralForms(other: 'há {0} anos', one: 'há {0} ano');
const RelativeTimeData _t11 = RelativeTimeData(
  second: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'em {0} segundos', one: 'em {0} segundo'),
      past: _f634,
      current: 'agora',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'em {0} seg.'),
      past: PluralForms(other: 'há {0} seg.'),
      current: 'agora',
    ),
  ),
  minute: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'em {0} minutos', one: 'em {0} minuto'),
      past: _f635,
      current: 'este minuto',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'em {0} min.'),
      past: PluralForms(other: 'há {0} min.'),
      current: 'este minuto',
    ),
  ),
  hour: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'em {0} horas', one: 'em {0} hora'),
      past: _f636,
      current: 'esta hora',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'em {0} h'),
      past: _f637,
      current: 'esta hora',
    ),
  ),
  day: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'em {0} dias', one: 'em {0} dia'),
      past: _f638,
      beforePrevious: 'anteontem',
      previous: 'ontem',
      current: 'hoje',
      next: 'amanhã',
      afterNext: 'depois de amanhã',
    ),
  ),
  week: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'em {0} semanas', one: 'em {0} semana'),
      past: _f639,
      previous: 'semana passada',
      current: 'esta semana',
      next: 'próxima semana',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'em {0} sem.'),
      past: _f640,
      previous: 'semana passada',
      current: 'esta semana',
      next: 'próxima semana',
    ),
  ),
  month: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'em {0} meses', one: 'em {0} mês'),
      past: _f641,
      previous: 'mês passado',
      current: 'este mês',
      next: 'próximo mês',
    ),
  ),
  quarter: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'em {0} trimestres', one: 'em {0} trimestre'),
      past: _f642,
      previous: 'último trimestre',
      current: 'este trimestre',
      next: 'próximo trimestre',
    ),
    short: RelativeUnit(
      future: PluralForms(other: 'em {0} trim.'),
      past: _f643,
      previous: 'último trimestre',
      current: 'este trimestre',
      next: 'próximo trimestre',
    ),
  ),
  year: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: 'em {0} anos', one: 'em {0} ano'),
      past: _f644,
      previous: 'ano passado',
      current: 'este ano',
      next: 'próximo ano',
    ),
  ),
);
const ByStyle<PluralForms> _s326 = ByStyle(
  long: PluralForms(other: '{0} dias', one: '{0} dia'),
);
const ByStyle<PluralForms> _s327 = ByStyle(
  long: PluralForms(other: '{0} meses', one: '{0} mês'),
);
const ByStyle<PluralForms> _s328 = ByStyle(long: _f452);
const ByStyle<PluralForms> _s329 = ByStyle(
  long: _f453,
  short: _f72,
  narrow: _f170,
);
const ByStyle<PluralForms> _s330 = ByStyle(
  long: PluralForms(other: '{0} milhas', one: '{0} milha'),
  short: _f122,
);
const PluralForms _f645 = PluralForms(other: '{0} gramas', one: '{0} grama');
const PluralForms _f646 = PluralForms(
  other: '{0} quilogramas',
  one: '{0} quilograma',
);
const ByStyle<PluralForms> _s331 = ByStyle(
  long: PluralForms(other: '{0} onças', one: '{0} onça'),
  short: _f75,
);
const ByStyle<PluralForms> _s332 = ByStyle(long: _f234, short: _f28);
const PluralForms _f647 = PluralForms(
  other: '{0} milhas por hora',
  one: '{0} milha por hora',
);
const PluralForms _f648 = PluralForms(
  other: '{0} onças fluidas',
  one: '{0} onça fluida',
);
const ByStyle<PluralForms> _s333 = ByStyle(
  long: PluralForms(other: '{0} galões', one: '{0} galão'),
  short: _f154,
);
const PluralForms _f649 = PluralForms(
  other: '{0} onças fluidas imperiais',
  one: '{0} onça fluida imperial',
);
const PluralForms _f650 = PluralForms(
  other: '{0} galões imperiais',
  one: '{0} galão imperial',
);
const ByStyle<PluralForms> _s334 = ByStyle(
  long: PluralForms(other: '{0} metros quadrados', one: '{0} metro quadrado'),
  short: _f38,
);
const ByStyle<PluralForms> _s335 = ByStyle(long: _f308, short: _f39);
const ByStyle<PluralForms> _s336 = ByStyle(
  long: PluralForms(other: '{0} pés quadrados', one: '{0} pé quadrado'),
  short: _f89,
);
const ByStyle<PluralForms> _s337 = ByStyle(
  long: PluralForms(other: '{0} milhas quadradas', one: '{0} milha quadrada'),
  short: _f128,
);
const UnitData _d12 = UnitData(
  second: _s261,
  minute: _s262,
  hour: _s263,
  day: _s326,
  week: _s264,
  month: _s327,
  year: _s328,
  byte: ByStyle(
    long: _f225,
    short: PluralForms(other: '{0} bytes'),
    narrow: _f6,
  ),
  kilobyte: _s102,
  megabyte: _s103,
  gigabyte: _s104,
  terabyte: _s105,
  petabyte: _s106,
  meter: _s265,
  kilometer: ByStyle(
    long: PluralForms(other: '{0} quilômetros', one: '{0} quilômetro'),
    short: _f20,
  ),
  foot: _s329,
  mile: _s330,
  gram: ByStyle(long: _f645, short: _f23, narrow: _f172),
  kilogram: ByStyle(long: _f646, short: _f25, narrow: _f173),
  ounce: _s331,
  pound: _s267,
  celsius: _s107,
  fahrenheit: _s332,
  kilometerPerHour: ByStyle(
    long: PluralForms(
      other: '{0} quilômetros por hora',
      one: '{0} quilômetro por hora',
    ),
    short: _f31,
  ),
  milePerHour: ByStyle(long: _f647, short: _f123),
  milliliter: _s233,
  liter: _s269,
  cubicMeter: _s270,
  fluidOunce: ByStyle(
    long: _f648,
    short: _f46,
    narrow: PluralForms(other: '{0} fl. oz.'),
  ),
  gallon: _s333,
  fluidOunceImperial: ByStyle(long: _f649, short: _f47),
  gallonImperial: ByStyle(
    long: _f650,
    short: PluralForms(other: '{0} gal. imp.'),
  ),
  squareMeter: _s334,
  hectare: _s335,
  squareKilometer: ByStyle(
    long: PluralForms(
      other: '{0} quilômetros quadrados',
      one: '{0} quilômetro quadrado',
    ),
    short: _f40,
  ),
  squareFoot: _s336,
  acre: ByStyle(long: _f236, short: _f149, narrow: _f236),
  squareMile: _s337,
);
const PluralForms _f651 = PluralForms(other: 'через {0} дн.');
const PluralForms _f652 = PluralForms(other: 'через {0} кв.');
const PluralForms _f653 = PluralForms(other: '{0} дн.');
const PluralForms _f654 = PluralForms(other: '{0} нед.');
const PluralForms _f655 = PluralForms(other: '{0} Б');
const PluralForms _f656 = PluralForms(other: '{0} фнт');
const PluralForms _f657 = PluralForms(other: 'සති {0}කින්');
const PluralForms _f658 = PluralForms(other: 'සති {0}කට පෙර');
const PluralForms _f659 = PluralForms(other: 'මාස {0}කින්');
const PluralForms _f660 = PluralForms(other: 'මාස {0}කට පෙර');
const PluralForms _f661 = PluralForms(other: 'pred {0} s');
const PluralForms _f662 = PluralForms(other: 'pred {0} min');
const PluralForms _f663 = PluralForms(other: 'pred {0} h');
const PluralForms _f664 = PluralForms(other: 'pred {0} mes.');
const PluralForms _f665 = PluralForms(other: '{0} mes.');
const PluralForms _f666 = PluralForms(other: 'čez {0} ted.');
const PluralForms _f667 = PluralForms(other: 'pred {0} ted.');
const PluralForms _f668 = PluralForms(other: 'čez {0} mes.');
const PluralForms _f669 = PluralForms(
  other: 'čez {0} let',
  one: 'čez {0} leto',
  two: 'čez {0} leti',
  few: 'čez {0} leta',
);
const PluralForms _f670 = PluralForms(
  other: 'pas {0} vjetësh',
  one: 'pas {0} viti',
);
const PluralForms _f671 = PluralForms(
  other: '{0} vjet më parë',
  one: '{0} vit më parë',
);
const PluralForms _f672 = PluralForms(other: 'за {0} кв.');
const PluralForms _f673 = PluralForms(other: '{0} миља', few: '{0} миље');
const PluralForms _f674 = PluralForms(
  other: '{0} унци',
  one: '{0} унца',
  few: '{0} унце',
);
const PluralForms _f675 = PluralForms(other: '{0}/gal Imp');
const PluralForms _f676 = PluralForms(other: 'baada ya saa {0}');
const PluralForms _f677 = PluralForms(
  other: '{0} விநாடிகளில்',
  one: '{0} விநாடியில்',
);
const PluralForms _f678 = PluralForms(other: '{0} வி. முன்');
const PluralForms _f679 = PluralForms(other: '{0} வி.');
const PluralForms _f680 = PluralForms(other: '{0} நிமி.');
const PluralForms _f681 = PluralForms(other: '{0} மணிநேரத்தில்');
const PluralForms _f682 = PluralForms(other: '{0} ம. முன்');
const PluralForms _f683 = PluralForms(other: '{0} ம.');
const PluralForms _f684 = PluralForms(
  other: '{0} காலாண்டுகளில்',
  one: '+{0} காலாண்டில்',
);
const PluralForms _f685 = PluralForms(other: '{0} கா. முன்');
const PluralForms _f686 = PluralForms(
  other: '{0} సెకన్లలో',
  one: '{0} సెకనులో',
);
const PluralForms _f687 = PluralForms(other: '{0} సెక. క్రితం');
const PluralForms _f688 = PluralForms(
  other: '{0} త్రైమాసికాల్లో',
  one: '{0} త్రైమాసికంలో',
);
const PluralForms _f689 = PluralForms(other: '{0} త్రైమా. క్రితం');
const PluralForms _f690 = PluralForms(other: '{0} సం.ల్లో', one: '{0} సం.లో');
const PluralForms _f691 = PluralForms(other: '{0} సం. క్రితం');
const PluralForms _f692 = PluralForms(other: '{0} ไตรมาสที่แล้ว');
const PluralForms _f693 = PluralForms(other: '{0} ปีที่แล้ว');
const PluralForms _f694 = PluralForms(other: '{0} hafta');
const ByStyle<PluralForms> _s338 = ByStyle(
  long: PluralForms(other: '{0} megabayt'),
  short: _f9,
);
const ByStyle<PluralForms> _s339 = ByStyle(
  long: PluralForms(other: '{0} gigabayt'),
  short: _f11,
);
const PluralForms _f695 = PluralForms(other: '{0} с тому');
const PluralForms _f696 = PluralForms(other: '{0} хв тому');
const PluralForms _f697 = PluralForms(other: '{0} год тому');
const PluralForms _f698 = PluralForms(other: '{0} дн. тому');
const PluralForms _f699 = PluralForms(other: '{0} тиж. тому');
const PluralForms _f700 = PluralForms(other: '{0} міс. тому');
const PluralForms _f701 = PluralForms(other: '{0} кв. тому');
const PluralForms _f702 = PluralForms(other: '{0} р. тому');
const PluralForms _f703 = PluralForms(other: '{0}г');
const PluralForms _f704 = PluralForms(other: '{0}мл');
const PluralForms _f705 = PluralForms(other: '{0} گھنٹے میں');
const PluralForms _f706 = PluralForms(
  other: '{0} گھنٹے پہلے',
  one: '{0} گھنٹہ پہلے',
);
const PluralForms _f707 = PluralForms(other: '{0} دنوں میں', one: '{0} دن میں');
const PluralForms _f708 = PluralForms(
  other: '{0} ہفتے میں',
  one: '{0} ہفتہ میں',
);
const PluralForms _f709 = PluralForms(
  other: '{0} ہفتے پہلے',
  one: '{0} ہفتہ پہلے',
);
const PluralForms _f710 = PluralForms(other: '{0} ماہ میں');
const PluralForms _f711 = PluralForms(other: '{0} سہ ماہی میں');
const RelativeUnit _r31 = RelativeUnit(
  future: _f711,
  past: PluralForms(other: '{0} سہ ماہی پہلے'),
  previous: 'گزشتہ سہ ماہی',
  current: 'اس سہ ماہی',
  next: 'اگلے سہ ماہی',
);
const PluralForms _f712 = PluralForms(other: '{0} گرام');
const PluralForms _f713 = PluralForms(other: '{0} پونڈ');
const PluralForms _f714 = PluralForms(other: '{0} haftadan keyin');
const PluralForms _f715 = PluralForms(other: '{0} hafta oldin');
const PluralForms _f716 = PluralForms(other: '{0} oydan keyin');
const PluralForms _f717 = PluralForms(other: '{0} oy oldin');
const PluralForms _f718 = PluralForms(other: '{0} yildan keyin');
const PluralForms _f719 = PluralForms(other: '{0} yil oldin');
const RelativeTimeData _t12 = RelativeTimeData(
  second: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: '{0}秒钟后'),
      past: PluralForms(other: '{0}秒钟前'),
      current: '现在',
    ),
    short: RelativeUnit(
      future: PluralForms(other: '{0}秒后'),
      past: _f516,
      current: '现在',
    ),
  ),
  minute: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: '{0}分钟后'),
      past: PluralForms(other: '{0}分钟前'),
      current: '此刻',
    ),
  ),
  hour: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: '{0}小时后'),
      past: PluralForms(other: '{0}小时前'),
      current: '这一时间 / 此时',
    ),
  ),
  day: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: '{0}天后'),
      past: PluralForms(other: '{0}天前'),
      beforePrevious: '前天',
      previous: '昨天',
      current: '今天',
      next: '明天',
      afterNext: '后天',
    ),
  ),
  week: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: '{0}周后'),
      past: PluralForms(other: '{0}周前'),
      previous: '上周',
      current: '本周',
      next: '下周',
    ),
  ),
  month: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: '{0}个月后'),
      past: PluralForms(other: '{0}个月前'),
      previous: '上个月',
      current: '本月',
      next: '下个月',
    ),
  ),
  quarter: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: '{0}个季度后'),
      past: PluralForms(other: '{0}个季度前'),
      previous: '上季度',
      current: '本季度',
      next: '下季度',
    ),
  ),
  year: ByStyle(
    long: RelativeUnit(
      future: PluralForms(other: '{0}年后'),
      past: _f526,
      previous: '去年',
      current: '今年',
      next: '明年',
    ),
  ),
);
const PluralForms _f720 = PluralForms(other: '{0}秒');
const PluralForms _f721 = PluralForms(other: '{0}年');
const PluralForms _f722 = PluralForms(other: '{0}米');
const PluralForms _f723 = PluralForms(other: '{0}公里');
const PluralForms _f724 = PluralForms(other: '{0}英尺');
const PluralForms _f725 = PluralForms(other: '{0}英里');
const PluralForms _f726 = PluralForms(other: '{0}克');
const PluralForms _f727 = PluralForms(other: '{0}盎司');
const PluralForms _f728 = PluralForms(other: '{0}磅');
const PluralForms _f729 = PluralForms(other: '{0}毫升');
const PluralForms _f730 = PluralForms(other: '{0}升');
const PluralForms _f731 = PluralForms(other: '{0}液盎司');
const PluralForms _f732 = PluralForms(other: '{0}平方英尺');
const PluralForms _f733 = PluralForms(other: '{0}平方英里');
const UnitData _d13 = UnitData(
  second: ByStyle(
    long: PluralForms(other: '{0}秒钟'),
    short: _f720,
  ),
  minute: ByStyle(long: PluralForms(other: '{0}分钟')),
  hour: ByStyle(long: PluralForms(other: '{0}小时')),
  day: ByStyle(long: PluralForms(other: '{0}天')),
  week: ByStyle(long: PluralForms(other: '{0}周')),
  month: ByStyle(long: PluralForms(other: '{0}个月')),
  year: ByStyle(long: _f721),
  byte: ByStyle(
    long: PluralForms(other: '{0}字节'),
    short: _f6,
  ),
  kilobyte: ByStyle(
    long: PluralForms(other: '{0}千字节'),
    short: _f7,
  ),
  megabyte: ByStyle(
    long: PluralForms(other: '{0}兆字节'),
    short: _f9,
  ),
  gigabyte: ByStyle(
    long: PluralForms(other: '{0}吉字节'),
    short: _f11,
  ),
  terabyte: ByStyle(
    long: PluralForms(other: '{0}太字节'),
    short: _f13,
  ),
  petabyte: ByStyle(
    long: PluralForms(other: '{0}拍字节'),
    short: _f15,
  ),
  meter: ByStyle(long: _f722),
  kilometer: ByStyle(long: _f723),
  foot: ByStyle(long: _f724, narrow: _f170),
  mile: ByStyle(long: _f725, narrow: _f171),
  gram: ByStyle(long: _f726, short: _f23, narrow: _f172),
  kilogram: ByStyle(
    long: PluralForms(other: '{0}千克'),
    short: _f25,
    narrow: _f173,
  ),
  ounce: ByStyle(long: _f727, short: _f75, narrow: _f174),
  pound: ByStyle(long: _f728, short: _f77, narrow: _f240),
  celsius: ByStyle(
    long: PluralForms(other: '{0}摄氏度'),
    short: _f78,
  ),
  fahrenheit: ByStyle(
    long: PluralForms(other: '{0}华氏度'),
    short: _f79,
  ),
  kilometerPerHour: ByStyle(
    long: PluralForms(other: '每小时{0}公里'),
    short: _f31,
    narrow: _f176,
  ),
  milePerHour: ByStyle(
    long: PluralForms(other: '每小时{0}英里'),
    short: _f148,
    narrow: _f32,
  ),
  milliliter: ByStyle(long: _f729, narrow: _f241),
  liter: ByStyle(long: _f730),
  cubicMeter: ByStyle(
    long: PluralForms(other: '{0}立方米'),
    narrow: _f180,
  ),
  fluidOunce: ByStyle(long: _f731, narrow: _f181),
  gallon: ByStyle(
    long: PluralForms(other: '{0}加仑'),
    narrow: _f182,
  ),
  fluidOunceImperial: ByStyle(
    long: PluralForms(other: '{0}英制液盎司'),
    narrow: _f84,
  ),
  gallonImperial: ByStyle(
    long: PluralForms(other: '{0}英制加仑'),
    narrow: _f395,
  ),
  squareMeter: ByStyle(
    long: PluralForms(other: '{0}平方米'),
    narrow: _f185,
  ),
  hectare: ByStyle(
    long: PluralForms(other: '{0}公顷'),
    narrow: _f186,
  ),
  squareKilometer: ByStyle(
    long: PluralForms(other: '{0}平方公里'),
    narrow: _f187,
  ),
  squareFoot: ByStyle(long: _f732, narrow: _f188),
  acre: ByStyle(
    long: PluralForms(other: '{0}英亩'),
    narrow: _f43,
  ),
  squareMile: ByStyle(long: _f733, narrow: _f189),
);
const ByStyle<ListPattern> _s340 = ByStyle(long: _l7);
const RelativeUnit _r32 = RelativeUnit(
  future: _f513,
  past: _f514,
  current: '現在',
);
const PluralForms _f734 = PluralForms(other: '{0} 分鐘後');
const PluralForms _f735 = PluralForms(other: '{0} 分鐘前');
const PluralForms _f736 = PluralForms(other: '{0} 小時後');
const PluralForms _f737 = PluralForms(other: '{0} 小時前');
const RelativeUnit _r33 = RelativeUnit(
  future: PluralForms(other: '{0} 個月後'),
  past: PluralForms(other: '{0} 個月前'),
  previous: '上個月',
  current: '本月',
  next: '下個月',
);
const PluralForms _f738 = PluralForms(other: '{0} 季後');
const PluralForms _f739 = PluralForms(other: '{0} 季前');
const PluralForms _f740 = PluralForms(other: '{0} 分鐘');
const PluralForms _f741 = PluralForms(other: '{0} 小時');
const PluralForms _f742 = PluralForms(other: '{0} 個月');
const ByStyle<PluralForms> _s341 = ByStyle(long: _f7, narrow: _f8);
const ByStyle<PluralForms> _s342 = ByStyle(long: _f9, narrow: _f10);
const ByStyle<PluralForms> _s343 = ByStyle(long: _f11, narrow: _f12);
const ByStyle<PluralForms> _s344 = ByStyle(long: _f13, narrow: _f14);
const ByStyle<PluralForms> _s345 = ByStyle(long: _f15, narrow: _f16);
const ByStyle<PluralForms> _s346 = ByStyle(
  long: PluralForms(other: '{0} 公里'),
  narrow: _f723,
);
const ByStyle<PluralForms> _s347 = ByStyle(
  long: PluralForms(other: '{0} 克'),
  narrow: _f726,
);
const ByStyle<PluralForms> _s348 = ByStyle(
  long: PluralForms(other: '{0} 公斤'),
  narrow: PluralForms(other: '{0}公斤'),
);
const ByStyle<PluralForms> _s349 = ByStyle(
  long: PluralForms(other: '{0} 磅'),
  narrow: _f728,
);
const ByStyle<PluralForms> _s350 = ByStyle(
  long: PluralForms(other: '攝氏 {0} 度'),
  short: _f78,
);
const PluralForms _f743 = PluralForms(other: '每小時 {0} 公里');
const PluralForms _f744 = PluralForms(other: '每小時 {0} 英里');
const ByStyle<PluralForms> _s351 = ByStyle(
  long: PluralForms(other: '{0} 毫升'),
  narrow: _f729,
);
const ByStyle<PluralForms> _s352 = ByStyle(
  long: PluralForms(other: '{0} 公升'),
  short: PluralForms(other: '{0} 升'),
  narrow: _f730,
);
const PluralForms _f745 = PluralForms(other: '{0}立方公尺');
const ByStyle<PluralForms> _s353 = ByStyle(
  long: PluralForms(other: '{0} 加侖'),
  narrow: PluralForms(other: '{0}加侖'),
);
const ByStyle<PluralForms> _s354 = ByStyle(
  long: PluralForms(other: '{0} 英制加侖'),
  narrow: PluralForms(other: '{0}英制加侖'),
);
const ByStyle<PluralForms> _s355 = ByStyle(
  long: PluralForms(other: '{0} 公頃'),
  narrow: PluralForms(other: '{0}公頃'),
);
const ByStyle<PluralForms> _s356 = ByStyle(
  long: PluralForms(other: '{0} 平方公里'),
  narrow: _f187,
);
const ByStyle<PluralForms> _s357 = ByStyle(
  long: PluralForms(other: '{0} 英畝'),
  narrow: PluralForms(other: '{0}英畝'),
);
const PluralForms _f746 = PluralForms(other: '{0} 平方英里');
const PluralForms _f747 = PluralForms(other: '{0} amaminithi edlule');
const PluralForms _f748 = PluralForms(other: 'emahoreni angu-{0} ezayo');
const PluralForms _f749 = PluralForms(other: 'ezinsukwini ezingu-{0} ezizayo');
const PluralForms _f750 = PluralForms(other: 'amaviki angu-{0} edlule');
const PluralForms _f751 = PluralForms(other: 'ezinyangeni ezingu-{0} ezizayo');
const PluralForms _f752 = PluralForms(other: '{0} izinyanga ezedlule');
const PluralForms _f753 = PluralForms(other: 'kumakota angu-{0} ezayo');
const PluralForms _f754 = PluralForms(
  other: '{0} amakota edlule',
  one: '{0} amakota adlule',
);
const PluralForms _f755 = PluralForms(other: 'eminyakeni engu-{0} ezayo');

PluralCategory _plural0(PluralOperands o) {
  if (o.n == 1) {
    return .one;
  }
  return .other;
}

PluralCategory _plural1(PluralOperands o) {
  if (o.i == 0 || o.n == 1) {
    return .one;
  }
  return .other;
}

PluralCategory _plural2(PluralOperands o) {
  if (o.n == 0) {
    return .zero;
  }
  if (o.n == 1) {
    return .one;
  }
  if (o.n == 2) {
    return .two;
  }
  if ((o.n % 100 >= 3 && o.n % 100 <= 10 && o.n % 100 % 1 == 0)) {
    return .few;
  }
  if ((o.n % 100 >= 11 && o.n % 100 <= 99 && o.n % 100 % 1 == 0)) {
    return .many;
  }
  return .other;
}

PluralCategory _plural3(PluralOperands o) {
  if (o.n % 10 == 1 && o.n % 100 != 11) {
    return .one;
  }
  if ((o.n % 10 >= 2 && o.n % 10 <= 4 && o.n % 10 % 1 == 0) &&
      !(o.n % 100 >= 12 && o.n % 100 <= 14 && o.n % 100 % 1 == 0)) {
    return .few;
  }
  if (o.n % 10 == 0 ||
      (o.n % 10 >= 5 && o.n % 10 <= 9 && o.n % 10 % 1 == 0) ||
      (o.n % 100 >= 11 && o.n % 100 <= 14 && o.n % 100 % 1 == 0)) {
    return .many;
  }
  return .other;
}

PluralCategory _plural4(PluralOperands o) {
  return .other;
}

PluralCategory _plural5(PluralOperands o) {
  if (o.n % 10 == 1 &&
      !(o.n % 100 == 11 || o.n % 100 == 71 || o.n % 100 == 91)) {
    return .one;
  }
  if (o.n % 10 == 2 &&
      !(o.n % 100 == 12 || o.n % 100 == 72 || o.n % 100 == 92)) {
    return .two;
  }
  if (((o.n % 10 >= 3 && o.n % 10 <= 4 && o.n % 10 % 1 == 0) ||
          o.n % 10 == 9) &&
      !((o.n % 100 >= 10 && o.n % 100 <= 19 && o.n % 100 % 1 == 0) ||
          (o.n % 100 >= 70 && o.n % 100 <= 79 && o.n % 100 % 1 == 0) ||
          (o.n % 100 >= 90 && o.n % 100 <= 99 && o.n % 100 % 1 == 0))) {
    return .few;
  }
  if (o.n != 0 && o.n % 1000000 == 0) {
    return .many;
  }
  return .other;
}

PluralCategory _plural6(PluralOperands o) {
  if ((o.v == 0 && o.i % 10 == 1 && o.i % 100 != 11) ||
      (o.f % 10 == 1 && o.f % 100 != 11)) {
    return .one;
  }
  if ((o.v == 0 &&
          (o.i % 10 >= 2 && o.i % 10 <= 4) &&
          !(o.i % 100 >= 12 && o.i % 100 <= 14)) ||
      ((o.f % 10 >= 2 && o.f % 10 <= 4) &&
          !(o.f % 100 >= 12 && o.f % 100 <= 14))) {
    return .few;
  }
  return .other;
}

PluralCategory _plural7(PluralOperands o) {
  if (o.i == 1 && o.v == 0) {
    return .one;
  }
  if ((o.e == 0 && o.i != 0 && o.i % 1000000 == 0 && o.v == 0) ||
      !(o.e >= 0 && o.e <= 5)) {
    return .many;
  }
  return .other;
}

PluralCategory _plural8(PluralOperands o) {
  if (o.i == 1 && o.v == 0) {
    return .one;
  }
  if ((o.i >= 2 && o.i <= 4) && o.v == 0) {
    return .few;
  }
  if (o.v != 0) {
    return .many;
  }
  return .other;
}

PluralCategory _plural9(PluralOperands o) {
  if (o.n == 0) {
    return .zero;
  }
  if (o.n == 1) {
    return .one;
  }
  if (o.n == 2) {
    return .two;
  }
  if (o.n == 3) {
    return .few;
  }
  if (o.n == 6) {
    return .many;
  }
  return .other;
}

PluralCategory _plural10(PluralOperands o) {
  if (o.n == 1 || (o.t != 0 && (o.i == 0 || o.i == 1))) {
    return .one;
  }
  return .other;
}

PluralCategory _plural11(PluralOperands o) {
  if (o.i == 1 && o.v == 0) {
    return .one;
  }
  return .other;
}

PluralCategory _plural12(PluralOperands o) {
  if (o.n == 1) {
    return .one;
  }
  if ((o.e == 0 && o.i != 0 && o.i % 1000000 == 0 && o.v == 0) ||
      !(o.e >= 0 && o.e <= 5)) {
    return .many;
  }
  return .other;
}

PluralCategory _plural13(PluralOperands o) {
  if ((o.v == 0 && (o.i == 1 || o.i == 2 || o.i == 3)) ||
      (o.v == 0 && !(o.i % 10 == 4 || o.i % 10 == 6 || o.i % 10 == 9)) ||
      (o.v != 0 && !(o.f % 10 == 4 || o.f % 10 == 6 || o.f % 10 == 9))) {
    return .one;
  }
  return .other;
}

PluralCategory _plural14(PluralOperands o) {
  if ((o.i >= 0 && o.i <= 1)) {
    return .one;
  }
  if ((o.e == 0 && o.i != 0 && o.i % 1000000 == 0 && o.v == 0) ||
      !(o.e >= 0 && o.e <= 5)) {
    return .many;
  }
  return .other;
}

PluralCategory _plural15(PluralOperands o) {
  if (o.n == 1) {
    return .one;
  }
  if (o.n == 2) {
    return .two;
  }
  if ((o.n >= 3 && o.n <= 6 && o.n % 1 == 0)) {
    return .few;
  }
  if ((o.n >= 7 && o.n <= 10 && o.n % 1 == 0)) {
    return .many;
  }
  return .other;
}

PluralCategory _plural16(PluralOperands o) {
  if ((o.i == 1 && o.v == 0) || (o.i == 0 && o.v != 0)) {
    return .one;
  }
  if (o.i == 2 && o.v == 0) {
    return .two;
  }
  return .other;
}

PluralCategory _plural17(PluralOperands o) {
  if ((o.i == 0 || o.i == 1)) {
    return .one;
  }
  return .other;
}

PluralCategory _plural18(PluralOperands o) {
  if ((o.t == 0 && o.i % 10 == 1 && o.i % 100 != 11) ||
      (o.t % 10 == 1 && o.t % 100 != 11)) {
    return .one;
  }
  return .other;
}

PluralCategory _plural19(PluralOperands o) {
  if ((o.n >= 0 && o.n <= 1 && o.n % 1 == 0)) {
    return .one;
  }
  return .other;
}

PluralCategory _plural20(PluralOperands o) {
  if (o.n % 10 == 1 &&
      !(o.n % 100 >= 11 && o.n % 100 <= 19 && o.n % 100 % 1 == 0)) {
    return .one;
  }
  if ((o.n % 10 >= 2 && o.n % 10 <= 9 && o.n % 10 % 1 == 0) &&
      !(o.n % 100 >= 11 && o.n % 100 <= 19 && o.n % 100 % 1 == 0)) {
    return .few;
  }
  if (o.f != 0) {
    return .many;
  }
  return .other;
}

PluralCategory _plural21(PluralOperands o) {
  if (o.n % 10 == 0 ||
      (o.n % 100 >= 11 && o.n % 100 <= 19 && o.n % 100 % 1 == 0) ||
      (o.v == 2 && (o.f % 100 >= 11 && o.f % 100 <= 19))) {
    return .zero;
  }
  if ((o.n % 10 == 1 && o.n % 100 != 11) ||
      (o.v == 2 && o.f % 10 == 1 && o.f % 100 != 11) ||
      (o.v != 2 && o.f % 10 == 1)) {
    return .one;
  }
  return .other;
}

PluralCategory _plural22(PluralOperands o) {
  if ((o.v == 0 && o.i % 10 == 1 && o.i % 100 != 11) ||
      (o.f % 10 == 1 && o.f % 100 != 11)) {
    return .one;
  }
  return .other;
}

PluralCategory _plural23(PluralOperands o) {
  if (o.n == 1) {
    return .one;
  }
  if (o.n == 2) {
    return .two;
  }
  if (o.n == 0 || (o.n % 100 >= 3 && o.n % 100 <= 10 && o.n % 100 % 1 == 0)) {
    return .few;
  }
  if ((o.n % 100 >= 11 && o.n % 100 <= 19 && o.n % 100 % 1 == 0)) {
    return .many;
  }
  return .other;
}

PluralCategory _plural24(PluralOperands o) {
  if (o.i == 1 && o.v == 0) {
    return .one;
  }
  if (o.v == 0 &&
      (o.i % 10 >= 2 && o.i % 10 <= 4) &&
      !(o.i % 100 >= 12 && o.i % 100 <= 14)) {
    return .few;
  }
  if ((o.v == 0 && o.i != 1 && (o.i % 10 >= 0 && o.i % 10 <= 1)) ||
      (o.v == 0 && (o.i % 10 >= 5 && o.i % 10 <= 9)) ||
      (o.v == 0 && (o.i % 100 >= 12 && o.i % 100 <= 14))) {
    return .many;
  }
  return .other;
}

PluralCategory _plural25(PluralOperands o) {
  if (o.i == 1 && o.v == 0) {
    return .one;
  }
  if (o.v != 0 ||
      o.n == 0 ||
      (o.n != 1 && (o.n % 100 >= 1 && o.n % 100 <= 19 && o.n % 100 % 1 == 0))) {
    return .few;
  }
  return .other;
}

PluralCategory _plural26(PluralOperands o) {
  if (o.v == 0 && o.i % 10 == 1 && o.i % 100 != 11) {
    return .one;
  }
  if (o.v == 0 &&
      (o.i % 10 >= 2 && o.i % 10 <= 4) &&
      !(o.i % 100 >= 12 && o.i % 100 <= 14)) {
    return .few;
  }
  if ((o.v == 0 && o.i % 10 == 0) ||
      (o.v == 0 && (o.i % 10 >= 5 && o.i % 10 <= 9)) ||
      (o.v == 0 && (o.i % 100 >= 11 && o.i % 100 <= 14))) {
    return .many;
  }
  return .other;
}

PluralCategory _plural27(PluralOperands o) {
  if ((o.n == 0 || o.n == 1) || (o.i == 0 && o.f == 1)) {
    return .one;
  }
  return .other;
}

PluralCategory _plural28(PluralOperands o) {
  if (o.v == 0 && o.i % 100 == 1) {
    return .one;
  }
  if (o.v == 0 && o.i % 100 == 2) {
    return .two;
  }
  if ((o.v == 0 && (o.i % 100 >= 3 && o.i % 100 <= 4)) || o.v != 0) {
    return .few;
  }
  return .other;
}
