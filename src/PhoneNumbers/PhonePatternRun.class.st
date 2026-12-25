"
I am the search of one `PhonePattern` in one string. I hold what the steps of the pattern need to share.

string: the text.
marks: the positions where the groups start and end.
visited: the forks already tried, each with its position. They failed, or the search would be over.
forkCount: the number of forks of the pattern.
isWhole: true when the match must go to the end of the text.
stop: the position after the match.
"
Class {
	#name : 'PhonePatternRun',
	#superclass : 'Object',
	#instVars : [
		'string',
		'marks',
		'visited',
		'forkCount',
		'isWhole',
		'stop'
	],
	#category : 'PhoneNumbers-Patterns',
	#package : 'PhoneNumbers',
	#tag : 'Patterns'
}

{ #category : 'instance creation' }
PhonePatternRun class >> on: aString groups: groupCount forks: forkCount whole: aBoolean [

	^ self new
		  setString: aString
		  groups: groupCount
		  forks: forkCount
		  whole: aBoolean
]

{ #category : 'testing' }
PhonePatternRun >> has: aCharacterSet at: aPosition [

	^ aPosition <= string size and: [ aCharacterSet includes: (string at: aPosition) ]
]

{ #category : 'testing' }
PhonePatternRun >> isEndAt: aPosition [

	^ aPosition > string size
]

{ #category : 'testing' }
PhonePatternRun >> isFirstVisitOf: forkIndex at: aPosition [

	| key |
	key := aPosition * forkCount + forkIndex.
	(visited includes: key) ifTrue: [ ^ false ].
	visited add: key.
	^ true
]

{ #category : 'marking' }
PhonePatternRun >> mark: anInteger at: aPosition while: aBlock [
	"Note the position for the rest of the match, which the block tries. When it fails, the older mark comes back."

	| previous |
	previous := marks at: anInteger.
	marks at: anInteger put: aPosition.
	aBlock value ifTrue: [ ^ true ].
	marks at: anInteger put: previous.
	^ false
]

{ #category : 'accessing' }
PhonePatternRun >> marks [

	^ marks
]

{ #category : 'initialization' }
PhonePatternRun >> setString: aString groups: groupCount forks: anInteger whole: aBoolean [

	string := aString.
	marks := Array new: groupCount * 2.
	forkCount := anInteger.
	visited := Set new.
	isWhole := aBoolean
]

{ #category : 'accessing' }
PhonePatternRun >> stop [

	^ stop
]

{ #category : 'marking' }
PhonePatternRun >> succeedAt: aPosition [

	(isWhole not or: [ self isEndAt: aPosition ]) ifFalse: [ ^ false ].
	stop := aPosition.
	^ true
]
