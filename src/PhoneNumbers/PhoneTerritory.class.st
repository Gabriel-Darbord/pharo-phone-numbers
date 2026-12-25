"
I am the rules for the phone numbers of one country, one part of a country with its own rules, or one service of the whole world.

```smalltalk
(PhoneNumberPlan default territoryAt: 'FR') countryCode. ""33""
```

region: two letters such as `FR`, or `001` for a service of the whole world.
name: my name in English, or nil.
countryCode: the number after the `+`.
internationalPrefix: a pattern for what one dials here before a number of another country, or nil.
preferredInternationalPrefix: the one to write when there are several, or nil.
nationalPrefix: what one dials before a number inside the country, such as `0`, or nil.
nationalPrefixForParsing: a pattern for the national prefix, with a carrier code when the country has them, or nil.
nationalPrefixTransformRule: what stands in the place of that prefix, or nil when it only goes away.
preferredExtensionPrefix: the text before an extension, or nil.
leadingDigits: a pattern for the first digits when they are enough to know me among the regions with my country code, or nil.
isMobilePortable: true when a person can change carrier and keep the number.
formats: a collection of `PhoneFormat`. The first that suits a number is used.
internationalFormats: the formats to use after a country code.
ranges: a dictionary from the type of a number to its `PhoneNumberRange`.
"
Class {
	#name : 'PhoneTerritory',
	#superclass : 'Object',
	#instVars : [
		'region',
		'name',
		'countryCode',
		'internationalPrefix',
		'preferredInternationalPrefix',
		'nationalPrefix',
		'nationalPrefixForParsing',
		'nationalPrefixTransformRule',
		'preferredExtensionPrefix',
		'leadingDigits',
		'isMobilePortable',
		'formats',
		'internationalFormats',
		'ranges'
	],
	#category : 'PhoneNumbers-Rules',
	#package : 'PhoneNumbers',
	#tag : 'Rules'
}

