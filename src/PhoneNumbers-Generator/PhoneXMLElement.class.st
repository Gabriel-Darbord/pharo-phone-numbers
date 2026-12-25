"
I am one element of an XML file, read by `PhoneXMLReader`.

name: the name of my tag.
attributes: a dictionary from the names of my attributes to their values.
children: the elements inside me, in their order.
text: the characters between my tags, without those of the elements inside me.
comments: the comments that stand before me in the file. Those of libphonenumber hold the names of the countries.
"
Class {
	#name : 'PhoneXMLElement',
	#superclass : 'Object',
	#instVars : [
		'name',
		'attributes',
		'children',
		'text',
		'comments'
	],
	#category : 'PhoneNumbers-Generator',
	#package : 'PhoneNumbers-Generator'
}

{ #category : 'building' }
PhoneXMLElement >> addChild: anElement [

	^ children add: anElement
]

{ #category : 'building' }
PhoneXMLElement >> addText: aString [

	text := text , aString
]

{ #category : 'accessing' }
PhoneXMLElement >> attributeAt: aName [
	"Answer the value of this attribute, or nil."

	^ attributes at: aName ifAbsent: [ nil ]
]

{ #category : 'building' }
PhoneXMLElement >> attributeAt: aName put: aString [

	^ attributes at: aName put: aString
]

{ #category : 'accessing' }
PhoneXMLElement >> childNamed: aName [
	"Answer the first element with this name inside me, or nil."

	^ children detect: [ :each | each name = aName ] ifNone: [ nil ]
]

{ #category : 'accessing' }
PhoneXMLElement >> children [

	^ children
]

{ #category : 'accessing' }
PhoneXMLElement >> childrenNamed: aName [

	^ children select: [ :each | each name = aName ]
]

{ #category : 'accessing' }
PhoneXMLElement >> comments [

	^ comments
]

{ #category : 'accessing' }
PhoneXMLElement >> comments: someStrings [

	comments := someStrings
]

{ #category : 'initialization' }
PhoneXMLElement >> initialize [

	super initialize.
	attributes := Dictionary new.
	children := OrderedCollection new.
	text := ''.
	comments := #(  )
]

{ #category : 'accessing' }
PhoneXMLElement >> name [

	^ name
]

{ #category : 'accessing' }
PhoneXMLElement >> name: aString [

	name := aString
]

{ #category : 'printing' }
PhoneXMLElement >> printOn: aStream [

	super printOn: aStream.
	aStream
		nextPut: $(;
		print: name;
		nextPut: $)
]

{ #category : 'accessing' }
PhoneXMLElement >> text [

	^ text
]
