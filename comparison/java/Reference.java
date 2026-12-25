import java.nio.file.Files;
import java.nio.file.Path;
import java.util.logging.LogManager;

/**
 * Writes what libphonenumber answers, for the tests of the package PhoneNumbers-Comparison.
 *
 * <p>Arguments: the folder to write to, the seed, and how many random texts to make.
 */
public final class Reference {
  public static void main(String[] args) throws Exception {
    // The library writes a warning for each region that does not exist.
    LogManager.getLogManager().reset();
    Path folder = Files.createDirectories(Path.of(args[0]));
    long seed = Long.parseLong(args[1]);
    int count = Integer.parseInt(args[2]);
    Numbers.writeExamples(folder.resolve("examples.tsv"));
    Numbers.writeRandom(folder.resolve("random.tsv"), seed, count);
    Typing.write(folder.resolve("typed.tsv"), seed, count / 100);
    LongTexts.write(folder.resolve("texts.tsv"), seed, count / 400);
    ShortNumbers.write(folder.resolve("short.tsv"), seed);
    Names.write(folder.resolve("names.tsv"), seed, count / 2);
  }

  private Reference() {}
}
