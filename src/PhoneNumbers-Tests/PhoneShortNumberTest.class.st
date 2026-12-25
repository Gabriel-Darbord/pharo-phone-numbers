"
I come from ShortNumberInfoTest of libphonenumber. The short numbers have no test data of their own: I use the real ones.
"
Class {
	#name : 'PhoneShortNumberTest',
	#superclass : 'PhoneConvertedTestCase',
	#category : 'PhoneNumbers-Tests-Converted',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Converted'
}

{ #category : 'tests' }
PhoneShortNumberTest >> assertAll: someStrings in: aRegion are: aSelector [

	someStrings do: [ :each | self assert: ((self short: each in: aRegion) perform: aSelector) description: each ]
]

{ #category : 'tests' }
PhoneShortNumberTest >> denyAll: someStrings in: aRegion are: aSelector [

	someStrings do: [ :each | self deny: ((self short: each in: aRegion) perform: aSelector) description: each ]
]

{ #category : 'tests' }
PhoneShortNumberTest >> exampleOf: aType in: aRegion [

	^ (self plan shortNumbersAt: aRegion) ifNotNil: [ :rules | rules exampleOf: aType ]
]

{ #category : 'tests' }
PhoneShortNumberTest >> short: aString in: aRegion [

	^ PhoneShortNumber fromString: aString region: aRegion plan: self plan
]

{ #category : 'tests' }
PhoneShortNumberTest >> testConnectsToEmergencyNumberAO [

	self denyAll: #( '911' '222123456' '923123456' ) in: 'AO' are: #connectsToEmergency
]

{ #category : 'tests' }
PhoneShortNumberTest >> testConnectsToEmergencyNumberBR [

	self assertAll: #( '911' '190' ) in: 'BR' are: #connectsToEmergency.
	self denyAll: #( '999' ) in: 'BR' are: #connectsToEmergency
]

{ #category : 'tests' }
PhoneShortNumberTest >> testConnectsToEmergencyNumberCL [

	self assertAll: #( '131' '133' ) in: 'CL' are: #connectsToEmergency
]

{ #category : 'tests' }
PhoneShortNumberTest >> testConnectsToEmergencyNumberLongNumberBR [

	self denyAll: #( '9111' '1900' '9996' ) in: 'BR' are: #connectsToEmergency
]

{ #category : 'tests' }
PhoneShortNumberTest >> testConnectsToEmergencyNumberLongNumberCL [

	self denyAll: #( '1313' '1330' ) in: 'CL' are: #connectsToEmergency
]

{ #category : 'tests' }
PhoneShortNumberTest >> testConnectsToEmergencyNumberLongNumberUS [

	self assertAll: #( '9116666666' '1126666666' ) in: 'US' are: #connectsToEmergency.
	self denyAll: #( '9996666666' ) in: 'US' are: #connectsToEmergency
]

{ #category : 'tests' }
PhoneShortNumberTest >> testConnectsToEmergencyNumberUS [

	self assertAll: #( '911' '112' ) in: 'US' are: #connectsToEmergency.
	self denyAll: #( '999' ) in: 'US' are: #connectsToEmergency
]

{ #category : 'tests' }
PhoneShortNumberTest >> testConnectsToEmergencyNumberWithFormattingUS [

	self assertAll: #( '9-1-1' '1-1-2' ) in: 'US' are: #connectsToEmergency.
	self denyAll: #( '9-9-9' ) in: 'US' are: #connectsToEmergency
]

{ #category : 'tests' }
PhoneShortNumberTest >> testConnectsToEmergencyNumberWithPlusSignUS [

	self denyAll: #( '+911' ' +911' '+112' '+999' ) , { (self unescape: '\uFF0B911') } in: 'US' are: #connectsToEmergency
]

{ #category : 'tests' }
PhoneShortNumberTest >> testConnectsToEmergencyNumberZW [

	self denyAll: #( '911' '01312345' '0711234567' ) in: 'ZW' are: #connectsToEmergency
]

{ #category : 'tests' }
PhoneShortNumberTest >> testCountryCallingCodeIsNotIgnored [

	| short |
	short := PhoneShortNumber of: (self read: '+4640404' in: 'SE') region: 'US'.
	self deny: short isPossible.
	self deny: short isValid.
	self assert: short cost equals: #unknown
]

{ #category : 'tests' }
PhoneShortNumberTest >> testEmergencyNumberForSharedCountryCallingCode [

	#( 'AU' 'CX' ) do: [ :each |
			| short |
			short := self short: '112' in: each.
			self assert: short isEmergency.
			self assert: short isValid.
			self assert: short cost equals: #tollFree ].
	self assert: (self number: '61 112') isValidShortNumber.
	self assert: (self number: '61 112') shortNumberCost equals: #tollFree
]

{ #category : 'tests' }
PhoneShortNumberTest >> testExampleShortNumberPresence [

	self assert: (self exampleOf: #shortCode in: 'AD') isNotNil.
	self assert: (self exampleOf: #shortCode in: 'FR') isNotNil.
	self assert: (self exampleOf: #shortCode in: '001') isNil.
	self assert: (self exampleOf: #shortCode in: 'ZZ') isNil
]

{ #category : 'tests' }
PhoneShortNumberTest >> testGetExpectedCost [

	#( premiumRate standardRate tollFree ) do: [ :each |
			| example |
			example := self exampleOf: each in: 'FR'.
			self assert: (self short: example in: 'FR') cost equals: each.
			self assert: (self number: '33 ' , example) shortNumberCost equals: each ].
	self assert: (self short: '12345' in: 'FR') cost equals: #unknown.
	self assert: (self number: '33 12345') shortNumberCost equals: #unknown.
	"The data can know the cost of a number that is not valid."
	self deny: (self short: '116123' in: 'FR') isValid.
	self assert: (self short: '116123' in: 'FR') cost equals: #tollFree.
	self deny: (self number: '33 116123') isValidShortNumber.
	self assert: (self number: '33 116123') shortNumberCost equals: #tollFree.
	"The region or the country code does not exist."
	self assert: (PhoneShortNumber of: (self read: '911' in: 'US') region: 'ZZ') cost equals: #unknown.
	self assert: (self number: '123 911') shortNumberCost equals: #unknown
]

{ #category : 'tests' }
PhoneShortNumberTest >> testGetExpectedCostForSharedCountryCallingCode [
	"Christmas Island (CX) has the country code of Australia (AU), but not its short numbers."

	#( #( '1234' premiumRate premiumRate ) #( '1194' standardRate unknown ) #( '733' tollFree unknown ) ) do: [ :each |
			self assert: (self number: '61 ' , each first) isValidShortNumber.
			self assert: (self short: each first in: 'AU') isValid.
			self assert: (self short: each first in: 'AU') cost equals: each second.
			self deny: (self short: each first in: 'CX') isValid.
			self assert: (self short: each first in: 'CX') cost equals: #unknown.
			self assert: (self number: '61 ' , each first) shortNumberCost equals: each third ]
]

{ #category : 'tests' }
PhoneShortNumberTest >> testIsCarrierSpecific [

	self assert: (self number: '1 33669') isCarrierSpecificShortNumber.
	self assert: (self short: '33669' in: 'US') isCarrierSpecific.
	self deny: (self number: '1 911') isCarrierSpecificShortNumber.
	self deny: (self short: '911' in: 'US') isCarrierSpecific.
	self assert: (self number: '1 211') isCarrierSpecificShortNumber.
	self assert: (self short: '211' in: 'US') isCarrierSpecific.
	self deny: (self short: '211' in: 'BB') isCarrierSpecific
]

{ #category : 'tests' }
PhoneShortNumberTest >> testIsEmergencyNumberAO [

	self denyAll: #( '911' '222123456' '923123456' ) in: 'AO' are: #isEmergency
]

{ #category : 'tests' }
PhoneShortNumberTest >> testIsEmergencyNumberBR [

	self assertAll: #( '911' '190' ) in: 'BR' are: #isEmergency.
	self denyAll: #( '999' ) in: 'BR' are: #isEmergency
]

{ #category : 'tests' }
PhoneShortNumberTest >> testIsEmergencyNumberLongNumberBR [

	self denyAll: #( '9111' '1900' '9996' ) in: 'BR' are: #isEmergency
]

{ #category : 'tests' }
PhoneShortNumberTest >> testIsEmergencyNumberLongNumberUS [

	self denyAll: #( '9116666666' '1126666666' '9996666666' ) in: 'US' are: #isEmergency
]

{ #category : 'tests' }
PhoneShortNumberTest >> testIsEmergencyNumberUS [

	self assertAll: #( '911' '112' ) in: 'US' are: #isEmergency.
	self denyAll: #( '999' ) in: 'US' are: #isEmergency
]

{ #category : 'tests' }
PhoneShortNumberTest >> testIsEmergencyNumberWithFormattingUS [

	self assertAll: #( '9-1-1' '*911' '1-1-2' '*112' ) in: 'US' are: #isEmergency.
	self denyAll: #( '9-9-9' '*999' ) in: 'US' are: #isEmergency
]

{ #category : 'tests' }
PhoneShortNumberTest >> testIsEmergencyNumberWithPlusSignUS [

	self denyAll: #( '+911' ' +911' '+112' '+999' ) , { (self unescape: '\uFF0B911') } in: 'US' are: #isEmergency
]

{ #category : 'tests' }
PhoneShortNumberTest >> testIsEmergencyNumberZW [

	self denyAll: #( '911' '01312345' '0711234567' ) in: 'ZW' are: #isEmergency
]

{ #category : 'tests' }
PhoneShortNumberTest >> testIsPossibleShortNumber [

	self assert: (self number: '33 123456') isPossibleShortNumber.
	self assert: (self short: '123456' in: 'FR') isPossible.
	self deny: (self number: '33 9') isPossibleShortNumber.
	"Two regions of the country code 44 have short numbers of this length."
	self assert: (self number: '44 11001') isPossibleShortNumber
]

{ #category : 'tests' }
PhoneShortNumberTest >> testIsSmsService [

	self assert: (PhoneShortNumber of: (self number: '1 21234') region: 'US') isSmsService.
	self deny: (PhoneShortNumber of: (self number: '1 21234') region: 'BB') isSmsService
]

{ #category : 'tests' }
PhoneShortNumberTest >> testIsValidShortNumber [

	self assert: (self number: '33 1010') isValidShortNumber.
	self assert: (self short: '1010' in: 'FR') isValid.
	self deny: (self number: '33 123456') isValidShortNumber.
	self deny: (self short: '123456' in: 'FR') isValid.
	"This number is valid in the main region and in another one."
	self assert: (self number: '44 18001') isValidShortNumber
]

{ #category : 'tests' }
PhoneShortNumberTest >> testOverlappingNANPANumber [
	"In Barbados 211 is an emergency number, in the United States and in Canada it is not."

	self assert: (self short: '211' in: 'BB') isEmergency.
	self assert: (self short: '211' in: 'BB') cost equals: #tollFree.
	self deny: (self short: '211' in: 'US') isEmergency.
	self assert: (self short: '211' in: 'US') cost equals: #unknown.
	self deny: (self short: '211' in: 'CA') isEmergency.
	self assert: (self short: '211' in: 'CA') cost equals: #tollFree
]
