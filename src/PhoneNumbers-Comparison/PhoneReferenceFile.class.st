"
I am a file that `comparison/references.sh` writes with the Java library: one record in each line, with tabs between its fields.

```smalltalk
PhoneReferenceFile named: 'examples.tsv'
```

The environment variable `PHONE_NUMBERS_COMPARISON` names the folder of the files. Without it there is nothing to compare, and the tests of this package are skipped.

file: a file reference.
"
Class {
	#name : 'PhoneReferenceFile',
	#superclass : 'Object',
	#instVars : [
		'file'
	],
	#category : 'PhoneNumbers-Comparison',
	#package : 'PhoneNumbers-Comparison'
}

{ #category : 'accessing' }
PhoneReferenceFile class >> folder [
	"Answer where the files are, or nil when nobody made them."

	^ (Smalltalk os environment at: 'PHONE_NUMBERS_COMPARISON' ifAbsent: [ ^ nil ]) asFileReference
]

{ #category : 'instance creation' }
PhoneReferenceFile class >> named: aString [

	^ self on: self folder / aString
]

{ #category : 'instance creation' }
PhoneReferenceFile class >> on: aFileReference [

	^ self new setFile: aFileReference
]

{ #category : 'private' }
PhoneReferenceFile >> fieldsIn: aLine [

	| fields |
	fields := OrderedCollection new.
	(aLine splitOn: Character tab) do: [ :each | fields add: (self unescaped: each) ].
	^ fields asArray
]

{ #category : 'enumerating' }
PhoneReferenceFile >> recordsDo: aBlock [
	"Give the fields of each line to the block."

	file readStreamDo: [ :stream | [ stream atEnd ] whileFalse: [ aBlock value: (self fieldsIn: stream nextLine) ] ]
]

{ #category : 'initialization' }
PhoneReferenceFile >> setFile: aFileReference [

	file := aFileReference
]

{ #category : 'private' }
PhoneReferenceFile >> unescaped: aString [
	"A character that is not ASCII is written as \u and four hexadecimal digits."

	| input |
	(aString includes: $\) ifFalse: [ ^ aString ].
	input := aString readStream.
	^ String streamContents: [ :stream |
			  [ input atEnd ] whileFalse: [
					  stream nextPutAll: (input upTo: $\).
					  input atEnd ifFalse: [
							  input next.
							  stream nextPut: (Character value: (Integer readFrom: (input next: 4) base: 16)) ] ] ]
]
