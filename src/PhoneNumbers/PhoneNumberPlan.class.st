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

{ #category : 'accessing' }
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

{ #category : 'testing' }
PhoneNumberPlan >> includesCountryCode: anInteger [

	^ regionsByCode includesKey: anInteger
]

{ #category : 'testing' }
PhoneNumberPlan >> includesRegion: aRegion [

	^ regions includes: aRegion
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

{ #category : 'accessing' }
PhoneNumberPlan >> nonGeographicalCountryCodes [
	"Answer the country codes of the services of the whole world, such as 800."

	^ self countryCodes select: [ :each | self isNonGeographical: each ]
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
