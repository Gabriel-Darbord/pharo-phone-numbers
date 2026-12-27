"
I hold tests of `PhoneNumberUtilTest`.
"
Class {
	#name : 'PhoneNumberReadingTest',
	#superclass : 'PhoneConvertedTestCase',
	#category : 'PhoneNumbers-Tests-Converted',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Converted'
}

{ #category : 'tests' }
PhoneNumberReadingTest >> assertCountryCodeOf: aString is: aCountryCode from: anOrigin rest: someDigits [

	| reader |
	reader := PhoneNumberReader on: self plan region: 'US'.
	self assert: (reader readCountryCode: aString) equals: someDigits.
	self assert: reader number countryCode equals: aCountryCode.
	self assert: reader number countryCodeOrigin equals: anOrigin
]

{ #category : 'tests' }
PhoneNumberReadingTest >> assertInternationalPrefixOf: aString is: anOrigin rest: someDigits [
	"The prefix of the test region is a pattern: 003 or 009."

	| data plan reader |
	data := PhoneTerritoryTestData new.
	data
		putTerritory: (PhoneTerritory new
				 internationalPrefix: '00[39]';
				 yourself)
		at: 'NZ'.
	plan := PhoneNumberPlan territories: data shortNumbers: PhoneShortNumberData new alternateFormats: PhoneAlternateFormatData new.
	reader := PhoneNumberReader on: plan region: 'NZ'.
	self assert: (reader readInternationalPrefix: aString) equals: someDigits.
	self assert: reader number countryCodeOrigin equals: anOrigin
]

{ #category : 'tests' }
PhoneNumberReadingTest >> nzNumber [

	^ self number: '64 33316005'
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testConvertAlphaCharactersInNumber [

	self assert: (PhoneNumberSyntax withKeysForLettersIn: '1800-ABC-DEF') equals: '1800-222-333'
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testExtractPossibleNumber [

	#( #( 'Tel:0800-345-600' '0800-345-600' ) #( 'Tel:0800 FOR PIZZA' '0800 FOR PIZZA' ) #( 'Tel:+800-345-600' '+800-345-600' )
	   #( '\uFF10\uFF12\uFF13' '\uFF10\uFF12\uFF13' ) #( 'Num-\uFF11\uFF12\uFF13' '\uFF11\uFF12\uFF13' )
	   #( 'Num-....' '' ) #( '(650) 253-0000' '650) 253-0000' ) #( '(650) 253-0000..- ..' '650) 253-0000' )
	   #( '(650) 253-0000.' '650) 253-0000' ) #( '(650) 253-0000\u200F' '650) 253-0000' ) ) do: [ :each |
		self assert: (PhoneNumberSyntax candidateIn: (self unescape: each first)) equals: (self unescape: each second) ]
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testFailedParseOnInvalidNumbers [

	#( #( 'This is not a phone number' 'NZ' notANumber ) #( '1 Still not a number' 'NZ' notANumber )
	   #( '1 MICROSOFT' 'NZ' notANumber ) #( '12 MICROSOFT' 'NZ' notANumber ) #( '01495 72553301873 810104'
	      'GB' tooLong ) #( '+---' 'DE' notANumber ) #( '+***' 'DE' notANumber ) #( '+*******91' 'DE' notANumber )
	   #( '+49 0' 'DE' tooShort ) #( '+210 3456 56789' 'NZ' invalidCountryCode ) #( '+ 00 210 3 331 6005' 'NZ' invalidCountryCode )
	   #( '123 456 7890' 'ZZ' invalidCountryCode ) #( '123 456 7890' 'CS' invalidCountryCode )
	   #( '123 456 7890' nil invalidCountryCode ) #( '0044------' 'GB' tooShortAfterPrefix )
	   #( '0044' 'GB' tooShortAfterPrefix ) #( '011' 'US' tooShortAfterPrefix ) #( '0119' 'US' tooShortAfterPrefix )
	   #( '' 'ZZ' notANumber ) #( nil 'ZZ' notANumber ) #( nil 'US' notANumber ) #( 'tel:555-1234;phone-context=www.google.com'
	      'ZZ' invalidCountryCode ) #( 'tel:555-1234;phone-context=1-331' 'ZZ' notANumber )
	   #( ';phone-context=' 'ZZ' notANumber ) ) do: [ :each | self assert: each first in: each second failsWith: each third ]
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testIsAlphaNumber [

	#( '1800 six-flags' '1800 six-flags ext. 1234' '+800 six-flags' '180 six-flags' ) do: [ :each |
		self assert: (PhoneNumberSyntax isSpelledNumber: each) ].
	#( '1800 123-1234' '1 six-flags' '18 six-flags' '1800 123-1234 extension: 1234' '+800 1234-1234' ) do: [ :each |
		self deny: (PhoneNumberSyntax isSpelledNumber: each) ]
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testIsViablePhoneNumber [

	#( '1' '1+1+1' '80+0' '08-PIZZA' '8-PIZZA' '12. March' ) do: [ :each | self deny: (PhoneNumberSyntax isViable: each) ].
	#( '00' '111' '0800-4-pizza' '0800-4-PIZZA' ) do: [ :each | self assert: (PhoneNumberSyntax isViable: each) ]
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testIsViablePhoneNumberNonAscii [

	self deny: (PhoneNumberSyntax isViable: (self unescape: '1\u30003+4')).
	#( '1\u300034' '\uFF081\uFF09\u30003456789' '+1\uFF09\u30003456789' ) do: [ :each |
		self assert: (PhoneNumberSyntax isViable: (self unescape: each)) ]
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testMaybeExtractCountryCode [

	self
		assertCountryCodeOf: '011112-3456789'
		is: 1
		from: #internationalPrefix
		rest: '123456789'.
	self
		assertCountryCodeOf: '+6423456789'
		is: 64
		from: #plus
		rest: '23456789'.
	self
		assertCountryCodeOf: '+80012345678'
		is: 800
		from: #plus
		rest: '12345678'.
	self
		assertCountryCodeOf: '2345-6789'
		is: nil
		from: nil
		rest: '23456789'.
	self should: [ (PhoneNumberReader on: self plan region: 'US') readCountryCode: '0119991123456789' ] raise: PhoneNumberError.
	self
		assertCountryCodeOf: '(1 610) 619 4466'
		is: 1
		from: #plainCountryCode
		rest: '6106194466'.
	self
		assertCountryCodeOf: '(1 610) 619 446'
		is: nil
		from: nil
		rest: '1610619446'.
	self
		assertCountryCodeOf: '(1 610) 619'
		is: nil
		from: nil
		rest: '1610619'
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testMaybeStripInternationalPrefix [

	self assertInternationalPrefixOf: '0034567700-3898003' is: #internationalPrefix rest: '45677003898003'.
	self assertInternationalPrefixOf: '45677003898003' is: nil rest: '45677003898003'.
	self assertInternationalPrefixOf: '00945677003898003' is: #internationalPrefix rest: '45677003898003'.
	self assertInternationalPrefixOf: '00 9 45677003898003' is: #internationalPrefix rest: '45677003898003'.
	self assertInternationalPrefixOf: '+45677003898003' is: #plus rest: '45677003898003'.
	"No country code starts with a zero."
	self assertInternationalPrefixOf: '0090112-3123' is: nil rest: '00901123123'.
	self assertInternationalPrefixOf: '009 0-112-3123' is: nil rest: '00901123123'
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testNormaliseLongNumericInputDoesNotThrow [

	self assert: (PhoneNumberSyntax normalize: '+' , (String new: 5000 withAll: $1)) size equals: 5000
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testNormaliseOtherDigits [

	self assert: (PhoneNumberSyntax normalize: (self unescape: '\uFF125\u0665')) equals: '255'.
	self assert: (PhoneNumberSyntax normalize: (self unescape: '\u06F52\u06F0')) equals: '520'
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testNormaliseRemovePunctuation [

	self assert: (PhoneNumberSyntax normalize: (self unescape: '034-56&+#2\u00AD34')) equals: '03456234'
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testNormaliseReplaceAlphaCharacters [

	self assert: (PhoneNumberSyntax normalize: '034-I-am-HUNGRY') equals: '034426486479'
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testNormaliseStripAlphaCharacters [

	self assert: (PhoneNumberSyntax digitsOf: '034-56&+a#234') equals: '03456234'
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testNormaliseStripNonDiallableCharacters [

	self assert: (PhoneNumberSyntax dialledCharactersOf: '03*4-56&+1a#234') equals: '03*456+1#234'
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testParseAndKeepRaw [

	#( #( '800 six-flags' 'US' region '1 80074935247' ) #( '1800 six-flag' 'US' plainCountryCode '1 8007493524' )
	   #( '+1800 six-flag' 'NZ' plus '1 8007493524' ) #( '001800 six-flag' 'NZ' internationalPrefix '1 8007493524' )
	   #( '08122123456' 'KR' region '82 22123456' ) ) do: [ :each |
			| number |
			number := self read: each first in: each second.
			self assert: number equals: (self number: each fourth).
			self assert: number text equals: each first.
			self assert: number countryCodeOrigin equals: each third ].
	self assert: (self read: '08122123456' in: 'KR') carrierCode equals: '81'.
	self assert: '123 456 7890' in: 'CS' failsWith: #invalidCountryCode
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testParseExtensions [

	self
		assertAll: #( '03 331 6005 ext 3456' '03-3316005x3456' '03-3316005 int.3456' '03 3316005 #3456' )
		in: 'NZ'
		read: (self nzNumber withExtension: '3456').
	self assertAll: #( '1800 six-flags' '1800 SIX FLAGS' '(1800) 7493.5247' ) in: 'US' read: (self number: '1 80074935247').
	self assert: '0~0 1800 7493 5247' in: 'PL' reads: (self number: '1 80074935247').
	self assert: '0~0 1800 7493 5247 ~1234' in: 'PL' reads: (self number: '1 80074935247' extension: '1234').
	self
		assertAll: (#( '+44 2034567890x456' '+44 2034567890 x456' '+44 2034567890 X456' '+44 2034567890 X 456' '+44 2034567890 X  456'
			    '+44 2034567890 x 456  ' '+44 2034567890  X 456' '+44-2034567890;ext=456' '+442034567890\uFF45\uFF58\uFF54\uFF4E456'
			    '+442034567890\uFF58\uFF54\uFF4E456' '+442034567890\uFF58\uFF54456' ) collect: [ :each | self unescape: each ])
		in: 'GB'
		read: (self number: '44 2034567890' extension: '456').
	self assert: '+44 2034567890x456' in: 'NZ' reads: (self number: '44 2034567890' extension: '456').
	self assert: 'tel:2034567890;ext=456;phone-context=+44' in: 'ZZ' reads: (self number: '44 2034567890' extension: '456')
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testParseExtensionsWithOtherSigns [
	"The second half of testParseExtensions."

	self
		assertAll: (#( '(800) 901-3355 x 7246433' '(800) 901-3355 , ext 7246433' '(800) 901-3355 ; 7246433' '(800) 901-3355;7246433'
			    '(800) 901-3355 ,extension 7246433' '(800) 901-3355 ,extensi\u00F3n 7246433' '(800) 901-3355 ,extensio\u0301n 7246433'
			    '(800) 901-3355 , 7246433' '(800) 901-3355 ext: 7246433' ) collect: [ :each | self unescape: each ])
		in: 'US'
		read: (self number: '1 8009013355' extension: '7246433').
	self
		assertAll: (#( '8 (423) 202-25-11, \u0434\u043E\u0431. 100' '8 (423) 202-25-11 \u0434\u043E\u0431. 100'
			    '8 (423) 202-25-11, \u0434\u043E\u0431 100' '8 (423) 202-25-11 \u0434\u043E\u0431 100'
			    '8 (423) 202-25-11\u0434\u043E\u0431100' '8 (423) 202-25-11, \u0414\u041E\u0411. 100' ) collect: [ :each |
				 self unescape: each ])
		in: 'RU'
		read: (self number: '7 4232022511' extension: '100').
	self
		assertAll: #( '(212)123-1234 x508/x1234' '(212)123-1234 x508/ x1234' '(212)123-1234 x508\x1234' )
		in: 'US'
		read: (self number: '1 2121231234' extension: '508').
	self
		assertAll: #( '+1 (645) 123 1234-910#' '+1 (645) 123 1234 ext. 910#' )
		in: 'US'
		read: (self number: '1 6451231234' extension: '910')
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testParseHandlesLongExtensionsWithAutoDiallingLabels [

	self
		assertAll: #( '+12679000000,,123456789012345#' '+12679000000;123456789012345#' )
		in: 'US'
		read: (self number: '1 2679000000' extension: '123456789012345').
	self assert: '+442034000000,,123456789#' in: 'GB' reads: (self number: '44 2034000000' extension: '123456789').
	self assert: '+12679000000,,1234567890123456#' in: 'US' failsWith: #notANumber
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testParseHandlesLongExtensionsWithExplicitLabels [

	self assert: 'tel:+6433316005;ext=0' in: 'NZ' reads: (self nzNumber withExtension: '0').
	self assert: 'tel:+6433316005;ext=01234567890123456789' in: 'NZ' reads: (self nzNumber withExtension: '01234567890123456789').
	self assert: 'tel:+6433316005;ext=012345678901234567890' in: 'NZ' failsWith: #notANumber.
	self assert: '03 3316005ext:1' in: 'NZ' reads: (self nzNumber withExtension: '1').
	self
		assertAll:
			(#( ' xtn:' ' extension\u0009' ' xtensio:' ' xtensi\u00F3n, ' 'extension.' ' \u0434\u043E\u0431:' ) collect: [ :each |
				 '03 3316005' , (self unescape: each) , '12345678901234567890' ])
		in: 'NZ'
		read: (self nzNumber withExtension: '12345678901234567890').
	self assert: '03 3316005 extension 123456789012345678901' in: 'NZ' failsWith: #tooLong
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testParseHandlesShortExtensionsWhenNotSureOfLabel [

	self assert: '+1123-456-7890 666666#' in: 'US' reads: (self number: '1 1234567890' extension: '666666').
	self assert: '+11234567890-6#' in: 'US' reads: (self number: '1 1234567890' extension: '6').
	self assert: '+1123-456-7890 7777777#' in: 'US' failsWith: #notANumber
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testParseHandlesShortExtensionsWithAmbiguousChar [

	self
		assertAll: #( '03 3316005 x 123456789' '03 3316005 x. 123456789' '03 3316005 #123456789#' '03 3316005 ~ 123456789' )
		in: 'NZ'
		read: (self nzNumber withExtension: '123456789').
	self assert: '03 3316005 ~ 1234567890' in: 'NZ' failsWith: #tooLong
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testParseItalianLeadingZeros [

	self assert: '011' in: 'AU' reads: (self number: '61 011').
	self assert: '001' in: 'AU' reads: (self number: '61 001').
	self assert: '000' in: 'AU' reads: (self number: '61 000').
	self assert: '0000' in: 'AU' reads: (self number: '61 0000')
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testParseMaliciousInput [

	self assert: (String new: 6000 withAll: $+) , '12222-33-244 extensioB 343+' in: 'US' failsWith: #tooLong.
	self
		assert: (String streamContents: [ :stream |
					 350 timesRepeat: [ stream nextPutAll: '200' ].
					 stream nextPutAll: ' extensiOB 345' ])
		in: 'US'
		failsWith: #tooLong
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testParseNationalNumber [

	self
		assertAll:
			#( '033316005' '33316005' '03-331 6005' '03 331 6005' 'tel:03-331-6005;phone-context=+64' 'tel:331-6005;phone-context=+64-3'
			   'My number is tel:03-331-6005;phone-context=+64' 'tel:03-331-6005;phone-context=+64;a=%A1'
			   'tel:03-331-6005;isub=12345;phone-context=+64' 'tel:+64-3-331-6005;isub=12345' '03-331-6005;phone-context=+64'
			   '0064 3 331 6005' '+0064 3 331 6005' '+ 00 64 3 331 6005' )
		in: 'NZ'
		read: self nzNumber.
	self
		assertAll: #( 'tel:331-6005;phone-context=+64-3' '01164 3 331 6005' '+64 3 331 6005' '+01164 3 331 6005' )
		in: 'US'
		read: self nzNumber.
	self
		assertAll: #( 'tel:253-0000;phone-context=www.google.com' 'tel:253-0000;isub=12345;phone-context=www.google.com'
			   'tel:2530000;isub=12345;phone-context=1234.com' )
		in: 'US'
		read: (self number: '1 2530000').
	self assert: '64(0)64123456' in: 'NZ' reads: (self number: '64 64123456').
	self assert: '301/23456' in: 'DE' reads: (self number: '49 30123456').
	self assert: '123-456-7890' in: 'US' reads: (self number: '1 1234567890').
	self assert: '+81 *2345' in: 'JP' reads: (self number: '81 2345').
	self assert: '12' in: 'NZ' reads: (self number: '64 12').
	self assert: '0123456' in: 'GB' reads: (self number: '44 0123456')
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testParseNationalNumberArgentina [

	self assertAll: #( '+54 9 343 555 1212' '0343 15 555 1212' ) in: 'AR' read: (self number: '54 93435551212').
	self assertAll: #( '+54 9 3715 65 4320' '03715 15 65 4320' ) in: 'AR' read: (self number: '54 93715654320').
	self assert: '911 876 54321' in: 'AR' reads: (self number: '54 91187654321').
	self assertAll: #( '+54 11 8765 4321' '011 8765 4321' ) in: 'AR' read: (self number: '54 1187654321').
	self assertAll: #( '+54 3715 65 4321' '03715 65 4321' ) in: 'AR' read: (self number: '54 3715654321').
	self assertAll: #( '+54 23 1234 0000' '023 1234 0000' ) in: 'AR' read: (self number: '54 2312340000')
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testParseNonAscii [

	self
		assertAll:
			(#( '\uFF0B1 (650) 253-0000' '\uFF0B\uFF11\u3000\uFF08\uFF16\uFF15\uFF10\uFF09\u3000\uFF12\uFF15\uFF13\uFF0D\uFF10\uFF10\uFF10\uFF10'
			    '\uFF0B\uFF11\u3000\uFF08\uFF16\uFF15\uFF10\uFF09\u3000\uFF12\uFF15\uFF13\u30FC\uFF10\uFF10\uFF10\uFF10' ) collect: [ :each |
				 self unescape: each ])
		in: 'SG'
		read: self usNumber.
	self
		assertAll:
			(#( '1 (650) 253\u00AD-0000' '\u1811 \u1816\u1815\u1810 \u1812\u1815\u1813 \u1810\u1810\u1810\u1810' ) collect: [ :each |
				 self unescape: each ])
		in: 'US'
		read: self usNumber
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testParseNumberTooShortIfNationalPrefixStripped [
	"In Belarus a number can start with the digit of the national prefix."

	self assert: '8123' in: 'BY' reads: (self number: '375 8123').
	self assert: '81234' in: 'BY' reads: (self number: '375 81234').
	self assert: '812345' in: 'BY' reads: (self number: '375 812345').
	self assert: '8123456' in: 'BY' reads: (self number: '375 123456')
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testParseNumberWithAlphaCharacters [

	self assert: '0800 DDA 005' in: 'NZ' reads: (self number: '64 800332005').
	self
		assertAll: #( '0900 DDA 6005' '0900 332 6005a' '0900 332 600a5' '0900 332 600A5' '0900 a332 600A5' )
		in: 'NZ'
		read: (self number: '64 9003326005')
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testParseNumbersMexico [

	self assertAll: #( '+52 (449)978-0001' '01 (449)978-0001' '(449)978-0001' ) in: 'MX' read: (self number: '52 4499780001').
	self assertAll: #( '+52 1 33 1234-5678' '044 (33) 1234-5678' '045 33 1234-5678' ) in: 'MX' read: (self number: '52 13312345678')
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testParseNumbersWithPlusWithNoRegion [

	| typed |
	{ 'ZZ'. nil } do: [ :region |
			self
				assertAll: {
						'+64 3 331 6005'.
						(self unescape: '\uFF0B64 3 331 6005').
						'Tel: +64 3 331 6005'.
						'tel:03-331-6005;phone-context=+64'.
						'  tel:03-331-6005;phone-context=+64'.
						'tel:03-331-6005;isub=12345;phone-context=+64' }
				in: region
				read: self nzNumber.
			typed := self read: '+64 3 331 6005' in: region.
			self assert: typed text equals: '+64 3 331 6005'.
			self assert: typed countryCodeOrigin equals: #plus ].
	self assert: '+800 1234 5678' in: nil reads: (self number: '800 12345678').
	self assert: '+979 123 456 789' in: nil reads: (self number: '979 123456789')
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testParseRFC3966PhoneContextDomainname [

	self
		assertAll:
			(#( 'www.google.com' 'ex--ample.domain.com' 'example.c1' 'example.b2b' 'sub.example.a1-b2' 'example.xn--p1ai'
			    'a.b' 'www.google.com.' ) collect: [ :each | 'tel:253-0000;phone-context=' , each ])
		in: 'US'
		read: (self number: '1 2530000').
	#( 'a.b.c' 'ab-cd.ef' 'a--b.c' 'example.com.' ) do: [ :each | self assert: (PhoneNumberSyntax domainNamePattern matches: each) ].
	#( 'aa.bb-' 'aa..bb' '-aa.bb' 'a-.b' ) do: [ :each | self deny: (PhoneNumberSyntax domainNamePattern matches: each) ].
	#( 'example.123' 'example.1a' 'example.-c1' 'example.c1-' ) do: [ :each |
		self assert: 'tel:253-0000;phone-context=' , each in: 'US' failsWith: #notANumber ].
	self
		assert: (String streamContents: [ :stream |
					 stream nextPutAll: 'tel:253-0000;phone-context='.
					 25 timesRepeat: [ stream nextPutAll: 'aa.' ].
					 stream nextPutAll: 'aa!' ])
		in: 'US'
		failsWith: #notANumber
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testParseWithInternationalPrefixes [

	self assert: '+1 (650) 253-0000' in: 'NZ' reads: self usNumber.
	self assert: '011 800 1234 5678' in: 'US' reads: (self number: '800 12345678').
	self assert: '1-650-253-0000' in: 'US' reads: self usNumber.
	self assertAll: #( '0011-650-253-0000' '0081-650-253-0000' '0191-650-253-0000' ) in: 'SG' read: self usNumber.
	self assertAll: #( '0~01-650-253-0000' '++1 (650) 253-0000' ) in: 'PL' read: self usNumber
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testParseWithLeadingZero [

	self assert: '+39 02-36618 300' in: 'NZ' reads: (self number: '39 0236618300').
	self assert: '02-36618 300' in: 'IT' reads: (self number: '39 0236618300').
	self assert: '345 678 901' in: 'IT' reads: (self number: '39 345678901')
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testParseWithPhoneContext [

	#( #( '+64' 'ZZ' '64 33316005' ) #( '+64;{this isn''t part of phone-context anymore!}'
	      'ZZ' '64 33316005' ) #( '+64-3' 'ZZ' '64 3033316005' ) #( '+(555)' 'ZZ' '55 5033316005' )
	   #( '+-1-2.3()' 'ZZ' '1 23033316005' ) #( 'abc.nz' 'NZ' '64 33316005' ) #( 'www.PHONE-numb3r.com' 'NZ' '64 33316005' )
	   #( 'a' 'NZ' '64 33316005' ) #( '3phone.J.' 'NZ' '64 33316005' ) #( 'a--z' 'NZ' '64 33316005' ) ) do: [ :each |
		self assert: 'tel:033316005;phone-context=' , each first in: each second reads: (self number: each third) ].
	#( '' '+' '64' '++64' '+abc' '.' '3phone' 'a-.nz' 'a{b}c' ) do: [ :context |
		self assert: 'tel:033316005;phone-context=' , context in: 'ZZ' failsWith: #notANumber ]
]

{ #category : 'tests' }
PhoneNumberReadingTest >> testParseWithXInNumber [

	self
		assertAll: #( '01187654321' '(0) 1187654321' '0 1187654321' '(0xx) 1187654321' )
		in: 'AR'
		read: (self number: '54 1187654321').
	self assert: '011xx5481429712' in: 'US' reads: (self number: '54 81429712')
]

{ #category : 'tests' }
PhoneNumberReadingTest >> usNumber [

	^ self number: '1 6502530000'
]
