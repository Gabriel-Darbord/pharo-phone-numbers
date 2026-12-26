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
- I do not touch a text with other characters, such as letters.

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
	"The text of the field is now this one, with so many characters before the cursor. Compute what to show."

	| old |
	old := text.
	text := aString.
	cursor := anInteger min: aString size.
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
	(text size + 1 = oldText size and: [ before , after = (self withoutSigns: oldText) ]) ifTrue: [
		before := before allButLast: (1 min: before size) ].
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
PhoneNumberFieldFormatter >> readsNationalFormOf: aNumber [
	"Answer whether the national form, typed in my region, is this number again."

	^ aNumber = (plan numberFrom: aNumber national region: region ifUnreadable: [ ^ false ])
]

{ #category : 'initialization' }
PhoneNumberFieldFormatter >> region: aRegion [

	region := aRegion
]

{ #category : 'changing' }
PhoneNumberFieldFormatter >> show: aNumber [
	"Write the number in the national form when it was typed without a country code, or when it belongs to my region. The field reads its text in my region, so write the international form where the national one would be another number there."

	text := ((self prefersNationalFormOf: aNumber) and: [ self readsNationalFormOf: aNumber ])
		        ifTrue: [ aNumber national ]
		        ifFalse: [ aNumber international ].
	cursor := text size
]

{ #category : 'accessing' }
PhoneNumberFieldFormatter >> text [

	^ text
]

{ #category : 'private' }
PhoneNumberFieldFormatter >> withoutSigns: aString [

	^ aString reject: [ :each | self class signs includes: each ]
]
