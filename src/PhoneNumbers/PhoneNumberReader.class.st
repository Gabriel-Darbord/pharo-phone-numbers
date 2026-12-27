"
I read a phone number in a text that a person typed.

```smalltalk
(PhoneNumberReader on: PhoneNumberPlan default region: 'FR') read: '06 12 34 56 78'
```

I take away, one after the other, what stands around the national number: the words before it, the extension, the international prefix and the country code, the national prefix with a carrier code. A text that cannot be read is a `PhoneNumberError`.

plan: the `PhoneNumberPlan` with the rules.
region: where the text was typed. A number without a country code is a number of this region. It can be nil: then only numbers with a country code can be read.
text: what was typed.
number: the `PhoneNumber` that I am making.
"
Class {
	#name : 'PhoneNumberReader',
	#superclass : 'Object',
	#instVars : [
		'plan',
		'region',
		'text',
		'number'
	],
	#category : 'PhoneNumbers-Numbers',
	#package : 'PhoneNumbers',
	#tag : 'Numbers'
}

{ #category : 'instance creation' }
PhoneNumberReader class >> on: aPlan region: aRegion [

	^ self new setPlan: aPlan region: aRegion
]

{ #category : 'reading - addresses' }
PhoneNumberReader >> candidate [
	"Answer the part of the text that holds the number. An address such as `tel:6123-6;phone-context=+65` has its country code at the end."

	| start candidate |
	start := text findString: self contextMark.
	candidate := start = 0
		             ifTrue: [ PhoneNumberSyntax candidateIn: text ]
		             ifFalse: [ self candidateBefore: start context: (self contextFrom: start + self contextMark size) ].
	^ self withoutSubaddress: candidate
]

{ #category : 'reading - addresses' }
PhoneNumberReader >> candidateBefore: aPosition context: aContext [
	"A context that is not the start of a number is the name of a place. It says nothing about the digits. The digits stand before it, after the scheme when there is one."

	| start schemeStart digits |
	start := text first: aPosition - 1.
	schemeStart := start findString: 'tel:'.
	digits := schemeStart = 0
		          ifTrue: [ start ]
		          ifFalse: [ start allButFirst: schemeStart + 3 ].
	^ (aContext beginsWith: '+')
		  ifTrue: [ aContext , digits ]
		  ifFalse: [ digits ]
]

{ #category : 'reading - addresses' }
PhoneNumberReader >> contextFrom: aPosition [

	| stop context |
	stop := text indexOf: $; startingAt: aPosition ifAbsent: [ text size + 1 ].
	context := text copyFrom: aPosition to: stop - 1.
	((PhoneNumberSyntax globalDigitsPattern matches: context) or: [ PhoneNumberSyntax domainNamePattern matches: context ]) ifFalse: [
		self fail: #notANumber ].
	^ context
]

{ #category : 'reading - addresses' }
PhoneNumberReader >> contextMark [

	^ ';phone-context='
]

{ #category : 'reading' }
PhoneNumberReader >> fail: aReason [

	^ PhoneNumberError signal: aReason text: text
]

{ #category : 'reading - country code' }
PhoneNumberReader >> internationalPrefix [

	^ (plan territoryAt: region) ifNotNil: [ :territory | territory internationalPrefix ]
]

{ #category : 'accessing' }
PhoneNumberReader >> number [

	^ number
]

{ #category : 'reading' }
PhoneNumberReader >> read: aString [
	"Answer the number in this text, or signal a PhoneNumberError that says why there is none."

	^ self read: aString ifCountryCodeMissing: [ self fail: #invalidCountryCode ]
]

{ #category : 'reading' }
PhoneNumberReader >> read: aString ifCountryCodeMissing: aBlock [

	| candidate |
	self startOn: (aString ifNil: [ '' ]).
	text size > PhoneNumberSyntax maximumTextSize ifTrue: [ self fail: #tooLong ].
	candidate := self candidate.
	(PhoneNumberSyntax isViable: candidate) ifFalse: [ self fail: #notANumber ].
	((plan includesRegion: region) or: [ PhoneNumberSyntax startsWithPlus: candidate ]) ifFalse: [ aBlock value ].
	PhoneNumberSyntax splitExtensionOf: candidate do: [ :rest :extension |
			number extension: extension.
			self readNationalNumber: (self readCountryCode: rest) ].
	^ number
]

{ #category : 'reading - country code' }
PhoneNumberReader >> readCountryCode: aString [
	"Answer the digits after the country code. A plus that no country code follows can be a mistake: read the text again without it."

	^ self readCountryCode: aString ifUnknown: [
			  | rest digits |
			  rest := PhoneNumberSyntax withoutPlus: aString.
			  rest size = aString size ifTrue: [ self fail: #invalidCountryCode ].
			  digits := self readCountryCode: rest ifUnknown: [ self fail: #invalidCountryCode ].
			  number countryCode ifNil: [ self fail: #invalidCountryCode ].
			  digits ]
]

{ #category : 'reading - country code' }
PhoneNumberReader >> readCountryCode: aString ifUnknown: aBlock [

	| digits |
	digits := self readInternationalPrefix: aString.
	number countryCodeOrigin ifNil: [ ^ self readPlainCountryCode: digits ].
	digits size <= PhoneNumberSyntax minimumSize ifTrue: [ self fail: #tooShortAfterPrefix ].
	1 to: 3 do: [ :size |
			| code |
			code := (digits first: size) asInteger.
			(digits first ~= $0 and: [ plan includesCountryCode: code ]) ifTrue: [
					number countryCode: code.
					^ digits allButFirst: size ] ].
	^ aBlock value
]

{ #category : 'reading - country code' }
PhoneNumberReader >> readInternationalPrefix: aString [
	"Answer the digits after a plus, or after what one dials in my region before a number of another country."

	| digits match rest |
	number countryCodeOrigin: nil.
	digits := PhoneNumberSyntax normalize: aString.
	(PhoneNumberSyntax startsWithPlus: aString) ifTrue: [
			number countryCodeOrigin: #plus.
			^ digits ].
	match := self internationalPrefix ifNotNil: [ :prefix | prefix matchStart: digits ].
	match ifNil: [ ^ digits ].
	rest := digits copyFrom: match stop to: digits size.
	"No country code starts with a zero."
	(rest beginsWith: '0') ifTrue: [ ^ digits ].
	number countryCodeOrigin: #internationalPrefix.
	^ rest
]

{ #category : 'reading - national number' }
PhoneNumberReader >> readNationalNumber: aString [

	| territory |
	territory := self territory.
	aString size < PhoneNumberSyntax minimumSize ifTrue: [ self fail: #tooShort ].
	number nationalNumber: aString.
	territory ifNotNil: [ self readNationalPrefix: aString in: territory ].
	number nationalNumber size < PhoneNumberSyntax minimumSize ifTrue: [ self fail: #tooShort ].
	number nationalNumber size > PhoneNumberSyntax maximumSize ifTrue: [ self fail: #tooLong ].
	number nationalNumber: (PhoneNumberSyntax withoutExtraZeros: number nationalNumber)
]

{ #category : 'reading - national number' }
PhoneNumberReader >> readNationalPrefix: aString in: aTerritory [
	"Take the national prefix away, unless the rest would be too short for a number."

	aTerritory splitNationalPrefixOf: aString do: [ :rest :carrierCode |
			(#( #tooShort #possibleLocalOnly #invalidLength ) includes: (aTerritory possibilityOf: rest)) ifFalse: [
					number
						nationalNumber: rest;
						carrierCode: carrierCode ] ]
]

{ #category : 'reading - country code' }
PhoneNumberReader >> readPlainCountryCode: aString [
	"People also write the country code of my region with nothing before it. It is one when the number is too long with it, or not a number of my region."

	| territory code rest |
	territory := (plan territoryAt: region) ifNil: [ ^ aString ].
	code := territory countryCode printString.
	(aString beginsWith: code) ifFalse: [ ^ aString ].
	rest := territory splitNationalPrefixOf: (aString allButFirst: code size) do: [ :digits :carrierCode | digits ].
	((territory possibilityOf: aString) = #tooLong or: [
		 (territory general matches: aString) not and: [ territory general matches: rest ] ]) ifFalse: [ ^ aString ].
	number
		countryCode: territory countryCode;
		countryCodeOrigin: #plainCountryCode.
	^ rest
]

{ #category : 'reading' }
PhoneNumberReader >> readWithoutCountryCode: aString [
	"Answer the number in this text. When its country code is not known, it is nil: such a number can only be compared."

	^ self read: aString ifCountryCodeMissing: [ ]
]

{ #category : 'initialization' }
PhoneNumberReader >> setPlan: aPlan region: aRegion [

	plan := aPlan.
	region := aRegion.
	self startOn: ''
]

{ #category : 'reading' }
PhoneNumberReader >> startOn: aString [

	text := aString.
	number := PhoneNumber new
		          plan: plan;
		          text: text;
		          yourself
]

{ #category : 'reading - national number' }
PhoneNumberReader >> territory [
	"Answer the rules for the national number. Without a country code in the text, it is a number of my region."

	number countryCode ifNotNil: [ :code | ^ plan territoryForCountryCode: code ].
	^ (plan territoryAt: region) ifNotNil: [ :territory |
			  number
				  countryCode: territory countryCode;
				  countryCodeOrigin: #region.
			  territory ]
]

{ #category : 'reading - addresses' }
PhoneNumberReader >> withoutSubaddress: aString [
	"The part of an address after `;isub=` is for the network of the person who is called."

	| start |
	start := aString findString: ';isub='.
	^ start > 1
		  ifTrue: [ aString copyFrom: 1 to: start - 1 ]
		  ifFalse: [ aString ]
]
