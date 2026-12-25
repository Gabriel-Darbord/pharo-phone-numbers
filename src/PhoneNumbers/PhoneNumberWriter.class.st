"
I write a phone number in the forms that people and machines use. `PhoneNumber` sends me its messages.

```smalltalk
(PhoneNumberWriter on: (PhoneNumber fromString: '+33612345678')) dialledFrom: 'US'. ""'011 33 6 12 34 56 78'""
```

number: the `PhoneNumber`.
plan: its `PhoneNumberPlan`.
territory: the rules of the main region with its country code, or nil. They say how to write the numbers of all these regions.
"
Class {
	#name : 'PhoneNumberWriter',
	#superclass : 'Object',
	#instVars : [
		'number',
		'plan',
		'territory'
	],
	#category : 'PhoneNumbers-Numbers',
	#package : 'PhoneNumbers',
	#tag : 'Numbers'
}

{ #category : 'instance creation' }
PhoneNumberWriter class >> on: aPhoneNumber [

	^ self new setNumber: aPhoneNumber
]

{ #category : 'private' }
PhoneNumberWriter >> addressOf: someDigits [

	territory ifNil: [ ^ number nationalNumber ].
	^ String streamContents: [ :stream |
			  stream
				  nextPutAll: 'tel:+';
				  print: number countryCode;
				  nextPut: $-;
				  nextPutAll: (PhoneNumberSyntax withDashes: someDigits).
			  number extension ifNotNil: [ :extension |
					  stream
						  nextPutAll: ';ext=';
						  nextPutAll: extension ] ]
]

{ #category : 'writing - as typed' }
PhoneNumberWriter >> asTypedIn: aRegion [
	"Answer the number with the spaces of its country, and with the prefixes that were typed and no others. When a form would change the digits that were typed, answer the text itself."

	| result format |
	format := territory ifNotNil: [ self formatAmong: territory formats ].
	(format isNil and: [ number text isNotNil ]) ifTrue: [ ^ number text ].
	result := self formOfOriginIn: aRegion.
	number text isEmptyOrNil ifTrue: [ ^ result ].
	^ (PhoneNumberSyntax dialledCharactersOf: result) = (PhoneNumberSyntax dialledCharactersOf: number text)
		  ifTrue: [ result ]
		  ifFalse: [ number text ]
]

{ #category : 'writing - from a place' }
PhoneNumberWriter >> dialledFrom: aRegion [
	"Answer what one dials in this region. Nobody knows what to dial in an unknown region: answer the international form."

	| origin |
	origin := (plan territoryAt: aRegion) ifNil: [ ^ self international ].
	territory ifNil: [ ^ number nationalNumber ].
	origin countryCode = number countryCode ifTrue: [ ^ self longDistancePrefix , self national ].
	^ self prefix: origin prefixToDialAbroad to: self internationalDigits , self extension
]

{ #category : 'private' }
PhoneNumberWriter >> dialledFromMobileAtHomeAs: aType [
	"The data does not say these rules. In Brazil a call needs the code of a carrier. In North America the long form works from everywhere, but short numbers have only their own form. In Mexico, Chile and Uzbekistan mobile phones want the country code."

	| isPersonal needsCountryCode |
	isPersonal := #( #fixedLine #mobile #fixedLineOrMobile ) includes: aType.
	(territory region = 'BR' and: [ isPersonal ]) ifTrue: [
		^ number carrierCode ifNil: [ '' ] ifNotNil: [ :code | self nationalWithCarrierCode: code ] ].
	needsCountryCode := territory region = 'US'
		                    ifTrue: [ (territory possibilityOf: number nationalNumber) ~= #tooShort ]
		                    ifFalse: [
		                    territory isNonGeographical or: [ isPersonal and: [ #( 'MX' 'CL' 'UZ' ) includes: territory region ] ] ].
	^ (needsCountryCode and: [ number canBeDialledFromAbroad ])
		  ifTrue: [ self international ]
		  ifFalse: [ self national ]
]

{ #category : 'writing - from a place' }
PhoneNumberWriter >> dialledFromMobileIn: aRegion [
	"Answer what one dials on a mobile phone of this region, or an empty string when the number cannot be reached from there. A mobile phone needs no international prefix: it knows the plus."

	| type |
	territory ifNil: [ ^ number text ifNil: [ '' ] ].
	number extension ifNotNil: [ ^ (self class on: (number withExtension: nil)) dialledFromMobileIn: aRegion ].
	type := number type.
	aRegion = territory region ifFalse: [
			^ (type ~= #unknown and: [ number canBeDialledFromAbroad ])
				  ifTrue: [ self international ]
				  ifFalse: [ '' ] ].
	^ self dialledFromMobileAtHomeAs: type
]

{ #category : 'writing - from a place' }
PhoneNumberWriter >> dialledWithLettersFrom: aRegion [
	"Answer what one dials in this region, with the letters that were typed, as in 1-800-FLOWERS."

	| typed origin prefix |
	number text isEmptyOrNil ifTrue: [ ^ self dialledFrom: aRegion ].
	territory ifNil: [ ^ number text ].
	typed := self typedNationalNumber.
	origin := plan territoryAt: aRegion.
	(origin isNotNil and: [ origin countryCode = number countryCode ]) ifTrue: [ ^ self typedNumber: typed asIn: origin ].
	prefix := origin ifNotNil: [ origin onlyInternationalPrefix ifNil: [ origin prefixToDialAbroad ] ].
	^ self prefix: prefix to: (PhoneNumberSyntax splitExtensionOf: typed do: [ :rest :extension | rest ]) , self extension
]

{ #category : 'writing' }
PhoneNumberWriter >> digitGroups [
	"Answer the groups of digits of the international form, without the country code."

	^ self internationalDigits substrings: (self internationalDigits reject: [ :each | each isDigit ])
]

{ #category : 'private' }
PhoneNumberWriter >> digitsWith: someFormats [

	^ (self formatAmong: someFormats) ifNil: [ number nationalNumber ] ifNotNil: [ :format | format write: number nationalNumber ]
]

{ #category : 'writing' }
PhoneNumberWriter >> e164 [

	self isOnlyZeros ifFalse: [ ^ self plus: number nationalNumber separator: '' ].
	^ number countryCodeOrigin = #region
		  ifTrue: [ self plus: number text separator: '' ]
		  ifFalse: [ number text ]
]

{ #category : 'private' }
PhoneNumberWriter >> extension [

	number extension ifNil: [ ^ '' ].
	territory ifNil: [ ^ '' ].
	^ (territory preferredExtensionPrefix ifNil: [ ' ext. ' ]) , number extension
]

{ #category : 'private' }
PhoneNumberWriter >> formOfOriginIn: aRegion [

	number countryCodeOrigin = #plus ifTrue: [ ^ self international ].
	number countryCodeOrigin = #internationalPrefix ifTrue: [ ^ self dialledFrom: aRegion ].
	number countryCodeOrigin = #plainCountryCode ifTrue: [ ^ self international allButFirst ].
	^ self isNationalPrefixMissing
		  ifTrue: [ self nationalWithoutPrefix ]
		  ifFalse: [ self national ]
]

{ #category : 'private' }
PhoneNumberWriter >> formatAmong: someFormats [
	"Answer the first format that suits my number, or nil."

	^ someFormats detect: [ :each | each suits: number nationalNumber ] ifNone: [ nil ]
]

{ #category : 'writing' }
PhoneNumberWriter >> international [

	self isOnlyZeros ifTrue: [ ^ number text ].
	^ self plus: self internationalDigits , self extension separator: ' '
]

{ #category : 'private' }
PhoneNumberWriter >> internationalDigits [

	territory ifNil: [ ^ number nationalNumber ].
	^ self digitsWith: territory internationalFormats
]

{ #category : 'writing - with formats' }
PhoneNumberWriter >> internationalWith: someFormats [

	territory ifNil: [ ^ number nationalNumber ].
	^ self plus: (self digitsWith: someFormats) , self extension separator: ' '
]

{ #category : 'private' }
PhoneNumberWriter >> isNationalPrefixMissing [
	"Answer whether the national form of my number has a national prefix that was not typed."

	| prefix rule start |
	number countryCodeOrigin = #region ifFalse: [ ^ false ].
	territory isNonGeographical ifTrue: [ ^ false ].
	prefix := (territory nationalPrefix ifNil: [ ^ false ]) copyWithout: $~.
	(self wasTypedWith: prefix) ifTrue: [ ^ false ].
	rule := (self formatAmong: territory formats) ifNil: [ ^ false ] ifNotNil: [ :format | format nationalPrefixRule ].
	start := rule findString: '$1'.
	^ start > 1 and: [ (PhoneNumberSyntax digitsOf: (rule first: start - 1)) isNotEmpty ]
]

{ #category : 'private' }
PhoneNumberWriter >> isOnlyZeros [
	"A number such as 000 is no number. What was typed says more than any form of it."

	^ number text isEmptyOrNil not and: [ number significantDigits = '0' ]
]

{ #category : 'private' }
PhoneNumberWriter >> longDistancePrefix [
	"In North America one dials the country code before every number of another area."

	^ number countryCode = 1
		  ifTrue: [ '1 ' ]
		  ifFalse: [ '' ]
]

{ #category : 'writing' }
PhoneNumberWriter >> national [

	self isOnlyZeros ifTrue: [ ^ number text ].
	^ self nationalWithCarrierCode: nil
]

{ #category : 'writing - with formats' }
PhoneNumberWriter >> nationalWith: someFormats [
	"The rule for the national prefix can have $NP for the prefix of the country and $FG for the first group."

	territory ifNil: [ ^ number nationalNumber ].
	^ ((self formatAmong: someFormats)
		   ifNil: [ number nationalNumber ]
		   ifNotNil: [ :format | (self withPrefixOfTheCountry: format) writeNational: number nationalNumber ]) , self extension
]

{ #category : 'writing' }
PhoneNumberWriter >> nationalWithCarrierCode: aString [

	territory ifNil: [ ^ number nationalNumber ].
	^ (self formatAmong: territory formats)
		  ifNil: [ number nationalNumber , self extension ]
		  ifNotNil: [ :format | (format writeNational: number nationalNumber carrierCode: aString) , self extension ]
]

{ #category : 'private' }
PhoneNumberWriter >> nationalWithoutPrefix [

	^ (self digitsWith: territory formats) , self extension
]

{ #category : 'private' }
PhoneNumberWriter >> plus: aString separator: aSeparator [

	number countryCode ifNil: [ ^ aString ].
	territory ifNil: [ aSeparator ifNotEmpty: [ ^ number nationalNumber ] ].
	^ String streamContents: [ :stream |
			  stream
				  nextPut: $+;
				  print: number countryCode;
				  nextPutAll: aSeparator;
				  nextPutAll: aString ]
]

{ #category : 'private' }
PhoneNumberWriter >> prefix: aPrefix to: aString [
	"Without a prefix, a plus says that the country code comes next."

	aPrefix ifNil: [ ^ self plus: aString separator: ' ' ].
	^ String streamContents: [ :stream |
			  stream
				  nextPutAll: aPrefix;
				  space;
				  print: number countryCode;
				  space;
				  nextPutAll: aString ]
]

{ #category : 'writing' }
PhoneNumberWriter >> rfc3966 [

	self isOnlyZeros ifTrue: [ ^ number text ].
	^ self addressOf: self internationalDigits
]

{ #category : 'writing - with formats' }
PhoneNumberWriter >> rfc3966With: someFormats [

	^ self addressOf: (self digitsWith: someFormats)
]

{ #category : 'initialization' }
PhoneNumberWriter >> setNumber: aPhoneNumber [

	number := aPhoneNumber.
	plan := number plan.
	territory := number mainTerritory
]

{ #category : 'private' }
PhoneNumberWriter >> typedNationalNumber [
	"Answer the digits, the letters and the punctuation that were typed, from the first digits of the national number."

	| typed start |
	typed := PhoneNumberSyntax groupsOf: number text.
	start := number nationalNumber size > 3
		         ifTrue: [ typed findString: (number nationalNumber first: 3) ]
		         ifFalse: [ 1 ].
	^ typed allButFirst: (start - 1 max: 0)
]

{ #category : 'private' }
PhoneNumberWriter >> typedNumber: aString asIn: aTerritory [
	"Put the national prefix before what was typed."

	| format |
	number countryCode = 1 ifTrue: [ ^ self longDistancePrefix , aString ].
	format := (self formatAmong: aTerritory formats) ifNil: [ ^ aString ].
	^ (PhoneFormat pattern: '(\d+)(.*)' template: '$1$2')
		  nationalPrefixRule: format nationalPrefixRule;
		  writeNational: aString
]

{ #category : 'private' }
PhoneNumberWriter >> wasTypedWith: aNationalPrefix [
	"The digits of the prefix can also be the first digits of the number: the rest must be a valid number."

	| digits |
	digits := PhoneNumberSyntax digitsOf: number text.
	(digits beginsWith: aNationalPrefix) ifFalse: [ ^ false ].
	^ (plan numberFrom: (digits allButFirst: aNationalPrefix size) region: territory region ifUnreadable: [ ^ false ]) isValid
]

{ #category : 'private' }
PhoneNumberWriter >> withPrefixOfTheCountry: aFormat [

	| rule |
	aFormat nationalPrefixRule ifEmpty: [ ^ aFormat ].
	rule := territory nationalPrefix
		        ifNil: [ '' ]
		        ifNotNil: [ :prefix | (aFormat nationalPrefixRule copyReplaceAll: '$NP' with: prefix) copyReplaceAll: '$FG' with: '$1' ].
	^ aFormat withNationalPrefixRule: rule
]
