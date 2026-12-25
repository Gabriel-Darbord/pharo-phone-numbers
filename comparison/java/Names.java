import com.google.i18n.phonenumbers.PhoneNumberToCarrierMapper;
import com.google.i18n.phonenumbers.PhoneNumberToTimeZonesMapper;
import com.google.i18n.phonenumbers.PhoneNumberUtil;
import com.google.i18n.phonenumbers.Phonenumber.PhoneNumber;
import com.google.i18n.phonenumbers.geocoding.PhoneNumberOfflineGeocoder;
import java.io.IOException;
import java.nio.file.Path;
import java.util.Locale;
import java.util.Random;

/** Writes the place, the carrier and the time zones of random numbers, in random languages. */
final class Names {
  private static final PhoneNumberUtil UTIL = Texts.UTIL;
  private static final PhoneNumberOfflineGeocoder PLACES = PhoneNumberOfflineGeocoder.getInstance();
  private static final PhoneNumberToCarrierMapper CARRIERS = PhoneNumberToCarrierMapper.getInstance();
  private static final PhoneNumberToTimeZonesMapper ZONES = PhoneNumberToTimeZonesMapper.getInstance();

  /** All the languages of the data but Hebrew, whose code depends on the version of Java, and some others. */
  static final String[] LANGUAGES = {
    "ar", "be", "bg", "bs", "de", "el", "en", "es", "fa", "fi", "fr", "hr", "hu", "hy", "id", "it",
    "ja", "kk", "ko", "nl", "pl", "pt", "ro", "ru", "sq", "sr", "sv", "th", "tr", "uk", "vi", "zh",
    "en-US", "de-CH", "pt-BR", "zh-CN", "zh-TW", "zh-HK", "zh-MO", "ko-KR", "eo", "mt"
  };

  static void write(Path file, long seed, int count) throws IOException {
    Random random = new Random(seed);
    Texts texts = new Texts(seed);
    try (Lines lines = new Lines(file)) {
      for (int i = 0; i < count; i++) {
        PhoneNumber number = changed(texts.example(), random);
        if (number.getCountryCode() == 1 && UTIL.getNationalSignificantNumber(number).length() < 10) {
          // The library splits the data of this code by area, and looks for too short a number in a wrong area.
          continue;
        }
        String language = LANGUAGES[random.nextInt(LANGUAGES.length)];
        String home = UTIL.getRegionCodeForNumber(number);
        String from = home == null || random.nextBoolean() ? texts.any(texts.regions) : home;
        write(lines, number, language, from);
      }
    }
  }

  private static void write(Lines lines, PhoneNumber number, String language, String from) throws IOException {
    Locale locale = Locale.forLanguageTag(language);
    lines.add(number.getCountryCode())
        .add(UTIL.getNationalSignificantNumber(number))
        .add(language)
        .add(from)
        .add(PLACES.getDescriptionForNumber(number, locale))
        .add(PLACES.getDescriptionForNumber(number, locale, from))
        .add(PLACES.getDescriptionForValidNumber(number, locale))
        .add(CARRIERS.getNameForNumber(number, locale))
        .add(CARRIERS.getSafeDisplayName(number, locale))
        .add(CARRIERS.getNameForValidNumber(number, locale))
        .add(String.join("&", ZONES.getTimeZonesForNumber(number)))
        .add(String.join("&", ZONES.getTimeZonesForGeographicalNumber(number)))
        .end();
  }

  /** Keeps some digits from the start of an example, and makes the others anew. */
  private static PhoneNumber changed(PhoneNumber example, Random random) {
    StringBuilder digits = new StringBuilder(UTIL.getNationalSignificantNumber(example));
    for (int i = random.nextInt(4); i < digits.length(); i++) {
      digits.setCharAt(i, (char) ('0' + random.nextInt(10)));
    }
    int zeros = 0;
    while (zeros < digits.length() - 1 && digits.charAt(zeros) == '0') {
      zeros++;
    }
    PhoneNumber number = new PhoneNumber()
        .setCountryCode(example.getCountryCode())
        .setNationalNumber(Long.parseLong(digits.toString()));
    if (zeros > 0) {
      number.setItalianLeadingZero(true).setNumberOfLeadingZeros(zeros);
    }
    return number;
  }

  private Names() {}
}
