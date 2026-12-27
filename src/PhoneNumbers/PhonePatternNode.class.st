"
I am one step of a compiled `PhonePattern`. The steps form a graph: each of them knows the steps that can follow.

My subclasses answer two questions. `matchAt:in:` continues a match from a position, in the order of preference of the pattern. `addTo:` adds the characters that can come next to a `PhonePatternState`.
"
Class {
	#name : 'PhonePatternNode',
	#superclass : 'Object',
	#category : 'PhoneNumbers-Patterns',
	#package : 'PhoneNumbers',
	#tag : 'Patterns'
}

{ #category : 'states' }
PhonePatternNode >> addAtEndTo: aState [
	"Tell the state when nothing but the end of the text is needed from here."

	^ self subclassResponsibility
]

{ #category : 'states' }
PhonePatternNode >> addTo: aState [
	"Add to the state the characters that can come here, and whether the text can stop here."

	^ self subclassResponsibility
]

{ #category : 'matching' }
PhonePatternNode >> matchAt: aPosition in: aRun [
	"Answer whether the rest of the pattern matches the text of the run from this position."

	^ self subclassResponsibility
]
