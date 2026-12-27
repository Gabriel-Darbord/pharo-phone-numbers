"
I know what people write in and around a phone number, in every country: digits of all scripts, punctuation, letters of a keypad, extensions.

```smalltalk
PhoneNumberSyntax candidateIn: 'Tel: 06 12 34 56 78 (home)'. ""'06 12 34 56 78 (home'""
PhoneNumberSyntax normalize: '1-800-FLOWERS'. ""'18003569377'""
```

My methods are on my class side: I have no state but my patterns, which are compiled once.

patterns: a dictionary from a name to a `PhonePattern`.
"
Class {
	#name : 'PhoneNumberSyntax',
	#superclass : 'Object',
	#classInstVars : [
		'patterns'
	],
	#category : 'PhoneNumbers-Numbers',
	#package : 'PhoneNumbers',
	#tag : 'Numbers'
}

{ #category : 'testing' }
PhoneNumberSyntax class >> canEndNumber: aCharacter [

	^ aCharacter isLetter or: [
			  aCharacter = $# or: [
				  (Unicode isDecimalDigit: aCharacter) or: [ (Unicode isLetterNumber: aCharacter) or: [ Unicode isOtherNumber: aCharacter ] ] ] ]
]

{ #category : 'reading' }
PhoneNumberSyntax class >> candidateIn: aString [
	"Answer the part of this text that can be a phone number: from the first digit or plus, without the signs at the end, and without a second number after a slash."

	| start stop candidate |
	start := (self startPattern search: aString) ifNil: [ ^ '' ].
	stop := aString findLast: [ :each | self canEndNumber: each ].
	candidate := aString copyFrom: start start to: (stop max: start start - 1).
	^ self withoutSecondNumber: candidate
]

{ #category : 'cleanup' }
PhoneNumberSyntax class >> cleanUp [

	self reset
]

{ #category : 'normalizing' }
PhoneNumberSyntax class >> dialledCharactersOf: aString [
	"Answer the characters that a phone can dial."

	^ aString select: [ :each | (each between: $0 and: $9) or: [ '+*#' includes: each ] ]
]

{ #category : 'normalizing' }
PhoneNumberSyntax class >> dialledKeysOf: aString [

	^ String streamContents: [ :stream |
			  aString do: [ :each |
					  ((each between: $0 and: $9)
						   ifTrue: [ each ]
						   ifFalse: [ self keyFor: each ]) ifNotNil: [ :digit | stream nextPut: digit ] ] ]
]

{ #category : 'normalizing' }
PhoneNumberSyntax class >> digitFor: aCharacter [
	"Answer the ASCII digit for a digit of any script, or nil."

	(aCharacter between: $0 and: $9) ifTrue: [ ^ aCharacter ].
	^ (aCharacter charCode > 127 and: [ Unicode isDecimalDigit: aCharacter ]) ifTrue: [ Character digitValue: aCharacter digitValue ]
]

{ #category : 'normalizing' }
PhoneNumberSyntax class >> digitsOf: aString [
	"Answer the digits only, in ASCII."

	^ aString collect: [ :each | self digitFor: each ] thenSelect: #isNotNil
]

{ #category : 'patterns' }
PhoneNumberSyntax class >> domainNamePattern [
	"The place where a national number is valid can be a domain name, in an address such as tel:7042;phone-context=example.com."

	^ self patternFor: #domainName in: [ '(?:[A-Za-z\p{Nd}]+(?:-*[A-Za-z\p{Nd}])*\.)*[A-Za-z]+(?:-*[A-Za-z\p{Nd}])*\.?' ]
]

{ #category : 'patterns' }
PhoneNumberSyntax class >> extensionPattern [

	^ self patternFor: #extension ignoringCaseIn: [
			  String streamContents: [ :stream |
					  stream
						  nextPutAll: '(?:';
						  nextPutAll: (self extensionTemplateForReading: true);
						  nextPutAll: ')$' ] ]
]

{ #category : 'patterns' }
PhoneNumberSyntax class >> extensionTemplateForReading: aBoolean [
	"Answer a pattern for all the ways to write an extension. The clearer the sign before it, the more digits it can have.
	Commas alone are a sign only in a text that is one number: in a long text they stand between two numbers."

	| choices |
	choices := OrderedCollection withAll:
		           #( ';ext=(\p{Nd}{1,20})' '[ \u00A0\u0009,]*(?:e?xt(?:ensi(?:o\u0301?|\u00F3))?n?|\uFF45?\uFF58\uFF54\uFF4E?|\u0434\u043E\u0431|anexo){after}(\p{Nd}{1,20})#?'
		              '[ \u00A0\u0009,]*(?:[x\uFF58#\uFF03~\uFF5E]|int|\uFF49\uFF4E\uFF54){after}(\p{Nd}{1,9})#?'
		              '[- ]+(\p{Nd}{1,6})#' ).
	aBoolean ifTrue: [
			choices
				add: '[ \u00A0\u0009]*(?:,{2}|;){after}(\p{Nd}{1,15})#?';
				add: '[ \u00A0\u0009]*,+{after}(\p{Nd}{1,9})#?' ].
	^ ('|' join: choices) copyReplaceAll: '{after}' with: '[:\.\uFF0E]?[ \u00A0\u0009,-]*'
]

{ #category : 'patterns' }
PhoneNumberSyntax class >> filledTemplate: aString [
	"In a template, {plus} stands for the plus signs, {punctuation} for the punctuation, and {lead} for the signs that a number in a text can start with."

	^ ((aString copyReplaceAll: '{lead}' with: '[(\[\uFF08\uFF3B{plus}]') copyReplaceAll: '{plus}' with: self plusSigns)
		  copyReplaceAll: '{punctuation}'
		  with: self punctuation
]

{ #category : 'patterns' }
PhoneNumberSyntax class >> globalDigitsPattern [

	^ self patternFor: #globalDigits in: [ '\+[\p{Nd}\-.()]*\p{Nd}[\p{Nd}\-.()]*' ]
]

{ #category : 'private' }
PhoneNumberSyntax class >> groupCharacterFor: aCharacter [

	| code |
	(self latinCapitalOf: aCharacter) ifNotNil: [ :capital | ^ capital ].
	((aCharacter between: $0 and: $9) or: [ '-/ .' includes: aCharacter ]) ifTrue: [ ^ aCharacter ].
	code := aCharacter charCode.
	((code between: 16r2010 and: 16r2015) or: [ code = 16r2212 or: [ code = 16rFF0D ] ]) ifTrue: [ ^ $- ].
	(code = 16r3000 or: [ code = 16r2060 ]) ifTrue: [ ^ $  ].
	code = 16rFF0F ifTrue: [ ^ $/ ].
	^ code = 16rFF0E ifTrue: [ $. ]
]

{ #category : 'normalizing' }
PhoneNumberSyntax class >> groupsOf: aString [
	"Answer the ASCII digits, the letters as capitals, and the punctuation between groups in its usual form. Drop the rest."

	^ String streamContents: [ :stream |
		  aString do: [ :each | (self groupCharacterFor: each) ifNotNil: [ :character | stream nextPut: character ] ] ]
]

{ #category : 'testing' }
PhoneNumberSyntax class >> isLatinLetter: aCharacter [

	^ (aCharacter between: $a and: $z) or: [ aCharacter between: $A and: $Z ]
]

{ #category : 'testing' }
PhoneNumberSyntax class >> isSpelled: aString [
	"Answer whether letters stand for digits, as in 1-800-FLOWERS. Three letters are enough."

	^ (aString count: [ :each | self isLatinLetter: each ]) >= 3
]

{ #category : 'testing' }
PhoneNumberSyntax class >> isSpelledNumber: aString [
	"Answer whether this text is a phone number with letters in the place of digits. The letters before an extension do not count."

	^ (self isViable: aString) and: [ self splitExtensionOf: aString do: [ :rest :extension | self isSpelled: rest ] ]
]

{ #category : 'testing' }
PhoneNumberSyntax class >> isViable: aString [
	"Answer whether this text has the shape of a phone number."

	^ aString size >= self minimumSize and: [ self viablePattern matches: aString ]
]

{ #category : 'normalizing' }
PhoneNumberSyntax class >> keyFor: aCharacter [
	"Answer the digit of the key that has this Latin letter on a phone, or nil."

	^ (self latinCapitalOf: aCharacter) ifNotNil: [ :capital | '22233344455566677778889999' at: capital charCode - 64 ]
]

{ #category : 'normalizing' }
PhoneNumberSyntax class >> latinCapitalOf: aCharacter [
	"Answer a letter from A to Z, or nil. A few letters outside ASCII have such a capital, as the Turkish i without a dot."

	| capital |
	capital := PhonePattern capitalOf: aCharacter.
	^ (capital between: $A and: $Z) ifTrue: [ capital ]
]

{ #category : 'accessing' }
PhoneNumberSyntax class >> maximumLeadingZeros [
	"No number has so many. The library of libphonenumber writes no more."

	^ 10
]

{ #category : 'accessing' }
PhoneNumberSyntax class >> maximumSize [
	"The standard says 15 digits, but longer numbers have been seen in Germany."

	^ 17
]

{ #category : 'accessing' }
PhoneNumberSyntax class >> maximumTextSize [
	"Nobody types a longer number. A longer text is refused before anything is searched in it."

	^ 250
]

{ #category : 'accessing' }
PhoneNumberSyntax class >> minimumSize [
	"Answer how many digits the shortest national number has."

	^ 2
]

{ #category : 'normalizing' }
PhoneNumberSyntax class >> normalize: aString [
	"Answer the digits to dial. When letters are the name of the number, answer the digits of their keys."

	(self isSpelled: aString) ifFalse: [ ^ self digitsOf: aString ].
	^ self dialledKeysOf: aString
]

{ #category : 'patterns' }
PhoneNumberSyntax class >> patternFor: aName compiledBy: aBlock [
	"The dictionary is copied, so that another process never sees it half changed."

	patterns ifNil: [ patterns := Dictionary new ].
	^ patterns at: aName ifAbsent: [
			  | pattern |
			  pattern := aBlock value.
			  patterns := patterns copy
				              at: aName put: pattern;
				              yourself.
			  pattern ]
]

{ #category : 'patterns' }
PhoneNumberSyntax class >> patternFor: aName ignoringCaseIn: aBlock [

	^ self patternFor: aName compiledBy: [ PhonePattern ignoringCaseOn: (self filledTemplate: aBlock value) ]
]

{ #category : 'patterns' }
PhoneNumberSyntax class >> patternFor: aName in: aBlock [
	"Answer the pattern of the template that the block answers. It is compiled when it is first needed."

	^ self patternFor: aName compiledBy: [ PhonePattern on: (self filledTemplate: aBlock value) ]
]

{ #category : 'patterns' }
PhoneNumberSyntax class >> plusPattern [

	^ self patternFor: #plus in: [ '[{plus}]+' ]
]

{ #category : 'accessing' }
PhoneNumberSyntax class >> plusSigns [
	"Answer the characters that stand for a plus, as part of a set in a pattern."

	^ '+\uFF0B'
]

{ #category : 'accessing' }
PhoneNumberSyntax class >> punctuation [
	"Answer the characters that people put between the digits, as part of a set in a pattern: dashes, spaces, parentheses, dots, slashes and tildes, in their usual and their wide forms, and x, which stands for a digit of a carrier code."

	^ '-x\u2010-\u2015\u2212\u30FC\uFF0D-\uFF0F \u00A0\u00AD\u200B\u2060\u3000()\uFF08\uFF09\uFF3B\uFF3D.\[\]/~\u2053\u223C\uFF5E'
]

{ #category : 'class initialization' }
PhoneNumberSyntax class >> reset [
	"Forget the compiled patterns."

	patterns := nil
]

{ #category : 'patterns' }
PhoneNumberSyntax class >> secondNumberPattern [
	"In `(530) 583-6985 x302/x2303`, two numbers share what stands before the slash."

	^ self patternFor: #secondNumber in: [ '[\\/] *x' ]
]

{ #category : 'patterns' }
PhoneNumberSyntax class >> separatorPattern [

	^ self patternFor: #separator in: [ '[{punctuation}]+' ]
]

{ #category : 'patterns' }
PhoneNumberSyntax class >> singlePrefixPattern [
	"An international prefix is a pattern in the data. This one matches those that are only digits, sometimes with a tilde where one waits for a tone."

	^ self patternFor: #singlePrefix in: [ '\d+(?:[~\u2053\u223C\uFF5E]\d+)?' ]
]

{ #category : 'reading' }
PhoneNumberSyntax class >> splitExtensionOf: aString do: aBlock [
	"Give the text before the extension and the extension to the block, or the whole text and nil. As in libphonenumber, the digits of the extension stay in their script."

	| match before |
	match := (self extensionPattern search: aString) ifNil: [ ^ aBlock value: aString value: nil ].
	before := aString copyFrom: 1 to: match start - 1.
	(self isViable: before) ifFalse: [ ^ aBlock value: aString value: nil ].
	^ aBlock value: before value: (match groups detect: #isNotNil)
]

{ #category : 'patterns' }
PhoneNumberSyntax class >> startPattern [
	"A number starts with a plus or a digit."

	^ self patternFor: #start in: [ '[{plus}\p{Nd}]' ]
]

{ #category : 'testing' }
PhoneNumberSyntax class >> startsWithPlus: aString [

	^ self plusPattern matchesStart: aString
]

{ #category : 'patterns' }
PhoneNumberSyntax class >> viablePattern [
	"Two digits alone, or three digits and more with punctuation, stars and letters after them, and an extension."

	^ self patternFor: #viable ignoringCaseIn: [
			  String streamContents: [ :stream |
					  stream
						  nextPutAll: '\p{Nd}{2}|';
						  nextPutAll: '[{plus}]*(?:[{punctuation}*]*\p{Nd}){3,}[{punctuation}*A-Za-z\p{Nd}]*(?:';
						  nextPutAll: (self extensionTemplateForReading: true);
						  nextPutAll: ')?' ] ]
]

{ #category : 'converting' }
PhoneNumberSyntax class >> withDashes: aString [
	"Answer the groups of digits with a dash between them, for an address."

	| start |
	start := (self separatorPattern matchStart: aString) ifNil: [ 1 ] ifNotNil: [ :match | match stop ].
	^ self separatorPattern replaceAllIn: (aString copyFrom: start to: aString size) with: '-'
]

{ #category : 'normalizing' }
PhoneNumberSyntax class >> withKeysForLettersIn: aString [
	"Answer the text with the digit of its key in the place of each letter, such as 1800-3569377 for 1800-FLOWERS."

	^ aString collect: [ :each | (self keyFor: each) ifNil: [ each ] ]
]

{ #category : 'normalizing' }
PhoneNumberSyntax class >> withPlainDigits: aString [
	"Answer the text with ASCII digits in the place of those of other scripts."

	^ aString collect: [ :each | (self digitFor: each) ifNil: [ each ] ]
]

{ #category : 'normalizing' }
PhoneNumberSyntax class >> withoutExtraZeros: aString [
	"Take zeros away from the start when there are too many. The last digit is never one of them: it is the number itself when all are zeros."

	| zeros |
	zeros := (aString findFirst: [ :each | each ~= $0 ]) - 1.
	zeros < 0 ifTrue: [ zeros := aString size - 1 ].
	^ aString allButFirst: (zeros - self maximumLeadingZeros max: 0)
]

{ #category : 'reading' }
PhoneNumberSyntax class >> withoutPlus: aString [

	^ (self plusPattern matchStart: aString) ifNil: [ aString ] ifNotNil: [ :match | aString copyFrom: match stop to: aString size ]
]

{ #category : 'reading' }
PhoneNumberSyntax class >> withoutSecondNumber: aString [

	^ (self secondNumberPattern search: aString) ifNil: [ aString ] ifNotNil: [ :match | aString copyFrom: 1 to: match start - 1 ]
]

{ #category : 'reading' }
PhoneNumberSyntax class >> withoutSignsAtEnd: aString [

	^ aString first: (aString findLast: [ :each | self canEndNumber: each ])
]
