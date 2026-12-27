import com.google.i18n.phonenumbers.NumberParseException;
import com.google.i18n.phonenumbers.PhoneNumberUtil;
import com.google.i18n.phonenumbers.PhoneNumberUtil.PhoneNumberFormat;
import com.google.i18n.phonenumbers.PhoneNumberUtil.PhoneNumberType;
import com.google.i18n.phonenumbers.Phonenumber.PhoneNumber;
import com.google.i18n.phonenumbers.ServiceExamples;
import java.io.IOException;
import java.nio.file.Path;
import java.util.TreeSet;

/** Writes what the library makes of the example numbers and of random texts. */
final class Numbers {
  private static final PhoneNumberUtil UTIL = Texts.UTIL;

  /** The random texts rarely have so many zeros: only zeros, and more than the ten that the library writes. */
  private static final String[] ZEROS = {"0000000000", "00000000000", "00000000001", "000000000001", "0000000000000097"};

  static void writeExamples(Path file) throws IOException, NumberParseException {
    try (Lines lines = new Lines(file)) {
      for (String region : new TreeSet<>(UTIL.getSupportedRegions())) {
        for (PhoneNumberType type : PhoneNumberType.values()) {
          writeExample(lines, region, type, UTIL.getExampleNumberForType(region, type));
        }
        for (String zeros : ZEROS) {
          lines.add("zeros");
          writeText(lines, zeros, region, "US", "0");
        }
      }
      for (int code : new TreeSet<>(UTIL.getSupportedGlobalNetworkCallingCodes())) {
        for (PhoneNumberType type : UTIL.getSupportedTypesForNonGeoEntity(code)) {
          writeExample(lines, "001", type, ServiceExamples.example(UTIL, code, type));
        }
      }
    }
  }

  private static void writeExample(Lines lines, String region, PhoneNumberType type, PhoneNumber number)
      throws IOException {
    if (number == null) {
      return;
    }
    String text = region.equals("001")
        ? UTIL.format(number, PhoneNumberFormat.E164)
        : UTIL.getNationalSignificantNumber(number);
    lines.addName(type);
    writeText(lines, text, region, "US", UTIL.format(number, PhoneNumberFormat.NATIONAL));
  }

  static void writeRandom(Path file, long seed, int count) throws IOException {
    Texts texts = new Texts(seed);
    try (Lines lines = new Lines(file)) {
      for (int i = 0; i < count; i++) {
        PhoneNumber number = texts.example();
        String text = texts.changed(texts.written(number));
        lines.add("");
        writeText(lines, text, texts.region(number), texts.any(texts.regions), texts.changed(texts.written(number)));
      }
    }
  }

  /** Reads the text in a region, and writes the number in all its forms, some of them from another region. */
  private static void writeText(Lines lines, String text, String region, String from, String other)
      throws IOException {
    lines.add(text).add(region).add(from).add(other).addName(UTIL.isNumberMatch(text, other));
    PhoneNumber number;
    try {
      number = UTIL.parseAndKeepRawInput(text, region);
    } catch (NumberParseException e) {
      lines.addName(e.getErrorType()).end();
      return;
    }
    String home = UTIL.getRegionCodeForCountryCode(number.getCountryCode());
    lines.add("")
        .add(number.getCountryCode())
        .add(UTIL.getNationalSignificantNumber(number))
        .add(number.getExtension())
        .add(number.getPreferredDomesticCarrierCode())
        .addName(number.getCountryCodeSource())
        .addName(UTIL.isPossibleNumberWithReason(number))
        .addName(UTIL.isPossibleNumberForTypeWithReason(number, PhoneNumberType.MOBILE))
        .addName(UTIL.getNumberType(number))
        .add(UTIL.getRegionCodeForNumber(number))
        .add(UTIL.isValidNumberForRegion(number, region))
        .add(UTIL.isNumberGeographical(number))
        .add(UTIL.canBeInternationallyDialled(number))
        .add(UTIL.getLengthOfGeographicalAreaCode(number))
        // For a number such as 000 the library counts digits in the text that was typed. Pharo has no
        // destination code there: docs/testing.md lists this difference.
        .add(number.getNationalNumber() == 0 ? 0 : UTIL.getLengthOfNationalDestinationCode(number))
        .add(UTIL.format(number, PhoneNumberFormat.E164))
        .add(UTIL.format(number, PhoneNumberFormat.INTERNATIONAL))
        .add(UTIL.format(number, PhoneNumberFormat.NATIONAL))
        .add(UTIL.format(number, PhoneNumberFormat.RFC3966))
        .add(UTIL.formatOutOfCountryCallingNumber(number, from))
        .add(UTIL.formatOutOfCountryKeepingAlphaChars(number, from))
        .add(UTIL.formatInOriginalFormat(number, region))
        .add(UTIL.formatNumberForMobileDialing(number, from, true))
        .add(UTIL.formatNumberForMobileDialing(number, home, true))
        .add(UTIL.formatNationalNumberWithCarrierCode(number, "15"))
        .add(UTIL.formatNationalNumberWithPreferredCarrierCode(number, ""));
    PhoneNumber shorter = new PhoneNumber().mergeFrom(number);
    lines.add(UTIL.truncateTooLongNumber(shorter) ? UTIL.getNationalSignificantNumber(shorter) : "").end();
  }

  private Numbers() {}
}
