# Using phone numbers

## Read

```smalltalk
PhoneNumber fromString: '06 12 34 56 78' region: 'FR'. "PhoneNumber(+33 6 12 34 56 78)"
PhoneNumber fromString: '+33 6 12 34 56 78'. "PhoneNumber(+33 6 12 34 56 78)"
```

The region is two capital letters of ISO 3166, such as `FR`. It says where the
text was typed, and not where the number is from: `0033612345678` typed in
France and `011 33 6 12 34 56 78` typed in the United States are the same
number.

All of these can be read:

| Text | Region | E.164 |
| --- | --- | --- |
| `+33 (0)6 12 34 56 78` | none | `+33612345678` |
| `0033612345678` | `FR` | `+33612345678` |
| `011 33 6 12 34 56 78` | `US` | `+33612345678` |
| `1 800-FLOWERS` | `US` | `+18003569377` |
| `tel:02-1234-5678;phone-context=+39` | none | `+390212345678` |
| `02 1234 5678 ext. 12` | `IT` | `+390212345678` |

Digits of other scripts, such as the Arabic ones, are digits too.

The zero at the start of an Italian number belongs to the number, and the zero
at the start of a French one does not. `nationalNumber` is a string for this
reason:

```smalltalk
(PhoneNumber fromString: '02 1234 5678' region: 'IT') nationalNumber. "'0212345678'"
(PhoneNumber fromString: '06 12 34 56 78' region: 'FR') nationalNumber. "'612345678'"
```

A number remembers its extension and the text that was typed:

```smalltalk
(PhoneNumber fromString: '02 1234 5678 ext. 12' region: 'IT') extension. "'12'"
(PhoneNumber fromString: '02 1234 5678 ext. 12' region: 'IT') text. "'02 1234 5678 ext. 12'"
```

### When a text cannot be read

`fromString:region:` signals a `PhoneNumberError`. Its `reason` is one of these:

| Reason | Meaning |
| --- | --- |
| `#notANumber` | The text does not look like a phone number. |
| `#invalidCountryCode` | The country code does not exist, or there is none and the region is not known. |
| `#tooShortAfterPrefix` | Nearly nothing comes after the international prefix. |
| `#tooShort` | The number has less than two digits. |
| `#tooLong` | The text or the number is too long. |

```smalltalk
PhoneNumber fromString: '06 12 34 56 78' region: nil ifUnreadable: [ :error | error reason ]. "#invalidCountryCode"
```

A text of more than 250 characters is refused before anything is searched in
it. For a shorter text, no pattern takes exponential time: the library has its
own patterns, that never try the same thing twice at the same place.

A text that can be read is not always a number that exists. That is the next
question.

## Judge

```smalltalk
| number |
number := PhoneNumber fromString: '06 12 34 56' region: 'FR'.
number isValid. "false"
number validity. "#tooShort"
```

`validity` answers `#valid`, or the reason why the number is not valid:

| Reason | Meaning |
| --- | --- |
| `#tooShort`, `#tooLong` | No number of the country has so few, or so many digits. |
| `#invalidLength` | The country has shorter and longer numbers, but none with this length. |
| `#possibleLocalOnly` | The area code is missing: the number works only inside its area. |
| `#invalidCountryCode` | No country has this code. |
| `#unknownRange` | The length is right, but the country gives no numbers that start like this. |

### What "valid" says and does not say

- **Possible** (`isPossible`) looks only at how many digits there are. It is
  fast, and it stays true when a country opens new ranges of numbers.
- **Valid** (`isValid`) also looks at the digits. It says that the country gives
  numbers like this one to people, according to the data of this version.

A valid number may belong to nobody. Only a call or a message can tell. A number
that is not valid may exist, when a country has opened a range after the date of
the data. A form that must never refuse a real number can ask `isPossible`, and
show only a warning when `isValid` is false.

### Type and region

```smalltalk
(PhoneNumber fromString: '+33 800 123 456') type. "#tollFree"
(PhoneNumber fromString: '+1 201 555 0123') type. "#fixedLineOrMobile"
(PhoneNumber fromString: '+44 1481 256789') region. "'GG'"
(PhoneNumber fromString: '+1 204 234 5678') region. "'CA'"
```

The types are `#fixedLine`, `#mobile`, `#fixedLineOrMobile`, `#tollFree`,
`#premiumRate`, `#sharedCost`, `#voip`, `#personalNumber`, `#pager`, `#uan` (one
number for all the offices of a company), `#voicemail` and `#unknown`. In some
countries, such as the United States, the digits do not say whether a phone is
mobile: the type is then `#fixedLineOrMobile`.

