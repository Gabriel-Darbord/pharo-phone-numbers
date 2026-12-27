# Tests

There are three kinds of tests, and CI runs them all:

| What | Where | Pharo |
| --- | --- | --- |
| The tests of libphonenumber, written again in Pharo, and the tests of this library | `PhoneNumbers-Tests` | 13, 14, 15 |
| The example number of each territory and each type, compared with the Java library, and the planted faults | `PhoneExampleComparisonTest` | 13, 14, 15 |
| Random texts, compared with the Java library | `PhoneRandomComparisonTest` | 14 |

The examples of the README and of these pages run too, in
`PhoneDocumentationTest`. An example that says no result is only compiled, and
its messages to classes are checked. It needs the folder of the repository in the
environment variable `PHONE_NUMBERS_REPOSITORY`, and is skipped without it.

Pharo 15 is in development. Its jobs are in another workflow, `Optional CI`, and
their failure does not stop a merge.

All numbers in the tests come from the examples and the tests of libphonenumber,
or are made from them. None is the number of a person that we know.

## The comparison with Java

The Java library answers first, and its answers are written to files. Then Pharo
reads the same texts:

```sh
comparison/references.sh /tmp/references
```

```smalltalk
OSEnvironment current at: 'PHONE_NUMBERS_COMPARISON' put: '/tmp/references'.
PhoneExampleComparisonTest suite run.
PhoneRandomComparisonTest suite run.
```

The script needs Java 17 and the network: it takes the library from Maven
Central, and checks it with the checksums of `comparison/jars.sha256`. The files
are not in the repository. Without them these tests are skipped. Load the group
`Comparison` to have the tests.

| File | What it holds |
| --- | --- |
| `examples.tsv` | The example number of each territory and type, also of the services of the whole world, and numbers with many zeros in each region. |
| `random.tsv` | 200,000 random texts. |
| `typed.tsv` | 2,000 random texts, typed one character after the other, with a cursor. |
| `texts.tsv` | 500 long texts with numbers in them, searched with each of the four checks. |
| `short.tsv` | The short numbers of all regions, and numbers near them. |
| `names.tsv` | The place, the carrier and the time zones of 100,000 numbers, in several languages. |

A random text is a valid number with some changes: digits, signs, prefixes,
letters, extensions, or another region. For each text the two libraries must
give the same error, or the same number with the same type, region, reason, and
the same text in each form.

The seed is the second argument of the script, and the number of random texts is
the third. The same seed gives the same files. Try another one after a change:

```sh
comparison/references.sh /tmp/references 7 1000000
```

### Planted faults

A comparison that finds nothing must be able to find something.
`PhoneExampleComparisonTest` makes a plan with one fault, and checks that the
comparison sees it: a lost Italian zero, the old length of the numbers of Ivory
Coast, and a wrong region for `+1` and for `+44`.

### Where the two differ on purpose

- **Positions in a text** start at 1 here and at 0 in Java.
- **Names of countries.** Java takes them from its own library, and not from the
  data. The comparison gives Java a name such as `country FR` for each.
- **Names of carriers.** The Java build leaves out a Chinese or Korean name that
  is the same as the English one, and then finds no name. Here the name is
  found: `KT` in Korean.
- **Numbers of `+1` with less than ten digits.** Java looks for their place in
  the file of another area. They are not compared.
- **Hebrew.** The code of this language depends on the version of Java, so it is
  not compared.
- **Digits outside the first plane of Unicode**, such as the mathematical ones,
  are digits here. Java drops them.
- **Numbers of only zeros**, such as `000000`, have no destination code here.
  Java counts the groups of digits in the text that was typed. The reference
  file says 0 for them, and not what Java answers.
- **More than ten zeros at the start.** Both libraries write only ten of them.
  Java still remembers how many were typed, so it says that a number with ten
  zeros and one with eleven are not exactly the same. Here they are equal.
- **An address with its parts in the wrong order**, such as
  `;phone-context=+33;tel:612345678`, is not a number here. Java fails on it
  with an error that is not one of its own.
- **A wide plus** (`U+FF0B`) while one types is a plus here. Java loses it.

Some answers look strange, and are the same in both libraries. In
`dialledWithLettersFrom:`, the digits of an extension stay in the script in
which they were typed.

## The tests of libphonenumber

The tests come from the Java tests of libphonenumber 9.0.46, commit
`15ae408750dccae67aad8a4ecae13a014da7d3d2`. A test keeps its Java name, without
the underscores, so that one can find it there.

| Java class | Pharo class |
| --- | --- |
| `PhoneNumberUtilTest` | `PhoneRulesTest`, `PhoneNumberReadingTest`, `PhoneNumberJudgingTest`, `PhoneNumberComparingTest`, `PhoneNumberWritingTest` |
| `ExampleNumbersTest` | `PhoneExampleNumbersTest` |
| `AsYouTypeFormatterTest` | `PhoneNumberTypingTest` |
| `PhoneNumberMatcherTest`, `PhoneNumberMatchTest` | `PhoneNumberFindingTest` |
| `ShortNumberInfoTest` | `PhoneShortNumberTest` |
| `GeoEntityUtilityTest` | `PhoneRulesTest` |
| `PhoneNumberOfflineGeocoderTest` | `PhonePlacesTest` |
| `PhoneNumberToCarrierMapperTest` | `PhoneCarriersTest` |
| `PhoneNumberToTimeZonesMapperTest`, `PrefixTimeZonesMapTest` | `PhoneTimeZonesTest` |
| `PhonePrefixMapTest`, `PrefixFileReaderTest`, `MappingFileProviderTest` | `PhonePrefixMapTest`, `PhonePlacesTest` |

