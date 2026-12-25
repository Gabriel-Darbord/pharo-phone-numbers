"
I am all the steps in which a `PhonePattern` can be after some digits. From me, each digit leads to one other state, so a number is judged in one pass, without a choice to take back.

A pattern makes its states when it first needs them, and keeps them.

nodes: the steps that read the next character, instances of `PhonePatternCharacter`.
following: for each digit from 0 to 9, the next state, or nil when it is not made yet.
isSuccess: true when the digits read so far match.
isSuccessAtEnd: true when they match if no other digit comes.
forks, forksAtEnd: the forks already followed while I am built, those reached before and after a `$`.
"
Class {
	#name : 'PhonePatternState',
	#superclass : 'Object',
	#instVars : [
		'nodes',
		'following',
		'isSuccess',
		'isSuccessAtEnd',
		'forks',
		'forksAtEnd'
	],
	#category : 'PhoneNumbers-Patterns',
	#package : 'PhoneNumbers',
	#tag : 'Patterns'
}

{ #category : 'building' }
PhonePatternState >> addNode: aCharacterNode [

	nodes add: aCharacterNode
]

{ #category : 'accessing' }
PhonePatternState >> after: aDigit [
	"Answer the state after this digit, a number from 0 to 9, or nil when it is not made yet."

	^ following at: aDigit + 1
]

{ #category : 'accessing' }
PhonePatternState >> after: aDigit put: aState [

	^ following at: aDigit + 1 put: aState
]

{ #category : 'building' }
PhonePatternState >> beSuccess [

	isSuccess := true
]

{ #category : 'building' }
PhonePatternState >> beSuccessAtEnd [

	isSuccessAtEnd := true
]

{ #category : 'building' }
PhonePatternState >> close [
	"I am built: forget what only the building needs."

	nodes := nodes asArray.
	forks := nil.
	forksAtEnd := nil
]

{ #category : 'initialization' }
PhonePatternState >> initialize [

	super initialize.
	nodes := IdentitySet new.
	forks := IdentitySet new.
	forksAtEnd := IdentitySet new.
	following := Array new: 10.
	isSuccess := false.
	isSuccessAtEnd := false
]

{ #category : 'testing' }
PhonePatternState >> isSuccess [

	^ isSuccess
]

{ #category : 'testing' }
PhonePatternState >> isSuccessAtEnd [

	^ isSuccess or: [ isSuccessAtEnd ]
]

{ #category : 'accessing' }
PhonePatternState >> key [
	"Two states with the same key are the same."

	^ (nodes collect: [ :each | each index ] as: Array) sort -> (isSuccess -> isSuccessAtEnd)
]

{ #category : 'accessing' }
PhonePatternState >> nodes [

	^ nodes
]

{ #category : 'building' }
PhonePatternState >> visit: aFork do: aBlock [
	"Follow a fork once."

	(forks includes: aFork) ifTrue: [ ^ self ].
	forks add: aFork.
	aBlock value
]

{ #category : 'building' }
PhonePatternState >> visitAtEnd: aFork do: aBlock [

	(forksAtEnd includes: aFork) ifTrue: [ ^ self ].
	forksAtEnd add: aFork.
	aBlock value
]
