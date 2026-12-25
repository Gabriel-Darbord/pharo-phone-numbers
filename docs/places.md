# Places, carriers and time zones

Each of the three is a package of its own, with its data. Load the groups
`Places`, `Carriers` and `TimeZones`, or `All`.

The languages have the names of the data: `fr`, `zh`, or with a script and a
region, such as `zh-Hant-TW`. When the data has no name in a language, the
answer is the English name. For Chinese, Japanese and Korean it is nil,
because readers of these languages may not read the English one.

## Places

```smalltalk
| number |
number := PhoneNumber fromString: '02 12345678' region: 'IT'.
number place. "'Milan'"
number placeIn: 'it'. "'Milano'"
number placeIn: 'en' from: 'FR'. "'Italy'"
```

The place is where the number was given, and not where its owner is. A person
can move and keep a number, and a call can be sent elsewhere. A mobile number
rarely says more than its country. For some countries, such as France, the data
has no cities.

`placeIn:from:` takes the region of the reader. A reader of another country gets
the name of the country, because the name of a town says little from far away.

`PhonePlaces default languages` lists the languages.

### Names of the countries

The data has the names of the towns in several languages, but those of the
countries only in English. Give a block for the others. It takes a region and a
language, and answers a name, or nil to keep the English one:

```smalltalk
PhonePlaces default countryNames: [ :region :language |
	(region = 'IT' and: [ language = 'it' ]) ifTrue: [ 'Italia' ] ]
```

## Carriers

```smalltalk
| number |
number := PhoneNumber fromString: '06 12 34 56 78' region: 'FR'.
number carrier. "'SFR'"
number certainCarrier. "nil"
```

`carrier` is the one that first gave the number. In many countries people keep
their number when they change their carrier, and the data cannot know it.
`certainCarrier` answers nil in these countries. Only pagers and numbers that
can be mobile have a carrier. `carrierIn:` and `certainCarrierIn:` take a language.

## Time zones

```smalltalk
(PhoneNumber fromString: '02 12345678' region: 'IT') timeZones. "#('Europe/Rome')"
(PhoneNumber fromString: '+1 201 555 0123') timeZones. "#('America/New_York')"
```

The names are those of the time zone database. A number that belongs to no place
has all the zones of its country. A number of which nothing is known has none.
Ask before you call: it may be night there.
