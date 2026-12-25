"
I say to which place a number belongs: a city, an area, or at least a country.

The place comes from the first digits. It is where the number was given, and not where its owner is. The number of a mobile rarely says more than the country. The data has no cities for some countries, such as France.

```smalltalk
| number |
number := PhoneNumber fromString: '02 12345678' region: 'IT'.
number placeIn: 'it'. ""'Milano'""
number placeIn: 'en' from: 'GB' ""'Italy'""
```

The data has the names of the places in several languages, but the names of the countries only in English. Give me the others:

```smalltalk
PhonePlaces default countryNames: [ :region :language |
	(region = 'IT' and: [ language = 'it' ]) ifTrue: [ 'Italia' ] ]
```

countryNames: a block that takes a region and a language, and answers the name of the country or nil. Where it answers nil I take the English name of the data.
"
Class {
	#name : 'PhonePlaces',
	#superclass : 'PhoneLookup',
	#instVars : [
		'countryNames'
	],
	#category : 'PhoneNumbers-Places-Places',
	#package : 'PhoneNumbers-Places',
	#tag : 'Places'
}

{ #category : 'accessing' }
PhonePlaces class >> dataClass [

	^ PhonePlaceData
]

{ #category : 'accessing' }
PhonePlaces >> areaOf: aNumber in: aLanguage [
	"Answer the name of a city or of an area, or nil. I do not check that the number is valid."

	^ data valueFor: (self withoutMobileToken: aNumber) in: aLanguage
]

{ #category : 'accessing' }
PhonePlaces >> countryNames: aBlock [
	"The block takes a region such as FR and a language such as fr. It answers the name of the country, or nil when it does not know it."

	countryNames := aBlock
]

{ #category : 'accessing' }
PhonePlaces >> countryOf: aNumber in: aLanguage [
	"Answer the name of the country, or nil. Some numbers, such as the free ones of North America, belong to several countries."

	| regions |
	regions := aNumber plan regionsForCountryCode: aNumber countryCode.
	regions size > 1 ifTrue: [ regions := regions select: [ :region | aNumber isValidForRegion: region ] ].
	regions size = 1 ifFalse: [ ^ nil ].
	^ self nameOfCountry: regions first in: aLanguage plan: aNumber plan
]

{ #category : 'initialization' }
PhonePlaces >> initialize [

	super initialize.
	countryNames := [ :region :language | nil ]
]

{ #category : 'accessing' }
PhonePlaces >> languages [

	^ data languages
]

{ #category : 'private' }
PhonePlaces >> nameOfCountry: aRegion in: aLanguage plan: aPlan [
	"A service of the whole world has no country."

	^ (aPlan territoryAt: aRegion) ifNotNil: [ :territory | (countryNames value: aRegion value: aLanguage) ifNil: [ territory name ] ]
]

{ #category : 'accessing' }
PhonePlaces >> placeOf: aNumber in: aLanguage [
	"Answer the name of a city or of an area, or else of the country. Answer nil when nothing is known, and for a number that is not valid."

	aNumber isValid ifFalse: [ ^ nil ].
	aNumber isGeographical ifFalse: [ ^ self countryOf: aNumber in: aLanguage ].
	^ (self areaOf: aNumber in: aLanguage) ifNil: [ self countryOf: aNumber in: aLanguage ]
]

{ #category : 'accessing' }
PhonePlaces >> placeOf: aNumber in: aLanguage from: aRegion [
	"Answer the place as a person in this region wants to know it: the city for a number of the same region, only the country for another one."

	aNumber isValid ifFalse: [ ^ nil ].
	^ (aNumber isGeographical and: [ aNumber region ~= aRegion ])
		  ifTrue: [ self nameOfCountry: aNumber region in: aLanguage plan: aNumber plan ]
		  ifFalse: [ self placeOf: aNumber in: aLanguage ]
]

{ #category : 'private' }
PhonePlaces >> withoutMobileToken: aNumber [
	"The place of a mobile of Argentina is that of the number after the 9."

	| token plan |
	plan := aNumber plan.
	token := plan mobileTokenFor: aNumber countryCode.
	(token isNotEmpty and: [ aNumber nationalNumber beginsWith: token ]) ifFalse: [ ^ aNumber ].
	^ plan
		  numberFrom: (aNumber nationalNumber allButFirst: token size)
		  region: (plan mainRegionForCountryCode: aNumber countryCode)
		  ifUnreadable: [ aNumber ]
]
