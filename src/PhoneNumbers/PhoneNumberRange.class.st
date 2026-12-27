"
I am the numbers of one type in a territory, such as its mobile numbers.

```smalltalk
(PhoneNumberPlan default territoryAt: 'FR') rangeOf: #mobile
```

type: a symbol such as `#mobile`, or `#general` for all the numbers of the territory.
lengths: how many digits a national number of mine can have. It is empty when the lengths are those of the territory.
localLengths: the lengths that can be dialled only from the same area.
example: a national number of mine, that belongs to nobody as far as the data knows, or nil.
pattern: a `PhonePattern` for my national numbers, or nil when nothing is known.
"
Class {
	#name : 'PhoneNumberRange',
	#superclass : 'Object',
	#instVars : [
		'type',
		'lengths',
		'localLengths',
		'example',
		'pattern'
	],
	#category : 'PhoneNumbers-Rules',
	#package : 'PhoneNumbers',
	#tag : 'Rules'
}

{ #category : 'instance creation' }
PhoneNumberRange class >> type: aSymbol [

	^ self new
		  type: aSymbol;
		  yourself
]

{ #category : 'accessing' }
PhoneNumberRange >> example [

	^ example
]

{ #category : 'accessing' }
PhoneNumberRange >> example: aString [

	example := aString
]

{ #category : 'testing' }
PhoneNumberRange >> hasSamePatternAs: aRange [

	^ aRange isNotNil and: [ pattern = aRange pattern ]
]

{ #category : 'testing' }
PhoneNumberRange >> includes: aNationalNumber [
	"Answer whether this national number has one of my lengths and matches my pattern."

	^ (lengths isEmpty or: [ lengths includes: aNationalNumber size ]) and: [ self matches: aNationalNumber ]
]

{ #category : 'initialization' }
PhoneNumberRange >> initialize [

	super initialize.
	lengths := #(  ).
	localLengths := #(  )
]

{ #category : 'private' }
PhoneNumberRange >> integersIn: aString [

	^ aString substrings collect: [ :each | each asInteger ]
]

{ #category : 'accessing' }
PhoneNumberRange >> lengths [

	^ lengths
]

{ #category : 'accessing' }
PhoneNumberRange >> lengths: someIntegers [

	lengths := someIntegers
]

{ #category : 'accessing' }
PhoneNumberRange >> localLengths [

	^ localLengths
]

{ #category : 'accessing' }
PhoneNumberRange >> localLengths: someIntegers [

	localLengths := someIntegers
]

{ #category : 'testing' }
PhoneNumberRange >> matches: aNationalNumber [

	^ pattern isNotNil and: [ pattern matches: aNationalNumber ]
]

{ #category : 'testing' }
PhoneNumberRange >> matchesStart: aNationalNumber [

	^ pattern isNotNil and: [ pattern matchesStart: aNationalNumber ]
]

{ #category : 'accessing' }
PhoneNumberRange >> pattern [

	^ pattern
]

{ #category : 'accessing' }
PhoneNumberRange >> pattern: aString [

	pattern := PhonePattern on: aString
]

{ #category : 'printing' }
PhoneNumberRange >> printOn: aStream [

	super printOn: aStream.
	aStream
		nextPut: $(;
		print: type;
		nextPut: $)
]

{ #category : 'reading' }
PhoneNumberRange >> readLengths: aString [

	lengths := self integersIn: aString
]

{ #category : 'reading' }
PhoneNumberRange >> readLocalLengths: aString [

	localLengths := self integersIn: aString
]

{ #category : 'accessing' }
PhoneNumberRange >> type [

	^ type
]

{ #category : 'accessing' }
PhoneNumberRange >> type: aSymbol [

	type := aSymbol
]
