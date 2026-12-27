import com.google.i18n.phonenumbers.PhoneNumberUtil;
import com.google.i18n.phonenumbers.PhoneNumberUtil.PhoneNumberFormat;
import com.google.i18n.phonenumbers.PhoneNumberUtil.PhoneNumberType;
import com.google.i18n.phonenumbers.Phonenumber.PhoneNumber;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

/** Makes texts that look like phone numbers, from the example numbers of the data. */
final class Texts {
  static final PhoneNumberUtil UTIL = PhoneNumberUtil.getInstance();

  private static final String[] PREFIXES = {
    "+", "++", "\uFF0B", "00", "000", "011", "0", "1", "8", "9", "8~10", "810", "0011", "(0)", "0 ",
    "+0", "tel:", "Tel. ", "015", "0 31 ", "00 00", "*31#", "+(", "[", "a"
  };
  private static final String[] SUFFIXES = {
    " ext. 12", " x3", "x123456", "#7", ";ext=45", " extension 7#", ",,123#", ", 5", " - 503#", "/x2",
    "/x2/x3", ";phone-context=+33", ";phone-context=example.com", ";isub=12", " doc", ".", " )", "#",
    " anexo 8", " \u0434\u043E\u0431 12", " \uFF58\uFF54\uFF4E 9", " int 4", " or 5", "\n", ":", " ~12",
    " extensi\u00F3n 77", "ABC", " 000", " \u0130NT 12", " \u0131nt 4"
  };
  private static final String SIGNS =
      "0123456789 -./()[]+x*#~,;:aBcZ\u00A0\u2010\u2013\u2015\u2212\u3000\u200B\u2060\u00AD\uFF08\uFF09\uFF0E\uFF0F"
          + "\u0661\u06F2\uFF13\u0967\u30FC\u2053\u0130\u0131\u017F\u212A";
  private static final char[] ZEROS = {'\u0660', '\u06F0', '\uFF10', '\u0966', '\u0E50'};

  final Random random;
  final List<PhoneNumber> examples = new ArrayList<>();
  final List<String> regions = new ArrayList<>(new java.util.TreeSet<>(UTIL.getSupportedRegions()));

  Texts(long seed) {
    random = new Random(seed);
    for (String region : regions) {
      for (PhoneNumberType type : PhoneNumberType.values()) {
        PhoneNumber example = UTIL.getExampleNumberForType(region, type);
        if (example != null) {
          examples.add(example);
        }
      }
    }
    for (int code : new java.util.TreeSet<>(UTIL.getSupportedGlobalNetworkCallingCodes())) {
      examples.add(UTIL.getExampleNumberForNonGeoEntity(code));
    }
  }

  <T> T any(List<T> choices) {
    return choices.get(random.nextInt(choices.size()));
  }

  String any(String[] choices) {
    return choices[random.nextInt(choices.length)];
  }

  PhoneNumber example() {
    return any(examples);
  }

  /** Answers the region of the number, another one, or one that does not exist. */
  String region(PhoneNumber number) {
    int choice = random.nextInt(10);
    if (choice == 0) {
      return "ZZ";
    }
    String region = UTIL.getRegionCodeForNumber(number);
    return choice < 4 || region == null || region.equals("001") ? any(regions) : region;
  }

  String written(PhoneNumber number) {
    switch (random.nextInt(7)) {
      case 0:
        return UTIL.format(number, PhoneNumberFormat.E164);
      case 1:
        return UTIL.format(number, PhoneNumberFormat.INTERNATIONAL);
      case 2:
        return UTIL.format(number, PhoneNumberFormat.RFC3966);
      case 3:
        return UTIL.getNationalSignificantNumber(number);
      case 4:
        return UTIL.formatOutOfCountryCallingNumber(number, any(regions));
      default:
        return UTIL.format(number, PhoneNumberFormat.NATIONAL);
    }
  }

  /** Answers the text after some changes, often none. */
  String changed(String text) {
    StringBuilder result = new StringBuilder(text);
    for (int left = random.nextInt(5) - 1; left > 0; left--) {
      change(result);
    }
    return result.toString();
  }

  private void change(StringBuilder text) {
    int place = random.nextInt(text.length() + 1);
    int last = Math.min(place, Math.max(0, text.length() - 1));
    switch (random.nextInt(9)) {
      case 0:
      case 1:
        if (text.length() > 0) {
          text.setCharAt(last, (char) ('0' + random.nextInt(10)));
        }
        break;
      case 2:
        if (text.length() > 0) {
          text.deleteCharAt(last);
        }
        break;
      case 3:
        text.insert(place, SIGNS.charAt(random.nextInt(SIGNS.length())));
        break;
      case 4:
        text.insert(0, any(PREFIXES));
        break;
      case 5:
        text.append(any(SUFFIXES));
        break;
      case 6:
        text.setLength(place);
        break;
      case 7:
        char zero = ZEROS[random.nextInt(ZEROS.length)];
        for (int i = 0; i < text.length(); i++) {
          char c = text.charAt(i);
          if (c >= '0' && c <= '9') {
            text.setCharAt(i, (char) (zero + c - '0'));
          }
        }
        break;
      default:
        for (int count = 1 + random.nextInt(4); count > 0; count--) {
          int position = random.nextInt(text.length() + 1);
          text.insert(position, (char) ((random.nextBoolean() ? 'A' : 'a') + random.nextInt(26)));
        }
    }
  }
}
