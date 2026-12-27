"
I run the examples of the README and of the pages in `docs/`. A comment after a statement holds what the statement prints:

```smalltalk
3 + 4. ""7""
```

An example without such a comment is only read by the compiler, because it can open a window or load a project. I check that the classes in it understand their messages.

The environment variable `PHONE_NUMBERS_REPOSITORY` names the folder of the repository. Without it I am skipped, because an image does not know where the pages are.
"
Class {
	#name : 'PhoneDocumentationTest',
	#superclass : 'TestCase',
	#category : 'PhoneNumbers-Tests-Documentation',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Documentation'
}

{ #category : 'asserting' }
PhoneDocumentationTest >> check: anExample [
	"Run the example up to each of its comments, and compare what the last statement answers. An example without a comment is compiled in a block that nobody runs."

	| input code |
	(anExample includes: $") ifFalse: [ ^ self checkMessagesIn: (self evaluate: '[ ' , anExample , ' ]') sourceNode ].
	input := anExample readStream.
	code := ''.
	[
		code := code , (input upTo: $").
		input atEnd ] whileFalse: [ self assert: (self evaluate: code trimRight) printString equals: (input upTo: $") ]
]

{ #category : 'asserting' }
PhoneDocumentationTest >> checkMessagesIn: aNode [
	"Check that each class in this code understands what is sent to it, and so does a new instance."

	aNode allChildren select: [ :each | each isMessage ] thenDo: [ :each |
			| receiver |
			receiver := each receiver.
			(self classNamed: receiver) ifNotNil: [ :class |
				self assert: (class respondsTo: each selector) description: each formattedCode ].
			(receiver isMessage and: [ receiver selector = #new ]) ifTrue: [
					(self classNamed: receiver receiver) ifNotNil: [ :class |
						self assert: (class canUnderstand: each selector) description: each formattedCode ] ] ]
]

{ #category : 'private' }
PhoneDocumentationTest >> classNamed: aNode [
	"Answer the class that this node names, or nil."

	^ aNode isVariable ifTrue: [ self class environment classNamed: aNode name ]
]

{ #category : 'private' }
PhoneDocumentationTest >> evaluate: aString [

	^ Smalltalk compiler evaluate: aString
]

{ #category : 'accessing' }
PhoneDocumentationTest >> examplesIn: aPage [

	| input mark |
	input := aPage readStream.
	mark := '```smalltalk'.
	^ Array streamContents: [ :examples |
			  [
				  input upToAll: mark.
				  input atEnd ] whileFalse: [ examples nextPut: (input upToAll: '```') ] ]
]

{ #category : 'accessing' }
PhoneDocumentationTest >> pages [

	| folder |
	folder := OSEnvironment current at: 'PHONE_NUMBERS_REPOSITORY' ifAbsent: [ ^ self skip: 'PHONE_NUMBERS_REPOSITORY is not set' ].
	folder := folder asFileReference.
	^ (folder / 'docs') files copyWith: folder / 'README.md'
]

{ #category : 'tests' }
PhoneDocumentationTest >> testExamples [

	self pages do: [ :page |
			| examples |
			examples := self examplesIn: page contents.
			examples do: [ :each | self check: each ] ]
]
