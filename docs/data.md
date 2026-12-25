# The data

## Where it comes from

The data is that of [libphonenumber](https://github.com/google/libphonenumber).
The method `version` of each data class names the release:

```smalltalk
PhoneTerritoryData version. "'9.0.46'"
```

| Class | Package | File or folder of `resources` |
| --- | --- | --- |
| `PhoneTerritoryData` | `PhoneNumbers` | `PhoneNumberMetadata.xml` |
| `PhoneShortNumberData` | `PhoneNumbers` | `ShortNumberMetadata.xml` |
| `PhoneAlternateFormatData` | `PhoneNumbers` | `PhoneNumberAlternateFormats.xml` |
| `PhonePlaceData` | `PhoneNumbers-Places` | `geocoding` |
| `PhoneCarrierData` | `PhoneNumbers-Carriers` | `carrier` |
| `PhoneTimeZoneData` | `PhoneNumbers-TimeZones` | `timezones` |

The classes of `PhoneNumbers-Tests` whose name ends with `TestData` hold the
data of the tests of libphonenumber.

This data is Copyright (C) The Libphonenumber Authors, under the
[Apache License 2.0](../LICENSE-libphonenumber), and not under the licence of
the code. [NOTICE](../NOTICE) says what was changed.

## Update it

One command takes the data of another release. Give it the version:

```sh
scripts/update-data.sh 9.0.46
```

It downloads the release and a new Pharo image, and writes the data classes in
`src/`. Then:

1. Read the difference with git. Each territory is a method of its own, so the
   difference shows which countries changed.
2. Put the versions of the Java library in
   [`comparison/jars.sha256`](../comparison/jars.sha256), with their checksums.
   The four libraries have version numbers of their own: the release notes of
   libphonenumber and Maven Central have them.
3. Push. CI runs the tests and compares the answers with those of the Java
   library of that version. It also runs the command again, and fails when the
   data in the repository is not what the generator writes.
4. Change the version in the README and in the changelog.

An image that has the old data forgets what it has read when Metacello loads the
new one.

To work in an image, load the group `Generator` and give the folder of a release
to `PhoneDataGenerator`:

```smalltalk
PhoneDataGenerator new
	updateFrom: '/path/to/libphonenumber/resources' asFileReference
	version: '9.0.46'
	into: '/path/to/this/repository/src' asFileReference
```

## Its form

Each territory is the text of one method, with one fact in each line:

```smalltalk
PhoneTerritoryData new textAt: 'CI'
```

A text is read when a program first asks for its territory, and what was read is
kept. Loading the package reads nothing. The generator does what the build of
libphonenumber does: it leaves out what a territory takes from its parent or
what is the same in all its types.

The names of the places and of the carriers are many and look alike. The names
in one language for one country code are one text. In it, the prefixes are
sorted and each says only how far it is from the one before. The texts are
compressed. They are also read when a program first asks for them.

To forget what was read:

```smalltalk
PhoneNumberPlan reset.
PhoneLookup reset
```

`Smalltalk cleanUp` does it too.

## Its size in memory

| Data | As loaded | When all of it was read |
| --- | --- | --- |
| Territories, short numbers and other formats | 0.4 MB | 1.4 MB |
| Places | 1.2 MB | depends on the languages and countries that were asked |
| Carriers | 0.1 MB | the same |
| Time zones | 0.03 MB | the same |

A program that knows the numbers of a few countries keeps only the rules of
these. This gives the first column again, in bytes, for one class:

```smalltalk
PhonePlaceData methods inject: 0 into: [ :sum :method |
	(method literals select: [ :each | each isString ]) inject: sum + method sizeInMemory into: [ :subtotal :each |
		subtotal + each sizeInMemory ] ]
```

## What the data does not say

A few rules are in the code of libphonenumber and not in its data. Here they are
in `PhoneNumberPlan` and `PhoneShortNumber`, each in a method of its own:

- the countries where a mobile number has an area code
  (`hasGeographicalMobiles:`);
- the digit 9 before the area code of the mobiles of Argentina
  (`mobileTokenFor:`);
- the countries where more digits after an emergency number make it another
  number (`regionsWithExactEmergencyNumbers`).

Look at them when you change the version of the data.
