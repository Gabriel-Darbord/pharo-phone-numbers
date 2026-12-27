"
I am the part of a text that a `PhonePattern` has found, with its groups.

```smalltalk
((PhonePattern on: '(\d\d)-(\d+)') search: 'tel 12-345' from: 1) group: 2. ""'345'""
```

string: the whole text.
start: the position of my first character.
stop: the position after my last character.
marks: for each group, the position where it starts and the position after its end, or nil.
"
Class {
	#name : 'PhonePatternMatch',
	#superclass : 'Object',
	#instVars : [
		'string',
		'start',
		'stop',
		'marks'
	],
	#category : 'PhoneNumbers-Patterns',
	#package : 'PhoneNumbers',
	#tag : 'Patterns'
}

{ #category : 'instance creation' }
PhonePatternMatch class >> in: aString start: startPosition stop: stopPosition marks: anArray [

	^ self new
		  setString: aString
		  start: startPosition
		  stop: stopPosition
		  marks: anArray
]

{ #category : 'accessing' }
PhonePatternMatch >> contents [

	^ string copyFrom: start to: stop - 1
]

{ #category : 'accessing' }
PhonePatternMatch >> group: anInteger [
	"Answer the text of this group, or nil when the match did not go through it."

	| groupStop |
	groupStop := (marks at: anInteger * 2) ifNil: [ ^ nil ].
	^ string copyFrom: (self startOfGroup: anInteger) to: groupStop - 1
]

{ #category : 'accessing' }
PhonePatternMatch >> groupCount [

	^ marks size // 2
]

{ #category : 'accessing' }
PhonePatternMatch >> groups [

	^ (1 to: self groupCount) collect: [ :each | self group: each ]
]

{ #category : 'printing' }
PhonePatternMatch >> printOn: aStream [

	super printOn: aStream.
	aStream
		nextPut: $(;
		print: self contents;
		nextPut: $)
]

{ #category : 'initialization' }
PhonePatternMatch >> setString: aString start: startPosition stop: stopPosition marks: anArray [

	string := aString.
	start := startPosition.
	stop := stopPosition.
	marks := anArray
]

{ #category : 'accessing' }
PhonePatternMatch >> start [

	^ start
]

{ #category : 'accessing' }
PhonePatternMatch >> startOfGroup: anInteger [

	^ marks at: anInteger * 2 - 1
]

{ #category : 'accessing' }
PhonePatternMatch >> stop [
	"Answer the position after my last character."

	^ stop
]

{ #category : 'replacing' }
PhonePatternMatch >> write: aTemplate on: aStream [
	"Write the template, with the text of a group in place of each $1, $2 and so on."

	| template |
	template := aTemplate readStream.
	[ template atEnd ] whileFalse: [
			| character |
			character := template next.
			(character = $$ and: [ template atEnd not and: [ template peek isDigit ] ])
				ifTrue: [ (self group: template next digitValue) ifNotNil: [ :text | aStream nextPutAll: text ] ]
				ifFalse: [ aStream nextPut: character ] ]
]
