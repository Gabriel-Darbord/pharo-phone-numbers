"
I hold tests of `PhoneNumberUtilTest`.
"
Class {
	#name : 'PhoneNumberComparingTest',
	#superclass : 'PhoneConvertedTestCase',
	#category : 'PhoneNumbers-Tests-Converted',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Converted'
}

{ #category : 'tests' }
PhoneNumberComparingTest >> assertAll: somePairs compareAs: aSymbol [

	somePairs do: [ :each |
		self assert: (self plan compare: (self unescape: each first) with: (self unescape: each second)) equals: aSymbol ]
]

{ #category : 'tests' }
PhoneNumberComparingTest >> nzNumber [

	^ self number: '64 33316005'
]

{ #category : 'tests' }
PhoneNumberComparingTest >> testIsNumberMatchIgnoresSomeFields [

	| one other |
	one := (self number: '55 3121286979' typed: '012 3121286979')
		       countryCodeOrigin: #plus;
		       carrierCode: '12';
		       yourself.
	other := (self number: '55 3121286979' typed: '143121286979')
		         countryCodeOrigin: #region;
		         carrierCode: '14';
		         yourself.
	self assert: (one compareWith: other) equals: #exact.
	self assert: one equals: other
]

{ #category : 'tests' }
PhoneNumberComparingTest >> testIsNumberMatchMatches [

	self
		assertAll:
			#( #( '+64 3 331 6005' '+64 03 331 6005' ) #( '+800 1234 5678' '+80012345678' ) #( '+64 03 331-6005' '+64 03331 6005' )
			   #( '+643 331-6005' '+64033316005' ) #( '+643 331-6005' '+6433316005' ) #( '+64 3 331-6005' '+6433316005' )
			   #( '+64 3 331-6005' 'tel:+64-3-331-6005;isub=123' ) #( '+1800 siX-Flags' '+1 800 7493 5247' )
			   #( '+64 3 331-6005 extn 1234' '+6433316005#1234' ) #( '+64 3 331-6005 ext. 1234' '+6433316005;1234' )
			   #( '+7 423 202-25-11 ext 100' '+7 4232022511 \u0434\u043E\u0431. 100' ) )
		compareAs: #exact.
	self assert: (self plan compareNumber: self nzNumber with: '+6403 331 6005') equals: #exact.
	self assert: (self plan compareNumber: (self nzNumber withExtension: '3456') with: '+643 331 6005 ext 3456') equals: #exact.
	self assert: (self plan compareNumber: (self nzNumber withExtension: '') with: '+6403 331 6005') equals: #exact.
	self assert: ((self nzNumber withExtension: '') compareWith: self nzNumber) equals: #exact
]

{ #category : 'tests' }
PhoneNumberComparingTest >> testIsNumberMatchNonMatches [

	self
		assertAll: #( #( '03 331 6005' '03 331 6006' ) #( '+800 1234 5678' '+1 800 1234 5678' ) #( '+64 3 331-6005' '+16433316005' )
			   #( '+64 3 331-6005' '+6133316005' ) #( '+64 3 331-6005 extn 1234' '0116433316005#1235' )
			   #( '+64 3 331-6005 extn 1234' 'tel:+64-3-331-6005;ext=1235' ) #( '+64 3 331-6005 ext.1235' '3 331 6005#1234' ) )
		compareAs: #different.
	self
		assertAll: #( #( '4' '3 331 6043' ) #( '+43' '+64 3 331 6005' ) #( '+43' '64 3 331 6005' ) #( 'Dog' '64 3 331 6005' ) )
		compareAs: #notANumber
]

{ #category : 'tests' }
PhoneNumberComparingTest >> testIsNumberMatchNsnMatches [

	self
		assertAll: #( #( '+64 3 331-6005' '03 331 6005' ) #( '+64 3 331-6005' 'tel:03-331-6005;isub=1234;phone-context=abc.nz' )
			   #( '+1 650-253 0000' '1 650 253 0000' ) #( '1 650-253 0000' '1 650 253 0000' ) #( '1 650-253 0000' '+1 650 253 0000' ) )
		compareAs: #nationalNumber.
	self assert: (self plan compareNumber: self nzNumber with: '03 331 6005') equals: #nationalNumber.
	"The second text has the country code of the first number, but it does not say so: it is no exact match."
	self assert: (self plan compareNumber: self nzNumber with: '(64-3) 331 6005') equals: #nationalNumber.
	#( '1-650-253-0000' '6502530000' ) do: [ :text |
		self assert: (self plan compareNumber: (self number: '1 6502530000') with: text) equals: #nationalNumber ].
	self assert: (self plan compareNumber: (self number: '41 6502530000') with: '1-650-253-0000') equals: #ending
]

{ #category : 'tests' }
PhoneNumberComparingTest >> testIsNumberMatchShortMatchIfDiffNumLeadingZeros [

	self assert: ((self number: '64 033316005') compareWith: (self number: '64 0033316005')) equals: #ending.
	self assert: (self nzNumber compareWith: (self number: '64 033316005')) equals: #ending
]

{ #category : 'tests' }
PhoneNumberComparingTest >> testIsNumberMatchShortNsnMatches [

	self
		assertAll: #( #( '+64 3 331-6005' '331 6005' ) #( '+64 3 331-6005' 'tel:331-6005;phone-context=abc.nz' )
			   #( '+64 3 331-6005' 'tel:331-6005;isub=1234;phone-context=abc.nz' )
			   #( '+64 3 331-6005' 'tel:331-6005;isub=1234;phone-context=abc.nz;a=%A1' )
			   #( '3 331-6005' '03 331 6005' ) #( '3 331-6005' '331 6005' ) #( '3 331-6005' 'tel:331-6005;phone-context=abc.nz' )
			   #( '3 331-6005' '+64 331 6005' ) #( '03 331-6005' '331 6005' ) #( '1 234 345 6789' '345 6789' )
			   #( '+1 (234) 345 6789' '345 6789' ) #( '+64 3 331-6005' '3 331 6005#1234' ) )
		compareAs: #ending.
	self assert: ((self number: '39 01234') compareWith: (self number: '39 1234')) equals: #ending.
	self assert: ((self number: '39 1234' extension: '1234') compareWith: (self number: '39 1234')) equals: #ending
]
