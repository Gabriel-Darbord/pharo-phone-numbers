"
I accept the valid numbers with exactly the groups of a usual form, or with no group at all: 650-253-0000 and 6502530000, but not 650 2530000.
"
Class {
	#name : 'PhoneExactlyGroupedNumberCheck',
	#superclass : 'PhoneGroupedNumberCheck',
	#category : 'PhoneNumbers-Search',
	#package : 'PhoneNumbers',
	#tag : 'Search'
}

{ #category : 'private' }
PhoneExactlyGroupedNumberCheck >> digitGroupsIn: aCandidate [
	"Answer the groups of digits, with an empty one first when the text starts with another sign."

	| groups |
	groups := (aCandidate collect: [ :each |
			           (each between: $0 and: $9)
				           ifTrue: [ each ]
				           ifFalse: [ $  ] ]) substrings.
	^ (aCandidate isNotEmpty and: [ (aCandidate first between: $0 and: $9) not ])
		  ifTrue: [ #( '' ) , groups ]
		  ifFalse: [ groups ]
]

{ #category : 'testing' }
PhoneExactlyGroupedNumberCheck >> is: aCandidate of: aNumber groupedAs: someGroups [
	"Compare the groups from the last one to the first one, because a national prefix or a country code can stand before them."

	| written last |
	written := self digitGroupsIn: aCandidate.
	written size = 1 ifTrue: [ ^ true ].
	last := written size.
	aNumber extension ifNotNil: [ last := last - 1 ].
	((written at: last) includesSubstring: aNumber nationalNumber) ifTrue: [ ^ true ].
	someGroups size to: 2 by: -1 do: [ :index |
			last = 0 ifTrue: [ ^ false ].
			(written at: last) = (someGroups at: index) ifFalse: [ ^ false ].
			last := last - 1 ].
	^ last > 0 and: [ (written at: last) endsWith: someGroups first ]
]
