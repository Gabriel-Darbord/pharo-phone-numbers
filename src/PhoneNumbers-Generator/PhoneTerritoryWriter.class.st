"
I turn the element of one territory, in the XML files of libphonenumber, into the text that `PhoneTerritoryReader` reads.

I apply the rules that the build tool of libphonenumber applies to these files:

- the blanks inside the patterns go away;
- the rules of a territory count for each of its formats that has no rule of its own;
- `$NP` becomes the national prefix, and `$FG` becomes `$1`;
- the lengths of all the numbers of a territory are those of its ranges together;
- a range with the same lengths as its territory does not repeat them.

element: the element of the territory.
lengthSource: the names of the ranges that give the lengths of the territory, or nil for all of them.
stream: the text I write.
"
Class {
	#name : 'PhoneTerritoryWriter',
	#superclass : 'Object',
	#instVars : [
		'element',
		'lengthSource',
		'stream'
	],
	#category : 'PhoneNumbers-Generator',
	#package : 'PhoneNumbers-Generator'
}

{ #category : 'accessing' }
PhoneTerritoryWriter class >> rangeNames [

	^ #( 'noInternationalDialling' 'fixedLine' 'mobile' 'pager' 'tollFree' 'premiumRate' 'sharedCost' 'personalNumber'
	     'voip' 'uan' 'voicemail' 'shortCode' 'standardRate' 'carrierSpecific' 'emergency' 'smsServices' )
]

