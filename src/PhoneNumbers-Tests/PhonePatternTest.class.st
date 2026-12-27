"
I test the regular expressions of `PhonePattern`, and that none of them takes too long.
"
Class {
	#name : 'PhonePatternTest',
	#superclass : 'TestCase',
	#category : 'PhoneNumbers-Tests-Data',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Data'
}

{ #category : 'tests' }
PhonePatternTest >> testDollarIsTheEndOfTheText [
	"The data has patterns with a $ in one of their choices."

	| pattern |
	pattern := PhonePattern on: '([457]\d{3})$|1'.
	self assert: (pattern matchesStart: '4123').
	self deny: (pattern matchesStart: '41234').
	self assert: (pattern matchesStart: '1234567').
	self assert: ((pattern matchStart: '4123') group: 1) equals: '4123'.
	self assert: ((pattern matchStart: '1234') group: 1) equals: nil
]

{ #category : 'tests' }
PhonePatternTest >> testFirstChoiceWins [
	"As in Java, the first choice that leads to a match is taken, not the longest one."

	self assert: ((PhonePattern on: '1|12|123') matchStart: '123') contents equals: '1'.
	self assert: ((PhonePattern on: '1|12|123') matchWhole: '123') contents equals: '123'.
	self assert: ((PhonePattern on: '(\d{1,3})(\d*)') matchWhole: '12345') groups equals: #( '123' '45' )
]

{ #category : 'tests' }
PhonePatternTest >> testGroups [

	| match |
	match := (PhonePattern on: '0(?:(11|343)15)?(\d)') matchStart: '034315123'.
	self assert: match contents equals: '0343151'.
	self assert: match groups equals: #( '343' '1' ).
	self assert: (match startOfGroup: 2) equals: 7.
	self assert: ((PhonePattern on: '0(?:(11|343)15)?(\d)') matchStart: '0123') groups equals: { nil. '1' }
]

{ #category : 'tests' }
PhonePatternTest >> testIgnoringCase [

	| pattern |
	pattern := PhonePattern ignoringCaseOn: 'ext\u00F3[a-c]'.
	self assert: (pattern matches: 'eXT' , (Character value: 16rD3) asString , 'B').
	self deny: ((PhonePattern on: 'ext') matches: 'EXT')
]

{ #category : 'tests' }
PhonePatternTest >> testIgnoringCaseOfRareLetters [
	"Java compares the small forms of the capitals. These letters have the capital or the small form of a usual one."

	#( #( 16r130 16r69 ) #( 16r131 16r69 ) #( 16r17F 16r73 ) #( 16r212A 16r6B ) #( 16r1C81 16r434 ) #( 16r1C82 16r43E ) ) do: [ :each |
			| rare usual |
			rare := (Character value: each first) asString.
			usual := (Character value: each second) asString.
			self assert: ((PhonePattern ignoringCaseOn: usual) matches: rare) description: each printString.
			self deny: ((PhonePattern on: usual) matches: rare) ].
	self assert: ((PhonePattern ignoringCaseOn: '[a-j]') matches: (Character value: 16r130) asString)
]

{ #category : 'tests' }
PhonePatternTest >> testMatchesReadsTheWholeText [

	| pattern |
	pattern := PhonePattern on: '6(?:[0-4]|9[58])\d{2,3}'.
	#( '6012' '60123' '69512' '698123' ) do: [ :each | self assert: (pattern matches: each) description: each ].
	#( '' '6' '601' '601234' '65123' '69612' '6012a' '16012' ) do: [ :each | self deny: (pattern matches: each) description: each ]
]

{ #category : 'tests' }
PhonePatternTest >> testMatchesStart [

	| pattern |
	pattern := PhonePattern on: '1[2-4]|88'.
	#( '12' '139' '8800' ) do: [ :each | self assert: (pattern matchesStart: each) description: each ].
	#( '' '1' '8' '15' '212' ) do: [ :each | self deny: (pattern matchesStart: each) description: each ]
]

{ #category : 'tests' }
PhonePatternTest >> testNoPatternTakesExponentialTime [
	"java.util.regex would need years for these."

	| text |
	text := String new: 2000 withAll: $1.
	self
		should: [
				self deny: ((PhonePattern on: '(?:1*)*2') matches: text).
				self assert: ((PhonePattern on: '((?:1|11)+)+2') search: text) equals: nil.
				self assert: ((PhonePattern on: '(?:1?){200}(1{200})$') search: text) isNotNil ]
		notTakeMoreThan: 20 seconds
]

{ #category : 'tests' }
PhonePatternTest >> testPatternsThatCannotBeRead [

	#( '(12' '12)' '[12' '1{2' '1{a}' '(?=1)' '\q' '\p{Xx}' ) do: [ :each |
			self
				should: [ (PhonePattern on: each) matches: '1' ]
				raise: Error
				whoseDescriptionIncludes: 'Cannot read the pattern'
				description: each ]
]

{ #category : 'tests' }
PhonePatternTest >> testProperties [

	| arabicDigit noBreakSpace |
	arabicDigit := (Character value: 16r0664) asString.
	noBreakSpace := (Character value: 16rA0) asString.
	self assert: ((PhonePattern on: '\p{Nd}') matches: arabicDigit).
	self deny: ((PhonePattern on: '\d') matches: arabicDigit).
	self assert: ((PhonePattern on: '\p{Z}') matches: noBreakSpace).
	self deny: ((PhonePattern on: '\P{Z}') matches: noBreakSpace).
	self assert: ((PhonePattern on: '\p{L}\p{N}') matches: 'a1')
]

{ #category : 'tests' }
PhonePatternTest >> testReplace [

	self assert: ((PhonePattern on: '(\d)(\d\d)') replaceAllIn: '123456x' with: '<$2-$1>') equals: '<23-1><56-4>x'.
	self assert: ((PhonePattern on: '(\d)(\d\d)') replaceFirstIn: '123456' with: '$1 ') equals: '1 456'.
	self assert: ((PhonePattern on: '9(1)?') replaceFirstIn: '92' with: '[$1]') equals: '[]2'.
	self assert: ((PhonePattern on: '9') replaceFirstIn: '12' with: 'x') equals: '12'
]

{ #category : 'tests' }
PhonePatternTest >> testSearch [

	| pattern found |
	pattern := PhonePattern on: '\d+'.
	self assert: (pattern search: 'a12b345') contents equals: '12'.
	self assert: (pattern search: 'a12b345' from: 3) contents equals: '2'.
	self assert: (pattern search: 'abc') equals: nil.
	found := OrderedCollection new.
	pattern matchesIn: 'a12b345' do: [ :match | found add: match start -> match stop ].
	self assert: found asArray equals: {
			(2 -> 4).
			(5 -> 8) }
]

{ #category : 'tests' }
PhonePatternTest >> testSetsOfCharacters [

	self assert: ((PhonePattern on: '[^0-9.-]+') matches: 'ab c').
	self deny: ((PhonePattern on: '[^0-9.-]+') matches: 'ab-c').
	self assert: ((PhonePattern on: '[\d\-x]+') matches: '1-x').
	self assert: ((PhonePattern on: '[\u0041-\u0043]') matches: 'B').
	self assert: ((PhonePattern on: '\$\.') matches: '$.').
	self assert: ((PhonePattern on: '\S\s\D') matches: 'a b').
	self deny: ((PhonePattern on: '.') matches: String lf)
]
