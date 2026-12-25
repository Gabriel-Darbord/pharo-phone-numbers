"
I type the texts of the file typed.tsv one character after the other, and compare each text to show and each remembered position with those of the Java library.
"
Class {
	#name : 'PhoneTypingComparison',
	#superclass : 'PhoneNumberComparison',
	#category : 'PhoneNumbers-Comparison-Records',
	#package : 'PhoneNumbers-Comparison',
	#tag : 'Records'
}

{ #category : 'comparing' }
PhoneTypingComparison >> compare: aRecord [
	"The first fields are the region, the text and the place to remember. Then come a text to show and a position for each character."

	self
		check: (aRecord first: 3)
		expected: (aRecord allButFirst: 3)
		actual: (self stepsOf: aRecord second in: aRecord first remembering: aRecord third asInteger)
]

{ #category : 'accessing' }
PhoneTypingComparison >> fieldNameAt: anInteger [

	^ (anInteger odd
		   ifTrue: [ 'text ' ]
		   ifFalse: [ 'position ' ]) , (anInteger + 1 // 2) printString
]

{ #category : 'private' }
PhoneTypingComparison >> stepsOf: aString in: aRegion remembering: anInteger [

	| typing |
	typing := PhoneNumberTyping plan: plan region: aRegion.
	^ Array streamContents: [ :stream |
			  aString doWithIndex: [ :each :index |
					  stream nextPut: (index = anInteger
							   ifTrue: [ typing typeAndRemember: each ]
							   ifFalse: [ typing type: each ]).
					  stream nextPut: typing rememberedPosition printString ] ]
]