{ #category : 'accessing' }
PhoneTerritory class >> exampleTypes [
	"Answer the types in the order in which an example is searched for a service of the whole world."

	^ #( #mobile #tollFree #sharedCost #voip #voicemail #uan #premiumRate )
]

{ #category : 'accessing' }
PhoneTerritory class >> nonGeographicalRegion [
	"Answer the code of the whole world, for services such as +800 that no country owns."

	^ '001'
]

{ #category : 'accessing' }
PhoneTerritory class >> orderedTypes [
	"Answer the types in the order in which a number is judged. Ranges can overlap, and the first one wins."

	^ #( #premiumRate #tollFree #sharedCost #voip #personalNumber #pager #uan #voicemail #fixedLine #mobile )
]

{ #category : 'accessing' }
PhoneTerritory class >> otherRanges [
	"Answer the ranges that are not types of numbers."

	^ #( #general #noInternationalDialling )
]

{ #category : 'accessing' }
PhoneTerritory >> addFormat: aFormat [

	^ formats add: aFormat
]

{ #category : 'accessing' }
PhoneTerritory >> addRange: aRange [

	^ ranges at: aRange type put: aRange
]

{ #category : 'judging' }
PhoneTerritory >> claims: aNationalNumber [
	"Answer whether this number is one of mine, and not of another region with the same country code. The first digits are enough where the data gives them."

	^ leadingDigits ifNil: [ self includes: aNationalNumber ] ifNotNil: [ leadingDigits matchesStart: aNationalNumber ]
]

{ #category : 'accessing' }
PhoneTerritory >> countryCode [

	^ countryCode
]

{ #category : 'accessing' }
PhoneTerritory >> countryCode: anInteger [

	countryCode := anInteger
]

{ #category : 'accessing' }
PhoneTerritory >> exampleOf: aType [
	"Answer the national number that the data gives as an example of this type, or nil. An example of a fixed line stands for #fixedLineOrMobile."

	^ (self rangesOf: aType) ifEmpty: [ nil ] ifNotEmpty: [ :some | some first example ]
]

{ #category : 'judging' }
PhoneTerritory >> formatFor: aNationalNumber among: someFormats [
	"Answer the first format that suits this number, or nil."

	^ someFormats detect: [ :each | each suits: aNationalNumber ] ifNone: [ nil ]
]

{ #category : 'accessing' }
PhoneTerritory >> formats [

	^ formats
]

{ #category : 'accessing' }
PhoneTerritory >> general [

	^ ranges at: #general
]

{ #category : 'testing' }
PhoneTerritory >> hasInternationalFormats [

	^ formats anySatisfy: [ :each | each hasInternationalTemplate ]
]

{ #category : 'testing' }
PhoneTerritory >> includes: aNationalNumber [

	^ (self typeOf: aNationalNumber) ~= #unknown
]

{ #category : 'initialization' }
PhoneTerritory >> initialize [

	super initialize.
	isMobilePortable := false.
	formats := OrderedCollection new.
	ranges := Dictionary new
]

{ #category : 'accessing' }
PhoneTerritory >> internationalFormats [
	"The data gives international formats only to the territories where they differ. The others use their national ones."

	^ internationalFormats ifNil: [
			  internationalFormats := self hasInternationalFormats
				                          ifTrue: [ (formats collect: [ :each | each asInternational ]) reject: #isNil ]
				                          ifFalse: [ formats ] ]
]

{ #category : 'accessing' }
PhoneTerritory >> internationalPrefix [

	^ internationalPrefix
]

{ #category : 'accessing' }
PhoneTerritory >> internationalPrefix: aString [

	internationalPrefix := PhonePattern on: aString
]

{ #category : 'judging' }
PhoneTerritory >> is: aNationalNumber in: aType [

	^ (self rangeOf: aType) ifNil: [ false ] ifNotNil: [ :range | range includes: aNationalNumber ]
]

{ #category : 'testing' }
PhoneTerritory >> isMobilePortable [

	^ isMobilePortable
]

{ #category : 'testing' }
PhoneTerritory >> isMobilePortable: aBoolean [

	isMobilePortable := aBoolean
]

{ #category : 'testing' }
PhoneTerritory >> isNonGeographical [

	^ region = self class nonGeographicalRegion
]

{ #category : 'accessing' }
PhoneTerritory >> leadingDigits [

	^ leadingDigits
]

{ #category : 'accessing' }
PhoneTerritory >> leadingDigits: aString [

	leadingDigits := PhonePattern on: aString
]

{ #category : 'judging' }
PhoneTerritory >> lengthsOf: aType [
	"Answer the lengths that a number of this type can have, sorted."

	| lengths |
	lengths := (self rangesOf: aType) flatCollect: [ :range | range lengths ifEmpty: [ self general lengths ] ].
	^ lengths asSet asArray sort
]

{ #category : 'judging' }
PhoneTerritory >> localLengthsOf: aType [

	^ (self rangesOf: aType) flatCollect: [ :range | range localLengths ]
]

{ #category : 'accessing' }
PhoneTerritory >> name [

	^ name
]

{ #category : 'accessing' }
PhoneTerritory >> name: aString [

	name := aString
]

{ #category : 'accessing' }
PhoneTerritory >> nationalPrefix [

	^ nationalPrefix
]

{ #category : 'accessing' }
PhoneTerritory >> nationalPrefix: aString [

	nationalPrefix := aString
]

{ #category : 'accessing' }
PhoneTerritory >> nationalPrefixForParsing [

	^ nationalPrefixForParsing ifNil: [ nationalPrefix ifNotNil: [ nationalPrefixForParsing := PhonePattern on: nationalPrefix ] ]
]

{ #category : 'accessing' }
PhoneTerritory >> nationalPrefixForParsing: aString [

	nationalPrefixForParsing := PhonePattern on: aString
]

{ #category : 'accessing' }
PhoneTerritory >> nationalPrefixTransformRule [

	^ nationalPrefixTransformRule
]

{ #category : 'accessing' }
PhoneTerritory >> nationalPrefixTransformRule: aString [

	nationalPrefixTransformRule := aString
]

{ #category : 'accessing' }
PhoneTerritory >> onlyInternationalPrefix [
	"Answer the digits of the international prefix, or nil when it depends on the carrier."

	internationalPrefix ifNil: [ ^ nil ].
	^ (PhoneNumberSyntax singlePrefixPattern matches: internationalPrefix source) ifTrue: [ internationalPrefix source ]
]

{ #category : 'judging' }
PhoneTerritory >> possibilityOf: aNationalNumber [

	^ self possibilityOf: aNationalNumber type: #general
]

{ #category : 'judging' }
PhoneTerritory >> possibilityOf: aNationalNumber type: aType [
	"Look at the length only. Answer #possible, #possibleLocalOnly, #tooShort, #tooLong, or #invalidLength when shorter and longer numbers exist but not this length."

	| lengths size |
	size := aNationalNumber size.
	lengths := self lengthsOf: aType.
	lengths ifEmpty: [ ^ #invalidLength ].
	((self localLengthsOf: aType) includes: size) ifTrue: [ ^ #possibleLocalOnly ].
	size < lengths first ifTrue: [ ^ #tooShort ].
	size > lengths last ifTrue: [ ^ #tooLong ].
	^ (lengths includes: size)
		  ifTrue: [ #possible ]
		  ifFalse: [ #invalidLength ]
]

{ #category : 'accessing' }
PhoneTerritory >> preferredExtensionPrefix [

	^ preferredExtensionPrefix
]

{ #category : 'accessing' }
PhoneTerritory >> preferredExtensionPrefix: aString [

	preferredExtensionPrefix := aString
]

{ #category : 'accessing' }
PhoneTerritory >> preferredInternationalPrefix [

	^ preferredInternationalPrefix
]

{ #category : 'accessing' }
PhoneTerritory >> preferredInternationalPrefix: aString [

	preferredInternationalPrefix := aString
]

{ #category : 'accessing' }
PhoneTerritory >> prefixToDialAbroad [
	"Answer what one dials here before the number of another country, or nil when there are several ways and none is preferred."

	^ preferredInternationalPrefix ifNil: [ self onlyInternationalPrefix ]
]

{ #category : 'printing' }
PhoneTerritory >> printOn: aStream [

	super printOn: aStream.
	aStream
		nextPut: $(;
		print: region;
		nextPutAll: ' +';
		print: countryCode;
		nextPut: $)
]

{ #category : 'accessing' }
PhoneTerritory >> rangeOf: aType [
	"Answer my numbers of this type, or nil when I have none."

	^ ranges at: aType ifAbsent: [ nil ]
]

{ #category : 'judging' }
PhoneTerritory >> rangesOf: aType [

	^ (aType = #fixedLineOrMobile
		   ifTrue: [ #( #fixedLine #mobile ) ]
		   ifFalse: [ { aType } ]) collect: [ :each | self rangeOf: each ] thenReject: #isNil
]

{ #category : 'reading' }
PhoneTerritory >> readCountryCode: aString [

	countryCode := aString asInteger
]

{ #category : 'reading' }
PhoneTerritory >> readIsMobilePortable: aString [

	isMobilePortable := true
]

{ #category : 'reading' }
PhoneTerritory >> readLeadingDigits: aString [

	self leadingDigits: aString
]

{ #category : 'accessing' }
PhoneTerritory >> region [

	^ region
]

{ #category : 'accessing' }
PhoneTerritory >> region: aString [

	region := aString
]

{ #category : 'reading' }
PhoneTerritory >> splitNationalPrefixOf: aNumber do: aBlock [
	"Give the national number without its national prefix and the carrier code that stood in it, or nil, to the block."

	^ self splitNationalPrefixOf: aNumber do: aBlock ifNone: [ aBlock value: aNumber value: nil ]
]

{ #category : 'reading' }
PhoneTerritory >> splitNationalPrefixOf: aNumber do: aBlock ifNone: anotherBlock [
	"The prefix stays when the number is one of mine with it and not without it."

	| match lastGroup isReplaced rest groupCount |
	match := (aNumber isEmpty or: [ self nationalPrefixForParsing isNil ]) ifFalse: [ nationalPrefixForParsing matchStart: aNumber ].
	match ifNil: [ ^ anotherBlock value ].
	groupCount := match groupCount.
	lastGroup := groupCount = 0
		             ifTrue: [ match contents ]
		             ifFalse: [ match group: groupCount ].
	isReplaced := nationalPrefixTransformRule isNotNil and: [ lastGroup isNotNil ].
	rest := isReplaced
		        ifTrue: [ nationalPrefixForParsing replaceFirstIn: aNumber with: nationalPrefixTransformRule ]
		        ifFalse: [ aNumber copyFrom: match stop to: aNumber size ].
	((self general matches: aNumber) and: [ (self general matches: rest) not ]) ifTrue: [ ^ anotherBlock value ].
	^ aBlock value: rest value: ((lastGroup isNotNil and: [
				    groupCount > (isReplaced
					     ifTrue: [ 1 ]
					     ifFalse: [ 0 ]) ]) ifTrue: [ match group: 1 ])
]

{ #category : 'testing' }
PhoneTerritory >> startsWithNationalPrefix: someDigits [

	^ self splitNationalPrefixOf: someDigits do: [ :rest :carrierCode | true ] ifNone: [ false ]
]

{ #category : 'judging' }
PhoneTerritory >> typeOf: aNationalNumber [
	"Answer the type of this number, or #unknown when it is not one of mine."

	| type |
	(self general includes: aNationalNumber) ifFalse: [ ^ #unknown ].
	type := self class orderedTypes detect: [ :each | self is: aNationalNumber in: each ] ifNone: [ ^ #unknown ].
	type = #fixedLine ifFalse: [ ^ type ].
	^ (self is: aNationalNumber in: #mobile)
		  ifTrue: [ #fixedLineOrMobile ]
		  ifFalse: [ type ]
]

{ #category : 'accessing' }
PhoneTerritory >> types [
	"Answer the types of numbers that I have, sorted. #fixedLineOrMobile is not one of them: such a number is in two ranges."

	^ (ranges keys reject: [ :each | self class otherRanges includes: each ]) asArray sort
]
