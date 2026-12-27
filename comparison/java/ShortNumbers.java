import com.google.i18n.phonenumbers.NumberParseException;
import com.google.i18n.phonenumbers.ShortNumberInfo;
import com.google.i18n.phonenumbers.Phonenumber.PhoneNumber;
import java.io.IOException;
import java.nio.file.Path;

/** Writes what the library says of every number of one to three digits, in every region, and of some longer ones. */
final class ShortNumbers {
  private static final ShortNumberInfo SHORT = ShortNumberInfo.getInstance();

  /** Leaves out the numbers of which there is nothing to say. */
  static void write(Path file, long seed) throws IOException {
    Texts texts = new Texts(seed);
    try (Lines lines = new Lines(file)) {
      for (String region : texts.regions) {
        for (int size = 1; size <= 3; size++) {
          for (int value = 0; value < Math.pow(10, size); value++) {
            write(lines, String.format("%0" + size + "d", value), region);
          }
        }
        for (int i = 0; i < 300; i++) {
          StringBuilder digits = new StringBuilder();
          for (int left = 4 + texts.random.nextInt(5); left > 0; left--) {
            digits.append(texts.random.nextInt(10));
          }
          write(lines, digits.toString(), region);
        }
        for (String text : new String[] {"+112", "\uFF19\uFF11\uFF11", "9-1-1", "112;ext=3", "1 1 2", "tel:112", "112#", "*112", "11", ""}) {
          write(lines, text, region);
        }
      }
    }
  }

  private static void write(Lines lines, String text, String region) throws IOException {
    boolean isEmergency = SHORT.isEmergencyNumber(text, region);
    boolean connects = SHORT.connectsToEmergencyNumber(text, region);
    PhoneNumber number;
    try {
      number = Texts.UTIL.parse(text, region);
    } catch (NumberParseException e) {
      if (isEmergency || connects) {
        lines.add(text).add(region).add(isEmergency).add(connects).end();
      }
      return;
    }
    if (!SHORT.isPossibleShortNumber(number) && !isEmergency && !connects) {
      return;
    }
    lines
        .add(text)
        .add(region)
        .add(isEmergency)
        .add(connects)
        .add(SHORT.isPossibleShortNumberForRegion(number, region))
        .add(SHORT.isPossibleShortNumber(number))
        .add(SHORT.isValidShortNumberForRegion(number, region))
        .add(SHORT.isValidShortNumber(number))
        .addName(SHORT.getExpectedCostForRegion(number, region))
        .addName(SHORT.getExpectedCost(number))
        .add(SHORT.isCarrierSpecific(number))
        .add(SHORT.isCarrierSpecificForRegion(number, region))
        .add(SHORT.isSmsServiceForRegion(number, region))
        .end();
  }

  private ShortNumbers() {}
}
