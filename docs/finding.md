# Finding numbers in a text

```smalltalk
| text matches |
text := 'Call 01 23 45 67 89 or +1 201-555-0123, ext. 12, before 25/12/2026.'.
matches := PhoneNumber findAllIn: text region: 'FR'.
matches collect: [ :each | each contents ]. "#('01 23 45 67 89' '+1 201-555-0123, ext. 12')"
matches first number e164. "'+33123456789'"
text copyFrom: matches first start to: matches first stop. "'01 23 45 67 89'"
```

The region is the place where the text was written. With `nil`, only the numbers
that start with `+` are found.

Digits in a text can be a date, a price, a page or a card number. A
`PhoneNumberFinder` has a check that decides what counts as a phone number. From
the least strict to the most:

| Check | What it accepts |
| --- | --- |
| `acceptPossible` | Every number with a possible length. |
| `acceptValid` | The valid numbers, with their national prefix where people always write it. The finder starts with this one. |
| `acceptGrouped` | The same, when the spaces cut no group of digits. |
| `acceptExactlyGrouped` | The same, when the groups are those of a usual form of the number. |

```smalltalk
| finder |
finder := PhoneNumberFinder on: 'Order 01234 56789, call 01 23 45 67 89' region: 'FR'.
finder matches size. "2"
finder acceptExactlyGrouped.
finder matches size. "1"
```

`matchesDo:` gives each match as soon as it is found. `maximumTries:` limits the
time in a text full of digits that are no phone numbers: the finder gives up
after so many failures.
