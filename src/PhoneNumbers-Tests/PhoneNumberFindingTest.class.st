"
I come from PhoneNumberMatcherTest and PhoneNumberMatchTest of libphonenumber.

A context is an array of two texts, the one before a number and the one after it.
"
Class {
	#name : 'PhoneNumberFindingTest',
	#superclass : 'PhoneConvertedTestCase',
	#category : 'PhoneNumbers-Tests-Converted',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Converted'
}

{ #category : 'tests' }
PhoneNumberFindingTest >> assert: aString in: aRegion between: someContexts acceptedBy: aSelector [
	"The search also has to end when it starts anywhere in the text."

	someContexts do: [ :context |
			| text matches |
			text := context first , aString , context second.
			matches := (self finderOn: text in: aRegion)
				           perform: aSelector;
				           matches.
			self denyEmpty: matches.
			self assert: matches first contents equals: aString.
			self assert: matches first start equals: context first size + 1.
			1 to: text size do: [ :index |
					(self finderOn: (text allButFirst: index) in: aRegion)
						perform: aSelector;
						matches ] ]
]

{ #category : 'tests' }
PhoneNumberFindingTest >> assert: aString in: aRegion has: someTexts [

	| matches |
	matches := (self finderOn: aString in: aRegion) matches.
	self assert: (matches collect: [ :each | each contents ]) equals: someTexts.
	matches do: [ :each |
			self assert: each number equals: (self read: each contents in: aRegion).
			self assert: (aString copyFrom: each start to: each stop) equals: each contents ]
]

{ #category : 'tests' }
PhoneNumberFindingTest >> assertAll: someCases acceptedBy: aSelector [

	someCases do: [ :each |
			self
				assert: (((self finderOn: each first in: each second)
						  perform: aSelector;
						  matches) collect: [ :match | match contents ])
				equals: { each first } ]
]

{ #category : 'tests' }
PhoneNumberFindingTest >> assertAll: someCases refusedBy: aSelector [

	someCases do: [ :each |
			self
				assert: (((self finderOn: each first in: each second)
						  perform: aSelector;
						  matches) collect: [ :match | match contents ])
				equals: #(  ) ]
]

{ #category : 'tests' }
PhoneNumberFindingTest >> assertIsOnlyPossible: aString in: aRegion between: someContexts [

	self refute: aString in: aRegion between: someContexts.
	self
		assert: aString
		in: aRegion
		between: someContexts
		acceptedBy: #acceptPossible
]

{ #category : 'tests' }
PhoneNumberFindingTest >> assertIsValid: aString in: aRegion between: someContexts [

	#( acceptValid acceptPossible ) do: [ :each |
			self
				assert: aString
				in: aRegion
				between: someContexts
				acceptedBy: each ]
]

{ #category : 'tests' }
PhoneNumberFindingTest >> assertNothingIn: aString region: aRegion [

	self assert: ((self finderOn: aString in: aRegion) matches collect: [ :each | each contents ]) equals: #(  )
]

{ #category : 'tests' }
PhoneNumberFindingTest >> exactlyGroupedCases [

	^ #( #( '4156667777' 'US' ) #( '4156667777 x 123' 'US' ) #( '415-666-7777' 'US' ) #( '415/666-7777' 'US' )
	     #( '415-666-7777 ext. 503' 'US' ) #( '1 415 666 7777 x 123' 'US' ) #( '+1 415-666-7777' 'US' ) #( '+494949 49' 'DE' )
	     #( '+49-49-34' 'DE' ) #( '+49-4931-49' 'DE' ) #( '04931-49' 'DE' ) #( '+49-494949' 'DE' ) #( '+49-494949 ext. 49'
	        'DE' ) #( '+49494949 ext. 49' 'DE' ) #( '0494949' 'DE' ) #( '0494949 ext. 49' 'DE' ) #( '01 (33) 3461 2234'
	        'MX' ) #( '(33) 3461 2234' 'MX' ) #( '1800-10-10 22' 'AU' ) #( '0900-1 123 123' 'DE' ) #( '(0)900-1 123 123'
	        'DE' ) #( '0 900-1 123 123' 'DE' ) #( '+33 3 34 23 12' 'FR' ) ) , {
		  {
			  (self unescape: '\uFF14\uFF11\uFF15\uFF16\uFF16\uFF16\uFF17\uFF17\uFF17\uFF17').
			  'US' }.
		  {
			  (self unescape: '\uFF14\uFF11\uFF15-\uFF16\uFF16\uFF16-\uFF17\uFF17\uFF17\uFF17').
			  'US' } }
]

{ #category : 'tests' }
PhoneNumberFindingTest >> find: aString in: aRegion [

	self
		assert: aString
		in: aRegion
		between: self possibleContexts
		acceptedBy: #acceptPossible.
	(self read: aString in: aRegion) isValid ifTrue: [
			self
				assert: aString
				in: aRegion
				between: self validContexts
				acceptedBy: #acceptValid ]
]

{ #category : 'tests' }
PhoneNumberFindingTest >> findAll: someStrings in: aRegion [

	someStrings do: [ :each | self find: each in: aRegion ]
]

{ #category : 'tests' }
PhoneNumberFindingTest >> finderOn: aString in: aRegion [

	^ PhoneNumberFinder on: aString region: aRegion plan: self plan
]

{ #category : 'tests' }
PhoneNumberFindingTest >> groupedCases [

	^ #( #( '(415) 6667777' 'US' ) #( '415-6667777' 'US' ) #( '0800-2491234' 'DE' ) #( '0900-1 123123' 'DE' )
	     #( '(0)900-1 123123' 'DE' ) #( '0 900-1 123123' 'DE' ) #( '+33 3 34 2312' 'FR' ) )
]

{ #category : 'tests' }
PhoneNumberFindingTest >> impossibleCases [
	"Nobody takes these for a phone number."

	^ #( #( '12345' 'US' ) #( '23456789' 'US' ) #( '234567890112' 'US' ) #( '650+253+1234' 'US' ) #( '3/10/1984' 'CA' )
	     #( '03/27/2011' 'US' ) #( '31/8/2011' 'US' ) #( '1/12/2011' 'US' ) #( '10/12/82' 'DE' ) #( '650x2531234' 'US' )
	     #( '2012-01-02 08:00' 'US' ) #( '2012/01/02 08:00' 'US' ) #( '20120102 08:00' 'US' ) #( '2014-04-12 04:04 PM'
	        'US' ) #( '2014-04-12 &nbsp;04:04 PM' 'US' ) #( '2014-04-12  04:04 PM' 'US' ) )
]

{ #category : 'tests' }
PhoneNumberFindingTest >> numberFrom: aRegionCode origin: aSymbol [

	^ (self plan numberWithCountryCode: aRegionCode nationalNumber: '')
		  countryCodeOrigin: aSymbol;
		  yourself
]

{ #category : 'accessing' }
PhoneNumberFindingTest >> numbersIn: aString [

	^ ((self finderOn: aString in: 'US')
		   maximumTries: 10;
		   matches) collect: [ :each | each number ]
]

{ #category : 'tests' }
PhoneNumberFindingTest >> possibleContexts [

	^ {
		  #( '' '' ).
		  {
			  '   '.
			  String tab }.
		  #( 'Hello ' '' ).
		  #( '' ' to call me!' ).
		  #( 'Hi there, call ' ' to reach me!' ).
		  #( 'Hi there, call ' ', or don''t' ).
		  #( 'Hi call' '' ).
		  #( '' 'forme' ).
		  #( 'Hi call' 'forme' ).
		  #( 'It''s cheap! Call ' ' before 6:30' ).
		  #( 'Call ' ' or +1800-123-4567!' ).
		  #( 'Call me on June 2 at' '' ).
		  #( 'As quoted by Alfonso 12-15 (2009), you may call me at ' '' ).
		  #( 'As quoted by Alfonso et al. 12-15 (2009), you may call me at '
		     '' ).
		  #( 'As I said on 03/10/2011, you may call me at ' '' ).
		  #( '' ', 45 days a year' ).
		  #( '' ';x 7246433' ).
		  #( 'Call ' '/x12 more' ) }
]

{ #category : 'tests' }
PhoneNumberFindingTest >> possibleOnlyCases [

	^ #( #( '7121115678' 'US' ) #( '1650 x 253 - 1234' 'US' ) #( '650 x 253 - 1234' 'US' ) #( '6502531x234' 'US' )
	     #( '(20) 3346 1234' 'GB' ) )
]

{ #category : 'tests' }
PhoneNumberFindingTest >> refute: aString in: aRegion between: someContexts [

	someContexts do: [ :context | self assertNothingIn: context first , aString , context second region: aRegion ]
]

{ #category : 'tests' }
PhoneNumberFindingTest >> repeat: aString times: anInteger [

	^ String streamContents: [ :stream | anInteger timesRepeat: [ stream nextPutAll: aString ] ]
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testAllNumberGroupsRemainGroupedCountryCodeNotInCandidate [

	self assert:
		(PhoneGroupedNumberCheck new is: '020 7031 3000' of: (self numberFrom: 44 origin: #plus) groupedAs: #( '020' '7031' '3000' ))
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testContainsMoreThanOneSlashInNationalNumber [

	| check |
	check := PhoneGroupedNumberCheck new.
	self assert: (check hasTooManySlashes: '1/05/2013' for: (self numberFrom: 1 origin: #region)).
	self assert: (check hasTooManySlashes: '27/4/2013' for: (self numberFrom: 274 origin: #plainCountryCode)).
	self deny: (check hasTooManySlashes: '49/69/2013' for: (self numberFrom: 49 origin: #plus)).
	self deny: (check hasTooManySlashes: '+49/69/2013' for: (self numberFrom: 49 origin: #plainCountryCode)).
	self deny: (check hasTooManySlashes: '+ 49/69/2013' for: (self numberFrom: 49 origin: #plainCountryCode)).
	self assert: (check hasTooManySlashes: '+ 49/69/20/13' for: (self numberFrom: 49 origin: #plainCountryCode)).
	self assert: (check hasTooManySlashes: '49/69/2013' for: (self numberFrom: 49 origin: #region))
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testDoesNotMatchMultiplePhoneNumbersSeparatedWithNoWhiteSpace [

	self assertNothingIn: 'Call 650-253-4561--455-234-3451' region: 'US'
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testDoubleIteration [

	self assert: '+14156667777 foobar +14156667777 ' in: 'ZZ' has: #( '+14156667777' '+14156667777' )
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testEmptyIteration [

	self assertNothingIn: '' region: 'ZZ'
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testFindExtensions [

	self
		findAll: #( '03 331 6005 ext 3456' '03-3316005x3456' '03-3316005 int.3456' '03 3316005 #3456' '+44 2034567890x456' )
		in: 'NZ'.
	self findAll: #( '0~0 1800 7493 524' '0~0 1800 7493 524 ~1234' ) in: 'PL'.
	self
		findAll: #( '+44 2034567890x456' '+44 2034567890 x456' '+44 2034567890 X456' '+44 2034567890 X 456' '+44 2034567890 X  456'
			   '+44 2034567890  X 456' )
		in: 'GB'.
	self
		findAll: #( '(1800) 7493.524' '(800) 901-3355 x 7246433' '(800) 901-3355 , ext 7246433' '(800) 901-3355 ,extension 7246433'
			   '(800) 901-3355 ,x 7246433' '(800) 901-3355 ext: 7246433' )
		in: 'US'
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testFindInterspersedWithSpace [

	self find: '0 3   3 3 1   6 0 0 5' in: 'NZ'
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testFindNationalNumber [

	self findAll: #( '033316005' '03-331 6005' '03 331 6005' '0064 3 331 6005' '64(0)64123456' ) in: 'NZ'.
	self findAll: #( '01164 3 331 6005' '+64 3 331 6005' '123-456-7890' ) in: 'US'.
	self find: '0123/456789' in: 'PL'
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testFindNationalNumberArgentina [

	self
		findAll: #( '+54 9 343 555 1212' '0343 15 555 1212' '+54 9 3715 65 4320' '03715 15 65 4320' '+54 11 3797 0000'
			   '011 3797 0000' '+54 3715 65 4321' '03715 65 4321' '+54 23 1234 0000' '023 1234 0000' )
		in: 'AR'
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testFindNumbersMexico [

	self
		findAll:
		#( '+52 (449)978-0001' '01 (449)978-0001' '(449)978-0001' '+52 1 33 1234-5678' '044 (33) 1234-5678' '045 33 1234-5678' )
		in: 'MX'
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testFindNumbersWithPlusWithNoRegion [

	self find: '+64 3 331 6005' in: 'ZZ'.
	self find: '+64 3 331 6005' in: nil
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testFindWithInternationalPrefixes [

	self find: '+1 (650) 333-6000' in: 'NZ'.
	self find: '1-650-333-6000' in: 'US'.
	self findAll: #( '0011-650-333-6000' '0081-650-333-6000' '0191-650-333-6000' ) in: 'SG'.
	self findAll: #( '0~01-650-333-6000' '++1 (650) 333-6000' ) in: 'PL'.
	self find: (self unescape: '\uFF0B1 (650) 333-6000') in: 'SG'.
	self
		find: (self unescape: '\uFF0B\uFF11\u3000\uFF08\uFF16\uFF15\uFF10\uFF09\u3000\uFF13\uFF13\uFF13\uFF0D\uFF16\uFF10\uFF10\uFF10')
		in: 'SG'
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testFindWithLeadingZero [

	self find: '+39 02-36618 300' in: 'NZ'.
	self findAll: #( '02-36618 300' '312 345 678' ) in: 'IT'
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testFindWithXInNumber [

	self findAll: #( '(0xx) 123456789' '(0xx) 123456789 x 1234' ) in: 'AR'.
	self find: '011xx5481429712' in: 'US'
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testFourMatchesInARow [

	self
		assert: '415-666-7777 - 800-443-1223 - 212-443-1223 - 650-443-1223'
		in: 'US'
		has: #( '415-666-7777' '800-443-1223' '212-443-1223' '650-443-1223' )
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testIntermediateParsePositions [
	"Positions start at one here."

	| text |
	text := 'Call 033316005  or 032316005!'.
	0 to: 19 do: [ :index |
			| match start |
			match := ((self finderOn: (text allButFirst: index) in: 'NZ')
				          acceptPossible;
				          matches) first.
			start := index <= 7
				         ifTrue: [ index max: 5 ]
				         ifFalse: [ 19 ].
			self assert: match start equals: start - index + 1.
			self assert: match stop equals: (index <= 7
					 ifTrue: [ 14 ]
					 ifFalse: [ 28 ]) - index ]
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testIsLatinLetter [

	| check |
	check := PhoneValidNumberCheck new.
	(self unescape: 'cC\u00C9\u0301') do: [ :each | self assert: (check isLatinLetter: each) ].
	(self unescape: ':5-. \u6211\u306E') do: [ :each | self deny: (check isLatinLetter: each) ]
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testMatchWithSurroundingZipcodes [

	self assert: 'My address is CA 34215 - 415-666-7777 is my number.' in: 'US' has: #( '415-666-7777' ).
	self assert: 'My number is (415) 666 7777. 34215 is my zip-code.' in: 'US' has: #( '(415) 666 7777' )
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testMatchesFoundWithMultipleSpaces [

	self assert: '(415) 666-7777 (800) 443-1223' in: 'US' has: #( '(415) 666-7777' '(800) 443-1223' )
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testMatchesMultiplePhoneNumbersSeparatedByPhoneNumberPunctuation [

	self assert: (self finderOn: 'Call 650-253-4561 -- 455-234-3451' in: 'US') matches equals: {
			(PhoneNumberMatch number: (self number: '1 6502534561') contents: '650-253-4561' start: 6).
			(PhoneNumberMatch number: (self number: '1 4552343451') contents: '455-234-3451' start: 22) }
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testMatchesWithExactGroupingLeniency [

	self assertAll: self exactlyGroupedCases acceptedBy: #acceptExactlyGrouped
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testMatchesWithPossibleLeniency [

	self
		assertAll: self groupedCases , self exactlyGroupedCases , self validCases , self possibleOnlyCases
		acceptedBy: #acceptPossible
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testMatchesWithStrictGroupingLeniency [

	self assertAll: self groupedCases , self exactlyGroupedCases acceptedBy: #acceptGrouped
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testMatchesWithSurroundingChineseChars [

	self assertIsValid: '415-666-7777' in: 'US' between: {
			{
				(self unescape: '\u6211\u7684\u7535\u8BDD\u53F7\u7801\u662F').
				'' }.
			{
				''.
				(self unescape: '\u662F\u6211\u7684\u7535\u8BDD\u53F7\u7801') }.
			{
				(self unescape: '\u8BF7\u62E8\u6253').
				(self unescape: '\u6211\u5728\u660E\u5929') } }
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testMatchesWithSurroundingLatinChars [

	self assertIsOnlyPossible: '415-666-7777' in: 'US' between: #( #( 'abc' 'def' ) #( 'abc' '' ) #( '' 'def' ) ) , {
			{
				(self unescape: '\u00C9').
				'' }.
			{
				(self unescape: 'e\u0301').
				'' } }
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testMatchesWithSurroundingLatinCharsAndLeadingPunctuation [

	#( '+14156667777' '(415)6667777' ) do: [ :each |
			self assertIsOnlyPossible: each in: 'US' between: #( #( 'abc' 'def' ) #( '' 'def' ) ) , { {
					''.
					(self unescape: '\u00C9') } }.
			self assertIsValid: each in: 'US' between: #( #( 'abc' '' ) ) , (#( '' '.' ' def' ) collect: [ :after |
						 {
							 (self unescape: '\u00C9').
							 after } ]) ]
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testMatchesWithSurroundingPunctuation [

	self
		assertIsValid: '415-666-7777'
		in: 'US'
		between: #( #( 'My number-' '' ) #( '' '.Nice day.' ) #( 'Tel:' '.' ) #( 'Tel: ' ' on Saturdays.' ) )
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testMatchesWithValidLeniency [

	self assertAll: self groupedCases , self exactlyGroupedCases , self validCases acceptedBy: #acceptValid
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testMaxMatches [
	"A number found is no failure: all are found, although the finder may fail ten times only."

	self
		assert: (self numbersIn: (self repeat: 'My info: 415-666-7777,' times: 100))
		equals: (Array new: 100 withAll: (self number: '1 4156667777'))
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testMaxMatchesInvalid [

	self
		assert: (self numbersIn: (self repeat: 'My address 949-8945-0' times: 10) , (self repeat: 'My info: 415-666-7777,' times: 100))
		equals: #(  )
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testMaxMatchesMixed [

	self
		assert: (self numbersIn: (self repeat: 'My info: 415-666-7777 123 fake street' times: 100))
		equals: (Array new: 10 withAll: (self number: '1 4156667777'))
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testMoneyNotSeenAsPhoneNumber [

	self assertIsOnlyPossible: '415-666-7777' in: 'US' between: #( #( '$' '' ) #( '' '$' ) ) , {
			{
				(self unescape: '\u00A3').
				'' }.
			{
				(self unescape: '\u00A5').
				'' } }
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testNoMatchIfNoNumber [

	self assertNothingIn: 'Random text body - number is foobar, see you there' region: 'US'
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testNoMatchIfRegionIsNull [

	self assertNothingIn: 'Random text body - number is 0331 6005, see you there' region: nil
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testNoMatchInEmptyString [

	#( '' '  ' ) do: [ :each | self assertNothingIn: each region: 'US' ]
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testNonMatchesExactGroupLeniency [

	self
		assertAll: self impossibleCases , self possibleOnlyCases , self validCases , self groupedCases
		refusedBy: #acceptExactlyGrouped
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testNonMatchesWithPossibleLeniency [

	self assertAll: self impossibleCases refusedBy: #acceptPossible
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testNonMatchesWithStrictGroupLeniency [

	self assertAll: self impossibleCases , self possibleOnlyCases , self validCases refusedBy: #acceptGrouped
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testNonMatchesWithValidLeniency [

	self assertAll: self impossibleCases , self possibleOnlyCases refusedBy: #acceptValid
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testNonMatchingBracketsAreInvalid [

	#( '80.585 [79.964, 81.191]' '80.585 [79.964]' '80.585 ((79.964)' '(80).(585) (79).(9)64' ) do: [ :each |
		self assertNothingIn: each region: 'US' ]
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testNonPlusPrefixedNumbersNotFoundForInvalidRegion [

	self assertNothingIn: '1 456 764 156' region: 'ZZ'
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testNullInput [

	#( 'US' nil ) do: [ :each | self assertNothingIn: nil region: each ]
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testPercentageNotSeenAsPhoneNumber [

	self assertIsOnlyPossible: '415-666-7777' in: 'US' between: #( #( '' '%' ) )
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testPhoneNumberWithLeadingOrTrailingMoneyMatches [

	self assertIsValid: '415-666-7777' in: 'US' between: #( #( '$20 ' '' ) #( '' ' 100$' ) )
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testSequences [

	self
		assert: ((self finderOn: 'Call 033316005  or 032316005!' in: 'NZ')
				 acceptPossible;
				 matches)
		equals: {
				(PhoneNumberMatch number: (self number: '64 33316005') contents: '033316005' start: 6).
				(PhoneNumberMatch number: (self number: '64 32316005') contents: '032316005' start: 20) }
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testSingleIteration [
	"One can ask the same finder twice."

	| finder |
	finder := self finderOn: '+14156667777' in: 'ZZ'.
	self assert: finder matches size equals: 1.
	self assert: finder matches size equals: 1
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testTimeStampsSuffixAndLargeInput [

	self assert: '2014-01-02 08:00 and 2014-01-02 08:59 Call 415-666-7777' in: 'US' has: #( '415-666-7777' ).
	#( '' ':' ':0' ':60' ' PM' ) do: [ :each | self assert: '2012-01-02 08' , each in: 'US' has: #( '2012-01-02 08' ) ].
	self assert: (self repeat: '2014-01-02 08:00, ' times: 20000) , '415-666-7777' in: 'US' has: #( '415-666-7777' )
]

{ #category : 'tests' }
PhoneNumberFindingTest >> testValueTypeSemantics [

	| match other |
	match := PhoneNumberMatch number: (self number: '1 8002344567') contents: '1 800 234 45 67' start: 11.
	other := PhoneNumberMatch number: (self number: '1 8002344567') contents: '1 800 234 45 67' start: 11.
	self assert: match equals: other.
	self assert: match hash equals: other hash.
	self assert: match stop equals: 25.
	self assert: match contents equals: '1 800 234 45 67'
]

{ #category : 'tests' }
PhoneNumberFindingTest >> validCases [
	"The groups of these are too strange for the stricter checks."

	^ #( #( '65 02 53 00 00' 'US' ) #( '6502 538365' 'US' ) #( '650//253-1234' 'US' ) #( '650/253/1234' 'US' )
	     #( '9002309. 158' 'US' ) #( '12 7/8 - 14 12/34 - 5' 'US' ) #( '12.1 - 23.71 - 23.45' 'US' ) #( '800 234 1 111x1111'
	        'US' ) #( '1979-2011 100' 'US' ) #( '+494949-4-94' 'DE' ) #( '2012-0102 08' 'US' ) #( '2012-01-02 08' 'US' )
	     #( '1800-1-0-10 22' 'AU' ) #( '030-3-2 23 12 34' 'DE' ) #( '03 0 -3 2 23 12 34' 'DE' ) #( '(0)3 0 -3 2 23 12 34'
	        'DE' ) #( '0 3 0 -3 2 23 12 34' 'DE' ) #( '+52 332 123 23 23' 'MX' ) ) , { {
		  (self unescape: '\uFF14\uFF11\uFF15\uFF16\uFF16\uFF16\uFF16-\uFF17\uFF17\uFF17').
		  'US' } }
]

{ #category : 'tests' }
PhoneNumberFindingTest >> validContexts [

	^ #( #( 'It''s only 9.99! Call ' ' to buy' ) #( 'Call me on 21.6.1984 at ' '' ) #( 'Call me on 06/21 at ' '' )
	     #( 'Call me on 21.6. at ' '' ) #( 'Call me on 06/21/84 at ' '' ) )
]
