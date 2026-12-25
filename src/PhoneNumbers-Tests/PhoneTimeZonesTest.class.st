"
I come from PhoneNumberToTimeZonesMapperTest of libphonenumber. An empty array stands for the zone `Etc/Unknown` of the Java library.

timeZones: the time zones made for the tests.
"
Class {
	#name : 'PhoneTimeZonesTest',
	#superclass : 'PhoneLookupTestCase',
	#instVars : [
		'timeZones'
	],
	#category : 'PhoneNumbers-Tests-Converted',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Converted'
}

{ #category : 'tests' }
PhoneTimeZonesTest >> knownZones [

	^ {
		  ('61 236618300' -> 'Australia/Sydney').
		  ('82 22123456' -> 'Asia/Seoul').
		  ('1 6048406565' -> 'America/Winnipeg').
		  ('1 6509600000' -> 'America/Los_Angeles').
		  ('1 2128120000' -> 'America/New_York') }
]

{ #category : 'tests' }
PhoneTimeZonesTest >> northAmerica [

	^ #( 'America/New_York' 'America/Chicago' 'America/Winnipeg' 'America/Los_Angeles' )
]

{ #category : 'tests' }
PhoneTimeZonesTest >> setUp [

	super setUp.
	timeZones := PhoneTimeZones on: PhoneTimeZoneTestData new
]

{ #category : 'tests' }
PhoneTimeZonesTest >> testGetTimeZonesForNumber [

	self knownZones do: [ :each | self assert: (timeZones zonesOf: (self number: each key)) equals: { each value } ].
	#( '1 123456789' '82 1234' '999 2423651234' '800 12345678' ) do: [ :each |
		self assertEmpty: (timeZones zonesOf: (self number: each)) ]
]

{ #category : 'tests' }
PhoneTimeZonesTest >> testGetTimeZonesForValidNumber [
	"These numbers are not checked, so the invalid ones have zones too."

	self knownZones do: [ :each | self assert: (timeZones zonesOfPlaceOf: (self number: each key)) equals: { each value } ].
	self assert: (timeZones zonesOfPlaceOf: (self number: '1 123456789')) equals: self northAmerica.
	self assert: (timeZones zonesOfPlaceOf: (self number: '82 1234')) equals: #( 'Asia/Seoul' ).
	#( '999 2423651234' '800 12345678' ) do: [ :each | self assertEmpty: (timeZones zonesOfPlaceOf: (self number: each)) ]
]

{ #category : 'tests' }
PhoneTimeZonesTest >> testGetTimeZonesForValidNumberSearchingAtCountryCodeLevel [

	self assert: (timeZones zonesOf: (self number: '1 6174240000')) equals: self northAmerica
]
