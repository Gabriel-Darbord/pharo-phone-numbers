"
I note the position where a group of the pattern starts or ends.

index: the place of the position in the marks of a `PhonePatternRun`. Group 1 has the places 1 and 2.
next: the step that follows.
"
Class {
	#name : 'PhonePatternMark',
	#superclass : 'PhonePatternNode',
	#instVars : [
		'index',
		'next'
	],
	#category : 'PhoneNumbers-Patterns',
	#package : 'PhoneNumbers',
	#tag : 'Patterns'
}

{ #category : 'instance creation' }
PhonePatternMark class >> index: anInteger next: aNode [

	^ self new setIndex: anInteger next: aNode
]

{ #category : 'states' }
PhonePatternMark >> addAtEndTo: aState [

	next addAtEndTo: aState
]

{ #category : 'states' }
PhonePatternMark >> addTo: aState [

	next addTo: aState
]

{ #category : 'matching' }
PhonePatternMark >> matchAt: aPosition in: aRun [

	^ aRun mark: index at: aPosition while: [ next matchAt: aPosition in: aRun ]
]

{ #category : 'initialization' }
PhonePatternMark >> setIndex: anInteger next: aNode [

	index := anInteger.
	next := aNode
]
