"
I test phone numbers as objects, with the rules of the real data. The numbers come from the examples of the data: nobody has them.
"
Class {
	#name : 'PhoneNumberTest',
	#superclass : 'TestCase',
	#category : 'PhoneNumbers-Tests-Numbers',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Numbers'
}

{ #category : 'tests' }
PhoneNumberTest >> testDifferentNumbersAreNotEqual [

	| number |
	number := PhoneNumber fromString: '+39 02 1234 5678'.
	self deny: number equals: (PhoneNumber countryCode: 39 nationalNumber: '212345678').
	self deny: number equals: (PhoneNumber countryCode: 41 nationalNumber: '0212345678').
	self deny: number equals: (number withExtension: '12').
	self deny: number equals: '+390212345678'
]

{ #category : 'tests' }
PhoneNumberTest >> testErrorSaysWhy [

	| error |
	error := PhoneNumber fromString: 'call me' region: 'FR' ifUnreadable: [ :signal | signal ].
	self assert: error reason equals: #notANumber.
	self assert: error text equals: 'call me'.
	#( notANumber invalidCountryCode tooShortAfterPrefix tooShort tooLong ) do: [ :reason |
		self denyEmpty: (PhoneNumberError explanationOf: reason) ].
	self should: [ PhoneNumber fromString: '06 12 34 56 78' ] raise: PhoneNumberError
]

{ #category : 'tests' }
PhoneNumberTest >> testExamplesReadTheirOwnForms [
	"Every form of an example is read as the same number."

	| plan |
	plan := PhoneNumberPlan default.
	plan regions do: [ :region |
			(plan exampleFor: region type: #mobile) ifNotNil: [ :number |
					{
						number e164.
						number international.
						number rfc3966 } do: [ :form | self assert: (PhoneNumber fromString: form) equals: number ].
					self assert: (PhoneNumber fromString: number national region: region) equals: number ] ]
]

{ #category : 'tests' }
PhoneNumberTest >> testLeadingZeroMakesAnotherNumber [
	"The tests of the Java class for one number are about its own fields. These two cases have a meaning here."

	| number |
	number := PhoneNumber countryCode: 1 nationalNumber: '6502530000'.
	self assert: number equals: (PhoneNumber countryCode: 1 nationalNumber: '6502530000').
	self assert: number hash equals: (PhoneNumber countryCode: 1 nationalNumber: '6502530000') hash.
	self deny: number equals: (PhoneNumber countryCode: 1 nationalNumber: '06502530000')
]

{ #category : 'tests' }
PhoneNumberTest >> testLongTextIsRefusedAtOnce [

	| error time |
	time := [ error := PhoneNumber fromString: (String new: 10000000 withAll: $1) region: 'FR' ifUnreadable: [ :signal | signal ] ]
		        timeToRun.
	self assert: error reason equals: #tooLong.
	self assert: time < 1 second
]

{ #category : 'tests' }
PhoneNumberTest >> testManyLeadingZeros [
	"As in Java, no more than ten zeros stand before the rest of a number."

	self assert: (PhoneNumber fromString: '00000000001' region: 'IT') e164 equals: '+3900000000001'.
	self assert: (PhoneNumber fromString: '000000000001' region: 'IT') e164 equals: '+3900000000001'.
	self assert: (PhoneNumber fromString: '000000000000' region: 'IT') nationalNumber equals: '00000000000'
]

{ #category : 'tests' }
PhoneNumberTest >> testNoTextTakesExponentialTime [
	"The longest texts that are read, made to go wrong at their last character."

	| time |
	time := [
		        #( '1' '1-' '- ' 'x1' '1 x' ' ,' '(1)' '1.;' 'ext' '+' ) do: [ :piece |
				        | text |
				        text := (String streamContents: [ :stream | 240 timesRepeat: [ stream nextPutAll: piece ] ]) first: 240.
				        #( '!' 'z1#' ) do: [ :end | PhoneNumber fromString: text , end region: 'US' ifUnreadable: [ ] ] ] ] timeToRun.
	self assert: time < 5 seconds
]

{ #category : 'tests' }
PhoneNumberTest >> testOnlyZerosHaveNoDestinationCode [

	self assert: (PhoneNumber fromString: '0000000000' region: 'CI') destinationCode equals: nil
]

{ #category : 'tests' }
PhoneNumberTest >> testPartsOfAnAddressInAnyOrder [
	"A text that cannot be read has a reason, and never another error."

	| parts |
	parts := #( 'tel:' ';phone-context=' ';isub=' ';ext=' '+33' '612345678' ).
	self
		assert: (PhoneNumber fromString: ';phone-context=+33;tel:612345678' region: 'FR' ifUnreadable: [ :error | error reason ])
		equals: #notANumber.
	parts permutationsDo: [ :some |
			| text reason |
			text := ''.
			some do: [ :part |
					text := text , part.
					reason := nil.
					PhoneNumber fromString: text region: 'FR' ifUnreadable: [ :error | reason := error reason ].
					self assert: (reason isNil or: [ (PhoneNumberError explanationOf: reason) isNotEmpty ]) description: text ] ]
]

{ #category : 'tests' }
PhoneNumberTest >> testPrintString [

	self
		assert: (PhoneNumber fromString: '0612345678 ext. 12' region: 'FR') printString
		equals: 'PhoneNumber(+33 6 12 34 56 78 ext. 12)'.
	self assert: PhoneNumber new printString equals: 'PhoneNumber(empty)'
]

{ #category : 'tests' }
PhoneNumberTest >> testRegionOfANumberThatIsNotValid [
	"For some regions with a shared country code, the first digits are enough."

	self assert: (PhoneNumber fromString: '+1242') region equals: 'BS'.
	self assert: (PhoneNumber fromString: '+1 242 123 4567') region equals: 'BS'.
	self assert: (PhoneNumber fromString: '+1 242 123 4567') validity equals: #unknownRange.
	self assert: (PhoneNumber fromString: '+1 201 055 0123') region equals: nil
]

{ #category : 'tests' }
PhoneNumberTest >> testThreeWaysToTypeOneNumber [

	| numbers |
	numbers := #( '06 12 34 56 78' '+33 (0)6 12 34 56 78' '0033612345678' ) collect: [ :text |
		           PhoneNumber fromString: text region: 'FR' ].
	numbers do: [ :each |
			self assert: each equals: numbers first.
			self assert: each hash equals: numbers first hash.
			self assert: each e164 equals: '+33612345678'.
			self assert: each national equals: '06 12 34 56 78'.
			self assert: each international equals: '+33 6 12 34 56 78'.
			self assert: each type equals: #mobile ]
]

{ #category : 'tests' }
PhoneNumberTest >> testTurkishLetters [
	"The capital i with a dot and the small one without a dot are letters i, as in Java."

	| dotted dotless |
	dotted := (Character value: 16r130) asString.
	dotless := (Character value: 16r131) asString.
	{
		('+902123456789 ' , dotted , 'NT 12').
		('+902123456789 ' , dotless , 'nt 12') } do: [ :text |
		self assert: (PhoneNumber fromString: text region: 'TR') equals: (PhoneNumber fromString: '+902123456789 int 12' region: 'TR') ].
	self assert: (PhoneNumber fromString: '1 800 M' , dotless , 'CROSOFT' region: 'US') e164 equals: '+1800642767638'
]

{ #category : 'tests' }
PhoneNumberTest >> testValidity [

	self assert: (PhoneNumber fromString: '+33 6 12 34 56 78') validity equals: #valid.
	self assert: (PhoneNumber fromString: '+33 6 12 34 56') validity equals: #tooShort.
	self assert: (PhoneNumber fromString: '+33 6 12 34 56 78 90') validity equals: #tooLong.
	self assert: (PhoneNumber fromString: '+1 201 055 0123') validity equals: #unknownRange
]

{ #category : 'tests' }
PhoneNumberTest >> testWhatWasTypedDoesNotCount [

	| set |
	set := Set new.
	set
		add: (PhoneNumber fromString: '+1 201-555-0123');
		add: (PhoneNumber fromString: '(201) 555 0123' region: 'US').
	self assert: set size equals: 1
]