### Under another name

These cases run, inside another test:

| Java test | Where |
| --- | --- |
| `PhoneNumberUtilTest`: `testIsPossibleNumberForType_LocalOnly`, `…_DataMissingForSizeReasons`, `…_NumberTypeNotSupportedForRegion`, `testIsPossibleNumberForTypeWithReason_DifferentTypeLengths` | The tests `testIsPossibleNumberForTypeWithReason…` and `testIsPossibleNumberForTypeDifferentTypeLengths`. Each case asks both questions. |
| `PhoneNumberUtilTest`: `testGetCountryMobileToken` | The mobile numbers of Argentina in `PhonePlacesTest`. |
| `PrefixTimeZonesMapTest`: the five `testLookupTimeZones…` | `testLookupTimeZonesForNumberUS` |
| `PhonenumberTest`: `testEqualSimpleNumber`, `testNonEqualWithItalianLeadingZeroSetToTrue`, `testEqualWithCountryCodeSourceSet` | `PhoneNumberTest`: `testLeadingZeroMakesAnotherNumber`, `testWhatWasTypedDoesNotCount` |

### Left out

These are about Java, or about how the Java library is made inside:

| Java test | Why |
| --- | --- |
| `PhonenumberTest`: `testEqualWithItalianLeadingZeroSetToDefault`, `testNonEqualWithPreferredDomesticCarrierCodeSetToDefault`, `testEqualWithPreferredDomesticCarrierCodeSetToDefault` | A field of the Java class that is set to its default value. There is no such field here. |
| `PhonenumberTest`: `testNonEqualWithDifferingRawInput` | Decided otherwise: here two numbers are equal although they were typed in two ways. |
| `PhoneNumberUtilTest`: `testIsNumberMatchAcceptsProtoDefaultsAsMatch`, `testIsNumberMatchMatchesDiffLeadingZerosIfItalianLeadingZeroFalse` | Java counts the leading zeros in a field beside the number. Here they are in the national number. |
| `ShortNumberInfoTest`: `testOutOfRangeNumberOfLeadingZeros` | The same field, with a count that is negative or very large. The limit of ten zeros has its own test here, `testManyLeadingZeros` of `PhoneNumberTest`. |
| `PhoneNumberUtilTest`: `testGetMetadataForRegionForMissingMetadata`, `testGetMetadataForNonGeographicalRegionForMissingMetadata` | A file of the Java library is missing. Here the data is in methods. |
| `PhoneNumberUtilTest`: `testGetMetadataForNonGeographicalRegionForGeoRegion_shouldBeNull` | Java has one method for regions and another one for the services of the world. Here `territoryForCountryCode:` answers for both. |
| `PhoneNumberMatcherTest`: `testRemovalNotSupported` | The Java iterator. The parts of three other tests about `hasNext()` and `next()` are left out too. |
| `PhoneNumberMatchTest`: `testIllegalArguments` | Null and negative arguments of a Java constructor. |
| `PhonePrefixMapTest`: `testGetSmallerMapStorageChoosesDefaultImpl`, `testGetSmallerMapStorageChoosesFlyweightImpl` | The choice between two Java classes. |
| `testReadWriteExternal…` of `PhonePrefixMapTest`, `PrefixTimeZonesMapTest` and `MappingFileProviderTest`, and all of `FlyweightMapStorageTest` | The binary files of the Java library. |
| `MetadataParserTest`, `MapBackedMetadataContainerTest`, `CompositeMetadataContainerTest`, `BlockingMetadataBootstrappingGuardTest`, `SingleFileModeFileNameProviderTest`, `MultiFileModeFileNameProviderTest` | How Java finds its files, reads them once, and keeps them. |
| `RegexCacheTest`, `MatcherTest` | How Java keeps and calls its regular expressions. The patterns here have their own tests, `PhonePatternTest`. |

The tests of the demonstration program of libphonenumber are not about phone
numbers, and are not counted here.

## What was read in the Java source

This library was written from the documentation of libphonenumber, its data and
its tests. The Java source was read for what these do not say, and nothing of it
was translated line by line:

- **Reading.** What is taken away first, the texts that count as an extension,
  the largest sizes, and when a country code without a plus is accepted.
- **Judging.** The order in which the types are tried, and the countries whose
  rules are not in the data.
- **Writing.** The exceptions for calls from a mobile phone in some countries,
  and when a national prefix is written in the form that was typed.
- **Typing.** When a format is chosen or left, and where a space stands after a
  prefix.
- **Finding.** What a candidate looks like, the signs that make it a date, a page
  or a price, and the order in which it is cut into parts.
- **Short numbers.** Which cost wins when several regions share a number.
- **Places, carriers and time zones.** What is answered when a name is missing
  in a language.
- **The data.** What the Java build leaves out or fills in when it reads the XML
  files.
