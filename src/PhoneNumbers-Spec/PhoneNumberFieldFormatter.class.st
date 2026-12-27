"
I say what a field shows after each change that a person makes to its text, and where its cursor goes. I know nothing of the screen.

```smalltalk
| formatter |
formatter := PhoneNumberFieldFormatter region: 'FR'.
formatter change: '0612' cursor: 4.
formatter text ""'06 12'"". 
formatter cursor ""5""
```

- I format the digits as they come, with a `PhoneNumberTyping`.
- The cursor stays after the same digit.
- When a person removes a space or a hyphen that I have written, I remove the digit before it. Otherwise the sign would come back, and the person could not go on.
- When a whole number is pasted, I read it and write it in its usual form.
- I do not touch a text with other characters, such as letters, or a text that is too long for the reader.
- A text or a number that a program gives me replaces the old one: it is no change that a person makes.

region: the region where the person types.
plan: a `PhoneNumberPlan`.
text: the text to show.
cursor: how many characters of the text stand before the cursor.
"
Class {
	#name : 'PhoneNumberFieldFormatter',
	#superclass : 'Object',
	#instVars : [
		'region',
		'plan',
		'text',
		'cursor'
	],
	#category : 'PhoneNumbers-Spec-Field',
	#package : 'PhoneNumbers-Spec',
	#tag : 'Field'
}

{ #category : 'instance creation' }
PhoneNumberFieldFormatter class >> region: aRegion [

	^ self new region: aRegion
]

{ #category : 'accessing' }
PhoneNumberFieldFormatter class >> signs [
	"Answer the characters that stand between the digits of a number, in one form or another."

	^ ' -()./' , (String with: Character nbsp)
]

{ #category : 'testing' }
PhoneNumberFieldFormatter >> canFormat: aString [
	"Answer whether the text has only digits and signs, with perhaps a plus before them."

	| rest |
	rest := self withoutSigns: aString.
	(rest beginsWith: '+') ifTrue: [ rest := rest allButFirst ].
	^ rest allSatisfy: [ :each | each isDigit ]
]

{ #category : 'changing' }
PhoneNumberFieldFormatter >> change: aString cursor: anInteger [
	"A person has changed the text of the field to this one, with so many characters before the cursor. Compute what to show. A text that is too long for the reader stays as it is."

	| old |
	old := text.
	text := aString.
	cursor := anInteger min: aString size.
	aString size > PhoneNumberSyntax maximumTextSize ifTrue: [ ^ self ].
	aString size > (old size + 1) ifTrue: [ (self pastedNumberIn: aString) ifNotNil: [ :number | ^ self show: number ] ].
	(self canFormat: aString) ifTrue: [ self formatAfter: old ]
]

{ #category : 'accessing' }
PhoneNumberFieldFormatter >> cursor [

	^ cursor
]

{ #category : 'private' }
PhoneNumberFieldFormatter >> formatAfter: oldText [

	| before after typing |
	before := self withoutSigns: (text first: cursor).
	after := self withoutSigns: (text allButFirst: cursor).
	(self hasLostSignOf: oldText) ifTrue: [ before := before allButLast: (1 min: before size) ].
	typing := PhoneNumberTyping plan: plan region: region.
	before ifNotEmpty: [
			typing typeAll: before allButLast.
			typing typeAndRemember: before last ].
	typing typeAll: after.
	text := typing text.
	cursor := after isEmpty
		          ifTrue: [ text size ]
		          ifFalse: [ typing rememberedPosition ]
]

{ #category : 'private' }
PhoneNumberFieldFormatter >> formsOf: aNumber [
	"Answer the texts for this number, the best one first. In some countries an x stands before the extension, and the reader takes no more than nine digits after it. A longer extension needs a clearer sign."

	| forms |
	forms := self usualFormsOf: aNumber.
	aNumber extension ifNil: [ ^ forms ].
	^ forms , ((self usualFormsOf: (aNumber withExtension: nil)) collect: [ :each | each , ' ext. ' , aNumber extension ])
]

{ #category : 'testing' }
PhoneNumberFieldFormatter >> hasLostSignOf: oldText [
	"Answer whether my text is the old one without a sign that stood at the cursor."

	^ text size + 1 = oldText size and: [
		  (self class signs includes: (oldText at: cursor + 1)) and: [
			  text = (oldText copyReplaceFrom: cursor + 1 to: cursor + 1 with: '') ] ]
]

{ #category : 'initialization' }
PhoneNumberFieldFormatter >> initialize [

	super initialize.
	plan := PhoneNumberPlan default.
	text := ''.
	cursor := 0
]

{ #category : 'private' }
PhoneNumberFieldFormatter >> pastedNumberIn: aString [

	| number |
	number := plan numberFrom: aString region: region ifUnreadable: [ ^ nil ].
	number isValid ifFalse: [ ^ nil ].
	^ number
]

{ #category : 'testing' }
PhoneNumberFieldFormatter >> prefersNationalFormOf: aNumber [

	^ aNumber countryCodeOrigin = #region or: [ aNumber countryCodeOrigin isNil and: [ aNumber region = region ] ]
]

{ #category : 'testing' }
PhoneNumberFieldFormatter >> reads: aNumber in: aString [
	"Answer whether this text, typed in my region, is the number."

	^ aNumber = (plan numberFrom: aString region: region ifUnreadable: [ ^ false ])
]

{ #category : 'initialization' }
PhoneNumberFieldFormatter >> region: aRegion [

	region := aRegion
]

{ #category : 'changing' }
PhoneNumberFieldFormatter >> replaceWith: aString [
	"A program gives this text to the field. It has nothing to do with the text before it."

	text := ''.
	self change: aString cursor: aString size
]

{ #category : 'changing' }
PhoneNumberFieldFormatter >> show: aNumber [
	"Write the number in the first of its forms that is this number again when it is read in my region."

	text := (self formsOf: aNumber) detect: [ :each | self reads: aNumber in: each ] ifNone: [ aNumber international ].
	cursor := text size
]

{ #category : 'accessing' }
PhoneNumberFieldFormatter >> text [

	^ text
]

{ #category : 'private' }
PhoneNumberFieldFormatter >> usualFormsOf: aNumber [
	"The national form comes first when the number was typed without a country code, or when it belongs to my region."

	^ (self prefersNationalFormOf: aNumber)
		  ifTrue: [
				  {
					  aNumber national.
					  aNumber international } ]
		  ifFalse: [ { aNumber international } ]
]

{ #category : 'private' }
PhoneNumberFieldFormatter >> withoutSigns: aString [

	^ aString reject: [ :each | self class signs includes: each ]
]