{ #category : 'converting' }
PhoneTerritoryWriter class >> textOf: anElement [

	^ (self new setElement: anElement lengthSource: nil) contents
]

{ #category : 'converting' }
PhoneTerritoryWriter class >> textOfShortNumbers: anElement [
	"The lengths of the short numbers are those of the range shortCode alone."

	^ (self new setElement: anElement lengthSource: #( 'shortCode' )) contents
]

{ #category : 'reading' }
PhoneTerritoryWriter >> allLengthsNamed: aName [

	| sources |
	sources := self rangeElements select: [ :each |
		           lengthSource ifNil: [ each name ~= 'noInternationalDialling' ] ifNotNil: [ lengthSource includes: each name ] ].
	^ (sources flatCollect: [ :each | self lengthsNamed: aName of: each ]) asSet asArray sort
]

{ #category : 'writing' }
PhoneTerritoryWriter >> contents [

	^ String streamContents: [ :aStream |
			  stream := aStream.
			  self
				  writeTerritory;
				  writeFormats;
				  writeRanges ]
]

{ #category : 'reading' }
PhoneTerritoryWriter >> countryName [
	"The comment before a territory gives its English name, such as 'France (FR)'."

	| suffix |
	suffix := ' (' , ((element attributeAt: 'id') ifNil: [ ^ nil ]) , ')'.
	^ element comments detect: [ :each | each endsWith: suffix ] ifFound: [ :each | each allButLast: suffix size ] ifNone: [ nil ]
]

{ #category : 'reading' }
PhoneTerritoryWriter >> lengthsIn: aString [
	"Read '7' or '[6-9]'."

	| bounds |
	bounds := (aString substrings: '[-]') collect: [ :each | each asInteger ].
	^ (bounds first to: bounds last) asArray
]

{ #category : 'reading' }
PhoneTerritoryWriter >> lengthsNamed: aName of: aRangeElement [

	| text |
	text := ((aRangeElement childNamed: 'possibleLengths') ifNil: [ ^ #(  ) ]) attributeAt: aName.
	text ifNil: [ ^ #(  ) ].
	^ (text substrings: ',') flatCollect: [ :part | self lengthsIn: part ] as: Array
]

{ #category : 'private' }
PhoneTerritoryWriter >> listOf: someIntegers [

	^ ' ' join: (someIntegers collect: [ :each | each printString ])
]

{ #category : 'reading' }
PhoneTerritoryWriter >> rangeElements [

	^ element children select: [ :each | self class rangeNames includes: each name ]
]

{ #category : 'reading' }
PhoneTerritoryWriter >> ruleNamed: aName of: aFormatElement [

	| rule |
	rule := (self settingNamed: aName of: aFormatElement) ifNil: [ ^ nil ].
	rule := rule copyReplaceAll: '$NP' with: ((element attributeAt: 'nationalPrefix') ifNil: [ '' ]).
	^ rule copyReplaceAll: '$FG' with: '$1'
]

{ #category : 'initialization' }
PhoneTerritoryWriter >> setElement: anElement lengthSource: someNames [

	element := anElement.
	lengthSource := someNames
]

{ #category : 'reading' }
PhoneTerritoryWriter >> settingNamed: aName of: aFormatElement [
	"A format that says nothing follows its territory."

	^ (aFormatElement attributeAt: aName) ifNil: [ element attributeAt: aName ]
]

{ #category : 'private' }
PhoneTerritoryWriter >> withoutBlanks: aString [

	^ aString reject: [ :each | each isSeparator ]
]

{ #category : 'writing' }
PhoneTerritoryWriter >> write: aKey value: aString [
	"Write a line, unless there is no value."

	aString isEmptyOrNil ifTrue: [ ^ self ].
	stream
		nextPutAll: aKey;
		space;
		nextPutAll: aString;
		lf
]

{ #category : 'writing' }
PhoneTerritoryWriter >> writeFlag: aKey value: aString [

	aString = 'true' ifTrue: [
			stream
				nextPutAll: aKey;
				lf ]
]

{ #category : 'writing' }
PhoneTerritoryWriter >> writeFormat: anElement [

	self
		write: 'format' value: (anElement attributeAt: 'pattern');
		write: ' template' value: (anElement childNamed: 'format') text;
		write: ' internationalTemplate' value: ((anElement childNamed: 'intlFormat') ifNotNil: [ :child | child text ]).
	(anElement childrenNamed: 'leadingDigits') do: [ :each | self write: ' leadingDigits' value: (self withoutBlanks: each text) ].
	self
		write: ' nationalPrefixRule' value: (self ruleNamed: 'nationalPrefixFormattingRule' of: anElement);
		writeFlag: ' nationalPrefixOptional' value: (self settingNamed: 'nationalPrefixOptionalWhenFormatting' of: anElement);
		write: ' carrierRule' value: (self ruleNamed: 'carrierCodeFormattingRule' of: anElement)
]

{ #category : 'writing' }
PhoneTerritoryWriter >> writeFormats [

	(element childNamed: 'availableFormats') ifNotNil: [ :formats |
		(formats childrenNamed: 'numberFormat') do: [ :each | self writeFormat: each ] ]
]

{ #category : 'writing' }
PhoneTerritoryWriter >> writeRange: anElement named: aName lengths: lengths localLengths: localLengths [

	self
		write: 'range' value: aName;
		write: ' lengths' value: (self listOf: lengths);
		write: ' localLengths' value: (self listOf: localLengths);
		write: ' example' value: ((anElement childNamed: 'exampleNumber') ifNotNil: [ :child | child text ]);
		write: ' pattern'
		value: ((anElement childNamed: 'nationalNumberPattern') ifNotNil: [ :child | self withoutBlanks: child text ])
]

{ #category : 'writing' }
PhoneTerritoryWriter >> writeRanges [

	| lengths localLengths |
	lengths := self allLengthsNamed: 'national'.
	localLengths := (self allLengthsNamed: 'localOnly') difference: lengths.
	(element childNamed: 'generalDesc') ifNotNil: [ :range |
			self
				writeRange: range
				named: 'general'
				lengths: lengths
				localLengths: localLengths ].
	self rangeElements do: [ :each |
			| ownLengths |
			ownLengths := self lengthsNamed: 'national' of: each.
			self
				writeRange: each
				named: each name
				lengths: (ownLengths = lengths
						 ifTrue: [ #(  ) ]
						 ifFalse: [ ownLengths ])
				localLengths: (self lengthsNamed: 'localOnly' of: each) ]
]

{ #category : 'writing' }
PhoneTerritoryWriter >> writeTerritory [

	self
		write: 'name' value: self countryName;
		write: 'region' value: (element attributeAt: 'id');
		write: 'countryCode' value: (element attributeAt: 'countryCode');
		write: 'internationalPrefix' value: (element attributeAt: 'internationalPrefix');
		write: 'preferredInternationalPrefix' value: (element attributeAt: 'preferredInternationalPrefix');
		write: 'nationalPrefix' value: (element attributeAt: 'nationalPrefix').
	(element attributeAt: 'nationalPrefixForParsing') ifNotNil: [ :pattern |
			self
				write: 'nationalPrefixForParsing' value: (self withoutBlanks: pattern);
				write: 'nationalPrefixTransformRule' value: (element attributeAt: 'nationalPrefixTransformRule') ].
	self
		write: 'preferredExtensionPrefix' value: (element attributeAt: 'preferredExtnPrefix');
		write: 'leadingDigits' value: (element attributeAt: 'leadingDigits');
		writeFlag: 'mobilePortable' value: (element attributeAt: 'mobileNumberPortableRegion')
]
