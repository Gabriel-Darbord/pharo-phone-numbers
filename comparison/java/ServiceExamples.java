package com.google.i18n.phonenumbers;

import com.google.i18n.phonenumbers.PhoneNumberUtil.PhoneNumberType;
import com.google.i18n.phonenumbers.Phonenumber.PhoneNumber;

/**
 * Finds the example of each type for a service of the whole world, such as +882. The library has no
 * public method for it: getExampleNumberForNonGeoEntity answers one example for all types. This class
 * is in the package of the library to ask its rules.
 */
public final class ServiceExamples {
  /** Answers the example number of this type, or null when the data has none. */
  public static PhoneNumber example(PhoneNumberUtil util, int countryCode, PhoneNumberType type)
      throws NumberParseException {
    String national =
        util.getNumberDescByType(util.getMetadataForNonGeographicalRegion(countryCode), type).getExampleNumber();
    return national.isEmpty() ? null : util.parse("+" + countryCode + national, null);
  }

  private ServiceExamples() {}
}
