"
I am the set of characters that one place of a pattern accepts, such as `[2-46]`, `\d` or `x`.

```smalltalk
(PhonePattern on: '[2-46]') matches: '3'. ""true""
```

tests: a collection of intervals of code points and of blocks that take a character.
isNegated: true for a set such as `[^0-9]`.
ignoresCase: true when a letter stands for its small and its capital form.
asciiCharacters: for each of the 128 characters of ASCII, whether I include it.
"
Class {
	#name : 'PhonePatternCharacterSet',
	#superclass : 'Object',
	#instVars : [
		'tests',
		'isNegated',
		'ignoresCase',
		'asciiCharacters'
	],
	#category : 'PhoneNumbers-Patterns',
	#package : 'PhoneNumbers',
	#tag : 'Patterns'
}

{ #category : 'building' }
PhonePatternCharacterSet >> addFrom: aCharacter to: anotherCharacter [

	tests add: [ :character | character between: aCharacter and: anotherCharacter ]
]

{ #category : 'building' }
PhonePatternCharacterSet >> addSet: aCharacterSet [

	tests add: [ :character | aCharacterSet includes: character ]
]

{ #category : 'building' }
PhonePatternCharacterSet >> addTest: aBlock [

	tests add: aBlock
]

{ #category : 'building' }
PhonePatternCharacterSet >> beNegated [

	isNegated := true
]

{ #category : 'building' }
PhonePatternCharacterSet >> close [
	"No other character comes: note the answers for ASCII."

	asciiCharacters := (0 to: 127) collect: [ :code | self test: (Character value: code) ]
]

{ #category : 'private' }
PhonePatternCharacterSet >> hasTestFor: aCharacter [

	^ tests anySatisfy: [ :test | test value: aCharacter ]
]

{ #category : 'private' }
PhonePatternCharacterSet >> hasTestForOtherCaseOf: aCharacter [

	| capital |
	capital := PhonePattern capitalOf: aCharacter.
	^ (self hasTestFor: capital) or: [ self hasTestFor: (PhonePattern smallFormOf: capital) ]
]

{ #category : 'building' }
PhonePatternCharacterSet >> ignoreCase [

	ignoresCase := true
]

{ #category : 'testing' }
PhonePatternCharacterSet >> includes: aCharacter [

	| code |
	code := aCharacter charCode.
	^ code < 128
		  ifTrue: [ asciiCharacters at: code + 1 ]
		  ifFalse: [ self test: aCharacter ]
]

{ #category : 'initialization' }
PhonePatternCharacterSet >> initialize [

	super initialize.
	tests := OrderedCollection new.
	isNegated := false.
	ignoresCase := false
]

{ #category : 'private' }
PhonePatternCharacterSet >> test: aCharacter [

	^ ((self hasTestFor: aCharacter) or: [ ignoresCase and: [ self hasTestForOtherCaseOf: aCharacter ] ]) xor: isNegated
]
