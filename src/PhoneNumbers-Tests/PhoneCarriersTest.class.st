"
I come from PhoneNumberToCarrierMapperTest of libphonenumber.

carriers: the carriers made for the tests.
"
Class {
	#name : 'PhoneCarriersTest',
	#superclass : 'PhoneLookupTestCase',
	#instVars : [
		'carriers'
	],
	#category : 'PhoneNumbers-Tests-Converted',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Converted'
}

{ #category : 'tests' }
PhoneCarriersTest >> carrierOf: aString in: aLanguage [

	^ carriers carrierOf: (self number: aString) in: aLanguage
]

{ #category : 'tests' }
PhoneCarriersTest >> certainCarrierOf: aString [

	^ carriers certainCarrierOf: (self number: aString) in: 'en'
]

{ #category : 'tests' }
PhoneCarriersTest >> firstCarrierOf: aString [

	^ carriers firstCarrierOf: (self number: aString) in: 'en'
]

{ #category : 'tests' }
PhoneCarriersTest >> setUp [

	super setUp.
	carriers := PhoneCarriers on: PhoneCarrierTestData new
]

{ #category : 'tests' }
PhoneCarriersTest >> testGetNameForFixedLineNumber [

	self assert: (self carrierOf: '244 22254321' in: 'en') equals: nil.
	self assert: (self carrierOf: '44 1123456789' in: 'en') equals: nil.
	self assert: (self firstCarrierOf: '244 26254321') equals: 'Angolan fixed line carrier'.
	self assert: (self firstCarrierOf: '44 2987654321') equals: nil
]

{ #category : 'tests' }
PhoneCarriersTest >> testGetNameForFixedOrMobileNumber [

	self assert: (self carrierOf: '1 6502123456' in: 'en') equals: 'US carrier'
]

{ #category : 'tests' }
PhoneCarriersTest >> testGetNameForInvalidNumber [

	self assert: (self carrierOf: '44 7301234' in: 'en') equals: nil.
	self assert: (self carrierOf: '244 101234' in: 'en') equals: nil
]

{ #category : 'tests' }
PhoneCarriersTest >> testGetNameForMobilePortableRegion [

	self assert: (self carrierOf: '44 7387654321' in: 'en') equals: 'British carrier'.
	self assert: (self carrierOf: '44 7387654321' in: 'sv_SE') equals: (self unescape: 'Brittisk operat\u00F6r').
	self assert: (self carrierOf: '44 7387654321' in: 'fr') equals: 'British carrier'.
	self assert: (self certainCarrierOf: '44 7387654321') equals: nil
]

{ #category : 'tests' }
PhoneCarriersTest >> testGetNameForNonMobilePortableRegion [

	self assert: (self carrierOf: '244 917654321' in: 'en') equals: 'Angolan carrier'.
	self assert: (self certainCarrierOf: '244 917654321') equals: 'Angolan carrier'
]

{ #category : 'tests' }
PhoneCarriersTest >> testGetNameForNumberWithMissingPrefix [

	self assert: (self carrierOf: '44 7487654321' in: 'en') equals: nil.
	self assert: (self carrierOf: '244 927654321' in: 'en') equals: nil
]

{ #category : 'tests' }
PhoneCarriersTest >> testGetNameForNumberWithNoDataFile [

	#( '999 2423651234' '800 12345678' ) do: [ :each |
			self assert: (self carrierOf: each in: 'en') equals: nil.
			self assert: (self firstCarrierOf: each) equals: nil ]
]

{ #category : 'tests' }
PhoneCarriersTest >> testGetNameForPagerNumber [

	self assert: (self carrierOf: '44 7601234567' in: 'en') equals: 'British pager'
]
