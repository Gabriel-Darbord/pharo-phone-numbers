# Phone Numbers

[![Pharo](https://img.shields.io/badge/Pharo-13--15-%23aac9ff.svg)](https://github.com/pharo-project/Pharo)
[![CI](https://github.com/Gabriel-Darbord/pharo-phone-numbers/actions/workflows/ci.yml/badge.svg?branch=main&event=push)](https://github.com/Gabriel-Darbord/pharo-phone-numbers/actions/workflows/ci.yml?query=branch%3Amain+event%3Apush)

A person types `06 12 34 56 78`, `+33 (0)6 12 34 56 78` or `0033612345678`.
All three are one French mobile number. This library reads what people type,
says whether the number can exist, and writes it as people read it or as a
database stores it.

It knows the numbers of every country. The rules come from the data of
[libphonenumber](https://github.com/google/libphonenumber) 9.0.46, and the
answers are [compared with those of its Java library](docs/testing.md). It is
written in Pharo only, and needs no other project, no network and no data file.

## Example

```smalltalk
| number |
number := PhoneNumber fromString: '06 12 34 56 78' region: 'FR'.
number = (PhoneNumber fromString: '+33 (0)6 12 34 56 78'). "true"
number isValid. "true"
number type. "#mobile"
number region. "'FR'"
number e164. "'+33612345678'"
number national. "'06 12 34 56 78'"
number international. "'+33 6 12 34 56 78'"
```

A text that is not a phone number is an error that says why:

```smalltalk
PhoneNumber
	fromString: 'call me'
	region: 'FR'
	ifUnreadable: [ :error | error reason ]. "#notANumber"
```

The region is the place where the person typed the number, as two capital
letters. Only a number that starts with `+` can be read without it.

## Load

```smalltalk
Metacello new
	baseline: 'PhoneNumbers';
	repository: 'github://Gabriel-Darbord/pharo-phone-numbers:main/src';
	load
```

That loads the group `Core`: it reads, judges and writes numbers, finds them in
texts, and knows short numbers such as 112. The other groups are optional,
because their data is large or because they need more of Pharo. Give their names
to `load:` in place of `load`:

- `Places`: the city, the area or the country of a number
- `Carriers`: the carrier that first gave a mobile number
- `TimeZones`: the time zones where a number can be
- `Spec`: a field for a form, that formats the number while a person types it
- `All`: all of these

## What it does not cover

- It does not say that somebody has the number. "Valid" means that the country
  gives numbers like this one to people: see
  [what "valid" says](docs/usage.md#what-valid-says-and-does-not-say).
- It does not call a service, so it does not know the carrier that a person has
  today, or whether a phone is on.
- It does not guess the country. A program says where the text was typed.
- It must not decide whether a phone may call an emergency service. The data can
  be old. Let the phone call.
- It gives the names of the countries in English only. A program can give
  [the others](docs/places.md#names-of-the-countries).

## Documentation

- [Using phone numbers](docs/usage.md): reading, judging, comparing, writing,
  storing
- [While a person types](docs/typing.md): the field for a form, and the
  formatter behind it
- [Finding numbers in a text](docs/finding.md)
- [Short numbers](docs/short-numbers.md): 112 and others, with their cost
- [Places, carriers and time zones](docs/places.md)
- [The data](docs/data.md): where it comes from, how to update it, its size in
  memory
- [Tests](docs/testing.md): the tests of libphonenumber, and the comparison with
  the Java library
- [Changelog](CHANGELOG.md)

## What comes from libphonenumber

No line of the Java source is translated. This library was written from the
documentation, the data and the tests of libphonenumber. Some answers are in
none of these, and for them the Java source was read. The page
[Tests](docs/testing.md#what-was-read-in-the-java-source) has the list.

## Licence

The code is under the [MIT licence](LICENSE).

The data is not. The classes whose name ends with `Data` hold the rules of
libphonenumber, and some tests are made from its tests. They are Copyright (C)
The Libphonenumber Authors, under the
[Apache License 2.0](LICENSE-libphonenumber). [NOTICE](NOTICE) says which files
these are, and what was changed. A program that is distributed with this library
has to keep both files.
