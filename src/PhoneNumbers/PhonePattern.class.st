"
I am a regular expression, as the data of the phone numbers writes them. I find what `java.util.regex` finds, and I never take exponential time: a text that is twice as long takes twice the time.

```smalltalk
(PhonePattern on: '6[0-4]\d{7}') matches: '612345678'. ""true""
(PhonePattern on: '0(\d)') matchesStart: '0123'. ""true""
(PhonePattern on: '(\d{2})(\d{3})') replaceAllIn: '12345' with: '$1 $2'. ""'12 345'""
```

I have two ways to work. `matches:` and `matchesStart:` only say yes or no, and they are sent with digits: they read the digits one after the other through my states. The messages that answer a match or the groups try the choices of the pattern in their order, and never try the same one twice at the same place.

I am compiled when I am first used.

source: my text.
firstNode: the first of my compiled steps.
groupCount, forkCount: how many of them I have.
ignoresCase: true when letters stand for both their forms.
states, firstState: my states, for digits.
firstCharacters: the sets of the characters that can begin a match, or nil when an empty text matches.
mutex: it protects my states when several processes use me.
"
Class {
	#name : 'PhonePattern',
	#superclass : 'Object',
	#instVars : [
		'source',
		'firstNode',
		'groupCount',
		'forkCount',
		'ignoresCase',
		'states',
		'firstState',
		'firstCharacters',
		'mutex'
	],
	#category : 'PhoneNumbers-Patterns',
	#package : 'PhoneNumbers',
	#tag : 'Patterns'
}

