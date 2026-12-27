import com.google.i18n.phonenumbers.AsYouTypeFormatter;
import com.google.i18n.phonenumbers.PhoneNumberUtil;
import com.google.i18n.phonenumbers.Phonenumber.PhoneNumber;
import java.io.IOException;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;

/** Writes what a field shows after each character of random texts, and where it puts its cursor back. */
final class Typing {
  /**
   * One record holds the region, the text and the place to remember, then the text to show and the
   * remembered position after each character.
   */
  static void write(Path file, long seed, int count) throws IOException {
    Texts texts = new Texts(seed);
    try (Lines lines = new Lines(file)) {
      for (int written = 0; written < count; ) {
        PhoneNumber number = texts.example();
        String text = texts.written(number);
        if (texts.random.nextInt(3) > 0) {
          text = PhoneNumberUtil.normalizeDiallableCharsOnly(text);
        }
        text = texts.changed(text);
        // The library loses a plus of the wide form. Here it is a plus like the other one.
        if (text.isEmpty() || text.startsWith("\uFF0B")) {
          continue;
        }
        String region = texts.region(number);
        int place = texts.random.nextInt(text.length());
        List<Object> steps = steps(text, region, place);
        lines.add(region).add(text).add(place + 1);
        for (Object step : steps) {
          lines.add(step);
        }
        lines.end();
        written++;
      }
    }
  }

  private static List<Object> steps(String text, String region, int place) {
    AsYouTypeFormatter formatter = Texts.UTIL.getAsYouTypeFormatter(region);
    List<Object> steps = new ArrayList<>();
    for (int i = 0; i < text.length(); i++) {
      char typed = text.charAt(i);
      steps.add(i == place ? formatter.inputDigitAndRememberPosition(typed) : formatter.inputDigit(typed));
      steps.add(formatter.getRememberedPosition());
    }
    return steps;
  }

  private Typing() {}
}
