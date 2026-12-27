"
I read one character of a set, then go to the next step.

index: my number in the pattern.
characters: a `PhonePatternCharacterSet`.
next: the step that follows.
"
Class {
	#name : 'PhonePatternCharacter',
	#superclass : 'PhonePatternNode',
	#instVars : [
		'index',
		'characters',
		'next'
	],
	#category : 'PhoneNumbers-Patterns',
	#package : 'PhoneNumbers',
	#tag : 'Patterns'
}

{ #category : 'instance creation' }
PhonePatternCharacter class >> index: anInteger characters: aCharacterSet next: aNode [

	^ self new setIndex: anInteger characters: aCharacterSet next: aNode
]

{ #category : 'states' }
PhonePatternCharacter >> addAtEndTo: aState [
	"The text is over: no character can come."

	
]

{ #category : 'states' }
PhonePatternCharacter >> addTo: aState [

	aState addNode: self
]

{ #category : 'accessing' }
PhonePatternCharacter >> characters [

	^ characters
]

{ #category : 'accessing' }
PhonePatternCharacter >> index [

	^ index
]

{ #category : 'matching' }
PhonePatternCharacter >> matchAt: aPosition in: aRun [

	^ (aRun has: characters at: aPosition) and: [ next matchAt: aPosition + 1 in: aRun ]
]

{ #category : 'accessing' }
PhonePatternCharacter >> next [

	^ next
]

{ #category : 'initialization' }
PhonePatternCharacter >> setIndex: anInteger characters: aCharacterSet next: aNode [

	index := anInteger.
	characters := aCharacterSet.
	next := aNode
]
