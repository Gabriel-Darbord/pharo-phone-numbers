"
I come from PhoneNumberOfflineGeocoderTest and PrefixFileReaderTest of libphonenumber.

places: the places made for the tests. They know the names of three countries in other languages, which the Java library takes from Java.
"
Class {
	#name : 'PhonePlacesTest',
	#superclass : 'PhoneLookupTestCase',
	#instVars : [
		'places'
	],
	#category : 'PhoneNumbers-Tests-Converted',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Converted'
}

{ #category : 'tests' }
PhonePlacesTest >> areaOf: aString in: aLanguage [

	^ places areaOf: (self number: aString) in: aLanguage
]

{ #category : 'tests' }
PhonePlacesTest >> placeOf: aString in: aLanguage [

	^ places placeOf: (self number: aString) in: aLanguage
]

{ #category : 'tests' }
PhonePlacesTest >> setUp [

	| names |
	super setUp.
	names := Dictionary newFromPairs: {
			         'US zh_CN'.
			         (self unescape: '\u7F8E\u56FD').
			         'US es_ES'.
			         'Estados Unidos'.
			         'KR ko'.
			         (self unescape: '\uB300\uD55C\uBBFC\uAD6D') }.
	places := PhonePlaces on: PhonePlaceTestData new.
	places countryNames: [ :region :language | names at: region , ' ' , language ifAbsent: [ nil ] ]
]

{ #category : 'tests' }
PhonePlacesTest >> testGetDescriptionForArgentinianMobileNumber [

	self assert: (self placeOf: '54 92214000000' in: 'en') equals: 'La Plata'
]

{ #category : 'tests' }
PhonePlacesTest >> testGetDescriptionForFallBack [

	self assert: (self placeOf: '1 6502530000' in: 'de') equals: 'Kalifornien'.
	self assert: (self placeOf: '1 2128120000' in: 'de') equals: 'New York, NY'.
	self assert: (self placeOf: '1 6502530000' in: 'it') equals: 'CA'.
	"There is no English name for a place that is missing in Korean."
	self assert: (self placeOf: '82 6421234567' in: 'ko') equals: (self unescape: '\uB300\uD55C\uBBFC\uAD6D')
]

{ #category : 'tests' }
PhonePlacesTest >> testGetDescriptionForInvalidNumber [

	self assert: (self placeOf: '82 1234' in: 'en') equals: nil.
	self assert: (self placeOf: '1 123456789' in: 'en') equals: nil
]

{ #category : 'tests' }
PhonePlacesTest >> testGetDescriptionForKoreanNumber [

	self assert: (self placeOf: '82 22123456' in: 'en') equals: 'Seoul'.
	self assert: (self placeOf: '82 322123456' in: 'en') equals: 'Incheon'.
	self assert: (self placeOf: '82 6421234567' in: 'en') equals: 'Jeju'.
	self assert: (self placeOf: '82 22123456' in: 'ko') equals: (self unescape: '\uC11C\uC6B8').
	self assert: (self placeOf: '82 322123456' in: 'ko') equals: (self unescape: '\uC778\uCC9C')
]

{ #category : 'tests' }
PhonePlacesTest >> testGetDescriptionForNonFallbackLanguage [

	self assert: (self areaOf: '1 2128120000' in: 'ko') equals: nil
]

{ #category : 'tests' }
PhonePlacesTest >> testGetDescriptionForNonGeographicalNumberWithGeocodingPrefix [

	self assert: (self placeOf: '82 101234567' in: 'en') equals: 'South Korea'
]

{ #category : 'tests' }
PhonePlacesTest >> testGetDescriptionForNumberBelongingToMultipleCountriesIsEmpty [

	self assert: (self placeOf: '1 8002431234' in: 'en_US') equals: nil
]

{ #category : 'tests' }
PhonePlacesTest >> testGetDescriptionForNumberEnUS [

	self assert: (self placeOf: '1 6502530000' in: 'en_US') equals: 'CA'.
	self assert: (self placeOf: '1 6509600000' in: 'en_US') equals: 'Mountain View, CA'.
	self assert: (self placeOf: '1 2128120000' in: 'en_US') equals: 'New York, NY'
]

{ #category : 'tests' }
PhonePlacesTest >> testGetDescriptionForNumberWithMapping [

	self assert: (self areaOf: '1 6502530000' in: 'de_CH') equals: 'Kalifornien'.
	self assert: (self areaOf: '1 6502530000' in: 'en_AU') equals: 'CA'.
	self assert: (self areaOf: '82 22123456' in: 'ko') equals: (self unescape: '\uC11C\uC6B8').
	self assert: (self areaOf: '82 22123456' in: 'en') equals: 'Seoul'
]

{ #category : 'tests' }
PhonePlacesTest >> testGetDescriptionForNumberWithMissingMapping [

	self assert: (self areaOf: '1 6174240000' in: 'en') equals: nil
]

{ #category : 'tests' }
PhonePlacesTest >> testGetDescriptionForNumberWithMissingPrefix [

	self assert: (self placeOf: '1 6174240000' in: 'en_US') equals: 'United States'
]

{ #category : 'tests' }
PhonePlacesTest >> testGetDescriptionForNumberWithNoDataFile [

	self assert: (self placeOf: '1 6502530000' in: 'zh_CN') equals: (self unescape: '\u7F8E\u56FD').
	self assert: (self placeOf: '1 2423651234' in: 'en_US') equals: 'Bahamas'.
	self assert: (self placeOf: '61 236618300' in: 'en_US') equals: 'Australia'.
	self assert: (self placeOf: '999 2423651234' in: 'en_US') equals: nil.
	self assert: (self placeOf: '800 12345678' in: 'en_US') equals: nil
]

{ #category : 'tests' }
PhonePlacesTest >> testGetDescriptionForNumberWithUserRegion [

	| california |
	california := self number: '1 6502530000'.
	self assert: (places placeOf: california in: 'es_ES' from: 'IT') equals: 'Estados Unidos'.
	self assert: (places placeOf: california in: 'es_ES' from: 'ZZ') equals: 'Estados Unidos'.
	self assert: (places placeOf: california in: 'de' from: 'US') equals: 'Kalifornien'.
	self assert: (places placeOf: california in: 'fr' from: 'US') equals: 'CA'.
	self assert: (places placeOf: (self number: '1 123456789') in: 'en' from: 'US') equals: nil
]

{ #category : 'tests' }
PhonePlacesTest >> testGetDescriptionForNumberWithoutMappingFile [

	self assert: (self areaOf: '46 81234567' in: 'sv') equals: nil.
	self assert: (self areaOf: '46 81234567' in: 'en') equals: nil
]

{ #category : 'tests' }
PhonePlacesTest >> testGetDescriptionUsingFallbackLanguage [

	self assert: (self areaOf: '1 2128120000' in: 'de_CH') equals: 'New York, NY'.
	self assert: (self areaOf: '1 2128120000' in: 'sv') equals: 'New York, NY'
]
