"
I hold tests of `PhoneNumberUtilTest`.
"
Class {
	#name : 'PhoneNumberJudgingTest',
	#superclass : 'PhoneConvertedTestCase',
	#category : 'PhoneNumbers-Tests-Converted',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Converted'
}

{ #category : 'tests' }
PhoneNumberJudgingTest >> assertPossibilityOf: aNumber as: someTypesAndAnswers [
	"Each type goes with the answer that is expected for it."

	someTypesAndAnswers pairsDo: [ :type :expected |
			self assert: ((self number: aNumber) possibilityAs: type) equals: expected.
			self assert: ((self number: aNumber) isPossibleAs: type) equals: (#( #possible #possibleLocalOnly ) includes: expected) ]
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> assertType: aType of: someNumbers [

	someNumbers do: [ :each | self assert: (self number: each) type equals: aType ]
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testCanBeInternationallyDialled [

	self deny: (self number: '1 8002530000') canBeDialledFromAbroad.
	#( '1 6502530000' '1 2530000' '64 33316005' '800 12345678' ) do: [ :each |
		self assert: (self number: each) canBeDialledFromAbroad ]
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testCountryWithNoNumberDesc [
	"The test data has a country code for Andorra, but no ranges."

	| number |
	number := self number: '376 12345'.
	self assert: number international equals: '+376 12345'.
	self assert: number e164 equals: '+37612345'.
	self assert: number national equals: '12345'.
	self assert: number type equals: #unknown.
	self deny: number isValid.
	self assert: ((self number: '1 6502530000') dialledFrom: 'AD') equals: '00 1 650 253 0000'
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testGetLengthOfGeographicalAreaCode [

	#( '1 6502530000' 3 '1 8002530000' 0 '44 2070313000' 2 '44 7912345678' 0 '54 1187654321' 2 '54 91187654321' 3 '61 236618300'
	   1 '39 0236618300' 2 '52 3312345678' 2 '65 65218000' 0 '1 650253000' 0 '800 12345678' 0 '86 18912341234' 0 ) pairsDo: [
		:digits
		:size | self assert: ((self number: digits) areaCode ifNil: [ '' ]) size equals: size ]
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testGetLengthOfNationalDestinationCode [

	#( '1 6502530000' 3 '1 8002530000' 3 '44 2070313000' 2 '44 7912345678' 4 '54 1187654321' 2 '54 91187654321' 3 '61 236618300'
	   1 '65 65218000' 4 '1 650253000' 0 '123 6502530000' 0 '800 12345678' 4 '86 18912341234' 3 ) pairsDo: [ :digits :size |
		self assert: ((self number: digits) destinationCode ifNil: [ '' ]) size equals: size ]
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testGetNationalSignificantNumber [
	"The leading zero of an Italian number belongs to it."

	self assert: (self read: '+39 02 3661 8300' in: nil) nationalNumber equals: '0236618300'.
	self assert: (self read: '+39 345 678 901' in: nil) nationalNumber equals: '345678901'.
	self assert: (self read: '+1 650 253 0000' in: nil) nationalNumber equals: '6502530000'.
	self assert: (self read: '+800 1234 5678' in: nil) nationalNumber equals: '12345678'
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testGetNationalSignificantNumberManyLeadingZeros [

	self assert: (self number: '1 00650') nationalNumber equals: '00650'.
	self assert: (self number: '1 00650') significantDigits equals: '650'
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testGetRegionCodeForNumber [

	#( '1 2423651234' 'BS' '1 6502530000' 'US' '44 7912345678' 'GB' '800 12345678' '001' '979 123456789' '001' ) pairsDo: [
		:digits
		:region | self assert: (self number: digits) region equals: region ]
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testIsFixedLine [

	self assertType: #fixedLine of: #( '1 2423651234' '39 0236618300' '44 2070313000' '49 30123456' )
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testIsFixedLineAndMobile [

	self assertType: #fixedLineOrMobile of: #( '1 6502530000' '54 1987654321' )
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testIsMobile [

	self assertType: #mobile of: #( '1 2423570000' '44 7912345678' '39 345678901' '54 91187654321' '49 15123456789' )
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testIsNotPossibleNumber [

	#( '1 65025300001' '800 123456789' '1 253000' '44 300' ) do: [ :each | self deny: (self number: each) isPossible ].
	#( '+1 650 253 00000' 'US' '(650) 253-00000' 'US' 'I want a Pizza' 'US' '253-000' 'US' '1 3000' 'GB' '+44 300' 'GB' '+800 1234 5678 9'
	   '001' ) pairsDo: [ :text :region |
		(self plan numberFrom: text region: region ifUnreadable: [ nil ]) ifNotNil: [ :number | self deny: number isPossible ] ]
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testIsNotValidNumber [

	#( '1 2530000' '39 023661830000' '44 791234567' '49 1234' '64 3316005' '3923 2366' '0 2366' '800 123456789' ) do: [ :each |
		self deny: (self number: each) isValid ]
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testIsNumberGeographical [

	#( '1 2423570000' '800 12345678' ) do: [ :each | self deny: (self number: each) isGeographical ].
	#( '61 236618300' '54 91187654321' '52 12345678900' '52 15512345678' ) do: [ :each |
		self assert: (self number: each) isGeographical ]
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testIsPersonalNumber [

	self assertType: #personalNumber of: #( '44 7031231234' )
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testIsPossibleNumber [

	#( '1 6502530000' '1 2530000' '44 2070313000' '800 12345678' ) do: [ :each | self assert: (self number: each) isPossible ].
	#( '+1 650 253 0000' 'US' '+1 650 GOO OGLE' 'US' '(650) 253-0000' 'US' '253-0000' 'US' '+1 650 253 0000' 'GB' '+44 20 7031 3000'
	   'GB' '(020) 7031 300' 'GB' '7031 3000' 'GB' '3331 6005' 'NZ' '+800 1234 5678' '001' ) pairsDo: [ :text :region |
		self assert: (self read: text in: region) isPossible ]
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testIsPossibleNumberForTypeDifferentTypeLengths [
	"The same digits as in testIsPossibleNumberForTypeWithReason_DifferentTypeLengths."

	self assertPossibilityOf: '54 12345' as: #( fixedLine tooShort general tooShort ).
	self assertPossibilityOf: '54 123456' as: #( general possible fixedLine possible mobile tooShort tollFree tooShort ).
	self assertPossibilityOf: '54 123456789' as: #( general possible fixedLine possible mobile tooShort tollFree tooShort ).
	self assertPossibilityOf: '54 1234567890' as: #( general possible fixedLine possible mobile possible tollFree possible ).
	self assertPossibilityOf: '54 12345678901' as: #( general possible fixedLine tooLong mobile possible tollFree tooLong )
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testIsPossibleNumberForTypeWithReasonDataMissingForSizeReasons [

	self assertPossibilityOf: '55 12345678' as: #( general possibleLocalOnly fixedLine possibleLocalOnly ).
	self assertPossibilityOf: '55 1234567890' as: #( general possible fixedLine possible )
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testIsPossibleNumberForTypeWithReasonFixedLineOrMobile [

	self assertPossibilityOf: '290 1234' as: #( fixedLine tooShort mobile possible fixedLineOrMobile possible ).
	self assertPossibilityOf: '290 12345' as: #( fixedLine tooShort mobile tooLong fixedLineOrMobile invalidLength ).
	self assertPossibilityOf: '290 123456' as: #( fixedLine possible mobile tooLong fixedLineOrMobile possible ).
	self assertPossibilityOf: '290 1234567' as: #( fixedLine tooLong mobile tooLong fixedLineOrMobile tooLong ).
	self assertPossibilityOf: '290 12345678' as: #( tollFree possible fixedLineOrMobile tooLong )
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testIsPossibleNumberForTypeWithReasonLocalOnly [

	self assertPossibilityOf: '49 12' as: #( general possibleLocalOnly fixedLine possibleLocalOnly mobile tooShort )
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testIsPossibleNumberForTypeWithReasonNumberTypeNotSupportedForRegion [

	self
		assertPossibilityOf: '55 12345678'
		as: #( mobile invalidLength fixedLine possibleLocalOnly fixedLineOrMobile possibleLocalOnly ).
	self assertPossibilityOf: '55 1234567' as: #( mobile invalidLength fixedLineOrMobile tooShort fixedLine tooShort ).
	self assertPossibilityOf: '882 1234567' as: #( mobile tooShort fixedLineOrMobile tooShort fixedLine invalidLength ).
	self
		assertPossibilityOf: '979 123456789'
		as: #( mobile invalidLength fixedLine invalidLength fixedLineOrMobile invalidLength premiumRate possible )
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testIsPossibleNumberWithReason [

	#( '1 6502530000' possible '1 2530000' possibleLocalOnly '1 65025300001' tooLong '0 2530000' invalidCountryCode
	   '1 253000' tooShort '65 1234567890' possible '800 123456789' tooLong ) pairsDo: [ :digits :expected |
		self assert: (self number: digits) possibility equals: expected ]
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testIsPremiumRate [

	self
		assertType: #premiumRate
		of: #( '1 9002530000' '39 892123' '44 9187654321' '49 9001654321' '49 90091234567' '979 123456789' )
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testIsSharedCost [

	self assertType: #sharedCost of: #( '44 8431231234' )
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testIsTollFree [

	self assertType: #tollFree of: #( '1 8881234567' '39 803123' '44 8012345678' '49 8001234567' '800 12345678' )
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testIsUnknown [

	self assertType: #unknown of: #( '1 2530000' )
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testIsValidForRegion [

	| reunion |
	self assert: (self number: '1 2423651234') isValid.
	self assert: ((self number: '1 2423651234') isValidForRegion: 'BS').
	self deny: ((self number: '1 2423651234') isValidForRegion: 'US').
	self deny: (self number: '1 2421232345') isValid.
	reunion := self number: '262 262123456'.
	self assert: reunion isValid.
	self assert: (reunion isValidForRegion: 'RE').
	self deny: (reunion isValidForRegion: 'YT').
	self assert: ((self number: '262 269601234') isValidForRegion: 'YT').
	self deny: ((self number: '262 269601234') isValidForRegion: 'RE').
	"The first digits say that this number is from Mayotte, but it is not valid there."
	self deny: ((self number: '262 269123456') isValidForRegion: 'YT').
	self deny: ((self number: '262 269123456') isValidForRegion: 'RE').
	self deny: (self number: '262 269123456') isValid.
	self assert: (self number: '262 269123456') region equals: 'YT'.
	self assert: ((self number: '262 800123456') isValidForRegion: 'YT').
	self assert: ((self number: '262 800123456') isValidForRegion: 'RE').
	self assert: ((self number: '800 12345678') isValidForRegion: '001').
	self deny: ((self number: '800 12345678') isValidForRegion: 'US').
	self deny: ((self number: '800 12345678') isValidForRegion: 'ZZ').
	#( '3923 2366' '0 2366' ) do: [ :each |
			self deny: ((self number: each) isValidForRegion: 'ZZ').
			self deny: ((self number: each) isValidForRegion: '001') ]
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testIsValidNumber [

	#( '1 6502530000' '39 0236618300' '44 7912345678' '800 12345678' '979 123456789' '64 21387835' ) do: [ :each |
		self assert: (self number: each) isValid ]
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testIsVoip [

	self assertType: #voip of: #( '44 5631231234' )
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testTruncateTooLongNumber [

	#( '44 80123456780123' '44 8012345678' '39 02234567890123' '39 02234567890' '1 65025300001' '1 6502530000' '800 123456789'
	   '800 12345678' '39 02234567890' '39 02234567890' ) pairsDo: [ :long :valid |
		self assert: (self number: long) withoutExtraDigits equals: (self number: valid) ].
	#( '1 2401234567' '1 1234' ) do: [ :each | self assert: (self number: each) withoutExtraDigits equals: nil ]
]

{ #category : 'tests' }
PhoneNumberJudgingTest >> testUnknownCountryCallingCode [

	self deny: (self number: '2 12345') isValid.
	self assert: (self number: '2 12345') e164 equals: '+212345'
]
