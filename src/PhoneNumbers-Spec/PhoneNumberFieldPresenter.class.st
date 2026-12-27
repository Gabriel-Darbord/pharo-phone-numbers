"
I am a field for a phone number. I format the number while a person types it, and say below what is wrong with it.

```smalltalk
PhoneNumberFieldPresenter new
	region: 'FR';
	whenNumberChangedDo: [ :number | number ifNotNil: [ Transcript show: number e164; cr ] ];
	open
```

`number` answers a `PhoneNumber` when the text is a valid one, and nil otherwise. `problem` says why there is none.

While a person types, a number is often too short. I say it only when the person leaves the field, or when the form sends me `check`. What more digits cannot repair, I say at once.

To say the problems in another language, give me a block. It takes the name of the problem and answers a text, or nil for the English one:

```smalltalk
field explainWith: [ :problem | problem = #tooShort ifTrue: [ 'Il manque des chiffres.' ] ]
```

region: the region where the person lives, such as FR. A number without a country code belongs to it.
plan: a `PhoneNumberPlan`.
formatter: the `PhoneNumberFieldFormatter` that says what to show.
textInput, problemLabel: my parts.
problem: a symbol, or nil when the field is empty or its number is valid.
number: the valid number, or nil.
explanations: the block that translates the problems.
"
Class {
	#name : 'PhoneNumberFieldPresenter',
	#superclass : 'SpPresenter',
	#instVars : [
		'#region',
		'#plan',
		'#formatter',
		'#textInput',
		'#problemLabel',
		'#problem',
		'#number => ObservableSlot',
		'#explanations'
	],
	#category : 'PhoneNumbers-Spec-Field',
	#package : 'PhoneNumbers-Spec',
	#tag : 'Field'
}

