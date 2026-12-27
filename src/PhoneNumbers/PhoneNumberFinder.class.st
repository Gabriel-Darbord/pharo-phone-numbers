"
I find the phone numbers in a long text, such as a page or a mail.

```smalltalk
| finder |
finder := PhoneNumberFinder on: 'Call 01 23 45 67 89 or +1 650-253-0000, ext. 12.' region: 'FR'.
finder matches collect: [ :each | each number e164 ]. ""#('+33123456789' '+16502530000')""
```

Digits in a text can be many other things: a date, a price, a page, a card number. A check decides what counts as a phone number. From the least strict to the most:

- `acceptPossible`: every number with a possible length;
- `acceptValid`: the valid numbers, with their national prefix where one always writes it. This is the check I start with;
- `acceptGrouped`: the same, when no group of digits is cut;
- `acceptExactlyGrouped`: the same, when the groups are those of a usual form of the number.

text: the text to search in.
region: where the text was written, or nil to find only the numbers that start with a plus.
check: a `PhoneNumberCheck`.
maximumTries: how many times I may fail before I give up, so that a text full of digits does not take long.
triesLeft: how many of them are left.
"
Class {
	#name : 'PhoneNumberFinder',
	#superclass : 'Object',
	#instVars : [
		'plan',
		'region',
		'text',
		'check',
		'triesLeft',
		'maximumTries'
	],
	#category : 'PhoneNumbers-Search',
	#package : 'PhoneNumbers',
	#tag : 'Search'
}

{ #category : 'patterns' }
PhoneNumberFinder class >> bracketsPattern [
	"Answer the pattern of a text whose brackets come in pairs. The first pair can have lost its opening one."

	^ PhoneNumberSyntax patternFor: #findBrackets in: [
			  (('(?:{open})?(?:{other}+{close})?{other}+(?:{open}{other}+{close}){0,3}{other}*'
				    copyReplaceAll: '{open}'
				    with: '[(\[\uFF08\uFF3B]') copyReplaceAll: '{close}' with: '[)\]\uFF09\uFF3D]')
				  copyReplaceAll: '{other}'
				  with: '[^(\[\uFF08\uFF3B)\]\uFF09\uFF3D]' ]
]

{ #category : 'patterns' }
PhoneNumberFinder class >> candidatePattern [
	"Answer the pattern of all that can be a number: an opening sign at most twice, then groups of digits with at most four signs between them, then an extension. The limits keep the search fast."

	^ PhoneNumberSyntax patternFor: #findCandidate ignoringCaseIn: [
			  '(?:{lead}[{punctuation}]{0,4}){0,2}\p{Nd}{1,20}(?:[{punctuation}]{0,4}\p{Nd}{1,20}){0,20}(?:{extension})?'
				  copyReplaceAll: '{extension}'
				  with: (PhoneNumberSyntax extensionTemplateForReading: false) ]
]

