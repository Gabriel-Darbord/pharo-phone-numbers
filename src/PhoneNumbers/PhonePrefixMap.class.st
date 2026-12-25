"
I find what is known of a number from its first digits, such as its city. The longest prefix that I know decides.

I read a text with one line for each value: the value, a bar, and its prefixes with the country code. A prefix is written as the distance from the end of the one before. A colon stands before the first prefix of each size, which is written in full. `-2` after a prefix stands for the two numbers that follow it.

```smalltalk
(PhonePrefixMap fromText: 'Paris|:331
Lyon|:33437 35 6') at: '33478123456' ""'Lyon'""
```

firsts, lasts: the first and the last prefix of each run, sorted. No prefix starts with 0, so the shorter ones come first.
places: the place in `values` of the value of each run.
values: the values, each one once.
sizes: the sizes of the prefixes, the longest one first.
"
Class {
	#name : 'PhonePrefixMap',
	#superclass : 'Object',
	#instVars : [
		'firsts',
		'lasts',
		'places',
		'values',
		'sizes'
	],
	#category : 'PhoneNumbers-Prefixes',
	#package : 'PhoneNumbers',
	#tag : 'Prefixes'
}

{ #category : 'instance creation' }
PhonePrefixMap class >> fromText: aString [

	^ self new readText: aString
]

{ #category : 'accessing' }
PhonePrefixMap >> at: aString [
	"Answer the value of the longest prefix of these digits, or nil."

	sizes do: [ :size |
		size <= aString size ifTrue: [ (self valueOfPrefix: (aString first: size) asInteger) ifNotNil: [ :value | ^ value ] ] ].
	^ nil
]

{ #category : 'enumerating' }
PhonePrefixMap >> prefixesDo: aBlock [
	"Give each prefix with its value to the block, sorted by size and then by number."

	firsts doWithIndex: [ :first :index |
		first to: (lasts at: index) do: [ :prefix | aBlock value: prefix value: (values at: (places at: index)) ] ]
]

{ #category : 'initialization' }
PhonePrefixMap >> readRuns: aString do: aBlock [

	| in last first |
	in := aString readStream.
	last := 0.
	[ in atEnd ] whileFalse: [
			(in peekFor: $:) ifTrue: [ last := 0 ].
			first := last + (Integer readFrom: in).
			last := (in peekFor: $-)
				        ifTrue: [ first + (Integer readFrom: in) ]
				        ifFalse: [ first ].
			aBlock value: first value: last.
			in peekFor: Character space ]
]

{ #category : 'initialization' }
PhonePrefixMap >> readText: aString [

	| runs lines |
	lines := aString lines.
	runs := OrderedCollection new.
	values := Array new: lines size.
	lines doWithIndex: [ :line :index |
			| bar |
			bar := line lastIndexOf: $|.
			values at: index put: (line first: bar - 1).
			self readRuns: (line allButFirst: bar) do: [ :first :last |
					runs add: {
							first.
							last.
							index } ] ].
	runs := runs asArray sort: [ :a :b | a first <= b first ].
	firsts := runs collect: [ :each | each first ].
	lasts := runs collect: [ :each | each second ].
	places := runs collect: [ :each | each third ].
	sizes := (lasts collect: [ :each | each decimalDigitLength ] as: Set) asArray sort: [ :a :b | a >= b ]
]

{ #category : 'private' }
PhonePrefixMap >> valueOfPrefix: anInteger [
	"Search the last run that does not start after this prefix."

	| low high middle |
	low := 1.
	high := firsts size.
	[ low <= high ] whileTrue: [
			middle := low + high // 2.
			(firsts at: middle) <= anInteger
				ifTrue: [ low := middle + 1 ]
				ifFalse: [ high := middle - 1 ] ].
	^ (high > 0 and: [ anInteger <= (lasts at: high) ])
		  ifTrue: [ values at: (places at: high) ]
		  ifFalse: [ nil ]
]
