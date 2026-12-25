"
I try one way, then another one when the first fails: the choices of `|`, `?`, `*` and `{1,3}`.

A pattern can come to me again at the same position by another road. It failed the first time, so it fails again: `PhonePatternRun` remembers this, and the time stays in proportion to the length of the text.

index: my number among the forks of the pattern.
first: the preferred step.
second: the other step.
"
Class {
	#name : 'PhonePatternFork',
	#superclass : 'PhonePatternNode',
	#instVars : [
		'index',
		'first',
		'second'
	],
	#category : 'PhoneNumbers-Patterns',
	#package : 'PhoneNumbers',
	#tag : 'Patterns'
}

{ #category : 'instance creation' }
PhonePatternFork class >> index: anInteger [

	^ self new setIndex: anInteger
]

{ #category : 'states' }
PhonePatternFork >> addAtEndTo: aState [

	aState visitAtEnd: self do: [
			first addAtEndTo: aState.
			second addAtEndTo: aState ]
]

{ #category : 'states' }
PhonePatternFork >> addTo: aState [

	aState visit: self do: [
			first addTo: aState.
			second addTo: aState ]
]

{ #category : 'accessing' }
PhonePatternFork >> first: aNode second: anotherNode [
	"A repetition gives my steps after it has made me, because its body comes back to me."

	first := aNode.
	second := anotherNode
]

{ #category : 'matching' }
PhonePatternFork >> matchAt: aPosition in: aRun [

	^ (aRun isFirstVisitOf: index at: aPosition) and: [
		  (first matchAt: aPosition in: aRun) or: [ second matchAt: aPosition in: aRun ] ]
]

{ #category : 'initialization' }
PhonePatternFork >> setIndex: anInteger [

	index := anInteger
]
