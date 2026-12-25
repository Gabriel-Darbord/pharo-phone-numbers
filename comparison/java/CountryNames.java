import java.util.Arrays;
import java.util.Locale;
import java.util.spi.LocaleNameProvider;
import java.util.stream.Stream;

/**
 * Gives each country a name such as "country FR". The library takes the names of the countries from
 * Java and not from its data, so they are not compared. Java finds this class through the folder
 * META-INF, when it starts with {@code -Djava.locale.providers=SPI,CLDR}.
 */
public final class CountryNames extends LocaleNameProvider {
  @Override
  public String getDisplayCountry(String countryCode, Locale locale) {
    return "country " + countryCode;
  }

  @Override
  public String getDisplayLanguage(String languageCode, Locale locale) {
    return null;
  }

  @Override
  public String getDisplayVariant(String variant, Locale locale) {
    return null;
  }

  @Override
  public Locale[] getAvailableLocales() {
    // Java adds the script to a Chinese locale before it looks for names.
    return Stream.concat(
            Arrays.stream(Names.LANGUAGES),
            Stream.of("zh-Hans-CN", "zh-Hant-TW", "zh-Hant-HK", "zh-Hant-MO"))
        .map(Locale::forLanguageTag)
        .toArray(Locale[]::new);
  }
}
