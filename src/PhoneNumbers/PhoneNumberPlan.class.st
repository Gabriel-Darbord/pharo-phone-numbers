"
I am the phone numbers of the world: which country codes exist, which regions share one, and the rules of each territory.

```smalltalk
PhoneNumberPlan default regionsForCountryCode: 44. ""#('GB' 'GG' 'IM' 'JE')""
(PhoneNumberPlan default territoryAt: 'IT') countryCode. ""39""
```

`PhoneNumber` uses the default plan. The tests use another one, made from the test data of libphonenumber.

territories: a `PhoneData` with the rules of the territories.
shortNumbers: a `PhoneData` with the short numbers of the regions, such as 112.
alternateFormats: a `PhoneData` with other ways to write the numbers of a country code. They help to find numbers in a text.
regionsByCode: a dictionary from a country code to its regions, the main one first.
regions: the set of all the regions.
"
Class {
	#name : 'PhoneNumberPlan',
	#superclass : 'Object',
	#instVars : [
		'territories',
		'shortNumbers',
		'alternateFormats',
		'regionsByCode',
		'regions'
	],
	#classInstVars : [
		'default'
	],
	#category : 'PhoneNumbers-Rules',
	#package : 'PhoneNumbers',
	#tag : 'Rules'
}

{ #category : 'cleanup' }
PhoneNumberPlan class >> cleanUp [

	self reset
]

{ #category : 'accessing' }
PhoneNumberPlan class >> default [

	^ default ifNil: [
			  default := self
				             territories: PhoneTerritoryData new
				             shortNumbers: PhoneShortNumberData new
				             alternateFormats: PhoneAlternateFormatData new ]
]

{ #category : 'class initialization' }
PhoneNumberPlan class >> reset [
	"Forget the rules read so far. They are read again from the data when they are needed."

	<script>
	default := nil
]

{ #category : 'instance creation' }
PhoneNumberPlan class >> territories: aPhoneData shortNumbers: anotherPhoneData alternateFormats: yetAnotherPhoneData [

	^ self new setTerritories: aPhoneData shortNumbers: anotherPhoneData alternateFormats: yetAnotherPhoneData
]

{ #category : 'accessing' }
PhoneNumberPlan >> alternateFormatsFor: aCountryCode [

	^ (alternateFormats at: aCountryCode printString) ifNil: [ #(  ) ] ifNotNil: [ :territory | territory formats ]
]

{ #category : 'comparing' }
PhoneNumberPlan >> compare: aString with: anotherString [
	"Say how surely two texts are the same number. See PhoneNumber>>#compareWith:."

	(self numberWithCountryCodeIn: aString ifUnreadable: [ ^ #notANumber ]) ifNotNil: [ :number |
		^ self compareNumber: number with: anotherString ].
	(self numberWithCountryCodeIn: anotherString ifUnreadable: [ ^ #notANumber ]) ifNotNil: [ :number |
		^ self compareNumber: number with: aString ].
	^ self compareWithoutCountryCode: aString with: anotherString
]

{ #category : 'comparing' }
PhoneNumberPlan >> compareNumber: aNumber with: aString [
	"Say how surely this text is this number. A text without a country code is read as a number of the same country."

	| region |
	(self numberWithCountryCodeIn: aString ifUnreadable: [ ^ #notANumber ]) ifNotNil: [ :number | ^ aNumber compareWith: number ].
	region := self mainRegionForCountryCode: aNumber countryCode.
	region ifNil: [ ^ self compareNumber: aNumber withoutCountryCode: aString ].
	^ (aNumber compareWith: (self numberFrom: aString region: region ifUnreadable: [ ^ #notANumber ])) in: [ :result |
			  result = #exact
				  ifTrue: [ #nationalNumber ]
				  ifFalse: [ result ] ]
]

{ #category : 'private' }
PhoneNumberPlan >> compareNumber: aNumber withoutCountryCode: aString [

	^ [ aNumber compareWith: ((PhoneNumberReader on: self region: nil) readWithoutCountryCode: aString) ]
		  on: PhoneNumberError
		  do: [ :error | error return: #notANumber ]
]

{ #category : 'private' }
PhoneNumberPlan >> compareWithoutCountryCode: aString with: anotherString [

	| reader |
	reader := PhoneNumberReader on: self region: nil.
	^ [ (reader readWithoutCountryCode: aString) compareWith: (reader readWithoutCountryCode: anotherString) ]
		  on: PhoneNumberError
		  do: [ :error | error return: #notANumber ]
]

{ #category : 'accessing' }
PhoneNumberPlan >> countryCodeOf: aRegion [
	"Answer the country code of a region, or nil."

	^ (self territoryAt: aRegion) ifNotNil: [ :territory | territory countryCode ]
]

{ #category : 'accessing' }
PhoneNumberPlan >> countryCodes [
	"Answer all the country codes, sorted."

	^ regionsByCode keys asArray sort
]

{ #category : 'examples' }
PhoneNumberPlan >> exampleFor: aRegion [
	"Answer a valid number of a fixed line in this region, or nil."

	^ self exampleFor: aRegion type: #fixedLine
]

{ #category : 'examples' }
PhoneNumberPlan >> exampleFor: aRegion type: aType [
	"Answer a valid number of this type in this region, or nil. It is made to be shown: nobody has it."

	^ (self territoryAt: aRegion) ifNotNil: [ :territory | self exampleIn: territory type: aType ]
]

{ #category : 'examples' }
PhoneNumberPlan >> exampleForCountryCode: anInteger [
	"Answer a valid number with this country code, or nil. It is for the services of the whole world, such as 800, that have no region."

	| territory |
	territory := (self territoryForCountryCode: anInteger) ifNil: [ ^ nil ].
	^ PhoneTerritory exampleTypes
		  detect: [ :type | (territory exampleOf: type) isNotNil ]
		  ifFound: [ :type | self exampleIn: territory type: type ]
		  ifNone: [ nil ]
]

{ #category : 'examples' }
PhoneNumberPlan >> exampleIn: aTerritory type: aType [

	^ (aTerritory exampleOf: aType) ifNotNil: [ :digits | self numberWithCountryCode: aTerritory countryCode nationalNumber: digits ]
]

{ #category : 'examples' }
PhoneNumberPlan >> exampleOfType: aType [
	"Answer a valid number of this type in some region, or nil."

	self regions do: [ :region | (self exampleFor: region type: aType) ifNotNil: [ :number | ^ number ] ].
	self nonGeographicalCountryCodes do: [ :code |
		(self exampleIn: (self territoryForCountryCode: code) type: aType) ifNotNil: [ :number | ^ number ] ].
	^ nil
]

{ #category : 'testing' }
PhoneNumberPlan >> hasGeographicalMobiles: aCountryCode [
	"Mobile numbers have an area code in Mexico, Argentina, Brazil, Indonesia and China. The data does not say it."

	^ #( 52 54 55 62 86 ) includes: aCountryCode
]

{ #category : 'testing' }
PhoneNumberPlan >> includesCountryCode: anInteger [

	^ regionsByCode includesKey: anInteger
]

{ #category : 'testing' }
PhoneNumberPlan >> includesRegion: aRegion [

	^ regions includes: aRegion
]

{ #category : 'examples' }
PhoneNumberPlan >> invalidExampleFor: aRegion [
	"Answer a number that this region does not have, but that looks like one, or nil. It is a fixed line without its last digits."

	| number |
	number := (self exampleFor: aRegion) ifNil: [ ^ nil ].
	[ number nationalNumber size > PhoneNumberSyntax minimumSize ] whileTrue: [
			number := number withNationalNumber: number nationalNumber allButLast.
			number isValid ifFalse: [ ^ number ] ].
	^ nil
]

{ #category : 'testing' }
PhoneNumberPlan >> isNonGeographical: aCountryCode [

	^ (self regionsForCountryCode: aCountryCode) includes: PhoneTerritory nonGeographicalRegion
]

{ #category : 'accessing' }
PhoneNumberPlan >> mainRegionForCountryCode: anInteger [
	"Answer a region, or nil for a country code that does not exist."

	^ (self regionsForCountryCode: anInteger) ifEmpty: [ nil ] ifNotEmpty: [ :codes | codes first ]
]

{ #category : 'testing' }
PhoneNumberPlan >> mobileTokenFor: aCountryCode [
	"Answer the digit that stands before the area code of a mobile number, or an empty text. Only Argentina has one: 9. The data does not say it."

	^ aCountryCode = 54
		  ifTrue: [ '9' ]
		  ifFalse: [ '' ]
]

{ #category : 'accessing' }
PhoneNumberPlan >> nonGeographicalCountryCodes [
	"Answer the country codes of the services of the whole world, such as 800."

	^ self countryCodes select: [ :each | self isNonGeographical: each ]
]

{ #category : 'reading' }
PhoneNumberPlan >> numberFrom: aString region: aRegion [

	^ (PhoneNumberReader on: self region: aRegion) read: aString
]

{ #category : 'reading' }
PhoneNumberPlan >> numberFrom: aString region: aRegion ifUnreadable: aBlock [

	^ [ self numberFrom: aString region: aRegion ]
		  on: PhoneNumberError
		  do: [ :error | error return: (aBlock cull: error) ]
]

{ #category : 'examples' }
PhoneNumberPlan >> numberWithCountryCode: anInteger nationalNumber: aString [

	^ (PhoneNumber countryCode: anInteger nationalNumber: aString)
		  plan: self;
		  yourself
]

{ #category : 'private' }
PhoneNumberPlan >> numberWithCountryCodeIn: aString ifUnreadable: aBlock [
	"Answer the number, or nil when only its country code is missing."

	^ self numberFrom: aString region: nil ifUnreadable: [ :error | error reason = #invalidCountryCode ifFalse: [ aBlock value ] ]
]

{ #category : 'initialization' }
PhoneNumberPlan >> readCountryCodes [

	| result |
	result := Dictionary new.
	territories countryCodes linesDo: [ :line |
			| words |
			words := line substrings.
			result at: words first asInteger put: words allButFirst ].
	^ result
]

{ #category : 'accessing' }
PhoneNumberPlan >> regions [
	"Answer the codes of the regions, sorted."

	^ regions asArray sort
]

{ #category : 'accessing' }
PhoneNumberPlan >> regionsForCountryCode: anInteger [
	"Answer the regions that share this country code, the main one first."

	^ regionsByCode at: anInteger ifAbsent: [ #(  ) ]
]

{ #category : 'initialization' }
PhoneNumberPlan >> setTerritories: aPhoneData shortNumbers: anotherPhoneData alternateFormats: yetAnotherPhoneData [

	territories := aPhoneData.
	shortNumbers := anotherPhoneData.
	alternateFormats := yetAnotherPhoneData.
	regionsByCode := self readCountryCodes.
	regions := (regionsByCode flatCollect: [ :each | each ]) asSet.
	regions remove: PhoneTerritory nonGeographicalRegion ifAbsent: [ ]
]

{ #category : 'accessing' }
PhoneNumberPlan >> shortNumbersAt: aRegion [
	"Answer the rules of the short numbers of a region, or nil."

	^ shortNumbers at: aRegion
]

{ #category : 'accessing' }
PhoneNumberPlan >> territoriesForCountryCode: anInteger [

	^ (self regionsForCountryCode: anInteger) collect: [ :region | self territoryAt: region countryCode: anInteger ]
]

{ #category : 'accessing' }
PhoneNumberPlan >> territoryAt: aRegion [
	"Answer the rules of a region such as FR, or nil when nothing is known of it."

	^ (self includesRegion: aRegion) ifTrue: [ territories at: aRegion ]
]

{ #category : 'accessing' }
PhoneNumberPlan >> territoryAt: aRegion countryCode: anInteger [
	"The services of the whole world share one region code. Only their country code tells them apart."

	^ territories at: (aRegion = PhoneTerritory nonGeographicalRegion
			   ifTrue: [ anInteger printString ]
			   ifFalse: [ aRegion ])
]

{ #category : 'accessing' }
PhoneNumberPlan >> territoryForCountryCode: anInteger [
	"Answer the rules of the main territory with this country code, or nil."

	| region |
	region := (self mainRegionForCountryCode: anInteger) ifNil: [ ^ nil ].
	^ self territoryAt: region countryCode: anInteger
]