{ #category : 'letters' }
PhonePattern class >> capitalOf: aCharacter [
	"Pharo does not know the capitals of these small letters: the i without a dot, and two old forms of Cyrillic letters."

	aCharacter charCode = 16r131 ifTrue: [ ^ $I ].
	aCharacter charCode = 16r1C81 ifTrue: [ ^ Character value: 16r414 ].
	aCharacter charCode = 16r1C82 ifTrue: [ ^ Character value: 16r41E ].
	^ aCharacter asUppercase
]

{ #category : 'instance creation' }
PhonePattern class >> ignoringCaseOn: aString [
	"Answer a pattern whose letters stand for their small and their capital form."

	^ self new setSource: aString ignoringCase: true
]

{ #category : 'instance creation' }
PhonePattern class >> on: aString [

	^ self new setSource: aString ignoringCase: false
]

{ #category : 'letters' }
PhonePattern class >> smallFormOf: aCharacter [
	"Pharo does not know the small form of the capital i with a dot."

	aCharacter charCode = 16r130 ifTrue: [ ^ $i ].
	^ aCharacter asLowercase
]

{ #category : 'comparing' }
PhonePattern >> = anObject [

	^ self species = anObject species and: [ source = anObject source and: [ ignoresCase = anObject ignoresCase ] ]
]

{ #category : 'private - matching' }
PhonePattern >> canStartAt: aPosition in: aString [

	^ firstCharacters isNil or: [
		  aPosition <= aString size and: [ firstCharacters anySatisfy: [ :set | set includes: (aString at: aPosition) ] ] ]
]

{ #category : 'private - compiling' }
PhonePattern >> compile [

	| parser first |
	firstNode ifNotNil: [ ^ self ].
	parser := PhonePatternParser on: source ignoringCase: ignoresCase.
	first := parser parse.
	groupCount := parser groupCount.
	forkCount := parser forkCount.
	firstCharacters := self firstCharactersOf: (self newStateFrom: { first }).
	firstNode := first
]

{ #category : 'private - compiling' }
PhonePattern >> firstCharactersOf: aState [

	^ aState isSuccessAtEnd ifFalse: [ (aState nodes collect: [ :node | node characters ] as: Set) asArray ]
]

{ #category : 'private - states' }
PhonePattern >> firstState [

	firstState ifNotNil: [ ^ firstState ].
	self compile.
	mutex critical: [
			states ifNil: [ states := Dictionary new ].
			firstState := self registered: (self newStateFrom: { firstNode }) ].
	^ firstState
]

{ #category : 'accessing' }
PhonePattern >> groupCount [

	self compile.
	^ groupCount
]

{ #category : 'comparing' }
PhonePattern >> hash [

	^ source hash
]

{ #category : 'accessing' }
PhonePattern >> ignoresCase [

	^ ignoresCase
]

{ #category : 'private - states' }
PhonePattern >> makeStateAfter: aState digit: aDigit [

	| character |
	character := Character digitValue: aDigit.
	^ self registered:
		  (self newStateFrom: (aState nodes select: [ :node | node characters includes: character ] thenCollect: [ :node | node next ]))
]

{ #category : 'private - matching' }
PhonePattern >> matchIn: aString at: aPosition run: aRun [

	(firstNode matchAt: aPosition in: aRun) ifFalse: [ ^ nil ].
	^ PhonePatternMatch
		  in: aString
		  start: aPosition
		  stop: aRun stop
		  marks: aRun marks
]

{ #category : 'matching' }
PhonePattern >> matchStart: aString [
	"Answer the match at the start of the text, or nil."

	^ self matchIn: aString at: 1 run: (self runOn: aString whole: false)
]

{ #category : 'matching' }
PhonePattern >> matchWhole: aString [
	"Answer the match when I match the whole text, or nil."

	^ self matchIn: aString at: 1 run: (self runOn: aString whole: true)
]

{ #category : 'testing' }
PhonePattern >> matches: aString [
	"Answer whether I match the whole text."

	| state |
	state := self firstState.
	aString do: [ :character |
			(character between: $0 and: $9) ifFalse: [ ^ (self matchWhole: aString) isNotNil ].
			state := self stateAfter: state digit: character charCode - 48 ].
	^ state isSuccessAtEnd
]

{ #category : 'matching' }
PhonePattern >> matchesIn: aString do: aBlock [
	"Give each match to the block, one after the other. An empty match is left out."

	| position match |
	position := 1.
	[ position <= aString size and: [ (match := self search: aString from: position) isNotNil ] ] whileTrue: [
			match stop > match start ifTrue: [ aBlock value: match ].
			position := match stop max: match start + 1 ]
]

{ #category : 'testing' }
PhonePattern >> matchesStart: aString [
	"Answer whether the text starts with a match."

	| state |
	state := self firstState.
	aString do: [ :character |
			state isSuccess ifTrue: [ ^ true ].
			(character between: $0 and: $9) ifFalse: [ ^ (self matchStart: aString) isNotNil ].
			state := self stateAfter: state digit: character charCode - 48 ].
	^ state isSuccessAtEnd
]

{ #category : 'private - states' }
PhonePattern >> newStateFrom: someNodes [

	| state |
	state := PhonePatternState new.
	someNodes do: [ :node | node addTo: state ].
	^ state
		  close;
		  yourself
]

{ #category : 'printing' }
PhonePattern >> printOn: aStream [

	super printOn: aStream.
	aStream
		nextPut: $(;
		nextPutAll: source;
		nextPut: $)
]

{ #category : 'private - states' }
PhonePattern >> registered: aState [
	"Answer the state with the same steps that I have already, or this one."

	^ states at: aState key ifAbsentPut: [ aState ]
]

{ #category : 'replacing' }
PhonePattern >> replaceAllIn: aString with: aTemplate [
	"Write the template in place of each match. In it, $1 is the text of the first group."

	^ String streamContents: [ :stream |
			  | position |
			  position := 1.
			  self matchesIn: aString do: [ :match |
					  stream nextPutAll: (aString copyFrom: position to: match start - 1).
					  match write: aTemplate on: stream.
					  position := match stop ].
			  stream nextPutAll: (aString copyFrom: position to: aString size) ]
]

{ #category : 'replacing' }
PhonePattern >> replaceFirstIn: aString with: aTemplate [

	| match |
	match := (self search: aString) ifNil: [ ^ aString ].
	^ String streamContents: [ :stream |
			  stream nextPutAll: (aString copyFrom: 1 to: match start - 1).
			  match write: aTemplate on: stream.
			  stream nextPutAll: (aString copyFrom: match stop to: aString size) ]
]

{ #category : 'private - matching' }
PhonePattern >> runOn: aString whole: aBoolean [

	self compile.
	^ PhonePatternRun
		  on: aString
		  groups: groupCount
		  forks: forkCount
		  whole: aBoolean
]

{ #category : 'matching' }
PhonePattern >> search: aString [

	^ self search: aString from: 1
]

{ #category : 'matching' }
PhonePattern >> search: aString from: aPosition [
	"Answer the first match that starts at this position or after it, or nil."

	| run |
	run := self runOn: aString whole: false.
	aPosition to: aString size + 1 do: [ :start |
		(self canStartAt: start in: aString) ifTrue: [ (self matchIn: aString at: start run: run) ifNotNil: [ :match | ^ match ] ] ].
	^ nil
]

{ #category : 'initialization' }
PhonePattern >> setSource: aString ignoringCase: aBoolean [

	source := aString.
	ignoresCase := aBoolean.
	mutex := Mutex new
]

{ #category : 'accessing' }
PhonePattern >> source [

	^ source
]

{ #category : 'private - states' }
PhonePattern >> stateAfter: aState digit: aDigit [

	^ (aState after: aDigit) ifNil: [ mutex critical: [ aState after: aDigit put: (self makeStateAfter: aState digit: aDigit) ] ]
]