Several regions can share a country code: `+1` is the United States, Canada and
others, and `+44` is the United Kingdom, Guernsey, Jersey and the Isle of Man.
There, some regions are known by their first digits alone. So a number that is
not valid can have a region too. In the other regions only a valid number has
one. The services of the whole world, such as `+800`, have the region `001`.

```smalltalk
| number |
number := PhoneNumber fromString: '+1 242 123 4567'.
number region. "'BS'"
number isValid. "false"
```

`isValidForRegion:` asks for one region only. `isPossibleAs:` asks for one type:

```smalltalk
(PhoneNumber fromString: '+44 1481 256789') isValidForRegion: 'GB'. "false"
(PhoneNumber fromString: '+33 6 12 34 56 78') isPossibleAs: #mobile. "true"
```

## Compare

A phone number is an object with equality. Two numbers are equal when their
country code, their national number and their extension are the same. The way in
which they were typed does not count, so a set or a dictionary works:

```smalltalk
(#( '06 12 34 56 78' '+33 (0)6 12 34 56 78' '0033612345678' )
	collect: [ :each | PhoneNumber fromString: each region: 'FR' ] as: Set) size. "1"
```

Two texts without a region can still be the same number, more or less surely:

```smalltalk
PhoneNumber compare: '+33612345678' with: '+33 (0)6 12 34 56 78'. "#exact"
PhoneNumber compare: '06 12 34 56 78' with: '+33 6 12 34 56 78'. "#nationalNumber"
PhoneNumber compare: '12 34 56 78' with: '+33 6 12 34 56 78'. "#ending"
PhoneNumber compare: '+33612345678' with: '+33612345679'. "#different"
PhoneNumber compare: 'call me' with: '+33612345678'. "#notANumber"
```

`#nationalNumber` means that one text has no country code and the rest is the
same. `#ending` means that one number is the end of the other.

## Write

```smalltalk
| number |
number := PhoneNumber fromString: '06.12.34.56.78' region: 'FR'.
number e164. "'+33612345678'"
number international. "'+33 6 12 34 56 78'"
number national. "'06 12 34 56 78'"
number rfc3966. "'tel:+33-6-12-34-56-78'"
number dialledFrom: 'US'. "'011 33 6 12 34 56 78'"
number asTypedIn: 'FR'. "'06 12 34 56 78'"
```

- `e164` is the form to store. It has no extension.
- `international` is for readers of all countries, and `national` for those of
  the same country.
- `rfc3966` is the address of a link in a page.
- `dialledFrom:` is what one dials on a fixed line of another region.
  `dialledFromMobileIn:` is the same for a mobile phone, and is empty when the
  number cannot be reached from there.
- `asTypedIn:` keeps the kind of form that the person used, national or
  international, and writes it with the usual spaces.
- `dialledWithLettersFrom:` keeps the letters.

```smalltalk
(PhoneNumber fromString: '1 800-FLOWERS' region: 'US') dialledWithLettersFrom: 'FR'. "'00 1 800-FLOWERS'"
```

In some countries one dials the code of a carrier before the number:

```smalltalk
(PhoneNumber fromString: '11 96123 4567' region: 'BR') nationalWithCarrierCode: '15'. "'0 15 (11) 96123-4567'"
```

`nationalWith:` and `internationalWith:` take formats of your own, a collection
of `PhoneFormat`.

## Store

Store the E.164 form, and the extension beside it. Read it again without a
region:

```smalltalk
PhoneNumber fromString: '+33612345678'. "PhoneNumber(+33 6 12 34 56 78)"
```

A database that already has the parts can give them. Nothing is checked then:

```smalltalk
PhoneNumber countryCode: 33 nationalNumber: '612345678'. "PhoneNumber(+33 6 12 34 56 78)"
```

## Numbers to show as examples

The data has example numbers for each region and each type. Use them in a
documentation, in a test, or as a hint in a form, in place of the number of a
person:

```smalltalk
PhoneNumberPlan default exampleFor: 'FR' type: #mobile. "PhoneNumber(+33 6 12 34 56 78)"
```

`PhoneNumberPlan default` knows the rest of the rules: `regions`,
`countryCodes`, `regionsForCountryCode:` and `territoryAt:`.

```smalltalk
PhoneNumberPlan default regionsForCountryCode: 44. "#('GB' 'GG' 'IM' 'JE')"
(PhoneNumberPlan default territoryAt: 'FR') nationalPrefix. "'0'"
```
