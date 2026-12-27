"
I read the text of a pattern and build the steps of a `PhonePattern`.

I know the part of the regular expressions that the data and the library use: characters, `.`, `\d`, `\D`, `\s`, `\S`, `\p{Nd}`, `\p{N}`, `\p{L}`, `\p{Z}` and `\P{…}`, `\u200B`, sets such as `[^2-46]`, groups `(…)` and `(?:…)`, choices `|`, repetitions `?`, `*`, `+`, `{2}`, `{2,}` and `{2,4}`, and `$`. Another construct is an error.

Each part of the pattern becomes a block. The block takes the step that follows the part, and answers the first step of the part.

stream: the text of the pattern.
ignoresCase: true when letters stand for both their forms.
groupCount, forkCount, characterCount: how many of them are made so far.
"
Class {
	#name : 'PhonePatternParser',
	#superclass : 'Object',
	#instVars : [
		'stream',
		'ignoresCase',
		'groupCount',
		'forkCount',
		'characterCount'
	],
	#category : 'PhoneNumbers-Patterns',
	#package : 'PhoneNumbers',
	#tag : 'Patterns'
}

{ #category : 'accessing' }
PhonePatternParser class >> characterClasses [
	"Answer the classes that a backslash and one letter name. Each is a block that takes a character. As in Java, they know ASCII only."

	^ Dictionary new
		  at: $d put: [ :character | character between: $0 and: $9 ];
		  at: $D put: [ :character | (character between: $0 and: $9) not ];
		  at: $s put: [ :character | self isBlank: character ];
		  at: $S put: [ :character | (self isBlank: character) not ];
		  yourself
]

{ #category : 'testing' }
PhonePatternParser class >> isBlank: aCharacter [

	| code |
	code := aCharacter charCode.
	^ code = 32 or: [ code between: 9 and: 13 ]
]

{ #category : 'testing' }
PhonePatternParser class >> isNumber: aCharacter [

	^ aCharacter isDigit or: [ (Unicode isLetterNumber: aCharacter) or: [ Unicode isOtherNumber: aCharacter ] ]
]

{ #category : 'testing' }
PhonePatternParser class >> isSeparator: aCharacter [

	^ (Unicode isSpaceSeparator: aCharacter) or: [
		  (Unicode isLineSeparator: aCharacter) or: [ Unicode isParagraphSeparator: aCharacter ] ]
]

{ #category : 'accessing' }
PhonePatternParser class >> lineEnds [
	"Answer the characters that a dot does not accept."

	^ #( 10 13 16r85 16r2028 16r2029 ) collect: [ :code | Character value: code ]
]

{ #category : 'instance creation' }
PhonePatternParser class >> on: aString ignoringCase: aBoolean [

	^ self new setSource: aString ignoringCase: aBoolean
]

{ #category : 'accessing' }
PhonePatternParser class >> properties [
	"Answer the properties of Unicode that a pattern can name. Each is a block that takes a character."

	^ Dictionary new
		  at: 'Nd' put: [ :character | character isDigit ];
		  at: 'L' put: [ :character | character isLetter ];
		  at: 'N' put: [ :character | self isNumber: character ];
		  at: 'Z' put: [ :character | self isSeparator: character ];
		  yourself
]

{ #category : 'private' }
PhonePatternParser >> fail: aString [

	self error: 'Cannot read the pattern ' , stream contents asString , ': ' , aString
]

{ #category : 'accessing' }
PhonePatternParser >> forkCount [

	^ forkCount
]

{ #category : 'building' }
PhonePatternParser >> forkTo: aNode or: anotherNode [

	^ self newFork
		  first: aNode second: anotherNode;
		  yourself
]

{ #category : 'accessing' }
PhonePatternParser >> groupCount [

	^ groupCount
]

{ #category : 'sets' }
PhonePatternParser >> isRangeNext [
	"A hyphen before the closing bracket stands for itself."

	| position answer |
	position := stream position.
	answer := stream next = $- and: [ stream peek ~= $] ].
	stream position: position.
	^ answer
]

{ #category : 'building' }
PhonePatternParser >> loopOver: aPart to: aNode [

	| fork |
	fork := self newFork.
	fork first: (aPart value: fork) second: aNode.
	^ fork
]

{ #category : 'building' }
PhonePatternParser >> newFork [

	forkCount := forkCount + 1.
	^ PhonePatternFork index: forkCount - 1
]

{ #category : 'sets' }
PhonePatternParser >> nextCharacterInto: aCharacterSet [
	"Answer the next character inside brackets, or add the class that comes there to the set and answer nil."

	| character |
	character := stream next.
	^ character = $\
		  ifTrue: [ self parseEscapeInto: aCharacterSet ]
		  ifFalse: [ character ]
]

{ #category : 'parsing' }
PhonePatternParser >> parse [
	"Answer the first step of the pattern."

	| pattern |
	pattern := self parseChoices.
	stream atEnd ifFalse: [ self fail: 'a parenthesis closes nothing' ].
	^ pattern value: PhonePatternSuccess new
]

{ #category : 'parsing' }
PhonePatternParser >> parseAtom [

	| character |
	character := stream next.
	character = $( ifTrue: [ ^ self parseGroup ].
	character = $$ ifTrue: [ ^ [ :next | PhonePatternEnd next: next ] ].
	^ self reading: (self parseSetFrom: character)
]

{ #category : 'sets' }
PhonePatternParser >> parseBracket [

	| set |
	set := PhonePatternCharacterSet new.
	(stream peekFor: $^) ifTrue: [ set beNegated ].
	[ stream peekFor: $] ] whileFalse: [
			stream atEnd ifTrue: [ self fail: 'a bracket is not closed' ].
			self parseRangeInto: set ].
	^ set
]

{ #category : 'parsing' }
PhonePatternParser >> parseChoices [

	| choices |
	choices := OrderedCollection with: self parseSequence.
	[ stream peekFor: $| ] whileTrue: [ choices add: self parseSequence ].
	^ [ :next |
		  choices allButLast reversed
			  inject: (choices last value: next)
			  into: [ :others :choice | self forkTo: (choice value: next) or: others ] ]
]

{ #category : 'parsing' }
PhonePatternParser >> parseCountOf: aPart [
	"The opening brace is read."

	| minimum maximum |
	minimum := self parseNumber.
	maximum := (stream peekFor: $,)
		           ifFalse: [ minimum ]
		           ifTrue: [ stream peek = $} ifFalse: [ self parseNumber ] ].
	(stream peekFor: $}) ifFalse: [ self fail: 'a brace is not closed' ].
	^ self repeat: aPart from: minimum to: maximum
]

{ #category : 'sets' }
PhonePatternParser >> parseEscapeInto: aCharacterSet [
	"The backslash is read. Add a class of characters to the set and answer nil, or answer the character that the escape stands for."

	| character |
	character := stream next.
	self class characterClasses at: character ifPresent: [ :test |
			aCharacterSet addTest: test.
			^ nil ].
	character asLowercase = $p ifTrue: [ ^ self parsePropertyInto: aCharacterSet negated: character = $P ].
	character = $u ifTrue: [ ^ Character value: (Integer readFrom: (stream next: 4) base: 16) ].
	character isAlphaNumeric ifTrue: [ self fail: 'the escape \' , character asString , ' is not known' ].
	^ character
]

{ #category : 'parsing' }
PhonePatternParser >> parseGroup [

	| isCounted index choices |
	isCounted := (stream peekFor: $?) not.
	isCounted
		ifTrue: [ groupCount := groupCount + 1 ]
		ifFalse: [ (stream peekFor: $:) ifFalse: [ self fail: 'only the groups () and (?:) are known' ] ].
	index := groupCount * 2.
	choices := self parseChoices.
	(stream peekFor: $)) ifFalse: [ self fail: 'a parenthesis is not closed' ].
	isCounted ifFalse: [ ^ choices ].
	^ [ :next | PhonePatternMark index: index - 1 next: (choices value: (PhonePatternMark index: index next: next)) ]
]

{ #category : 'parsing' }
PhonePatternParser >> parseNumber [

	| digits |
	digits := String streamContents: [ :digitStream |
		          [ stream atEnd not and: [ stream peek isDigit ] ] whileTrue: [ digitStream nextPut: stream next ] ].
	digits ifEmpty: [ self fail: 'a number is missing between braces' ].
	^ digits asInteger
]

{ #category : 'parsing' }
PhonePatternParser >> parsePart [

	| part |
	part := self parseAtom.
	[ stream atEnd not and: [ '?*+{' includes: stream peek ] ] whileTrue: [ part := self parseRepetitionOf: part ].
	^ part
]

{ #category : 'sets' }
PhonePatternParser >> parsePropertyInto: aCharacterSet negated: aBoolean [

	| name test |
	(stream peekFor: ${) ifFalse: [ self fail: 'a property needs braces' ].
	name := stream upTo: $}.
	test := self class properties at: name ifAbsent: [ self fail: 'the property ' , name , ' is not known' ].
	aCharacterSet addTest: [ :character | (test value: character) xor: aBoolean ].
	^ nil
]

{ #category : 'sets' }
PhonePatternParser >> parseRangeInto: aCharacterSet [
	"Read one character, one range such as 2-4, or one class such as \d."

	| first |
	first := (self nextCharacterInto: aCharacterSet) ifNil: [ ^ self ].
	aCharacterSet addFrom: first to: (self isRangeNext
			 ifTrue: [
					 stream next.
					 self nextCharacterInto: aCharacterSet ]
			 ifFalse: [ first ])
]

{ #category : 'parsing' }
PhonePatternParser >> parseRepetitionOf: aPart [

	| character |
	character := stream next.
	character = $? ifTrue: [ ^ self repeat: aPart from: 0 to: 1 ].
	character = $* ifTrue: [ ^ self repeat: aPart from: 0 to: nil ].
	character = $+ ifTrue: [ ^ self repeat: aPart from: 1 to: nil ].
	^ self parseCountOf: aPart
]

{ #category : 'parsing' }
PhonePatternParser >> parseSequence [

	| parts |
	parts := OrderedCollection new.
	[ stream atEnd or: [ '|)' includes: stream peek ] ] whileFalse: [ parts add: self parsePart ].
	^ [ :next | parts reversed inject: next into: [ :following :part | part value: following ] ]
]

{ #category : 'sets' }
PhonePatternParser >> parseSetFrom: aCharacter [
	"Answer the set of characters of one place. Its first character is read already."

	| set |
	set := aCharacter = $[
		       ifTrue: [ self parseBracket ]
		       ifFalse: [ self parseSingleFrom: aCharacter ].
	ignoresCase ifTrue: [ set ignoreCase ].
	^ set
		  close;
		  yourself
]

{ #category : 'sets' }
PhonePatternParser >> parseSingleFrom: aCharacter [

	| set |
	set := PhonePatternCharacterSet new.
	aCharacter = $. ifTrue: [
			^ set
				  addTest: [ :character | (self class lineEnds includes: character) not ];
				  yourself ].
	(aCharacter = $\
		 ifTrue: [ self parseEscapeInto: set ]
		 ifFalse: [ aCharacter ]) ifNotNil: [ :character | set addFrom: character to: character ].
	^ set
]

{ #category : 'building' }
PhonePatternParser >> reading: aCharacterSet [

	^ [ :next |
		  characterCount := characterCount + 1.
		  PhonePatternCharacter index: characterCount characters: aCharacterSet next: next ]
]

{ #category : 'building' }
PhonePatternParser >> repeat: aPart from: minimum to: maximum [
	"Answer a block for a repetition. A maximum of nil means no limit. The longest repetition is tried first, as in Java."

	^ [ :next |
		  | node |
		  node := maximum
			          ifNil: [ self loopOver: aPart to: next ]
			          ifNotNil: [
			          (1 to: maximum - minimum) inject: next into: [ :following :each | self forkTo: (aPart value: following) or: next ] ].
		  (1 to: minimum) inject: node into: [ :following :each | aPart value: following ] ]
]

{ #category : 'initialization' }
PhonePatternParser >> setSource: aString ignoringCase: aBoolean [

	stream := aString readStream.
	ignoresCase := aBoolean.
	groupCount := 0.
	forkCount := 0.
	characterCount := 0
]