{ #category : 'accessing' }
PhoneNumberFieldPresenter class >> explanations [

	^ {
		  (#notANumber -> 'This is not a phone number.').
		  (#invalidCountryCode -> 'This country code does not exist. Write + and the code of the country, then the number.').
		  (#tooShortAfterPrefix -> 'Digits are missing after the country code.').
		  (#tooShort -> 'Digits are missing.').
		  (#tooLong -> 'There are too many digits.').
		  (#possibleLocalOnly -> 'The area code is missing.').
		  (#invalidLength -> 'This number has too many digits, or not enough.').
		  (#unknownRange -> 'No number has these digits.') } asDictionary
]

{ #category : 'private' }
PhoneNumberFieldPresenter >> canBeFinished [
	"Answer whether more digits after my text can make a number that is not too long. The text is read again with them, because they also decide where a country code or a national prefix ends. Which digits come matters little: the same one again and again is enough."

	self text size > PhoneNumberSyntax maximumTextSize ifTrue: [ ^ false ].
	^ (1 to: PhoneNumberSyntax maximumSize) anySatisfy: [ :count |
		  '0123456789' anySatisfy: [ :digit | self canBeFinishedWith: (String new: count withAll: digit) ] ]
]

{ #category : 'private' }
PhoneNumberFieldPresenter >> canBeFinishedWith: someDigits [

	^ (plan numberFrom: self text , someDigits region: region ifUnreadable: [ ^ false ]) possibility ~= #tooLong
]

{ #category : 'api' }
PhoneNumberFieldPresenter >> check [
	"Say what is wrong, even when it is only that digits are missing. Answer whether nothing is. An empty field is not wrong."

	problemLabel label: self problemText.
	^ problem isNil
]

{ #category : 'initialization' }
PhoneNumberFieldPresenter >> connectPresenters [

	textInput whenTextChangedDo: [ :text | self textChanged ].
	textInput eventHandler whenFocusLostDo: [ self check ]
]

{ #category : 'layout' }
PhoneNumberFieldPresenter >> defaultLayout [

	^ SpBoxLayout newTopToBottom
		  spacing: 2;
		  add: textInput expand: false;
		  add: problemLabel expand: false;
		  yourself
]

{ #category : 'private' }
PhoneNumberFieldPresenter >> example [

	^ ((plan exampleFor: region type: #mobile) ifNil: [ plan exampleFor: region ])
		  ifNil: [ '' ]
		  ifNotNil: [ :example | example national ]
]

{ #category : 'api' }
PhoneNumberFieldPresenter >> explainWith: aBlock [
	"The block takes a problem such as #tooShort. It answers what to say, or nil for the usual sentence."

	explanations := aBlock
]

{ #category : 'private' }
PhoneNumberFieldPresenter >> format: aCursor [

	textInput text = formatter text ifTrue: [ ^ self ].
	formatter change: textInput text cursor: aCursor.
	self showText
]

{ #category : 'initialization' }
PhoneNumberFieldPresenter >> initialize [

	super initialize.
	plan := PhoneNumberPlan default.
	formatter := PhoneNumberFieldFormatter region: nil.
	explanations := [ :aProblem | nil ]
]

{ #category : 'initialization' }
PhoneNumberFieldPresenter >> initializePresenters [

	textInput := self newTextInput.
	problemLabel := self newLabel
]

{ #category : 'api' }
PhoneNumberFieldPresenter >> number [
	"Answer the number, or nil when the text is not a valid one."

	^ number
]

{ #category : 'api' }
PhoneNumberFieldPresenter >> number: aNumber [

	aNumber ifNil: [ ^ self text: '' ].
	formatter show: aNumber.
	self showText
]

{ #category : 'api' }
PhoneNumberFieldPresenter >> problem [
	"Answer nil for a valid number and for an empty field. Otherwise answer a reason of PhoneNumberError, or an answer of PhoneNumber>>#validity."

	^ problem
]

{ #category : 'api' }
PhoneNumberFieldPresenter >> problemText [
	"Answer the sentence for my problem, or an empty text."

	problem ifNil: [ ^ '' ].
	^ (explanations value: problem) ifNil: [ self class explanations at: problem ifAbsent: [ 'This is not a valid number.' ] ]
]

{ #category : 'private' }
PhoneNumberFieldPresenter >> readNumber [

	| valid |
	valid := nil.
	problem := nil.
	self text trimBoth ifNotEmpty: [ :text |
			| candidate |
			candidate := plan numberFrom: text region: region ifUnreadable: [ :error |
					             problem := error reason.
					             nil ].
			candidate ifNotNil: [
					candidate isValid
						ifTrue: [ valid := candidate ]
						ifFalse: [ problem := candidate validity ] ] ].
	valid = number ifFalse: [ number := valid ]
]

{ #category : 'api' }
PhoneNumberFieldPresenter >> region [

	^ region
]

{ #category : 'api' }
PhoneNumberFieldPresenter >> region: aRegion [
	"Read the text again: the same digits are another number in another region."

	region := aRegion.
	formatter := PhoneNumberFieldFormatter region: aRegion.
	textInput placeholder: self example.
	self text: self text
]

{ #category : 'private' }
PhoneNumberFieldPresenter >> showText [

	textInput text = formatter text ifFalse: [
			textInput text: formatter text.
			textInput adapter ifNotNil: [ textInput cursorPositionIndex: formatter cursor + 1 ] ].
	self readNumber.
	problemLabel label: ((problem isNil or: [ self canBeFinished ])
			 ifTrue: [ '' ]
			 ifFalse: [ self problemText ])
]

{ #category : 'api' }
PhoneNumberFieldPresenter >> shownProblem [
	"Answer the sentence that a person sees now."

	^ problemLabel label
]

{ #category : 'api' }
PhoneNumberFieldPresenter >> text [
	"Answer what the field shows."

	^ textInput text
]

{ #category : 'api' }
PhoneNumberFieldPresenter >> text: aString [

	formatter replaceWith: aString.
	self showText
]

{ #category : 'private' }
PhoneNumberFieldPresenter >> textChanged [
	"The widget moves its cursor after it has told me about the change. Wait until it has."

	textInput text = formatter text ifTrue: [ ^ self ].
	textInput adapter ifNil: [ ^ self format: textInput text size ].
	self defer: [ self format: textInput cursorPositionIndex - 1 ]
]

{ #category : 'accessing' }
PhoneNumberFieldPresenter >> textInput [

	^ textInput
]

{ #category : 'api - events' }
PhoneNumberFieldPresenter >> whenNumberChangedDo: aBlock [
	"The block takes the new number, or nil, and perhaps the old one."

	self property: #number whenChangedDo: aBlock
]
