"
I write the text that `PhonePrefixMap` reads, from the lines of a file of libphonenumber such as `331|Paris`.

```smalltalk
(PhonePrefixWriter new readLines: '331|Paris
33437|Lyon
33438|Lyon') text ""'Paris|:331
Lyon|:33437-1
'""
```

values: a dictionary from a prefix, as an integer, to its value.
"
Class {
	#name : 'PhonePrefixWriter',
	#superclass : 'Object',
	#instVars : [
		'values'
	],
	#category : 'PhoneNumbers-Generator',
	#package : 'PhoneNumbers-Generator'
}

{ #category : 'reading' }
PhonePrefixWriter >> at: aPrefix put: aString [

	values at: aPrefix put: aString
]

{ #category : 'initialization' }
PhonePrefixWriter >> initialize [

	super initialize.
	values := Dictionary new
]

{ #category : 'private' }
PhonePrefixWriter >> is: anInteger asLongAs: anotherInteger [

	^ anInteger decimalDigitLength = anotherInteger decimalDigitLength
]

{ #category : 'reading' }
PhonePrefixWriter >> readLines: aString [
	"Read lines such as 331|Paris. The files also hold comments and lines without a value: leave them out."

	aString linesDo: [ :line |
			(line beginsWith: '#') ifFalse: [
					(line indexOf: $|) in: [ :bar |
						bar > 0 ifTrue: [ values at: (line first: bar - 1) asInteger put: (line allButFirst: bar) trimBoth ] ] ] ]
]

{ #category : 'writing' }
PhonePrefixWriter >> text [

	| prefixes |
	prefixes := OrderedDictionary new.
	values keys asArray sort do: [ :prefix | (prefixes at: (values at: prefix) ifAbsentPut: [ OrderedCollection new ]) add: prefix ].
	^ String streamContents: [ :stream |
			  prefixes keysAndValuesDo: [ :value :list |
					  stream
						  nextPutAll: value;
						  nextPut: $|.
					  self write: list on: stream.
					  stream lf ] ]
]

{ #category : 'writing' }
PhonePrefixWriter >> textsByCountryCode: someCountryCodes [
	"Answer an association for each country code that has prefixes, from the code to its text."

	| writers |
	writers := Dictionary new.
	values keysAndValuesDo: [ :prefix :value |
			| digits size |
			digits := prefix printString.
			size := (1 to: digits size) detect: [ :each | someCountryCodes includes: (digits first: each) asInteger ].
			(writers at: (digits first: size) ifAbsentPut: [ self class new ]) at: prefix put: value ].
	^ (writers associations sort: [ :a :b | a key asInteger <= b key asInteger ]) collect: [ :each | each key -> each value text ]
]

{ #category : 'private' }
PhonePrefixWriter >> write: somePrefixes on: aStream [
	"The prefixes are sorted. Write a run of them as its first one and the count of the others."

	| last index |
	last := 0.
	index := 1.
	[ index <= somePrefixes size ] whileTrue: [
			| first count |
			first := somePrefixes at: index.
			count := 0.
			[
				index + count < somePrefixes size and: [
					(somePrefixes at: index + count + 1) = (first + count + 1) and: [ self is: first asLongAs: first + count + 1 ] ] ]
				whileTrue: [ count := count + 1 ].
			index > 1 ifTrue: [ aStream space ].
			(self is: last asLongAs: first)
				ifTrue: [ aStream print: first - last ]
				ifFalse: [
						aStream
							nextPut: $:;
							print: first ].
			count > 0 ifTrue: [
					aStream
						nextPut: $-;
						print: count ].
			last := first + count.
			index := index + count + 1 ]
]
