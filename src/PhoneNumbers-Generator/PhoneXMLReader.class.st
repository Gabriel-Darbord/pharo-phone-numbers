"
I read the XML files of libphonenumber. I know elements, attributes, text, comments and the usual entities, and I skip a document type. This is not a reader for any XML file. It is here so that the generator needs no other project.

```smalltalk
(PhoneXMLReader read: '<a b=\""1\""><c>text</c></a>') attributeAt: 'b' ifAbsent: [ '' ]
```

stream: the text of the file.
comments: the comments read since the last element.
"
Class {
	#name : 'PhoneXMLReader',
	#superclass : 'Object',
	#instVars : [
		'stream',
		'comments'
	],
	#category : 'PhoneNumbers-Generator',
	#package : 'PhoneNumbers-Generator'
}

{ #category : 'reading' }
PhoneXMLReader class >> read: aString [

	^ self new read: aString
]

{ #category : 'private' }
PhoneXMLReader >> decode: aString [

	^ (((aString copyReplaceAll: '&lt;' with: '<') copyReplaceAll: '&gt;' with: '>') copyReplaceAll: '&quot;' with: '"')
		  copyReplaceAll: '&amp;'
		  with: '&'
]

{ #category : 'reading' }
PhoneXMLReader >> read: aString [
	"Answer the first element of the text."

	stream := aString readStream.
	comments := OrderedCollection new.
	[
		self skipToTag.
		self readMarkup ] whileFalse.
	^ self readElement
]

{ #category : 'reading' }
PhoneXMLReader >> readAttributesOf: anElement [
	"Answer whether the element has contents: its tag does not end with />."

	[
		stream skipSeparators.
		'/>' includes: stream peek ] whileFalse: [
			| name |
			name := self readName.
			stream upTo: $".
			anElement attributeAt: name put: (self decode: (stream upTo: $")) ].
	^ stream next = $> or: [
			  stream next.
			  false ]
]

{ #category : 'reading' }
PhoneXMLReader >> readContentsOf: anElement [

	[
		anElement addText: self skipToTag.
		stream peekFor: $/ ] whileFalse: [ self readMarkup ifTrue: [ anElement addChild: self readElement ] ].
	stream upTo: $>
]

{ #category : 'reading' }
PhoneXMLReader >> readDeclaration [
	"A comment, or the type of the document with its definitions between brackets."

	(stream peekFor: $-) ifTrue: [
			stream next.
			^ comments add: (stream upToAll: '-->') trimBoth ].
	(stream upTo: $[) ifEmpty: [ ^ self ].
	stream upToAll: ']>'
]

{ #category : 'reading' }
PhoneXMLReader >> readElement [
	"The stream is after the < of a tag."

	| element |
	element := PhoneXMLElement new
		           name: self readName;
		           comments: comments;
		           yourself.
	comments := OrderedCollection new.
	(self readAttributesOf: element) ifTrue: [ self readContentsOf: element ].
	comments := OrderedCollection new.
	^ element
]

{ #category : 'reading' }
PhoneXMLReader >> readMarkup [
	"The stream is after a <. Read what is not an element, or answer true when an element starts here."

	(stream peekFor: $!) ifTrue: [
			self readDeclaration.
			^ false ].
	(stream peekFor: $?) ifTrue: [
			stream upToAll: '?>'.
			^ false ].
	^ true
]

{ #category : 'reading' }
PhoneXMLReader >> readName [

	^ String streamContents: [ :name |
		  [ stream peek isAlphaNumeric or: [ '_-:.' includes: stream peek ] ] whileTrue: [ name nextPut: stream next ] ]
]

{ #category : 'reading' }
PhoneXMLReader >> skipToTag [
	"Answer the text before the next tag."

	stream atEnd ifTrue: [ self error: 'The XML text ends too early' ].
	^ self decode: (stream upTo: $<)
]