{ #category : 'patterns' }
PhoneNumberFinder class >> datePattern [
	"Answer the pattern of a date with slashes, such as 10/3/2011 or 31/10/96."

	^ PhoneNumberSyntax patternFor: #findDate in: [ '(?:(?:[0-3]?\d/[01]?\d)|(?:[01]?\d/[0-3]?\d))/(?:[12]\d)?\d{2}' ]
]

{ #category : 'patterns' }
PhoneNumberFinder class >> innerPatterns [
	"Answer the ways to cut a candidate that is more than one number, in the order to try them: after slashes, before a parenthesis, after a dash with a space at its side, after a long dash, after dots, and last after each space."

	^ {
		  (PhoneNumberSyntax patternFor: #findAfterSlash in: [ '/+(.*)' ]).
		  (PhoneNumberSyntax patternFor: #findParenthesis in: [ '(\([^(]*)' ]).
		  (PhoneNumberSyntax patternFor: #findAfterDash in: [ '(?:\p{Z}-|-\p{Z})\p{Z}*(.+)' ]).
		  (PhoneNumberSyntax patternFor: #findAfterLongDash in: [ '[\u2012-\u2015\uFF0D]\p{Z}*(.+)' ]).
		  (PhoneNumberSyntax patternFor: #findAfterDots in: [ '\.+\p{Z}*([^.]+)' ]).
		  (PhoneNumberSyntax patternFor: #findAfterSpace in: [ '\p{Z}+(\P{Z}+)' ]) }
]

{ #category : 'patterns' }
PhoneNumberFinder class >> leadPattern [

	^ PhoneNumberSyntax patternFor: #findLead in: [ '{lead}' ]
]

{ #category : 'instance creation' }
PhoneNumberFinder class >> on: aString region: aRegion [

	^ self on: aString region: aRegion plan: PhoneNumberPlan default
]

{ #category : 'instance creation' }
PhoneNumberFinder class >> on: aString region: aRegion plan: aPlan [

	^ self new
		  setText: aString region: aRegion plan: aPlan;
		  yourself
]

{ #category : 'patterns' }
PhoneNumberFinder class >> pagesPattern [
	"Answer the pattern of the pages of an article, such as 211-227 (2003)."

	^ PhoneNumberSyntax patternFor: #findPages in: [ '\d{1,5}-+\d{1,5}\s{0,4}\(\d{1,4}' ]
]

{ #category : 'patterns' }
PhoneNumberFinder class >> timePattern [
	"Answer the pattern of a date with the hours, such as 2012-01-02 08. The minutes follow after a colon, that is no part of a phone number."

	^ PhoneNumberSyntax patternFor: #findTime in: [ '[12]\d{3}[-/]?[01]\d[-/]?[0-3]\d +[0-2]\d$' ]
]

{ #category : 'configuring' }
PhoneNumberFinder >> acceptExactlyGrouped [

	check := PhoneExactlyGroupedNumberCheck new
]

{ #category : 'configuring' }
PhoneNumberFinder >> acceptGrouped [

	check := PhoneGroupedNumberCheck new
]

{ #category : 'configuring' }
PhoneNumberFinder >> acceptPossible [

	check := PhoneNumberCheck new
]

{ #category : 'configuring' }
PhoneNumberFinder >> acceptValid [

	check := PhoneValidNumberCheck new
]

{ #category : 'initialization' }
PhoneNumberFinder >> initialize [

	super initialize.
	maximumTries := SmallInteger maxVal.
	self acceptValid
]

{ #category : 'testing' }
PhoneNumberFinder >> isDate: aCandidate at: aPosition [

	| stop |
	(self class datePattern search: aCandidate) ifNotNil: [ ^ true ].
	(self class timePattern search: aCandidate) ifNil: [ ^ false ].
	stop := aPosition + aCandidate size.
	^ stop + 2 <= text size and: [
		  (text at: stop) = $: and: [ ((text at: stop + 1) between: $0 and: $5) and: [ (text at: stop + 2) between: $0 and: $9 ] ] ]
]

{ #category : 'testing' }
PhoneNumberFinder >> isFree: aCandidate at: aPosition [
	"Answer whether the characters around the candidate do not make it something else. An opening sign or a plus is a start clear enough."

	| stop |
	stop := aPosition + aCandidate size.
	^ (aPosition = 1 or: [ (self class leadPattern matchesStart: aCandidate) or: [ check allowsBeside: (text at: aPosition - 1) ] ])
		  and: [ stop > text size or: [ check allowsBeside: (text at: stop) ] ]
]

{ #category : 'private' }
PhoneNumberFinder >> matchFor: aCandidate at: aPosition [
	"Answer a match when the whole candidate is one number that my check accepts, or nil."

	| number |
	((self class bracketsPattern matches: aCandidate) and: [ (self class pagesPattern search: aCandidate) isNil ]) ifFalse: [ ^ nil ].
	(self isFree: aCandidate at: aPosition) ifFalse: [ ^ nil ].
	number := plan numberFrom: aCandidate region: region ifUnreadable: [ ^ nil ].
	(check accepts: number writtenAs: aCandidate) ifFalse: [ ^ nil ].
	^ PhoneNumberMatch number: number withoutTypedText contents: aCandidate start: aPosition
]

{ #category : 'private' }
PhoneNumberFinder >> matchFrom: aPosition [

	| position found candidate |
	position := aPosition.
	[ triesLeft > 0 and: [ (found := self class candidatePattern search: text from: position) isNotNil ] ] whileTrue: [
			candidate := PhoneNumberSyntax withoutSecondNumber: found contents.
			(self matchIn: candidate at: found start) ifNotNil: [ :match | ^ match ].
			position := found start + candidate size.
			triesLeft := triesLeft - 1 ].
	^ nil
]

{ #category : 'private' }
PhoneNumberFinder >> matchIn: aCandidate at: aPosition [
	"Answer the first number in a part of the text, or nil. The whole part is tried first."

	(self isDate: aCandidate at: aPosition) ifTrue: [ ^ nil ].
	(self matchFor: aCandidate at: aPosition) ifNotNil: [ :match | ^ match ].
	self class innerPatterns do: [ :each | (self matchIn: aCandidate at: aPosition cutBy: each) ifNotNil: [ :match | ^ match ] ].
	^ nil
]

{ #category : 'private' }
PhoneNumberFinder >> matchIn: aCandidate at: aPosition cutBy: aPattern [
	"The first cut gives two parts, the one before it and the one after it. Each other cut gives one more."

	| isFirst |
	isFirst := true.
	aPattern matchesIn: aCandidate do: [ :cut |
			triesLeft > 0 ifFalse: [ ^ nil ].
			isFirst ifTrue: [
					isFirst := false.
					(self tryMatchFor: (aCandidate first: cut start - 1) at: aPosition) ifNotNil: [ :match | ^ match ] ].
			(self tryMatchFor: (cut group: 1) at: aPosition + (cut startOfGroup: 1) - 1) ifNotNil: [ :match | ^ match ] ].
	^ nil
]

{ #category : 'accessing' }
PhoneNumberFinder >> matches [
	"Answer a `PhoneNumberMatch` for each number, in the order of the text."

	^ Array streamContents: [ :stream | self matchesDo: [ :each | stream nextPut: each ] ]
]

{ #category : 'enumerating' }
PhoneNumberFinder >> matchesDo: aBlock [
	"Give each match to the block as soon as it is found."

	| position match |
	triesLeft := maximumTries.
	position := 1.
	[ (match := self matchFrom: position) isNotNil ] whileTrue: [
			aBlock value: match.
			position := match stop + 1 ]
]

{ #category : 'accessing' }
PhoneNumberFinder >> maximumTries: anInteger [
	"Give up after this many texts that look like a number and are none. There is no limit at first."

	maximumTries := anInteger
]

{ #category : 'initialization' }
PhoneNumberFinder >> setText: aString region: aRegion plan: aPlan [

	text := aString ifNil: [ '' ].
	region := aRegion.
	plan := aPlan
]

{ #category : 'private' }
PhoneNumberFinder >> tryMatchFor: aPart at: aPosition [

	| match |
	match := self matchFor: (PhoneNumberSyntax withoutSignsAtEnd: aPart) at: aPosition.
	match ifNil: [ triesLeft := triesLeft - 1 ].
	^ match
]
