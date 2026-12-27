"
I go on only at the end of the text: the `$` of a pattern.

next: the step that follows.
"
Class {
	#name : 'PhonePatternEnd',
	#superclass : 'PhonePatternNode',
	#instVars : [
		'next'
	],
	#category : 'PhoneNumbers-Patterns',
	#package : 'PhoneNumbers',
	#tag : 'Patterns'
}

{ #category : 'instance creation' }
PhonePatternEnd class >> next: aNode [

	^ self new setNext: aNode
]

{ #category : 'states' }
PhonePatternEnd >> addAtEndTo: aState [

	next addAtEndTo: aState
]

{ #category : 'states' }
PhonePatternEnd >> addTo: aState [

	next addAtEndTo: aState
]

{ #category : 'matching' }
PhonePatternEnd >> matchAt: aPosition in: aRun [

	^ (aRun isEndAt: aPosition) and: [ next matchAt: aPosition in: aRun ]
]

{ #category : 'initialization' }
PhonePatternEnd >> setNext: aNode [

	next := aNode
]
