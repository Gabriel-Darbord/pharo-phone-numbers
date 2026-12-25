"
I am a phone number that `PhoneNumberFinder` found in a text.

```smalltalk
| text match |
text := 'Call 01 23 45 67 89 today'.
match := (PhoneNumber findAllIn: text region: 'FR') first.
match contents. ""'01 23 45 67 89'""
match number e164. ""'+33123456789'""
text copyFrom: match start to: match stop. ""'01 23 45 67 89'""
```

number: a `PhoneNumber`.
start: the position of my first character in the text.
contents: the part of the text that is the number.
"
Class {
	#name : 'PhoneNumberMatch',
	#superclass : 'Object',
	#instVars : [
		'number',
		'start',
		'contents'
	],
	#category : 'PhoneNumbers-Search',
	#package : 'PhoneNumbers',
	#tag : 'Search'
}

{ #category : 'instance creation' }
PhoneNumberMatch class >> number: aNumber contents: aString start: aPosition [

	^ self new
		  setNumber: aNumber contents: aString start: aPosition;
		  yourself
]

{ #category : 'comparing' }
PhoneNumberMatch >> = anObject [

	self == anObject ifTrue: [ ^ true ].
	^ self class = anObject class and: [
		  start = anObject start and: [ contents = anObject contents and: [ number = anObject number ] ] ]
]

{ #category : 'accessing' }
PhoneNumberMatch >> contents [

	^ contents
]

{ #category : 'comparing' }
PhoneNumberMatch >> hash [

	^ (start hash bitXor: contents hash) bitXor: number hash
]

{ #category : 'accessing' }
PhoneNumberMatch >> number [

	^ number
]

{ #category : 'printing' }
PhoneNumberMatch >> printOn: aStream [

	super printOn: aStream.
	aStream
		nextPut: $(;
		print: start;
		nextPutAll: ' to ';
		print: self stop;
		nextPutAll: ': ';
		nextPutAll: contents;
		nextPut: $)
]

{ #category : 'initialization' }
PhoneNumberMatch >> setNumber: aNumber contents: aString start: aPosition [

	number := aNumber.
	contents := aString.
	start := aPosition
]

{ #category : 'accessing' }
PhoneNumberMatch >> start [

	^ start
]

{ #category : 'accessing' }
PhoneNumberMatch >> stop [
	"Answer the position of my last character in the text."

	^ start + contents size - 1
]
