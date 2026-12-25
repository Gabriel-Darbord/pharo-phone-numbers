"
I look for the place, the carrier and the time zones of the numbers of the file names.tsv and compare the answers with those of the Java library.

The library takes the names of the countries from Java, and not from its data. The file has a name such as `country FR` in their place.

places, carriers, timeZones: the objects to compare.
"
Class {
	#name : 'PhoneNameComparison',
	#superclass : 'PhoneNumberComparison',
	#instVars : [
		'places',
		'carriers',
		'timeZones'
	],
	#category : 'PhoneNumbers-Comparison-Records',
	#package : 'PhoneNumbers-Comparison',
	#tag : 'Records'
}

{ #category : 'private' }
PhoneNameComparison >> answersFor: aNumber in: aLanguage from: aRegion [

	^ {
		  (places placeOf: aNumber in: aLanguage).
		  (places placeOf: aNumber in: aLanguage from: aRegion).
		  ((places areaOf: aNumber in: aLanguage) ifNil: [ places countryOf: aNumber in: aLanguage ]).
		  (self javaNameOfCarrier: (carriers carrierOf: aNumber in: aLanguage) for: aNumber in: aLanguage).
		  (self javaNameOfCarrier: (carriers certainCarrierOf: aNumber in: aLanguage) for: aNumber in: aLanguage).
		  (self javaNameOfCarrier: (carriers firstCarrierOf: aNumber in: aLanguage) for: aNumber in: aLanguage).
		  (self javaZonesOf: (timeZones zonesOf: aNumber)).
		  (self javaZonesOf: (timeZones zonesOfPlaceOf: aNumber)) } collect: [ :each | each ifNil: [ '' ] ]
]

{ #category : 'comparing' }
PhoneNameComparison >> compare: aRecord [
	"The first fields are the country code, the national number, a language and the region of the person who asks. The others are the answers."

	self check: (aRecord first: 4) expected: (aRecord allButFirst: 4) actual: (self
			 answersFor: (plan numberWithCountryCode: aRecord first asInteger nationalNumber: aRecord second)
			 in: aRecord third
			 from: aRecord fourth)
]

{ #category : 'accessing' }
PhoneNameComparison >> fieldNameAt: anInteger [

	^ #( place placeFromRegion placeUnchecked carrier certainCarrier firstCarrier timeZones timeZonesOfPlace ) at: anInteger
]

{ #category : 'initialization' }
PhoneNameComparison >> initialize [

	super initialize.
	places := PhonePlaces on: PhonePlaces dataClass new.
	places countryNames: [ :region :language | 'country ' , region ].
	carriers := PhoneCarriers default.
	timeZones := PhoneTimeZones default
]

{ #category : 'private' }
PhoneNameComparison >> javaNameOfCarrier: aName for: aNumber in: aLanguage [
	"The build of the Java library removes a name that is the same in English, because it can take the English one. But it never takes it for Chinese and Korean: the carrier KT is lost in Korean. We keep it."

	| language |
	language := aLanguage first: 2.
	^ ((PhoneTranslatedPrefixData languagesWithoutEnglish includes: language) and: [
		   aName = (carriers firstCarrierOf: aNumber in: 'en') ])
		  ifTrue: [ nil ]
		  ifFalse: [ aName ]
]

{ #category : 'private' }
PhoneNameComparison >> javaZonesOf: someNames [

	^ someNames ifEmpty: [ 'Etc/Unknown' ] ifNotEmpty: [ '&' join: someNames ]
]
