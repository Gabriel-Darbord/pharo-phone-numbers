import java.nio.file.Files;
import java.nio.file.Path;

/**
 * Writes what libphonenumber answers, for the tests of the package PhoneNumbers-Comparison.
 *
 * <p>Arguments: the folder to write to, the seed, and how many random texts to make.
 */
public final class Reference {
  public static void main(String[] args) throws Exception {
    Path folder = Files.createDirectories(Path.of(args[0]));
    long seed = Long.parseLong(args[1]);
    int count = Integer.parseInt(args[2]);
    Numbers.writeExamples(folder.resolve("examples.tsv"));
    Numbers.writeRandom(folder.resolve("random.tsv"), seed, count);
  }

  private Reference() {}
}
