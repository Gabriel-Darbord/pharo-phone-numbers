import com.google.i18n.phonenumbers.PhoneNumberMatch;
import com.google.i18n.phonenumbers.PhoneNumberUtil.Leniency;
import com.google.i18n.phonenumbers.PhoneNumberUtil.PhoneNumberFormat;
import com.google.i18n.phonenumbers.Phonenumber.PhoneNumber;
import java.io.IOException;
import java.nio.file.Path;

/** Writes the numbers that the library finds in random long texts. */
final class LongTexts {
  private static final String[] WORDS = {
    "call", "me", "at", "or", "fax", "Tel.:", "the", "room", "office", "24/7", "08/31/95", "2012-01-02 08:00",
    "2012-01-02", "12:30", "$1,250.00", "15%", "EUR 1 234 567", "\u20AC120", "192.168.10.12", "p. 211-227 (2003)",
    "ISBN 978-3-16-148410-0", "http://example.com/65025322", "no. 12345678901234567890", "extension", "mobile",
    "\u7535\u8BDD", "\u043D\u043E\u043C\u0435\u0440", "caf\u00E9", "1 2 3", "(see 4.2)", "v1.2.3", "x", "0", "and", "/", "-", "2/3/4"
  };
  private static final String[] SEPARATORS = {
    " ", " ", " ", " ", " ", " ", ", ", "; ", ". ", "\n", " / ", "/", " - ", "", "(", ") ", " : ", "a", "%", "  "
  };

  /** One record holds the region, how strict the search is and the text, then the place, the text and the number of each match. */
  static void write(Path file, long seed, int count) throws IOException {
    Texts texts = new Texts(seed);
    try (Lines lines = new Lines(file)) {
      for (int i = 0; i < count; i++) {
        PhoneNumber first = texts.example();
        String region = texts.region(first);
        String text = text(texts, first);
        for (Leniency leniency : Leniency.values()) {
          lines.add(region).addName(leniency).add(text);
          for (PhoneNumberMatch match : Texts.UTIL.findNumbers(text, region, leniency, Long.MAX_VALUE)) {
            lines
                .add(match.start())
                .add(match.rawString())
                .add(Texts.UTIL.format(match.number(), PhoneNumberFormat.E164));
          }
          lines.end();
        }
      }
    }
  }

  private static String text(Texts texts, PhoneNumber first) {
    StringBuilder text = new StringBuilder();
    for (int left = 20 + texts.random.nextInt(60); left > 0; left--) {
      if (texts.random.nextInt(4) == 0) {
        PhoneNumber number = texts.random.nextInt(3) == 0 ? texts.example() : first;
        String written = texts.written(number);
        text.append(texts.random.nextBoolean() ? written : texts.changed(written));
      } else {
        text.append(texts.any(WORDS));
      }
      text.append(texts.any(SEPARATORS));
    }
    return text.toString();
  }

  private LongTexts() {}
}
