"
I make a `PhoneTerritory` from the text that a subclass of `PhoneData` holds for it.

Each line has a key and, after a space, a value. A line that starts with a space belongs to the format or the range named above it.

```smalltalk
(PhoneTerritoryReader read: 'countryCode 33
nationalPrefix 0
range mobile
 lengths 9
 pattern [67]\d{8}') rangeOf: #mobile
```

`PhoneDataGenerator` writes these texts.

territory: the territory I fill.
current: the format or the range that the next indented lines describe.
"
Class {
	#name : 'PhoneTerritoryReader',
	#superclass : 'Object',
	#instVars : [
		'territory',
		'current'
	],
	#category : 'PhoneNumbers-Rules',
	#package : 'PhoneNumbers',
	#tag : 'Rules'
}

{ #category : 'reading' }
PhoneTerritoryReader class >> read: aString [

	^ self new read: aString
]

{ #category : 'accessing' }
PhoneTerritoryReader class >> selectorAt: aKey [
	"Answer the message for the lines with this key."

	^ self selectors at: aKey
]

{ #category : 'accessing' }
PhoneTerritoryReader class >> selectors [
	"Most lines hold a text that an accessor takes as it is. The others need to be read."

	| selectors |
	selectors := Dictionary new.
	#( name region internationalPrefix preferredInternationalPrefix nationalPrefix nationalPrefixForParsing nationalPrefixTransformRule
	   preferredExtensionPrefix template internationalTemplate nationalPrefixRule carrierRule example pattern ) do: [ :key |
		selectors at: key put: key asSymbol asMutator ].
	^ selectors
		  at: 'countryCode' put: #readCountryCode:;
		  at: 'mobilePortable' put: #readIsMobilePortable:;
		  at: 'leadingDigits' put: #readLeadingDigits:;
		  at: 'nationalPrefixOptional' put: #readIsNationalPrefixOptional:;
		  at: 'lengths' put: #readLengths:;
		  at: 'localLengths' put: #readLocalLengths:;
		  yourself
]

{ #category : 'reading' }
PhoneTerritoryReader >> read: aString [

	territory := PhoneTerritory new.
	aString linesDo: [ :line |
			(line beginsWith: ' ')
				ifTrue: [ self readLine: line allButFirst into: current ]
				ifFalse: [ self readLine: line into: territory ] ].
	^ territory
]

{ #category : 'reading' }
PhoneTerritoryReader >> readLine: aString into: anObject [
	"The key of the line names the message to send with its value."

	| key value |
	key := aString copyUpTo: Character space.
	key ifEmpty: [ ^ self ].
	value := aString allButFirst: (key size + 1 min: aString size).
	key = 'format' ifTrue: [ ^ current := territory addFormat: (PhoneFormat pattern: value template: '') ].
	key = 'range' ifTrue: [ ^ current := territory addRange: (PhoneNumberRange type: value asSymbol) ].
	anObject perform: (self class selectorAt: key) with: value
]
