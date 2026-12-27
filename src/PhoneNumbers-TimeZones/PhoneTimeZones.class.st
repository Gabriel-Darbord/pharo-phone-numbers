"
I say in which time zones a number can be, with the names of the time zone database such as `Europe/Paris`.

The first digits decide. A number that belongs to no place, such as that of a mobile in most countries, has all the zones of its country.

```smalltalk
(PhoneNumber fromString: '01 23 45 67 89' region: 'FR') timeZones ""#( 'Europe/Paris' )""
```
"
Class {
	#name : 'PhoneTimeZones',
	#superclass : 'PhoneLookup',
	#category : 'PhoneNumbers-TimeZones-TimeZones',
	#package : 'PhoneNumbers-TimeZones',
	#tag : 'TimeZones'
}

{ #category : 'accessing' }
PhoneTimeZones class >> dataClass [

	^ PhoneTimeZoneData
]

{ #category : 'accessing' }
PhoneTimeZones >> zonesIn: aStringOrNil [

	^ aStringOrNil ifNil: [ #(  ) ] ifNotNil: [ :names | (names splitOn: $&) asArray ]
]

{ #category : 'accessing' }
PhoneTimeZones >> zonesOf: aNumber [
	"Answer the names of the time zones. Answer an empty array when nothing is known, and for a number that is not valid."

	aNumber isValid ifFalse: [ ^ #(  ) ].
	^ aNumber isGeographical
		  ifTrue: [ self zonesOfPlaceOf: aNumber ]
		  ifFalse: [ self zonesOfCountryCode: aNumber countryCode ]
]

{ #category : 'accessing' }
PhoneTimeZones >> zonesOfCountryCode: anInteger [
	"Answer all the zones of the countries with this country code."

	^ self zonesIn: ((data at: anInteger printString) ifNotNil: [ :map | map at: anInteger printString ])
]

{ #category : 'accessing' }
PhoneTimeZones >> zonesOfPlaceOf: aNumber [
	"Answer the zones that the first digits tell. I do not check that the number is valid."

	^ self zonesIn: (data valueFor: aNumber)
]
