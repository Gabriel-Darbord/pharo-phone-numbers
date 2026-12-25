"
I am the last step of every pattern: the text matches.
"
Class {
	#name : 'PhonePatternSuccess',
	#superclass : 'PhonePatternNode',
	#category : 'PhoneNumbers-Patterns',
	#package : 'PhoneNumbers',
	#tag : 'Patterns'
}

{ #category : 'states' }
PhonePatternSuccess >> addAtEndTo: aState [

	aState beSuccessAtEnd
]

{ #category : 'states' }
PhonePatternSuccess >> addTo: aState [

	aState beSuccess
]

{ #category : 'matching' }
PhonePatternSuccess >> matchAt: aPosition in: aRun [

	^ aRun succeedAt: aPosition
]
