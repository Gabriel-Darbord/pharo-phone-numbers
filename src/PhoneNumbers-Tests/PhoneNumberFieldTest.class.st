"
I test the field of the package PhoneNumbers-Spec: what it shows, where its cursor goes, and what it says.

field: a field for France.
formatter: a `PhoneNumberFieldFormatter` for France.
"
Class {
	#name : 'PhoneNumberFieldTest',
	#superclass : 'TestCase',
	#instVars : [
		'field',
		'formatter'
	],
	#category : 'PhoneNumbers-Tests-Spec',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Spec'
}

{ #category : 'tests' }
PhoneNumberFieldTest >> assertNoProblemWhileTyping: aString [
	"Type the characters that a phone can dial, one after the other."

	field text: ''.
	(PhoneNumberSyntax dialledCharactersOf: aString) do: [ :each |
			field textInput text: field text , each asString.
			self assert: field shownProblem equals: '' ].
	self assert: field problem equals: nil
]

{ #category : 'running' }
PhoneNumberFieldTest >> beforeTheUserInterfaceDo: aBlock [
	"When a person types, one process takes the keys and does the deferred work. In a test the process of the user interface could do this work between two keys, or a part of it. So it has to wait."

	| process priority |
	process := Processor activeProcess.
	priority := process priority.
	process priority: Processor userInterruptPriority.
	aBlock ensure: [ process priority: priority ]
]

{ #category : 'tests' }
PhoneNumberFieldTest >> change: aString cursor: anInteger shows: anotherString cursor: anotherInteger [

	formatter change: aString cursor: anInteger.
	self assert: formatter text equals: anotherString.
	self assert: formatter cursor equals: anotherInteger
]

{ #category : 'tests' }
PhoneNumberFieldTest >> setUp [

	super setUp.
	formatter := PhoneNumberFieldFormatter region: 'FR'.
	field := PhoneNumberFieldPresenter new.
	field region: 'FR'
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testCountryCode [

	self
		change: '+'
		cursor: 1
		shows: '+'
		cursor: 1.
	self
		change: '+3'
		cursor: 2
		shows: '+3'
		cursor: 2.
	self
		change: '+33'
		cursor: 3
		shows: '+33 '
		cursor: 4.
	self
		change: '+33 6'
		cursor: 5
		shows: '+33 6'
		cursor: 5
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testEveryProblemHasASentence [

	| problems |
	problems := Set new.
	#( '06' 'abc' '+999 123456' '+33' '0612' '06123456789' '0800' '+800 1234' '+49 1' '+1 555 1234' '+1 200 123 4567'
	   '+49 30 1' ) do: [ :each |
			field text: each.
			field problem ifNotNil: [ :problem |
					problems add: problem.
					self assert: (PhoneNumberFieldPresenter explanations includesKey: problem) description: problem ] ].
	self assert: problems size > 4
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testExplanationInAnotherLanguage [

	field explainWith: [ :problem | problem = #tooShort ifTrue: [ 'Il manque des chiffres.' ] ].
	field
		text: '0612';
		check.
	self assert: field shownProblem equals: 'Il manque des chiffres.'.
	field
		text: '06123456789';
		check.
	self assert: field shownProblem equals: 'There are too many digits.'
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testInAWindow [
	"Type in the widget. In an image without a screen the deferred work would run at once, and not after the key."

	| window manager |
	manager := UIManager default.
	UIManager default: MorphicUIManager new.
	window := field open.
	[
		self beforeTheUserInterfaceDo: [
				field textInput adapter widget takeKeyboardFocus.
				'061245' do: [ :each | self type: each ].
				self assert: field text equals: '06 12 45'.
				field textInput cursorPositionIndex: 6.
				self type: $3.
				self assert: field text equals: '06 12 34 5'.
				self assert: field textInput cursorPositionIndex equals: 8 ] ] ensure: [
			window close.
			UIManager default: manager ]
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testLongExtension [
	"In some countries an x stands before the extension, and no more than nine digits are read after it."

	| number |
	number := PhoneNumber fromString: '020 7031 3000 ext. 1234567890' region: 'GB'.
	field number: number.
	self assert: field text equals: '+44 20 7031 3000 ext. 1234567890'.
	self assert: field number equals: number.
	self assert: field check.
	field
		region: 'GB';
		text: '020 7031 3000 ext. 1234567890'.
	self assert: field text equals: '020 7031 3000 ext. 1234567890'.
	self assert: field number equals: number.
	field number: (number withExtension: '123').
	self assert: field text equals: '020 7031 3000 x123'
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testMalformedAddress [

	field text: '0612345678'.
	field textInput text: ';phone-context=+33;tel:123456789'.
	self assert: field number equals: nil.
	self assert: field problem equals: #notANumber.
	self deny: field check
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testNoProblemIsShownBeforeTheNumberIsComplete [
	"A national prefix, a country code or an international prefix changes how many digits are still to come."

	| plan |
	plan := PhoneNumberPlan default.
	plan regions do: [ :region |
			field region: region.
			#( mobile fixedLine ) do: [ :type |
					(plan exampleFor: region type: type) ifNotNil: [ :number |
							self assertNoProblemWhileTyping: number national.
							self assertNoProblemWhileTyping: number e164 ] ] ].
	field region: 'US'.
	self assertNoProblemWhileTyping: '011 33 6 12 34 56 78'
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testNumber [

	self assert: field number equals: nil.
	self assert: field problem equals: nil.
	field text: '0612345678'.
	self assert: field number equals: (PhoneNumber fromString: '+33612345678').
	self assert: field text equals: '06 12 34 56 78'.
	self assert: field problem equals: nil.
	self assert: field check
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testNumberChanges [

	| numbers |
	numbers := OrderedCollection new.
	field whenNumberChangedDo: [ :number | numbers add: (number ifNotNil: [ number e164 ]) ].
	#( '061234567' '0612345678' '06 12 34 56 78' '06123456789' '' ) do: [ :each | field text: each ].
	self assert: numbers asArray equals: #( '+33612345678' nil )
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testOtherCharactersStay [

	self
		change: '06 12 a'
		cursor: 7
		shows: '06 12 a'
		cursor: 7.
	self
		change: '1 800 FLOWERS'
		cursor: 3
		shows: '1 800 FLOWERS'
		cursor: 3.
	self
		change: '12+3'
		cursor: 4
		shows: '12+3'
		cursor: 4
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testPastedNumber [

	self
		change: '+33 (0)6 12.34.56.78'
		cursor: 20
		shows: '+33 6 12 34 56 78'
		cursor: 17.
	self
		change: ''
		cursor: 0
		shows: ''
		cursor: 0.
	self
		change: '06.12.34.56.78'
		cursor: 14
		shows: '06 12 34 56 78'
		cursor: 14
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testPastingTheSameNumberAgain [
	"The new text is the old one without its space, but the cursor is not where a space was removed."

	formatter region: 'AT'.
	formatter change: '01 234567890' cursor: 12.
	self
		change: '01234567890'
		cursor: 11
		shows: '01 234567890'
		cursor: 12
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testProblemIsShownWhenDigitsCannotRepairIt [

	field text: '061234'.
	self assert: field problem equals: #tooShort.
	self assert: field shownProblem equals: ''.
	self deny: field check.
	self assert: field shownProblem equals: 'Digits are missing.'.
	field text: '0612345'.
	self assert: field shownProblem equals: ''.
	field text: '06123456789'.
	self assert: field shownProblem equals: 'There are too many digits.'.
	field text: '+1 555 555 5555'.
	self assert: field shownProblem equals: 'No number has these digits.'
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testRegionChangesTheNumber [

	field text: '0212345678'.
	self assert: field number region equals: 'FR'.
	field region: 'IT'.
	self assert: field number region equals: 'IT'.
	self assert: field textInput placeholder equals: (PhoneNumberPlan default exampleFor: 'IT' type: #mobile) national
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testRemovingADigit [

	formatter change: '06 12 34' cursor: 8.
	self
		change: '06 12 3'
		cursor: 7
		shows: '06 12 3'
		cursor: 7.
	self
		change: '06 2 3'
		cursor: 3
		shows: '06 23'
		cursor: 2
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testRemovingASignRemovesTheDigitBefore [

	formatter change: '06 12 34' cursor: 8.
	self
		change: '06 1234'
		cursor: 5
		shows: '06 13 4'
		cursor: 4
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testRemovingEverything [

	formatter change: '06 12' cursor: 5.
	self
		change: ''
		cursor: 0
		shows: ''
		cursor: 0
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testSameTextTwice [

	| numbers |
	numbers := OrderedCollection new.
	field region: 'AT'.
	field whenNumberChangedDo: [ :number | numbers add: number e164 ].
	3 timesRepeat: [
			field text: '01234567890'.
			self assert: field text equals: '01 234567890' ].
	self assert: numbers asArray equals: #( '+431234567890' )
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testSetNumber [

	field number: (PhoneNumber fromString: '06 12 34 56 78' region: 'FR').
	self assert: field text equals: '06 12 34 56 78'.
	field number: (PhoneNumber fromString: '+39 02 12345678').
	self assert: field text equals: '+39 02 1234 5678'.
	self assert: field number region equals: 'IT'.
	field number: nil.
	self assert: field text equals: ''.
	self assert: field number equals: nil
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testSetNumberKeepsTheNumber [
	"Whatever its region and that of the field, the field has the number that it was given."

	| plan |
	plan := PhoneNumberPlan default.
	plan regions do: [ :region |
			(plan exampleFor: region type: #mobile) ifNotNil: [ :example |
					| number |
					number := PhoneNumber fromString: example national region: region.
					{
						region.
						'US'.
						'IT'.
						'BR'.
						nil } do: [ :each |
							field region: each.
							{
								example.
								number.
								(number withExtension: '12') } do: [ :given |
									field number: given.
									self assert: field number equals: given ] ] ] ]
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testSetNumberOfAnotherRegion [
	"The number was typed in its own country without a country code. The field reads its text in another one."

	| number |
	number := PhoneNumber fromString: '06 12 34 56 78' region: 'FR'.
	field
		region: 'IT';
		number: number.
	self assert: field text equals: '+33 6 12 34 56 78'.
	self assert: field number equals: number.
	self assert: field check
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testTextReplacesTheOldOne [
	"A program sets a text. It is no key that a person has pressed, although it can look like the old text without one of its spaces."

	| plan |
	plan := PhoneNumberPlan default.
	plan regions do: [ :region |
			| other |
			field region: region.
			other := PhoneNumberFieldPresenter new.
			(plan exampleFor: region) national in: [ :text |
					text withIndexDo: [ :each :index |
							each isDigit ifFalse: [
									| shorter |
									shorter := text copyReplaceFrom: index to: index with: ''.
									other
										region: region;
										text: '';
										text: shorter.
									field
										text: text;
										text: shorter.
									self assert: field number equals: other number ] ] ] ]
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testTooLongTextStays [
	"The reader refuses such a text. Without its signs it would be short enough."

	| text time |
	text := '06' , (String new: 241 withAll: $-) , '12345678'.
	field text: text.
	self assert: field text equals: text.
	self assert: field number equals: nil.
	self assert: field problem equals: #tooLong.
	self assert: field shownProblem equals: 'There are too many digits.'.
	self deny: field check.
	time := [ field text: (String new: 1000000 withAll: $6) ] timeToRun.
	self assert: field problem equals: #tooLong.
	self assert: time < 2 seconds
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testTypingAtTheEnd [

	self
		change: '061'
		cursor: 3
		shows: '061'
		cursor: 3.
	self
		change: '0612'
		cursor: 4
		shows: '06 12'
		cursor: 5.
	self
		change: '06 123'
		cursor: 6
		shows: '06 12 3'
		cursor: 7
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testTypingInTheMiddle [
	"The cursor stays after the digit typed, although a space comes before it."

	formatter change: '06 12 45' cursor: 8.
	self
		change: '06 12 345'
		cursor: 7
		shows: '06 12 34 5'
		cursor: 7.
	self
		change: '706 12 34 5'
		cursor: 1
		shows: '70612345'
		cursor: 1
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testUnknownCountryCodeIsShownAtOnce [

	field text: '+99'.
	self assert: field shownProblem equals: ''.
	field text: '+999'.
	self deny: field shownProblem isEmpty.
	field text: '+998'.
	self assert: field shownProblem equals: ''
]

{ #category : 'tests' }
PhoneNumberFieldTest >> testWithoutRegion [

	field := PhoneNumberFieldPresenter new.
	field text: '+33612345678'.
	self assert: field number region equals: 'FR'.
	field text: '0612345678'.
	self assert: field problem equals: #invalidCountryCode.
	self deny: field shownProblem isEmpty
]

{ #category : 'tests' }
PhoneNumberFieldTest >> type: aCharacter [
	"Send the character to the widget, and let it do its deferred work."

	field textInput adapter widget textArea keyStroke: (KeyboardEvent new
			 setType: #keystroke
			 buttons: 0
			 position: 0 @ 0
			 keyValue: aCharacter asInteger
			 charCode: aCharacter asInteger
			 hand: self currentWorld activeHand
			 stamp: 0).
	self currentWorld doOneCycleNow
]
