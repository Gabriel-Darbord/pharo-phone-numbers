import java.io.BufferedWriter;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Locale;

/** Writes one record in each line, with tabs between the fields, in ASCII only. */
final class Lines implements AutoCloseable {
  private final BufferedWriter out;
  private final StringBuilder line = new StringBuilder();
  private boolean isEmpty = true;

  Lines(Path file) throws IOException {
    out = Files.newBufferedWriter(file, StandardCharsets.US_ASCII);
  }

  Lines add(Object value) {
    if (!isEmpty) {
      line.append('\t');
    }
    isEmpty = false;
    String text = value == null ? "" : value.toString();
    for (int i = 0; i < text.length(); i++) {
      char c = text.charAt(i);
      if (c == '\\' || c < ' ' || c > '~') {
        line.append(String.format("\\u%04X", (int) c));
      } else {
        line.append(c);
      }
    }
    return this;
  }

  /** Adds the name of a constant as the Pharo side writes it: TOO_SHORT is tooShort. */
  Lines addName(Enum<?> value) {
    if (value == null) {
      return add("");
    }
    String[] words = value.name().toLowerCase(Locale.ROOT).split("_");
    StringBuilder name = new StringBuilder(words[0]);
    for (int i = 1; i < words.length; i++) {
      name.append(Character.toUpperCase(words[i].charAt(0))).append(words[i].substring(1));
    }
    return add(name);
  }

  void end() throws IOException {
    out.append(line).append('\n');
    line.setLength(0);
    isEmpty = true;
  }

  @Override
  public void close() throws IOException {
    out.close();
  }
}
