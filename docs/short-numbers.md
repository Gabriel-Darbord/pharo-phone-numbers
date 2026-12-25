# Short numbers

Numbers such as 112 work only inside one country, and the usual rules do not
know them. Ask a `PhoneShortNumber`, with the region where one dials it:

```smalltalk
(PhoneShortNumber fromString: '112' region: 'FR') isEmergency. "true"
(PhoneShortNumber fromString: '112' region: 'FR') cost. "#tollFree"
(PhoneShortNumber fromString: '911' region: 'FR') isValid. "false"
```

- `isPossible` looks only at how many digits there are, and `isValid` also at
  the digits.
- `cost` is the kind of price: `#tollFree`, `#standardRate`, `#premiumRate` or
  `#unknown`. A carrier can ask another price.
- `isEmergency` says that this is exactly an emergency number.
  `connectsToEmergency` says that dialling it calls an emergency service: in
  many regions more digits after the number change nothing.
- `isCarrierSpecific` says that the number works only with some carriers.
- `isSmsService` says that the number is there for messages.

**Do not use this to decide whether a phone may call an emergency service.** The
data can be old, and some networks have other numbers. Let the phone call.

When only the country code is known, a `PhoneNumber` answers for all the regions
of this code. `shortNumberCost` is then the worst price of them:

```smalltalk
(PhoneNumber countryCode: 33 nationalNumber: '112') isValidShortNumber. "true"
(PhoneNumber countryCode: 33 nationalNumber: '112') shortNumberCost. "#tollFree"
```
