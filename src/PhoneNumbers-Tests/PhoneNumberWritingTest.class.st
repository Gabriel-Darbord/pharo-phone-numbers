"
I hold tests of `PhoneNumberUtilTest`.
"
Class {
	#name : 'PhoneNumberWritingTest',
	#superclass : 'PhoneConvertedTestCase',
	#category : 'PhoneNumbers-Tests-Converted',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Converted'
}

{ #category : 'tests' }
PhoneNumberWritingTest >> assert: aNumber writes: someStrings [
	"The strings are the national, the international and the storage form. A form that Java does not test is nil."

	| number |
	number := self number: aNumber.
	someStrings first ifNotNil: [ :form | self assert: number national equals: form ].
	someStrings second ifNotNil: [ :form | self assert: number international equals: form ].
	someStrings size > 2 ifTrue: [ self assert: number e164 equals: someStrings third ]
]

{ #category : 'tests' }
PhoneNumberWritingTest >> assertFromMobile: someCases [
	"A case is a number, a region, and what one dials there without spaces."

	someCases do: [ :each |
			self
				assert: (PhoneNumberSyntax dialledCharactersOf: ((self number: each first) dialledFromMobileIn: each second))
				equals: each third ]
]

{ #category : 'tests' }
PhoneNumberWritingTest >> testFormatARNumber [

	self assert: '54 1187654321' writes: #( '011 8765-4321' '+54 11 8765-4321' '+541187654321' ).
	self assert: '54 91187654321' writes: #( '011 15 8765-4321' '+54 9 11 8765 4321' '+5491187654321' )
]

{ #category : 'tests' }
PhoneNumberWritingTest >> testFormatAUNumber [

	self assert: '61 236618300' writes: #( '02 3661 8300' '+61 2 3661 8300' '+61236618300' ).
	self assert: '61 1800123456' writes: #( '1800 123 456' '+61 1800 123 456' '+611800123456' )
]

{ #category : 'tests' }
PhoneNumberWritingTest >> testFormatAUShortCodeNumber [

	self assert: (self read: '000' in: 'AU') e164 equals: '+61000'.
	self assert: (self number: '675 0' typed: '+675000') e164 equals: '+675000'
]

{ #category : 'tests' }
PhoneNumberWritingTest >> testFormatBSNumber [

	self assert: '1 2423651234' writes: #( '242 365 1234' '+1 242 365 1234' )
]

{ #category : 'tests' }
PhoneNumberWritingTest >> testFormatByPattern [

	| format formats |
	format := PhoneFormat pattern: '(\d{3})(\d{3})(\d{4})' template: '($1) $2-$3'.
	formats := { format }.
	self assert: (self usNumber nationalWith: formats) equals: '(650) 253-0000'.
	self assert: (self usNumber internationalWith: formats) equals: '+1 (650) 253-0000'.
	self assert: ((self number: '1 6507129823') rfc3966With: formats) equals: 'tel:+1-650-712-9823'.
	format
		template: '$1 $2-$3';
		nationalPrefixRule: '$NP ($FG)'.
	self assert: ((self number: '1 2423651234') nationalWith: formats) equals: '1 (242) 365-1234'.
	self assert: ((self number: '1 2423651234') internationalWith: formats) equals: '+1 242 365-1234'.
	format
		pattern: '(\d{2})(\d{5})(\d{3})';
		template: '$1-$2 $3'.
	self assert: ((self number: '39 0236618300') nationalWith: formats) equals: '02-36618 300'.
	self assert: ((self number: '39 0236618300') internationalWith: formats) equals: '+39 02-36618 300'.
	format
		pattern: '(\d{2})(\d{4})(\d{4})';
		template: '$1 $2 $3';
		nationalPrefixRule: '$NP$FG'.
	self assert: ((self number: '44 2070313000') nationalWith: formats) equals: '020 7031 3000'.
	format nationalPrefixRule: '($NP$FG)'.
	self assert: ((self number: '44 2070313000') nationalWith: formats) equals: '(020) 7031 3000'.
	format nationalPrefixRule: ''.
	self assert: ((self number: '44 2070313000') nationalWith: formats) equals: '20 7031 3000'.
	self assert: ((self number: '44 2070313000') internationalWith: formats) equals: '+44 20 7031 3000'
]

{ #category : 'tests' }
PhoneNumberWritingTest >> testFormatDENumber [

	self assert: '49 301234' writes: #( '030/1234' '+49 30/1234' ).
	self assert: (self number: '49 301234') rfc3966 equals: 'tel:+49-30-1234'.
	self assert: '49 291123' writes: #( '0291 123' '+49 291 123' ).
	self assert: '49 29112345678' writes: #( '0291 12345678' '+49 291 12345678' ).
	self assert: '49 912312345' writes: #( '09123 12345' '+49 9123 12345' ).
	self assert: '49 80212345' writes: #( '08021 2345' '+49 8021 2345' ).
	self assert: '49 1234' writes: #( '1234' '+49 1234' ).
	self assert: '49 41341234' writes: #( '04134 1234' nil )
]

{ #category : 'tests' }
PhoneNumberWritingTest >> testFormatE164Number [

	self assert: (self number: '1 6502530000') e164 equals: '+16502530000'.
	self assert: (self number: '49 30123456') e164 equals: '+4930123456'.
	self assert: (self number: '800 12345678') e164 equals: '+80012345678'
]

{ #category : 'tests' }
PhoneNumberWritingTest >> testFormatGBNumber [

	self assert: '44 2070313000' writes: #( '(020) 7031 3000' '+44 20 7031 3000' ).
	self assert: '44 7912345678' writes: #( '(07912) 345 678' '+44 7912 345 678' )
]

{ #category : 'tests' }
PhoneNumberWritingTest >> testFormatITNumber [

	self assert: '39 0236618300' writes: #( '02 3661 8300' '+39 02 3661 8300' '+390236618300' ).
	self assert: '39 345678901' writes: #( '345 678 901' '+39 345 678 901' '+39345678901' )
]

{ #category : 'tests' }
PhoneNumberWritingTest >> testFormatInOriginalFormat [

	#( #( '+442087654321' 'GB' '+44 20 8765 4321' ) #( '02087654321' 'GB' '(020) 8765 4321' )
	   #( '011442087654321' 'US' '011 44 20 8765 4321' ) #( '442087654321' 'GB' '44 20 8765 4321' )
	   #( '7345678901' 'US' '734 567 8901' ) #( '0734567 8901' 'US' '0734567 8901' ) #( '02-4567-8900' 'KR' '02-4567-8900' )
	   #( '01180012345678' 'US' '011 800 1234 5678' ) #( '+80012345678' 'KR' '+800 1234 5678' )
	   #( '2530000' 'US' '253 0000' ) #( '18003456789' 'US' '1 800 345 6789' ) #( '2087654321' 'GB' '20 8765 4321' )
	   #( '013312345678' 'MX' '01 33 1234 5678' ) #( '3312345678' 'MX' '33 1234 5678' ) #( '0212345678' 'IT' '02 1234 5678' )
	   #( '00777012' 'JP' '0077-7012' ) #( '0777012' 'JP' '0777012' ) #( '012 3121286979' 'BR' '012 3121286979' )
	   #( '044(33)1234-5678' 'MX' '044(33)1234-5678' ) #( '045(33)1234-5678' 'MX' '045 33 1234 5678' )
	   #( '0012 16502530000' 'AU' '0012 16502530000' ) #( '0011 16502530000' 'AU' '0011 1 650 253 0000' )
	   #( '*1234' 'JP' '*1234' ) #( '1234' 'JP' '1234' ) ) do: [ :each |
		self assert: ((self read: each first in: each second) asTypedIn: each second) equals: each third ].
	"A number that nobody typed has its national form."
	self assert: ((self number: '44 2087654321') asTypedIn: 'GB') equals: '(020) 8765 4321'.
	self assert: ((self number: '1 650253000') asTypedIn: 'US') equals: '650253000'
]

{ #category : 'tests' }
PhoneNumberWritingTest >> testFormatMXNumber [

	self assert: '52 12345678900' writes: #( '045 234 567 8900' '+52 1 234 567 8900' '+5212345678900' ).
	self assert: '52 15512345678' writes: #( '045 55 1234 5678' '+52 1 55 1234 5678' '+5215512345678' ).
	self assert: '52 3312345678' writes: #( '01 33 1234 5678' '+52 33 1234 5678' '+523312345678' ).
	self assert: '52 8211234567' writes: #( '01 821 123 4567' '+52 821 123 4567' '+528211234567' )
]

{ #category : 'tests' }
PhoneNumberWritingTest >> testFormatNumberForMobileDialing [

	self assertFromMobile:
		#( #( '57 6012345678' 'CO' '6012345678' ) #( '49 30123456' 'DE' '030123456' ) #( '49 30123456' 'CH' '+4930123456' )
		   #( '1 8002530000' 'US' '8002530000' ) #( '1 8002530000' 'CN' '' ) #( '1 6502530000' 'US' '+16502530000' )
		   #( '1 65025300001' 'US' '+165025300001' ) #( '800 12345678' 'JP' '+80012345678' ) #( '971 600123456' 'JP' '+971600123456' )
		   #( '971 600123456' 'AE' '600123456' ) #( '52 3312345678' 'MX' '+523312345678' ) #( '52 3312345678' 'US' '+523312345678' )
		   #( '998 612201234' 'UZ' '+998612201234' ) #( '998 950123456' 'UZ' '+998950123456' ) #( '998 950123456' 'US' '+998950123456' )
		   #( '800 12345678' 'US' '+80012345678' ) #( '800 12345678' '001' '+80012345678' ) #( '49 123' 'DE' '123' )
		   #( '49 123' 'IT' '' ) #( '1 6502530000' 'CA' '+16502530000' ) #( '1 6502530000' 'BR' '+16502530000' )
		   #( '1 911' 'US' '911' ) #( '1 911' 'CA' '' ) #( '1 911' 'BR' '' ) #( '61 000' 'AU' '000' ) #( '61 000' 'NZ' '' ) ).
	self assert: ((self number: '1 8002530000') dialledFromMobileIn: 'US') equals: '800 253 0000'.
	self assert: ((self number: '1 65025300001') dialledFromMobileIn: 'US') equals: '+1 65025300001'.
	self assert: ((self number: '800 12345678') dialledFromMobileIn: 'JP') equals: '+800 1234 5678'.
	self assert: ((self usNumber withExtension: '1234') dialledFromMobileIn: 'US') equals: '+1 650 253 0000'.
	self assert: ((self number: '49 30123456' extension: '1234') dialledFromMobileIn: 'CH') equals: '+49 30/123456'.
	self assert: ((self number: '81 2345') dialledFromMobileIn: 'JP') equals: '*2345'
]

{ #category : 'tests' }
PhoneNumberWritingTest >> testFormatNumberWithExtension [

	| number |
	number := self number: '64 33316005' extension: '1234'.
	self assert: number national equals: '03-331 6005 ext. 1234'.
	self assert: number rfc3966 equals: 'tel:+64-3-331-6005;ext=1234'.
	self assert: (self usNumber withExtension: '4567') national equals: '650 253 0000 extn. 4567'
]

{ #category : 'tests' }
PhoneNumberWritingTest >> testFormatOutOfCountryCallingNumber [

	#( #( '1 9002530000' 'DE' '00 1 900 253 0000' ) #( '1 6502530000' 'BS' '1 650 253 0000' )
	   #( '1 6502530000' 'PL' '00 1 650 253 0000' ) #( '44 7912345678' 'US' '011 44 7912 345 678' )
	   #( '49 1234' 'GB' '00 49 1234' ) #( '49 1234' 'DE' '1234' ) #( '39 0236618300' 'US' '011 39 02 3661 8300' )
	   #( '39 0236618300' 'IT' '02 3661 8300' ) #( '39 0236618300' 'SG' '+39 02 3661 8300' )
	   #( '65 65218000' 'SG' '6521 8000' ) #( '54 91187654321' 'US' '011 54 9 11 8765 4321' )
	   #( '800 12345678' 'US' '011 800 1234 5678' ) ) do: [ :each |
		self assert: ((self number: each first) dialledFrom: each second) equals: each third ].
	#( 'US' '011 54 9 11 8765 4321 ext. 1234' 'AU' '0011 54 9 11 8765 4321 ext. 1234' 'AR' '011 15 8765-4321 ext. 1234' ) pairsDo: [
		:region
		:expected | self assert: ((self number: '54 91187654321' extension: '1234') dialledFrom: region) equals: expected ]
]

{ #category : 'tests' }
PhoneNumberWritingTest >> testFormatOutOfCountryKeepingAlphaChars [

	#( #( '1 8007493524' '1800 six-flag' 'AU' '0011 1 800 SIX-FLAG' ) #( '1 8007493524' '1-800-SIX-flag' 'AU' '0011 1 800-SIX-FLAG' )
	   #( '1 8007493524' 'Call us from UK: 00 1 800 SIX-flag' 'AU' '0011 1 800 SIX-FLAG' )
	   #( '1 8007493524' '800 SIX-flag' 'AU' '0011 1 800 SIX-FLAG' ) #( '1 8007493524' '800 SIX-flag' 'US' '1 800 SIX-FLAG' )
	   #( '1 8007493524' '800 SIX-flag' 'BS' '1 800 SIX-FLAG' ) #( '1 8007493524' nil 'DE' '00 1 800 749 3524' )
	   #( '61 827493524' '+61 82749-FLAG' 'AU' '082749-FLAG' ) #( '61 827493524' '082749-FLAG' 'AU' '082749-FLAG' )
	   #( '61 18007493524' '1-800-SIX-flag' 'AU' '1-800-SIX-FLAG' ) #( '61 1800749352' '1-800-SIX-flag' 'SG' '+61 1-800-SIX-FLAG' )
	   #( '61 1800749352' '1-800-SIX-flag' 'AQ' '+61 1-800-SIX-FLAG' )
	   #( '0 18007493524' '1-800-SIX-flag' 'DE' '1-800-SIX-flag' ) #( '1 80749' '180-SIX' 'DE' '00 1 180-SIX' )
	   #( '1 80749' '180-SIX' 'AQ' '+1 180-SIX' ) ) do: [ :each |
		self assert: ((self number: each first typed: each second) dialledWithLettersFrom: each third) equals: each fourth ].
	self
		assert: ((self read: '800 SIX-flag ext. 1234' in: 'US') dialledWithLettersFrom: 'AU')
		equals: '0011 1 800 SIX-FLAG extn. 1234'.
	self assert: ((self number: '61 1800749352') dialledFrom: 'AU') equals: '1800 749 352'
]

{ #category : 'tests' }
PhoneNumberWritingTest >> testFormatOutOfCountryWithInvalidRegion [

	#( 'AQ' '001' ) do: [ :region | self assert: (self usNumber dialledFrom: region) equals: '+1 650 253 0000' ]
]

{ #category : 'tests' }
PhoneNumberWritingTest >> testFormatOutOfCountryWithPreferredIntlPrefix [

	self assert: ((self number: '39 0236618300') dialledFrom: 'AU') equals: '0011 39 02 3661 8300'.
	self assert: ((self number: '39 0236618300') dialledFrom: 'UZ') equals: '8~10 39 02 3661 8300'
]

{ #category : 'tests' }
PhoneNumberWritingTest >> testFormatUSNumber [

	self assert: '1 6502530000' writes: #( '650 253 0000' '+1 650 253 0000' '+16502530000' ).
	self assert: '1 8002530000' writes: #( '800 253 0000' '+1 800 253 0000' ).
	self assert: '1 9002530000' writes: #( '900 253 0000' '+1 900 253 0000' ).
	self assert: (self number: '1 9002530000') rfc3966 equals: 'tel:+1-900-253-0000'.
	"Numbers of only zeros are used to hide who calls."
	self assert: (self number: '1 0' typed: '000-000-0000') national equals: '000-000-0000'.
	self assert: (self number: '1 0') national equals: '0'
]

{ #category : 'tests' }
PhoneNumberWritingTest >> testFormatWithCarrierCode [

	| number |
	number := self number: '54 92234654321'.
	self assert: number national equals: '02234 65-4321'.
	self assert: (number nationalWithCarrierCode: '14') equals: '02234 14 65-4321'.
	self assert: (number nationalWithCarrierCode: '') equals: '02234 65-4321'.
	self assert: number e164 equals: '+5492234654321'.
	self assert: (self usNumber nationalWithCarrierCode: '15') equals: '650 253 0000'.
	self assert: ((self number: '2 12345') nationalWithCarrierCode: '89') equals: '12345'
]

{ #category : 'tests' }
PhoneNumberWritingTest >> testFormatWithPreferredCarrierCode [

	| number |
	number := self number: '54 91234125678'.
	self assert: (number nationalWithTypedCarrierCodeOr: '15') equals: '01234 15 12-5678'.
	self assert: (number nationalWithTypedCarrierCodeOr: '') equals: '01234 12-5678'.
	number carrierCode: '19'.
	self assert: number national equals: '01234 12-5678'.
	self assert: (number nationalWithTypedCarrierCodeOr: '15') equals: '01234 19 12-5678'.
	self assert: (number nationalWithTypedCarrierCodeOr: '') equals: '01234 19 12-5678'.
	"A space is a carrier code like another, but an empty text is none."
	number carrierCode: ' '.
	self assert: (number nationalWithTypedCarrierCodeOr: '15') equals: '01234   12-5678'.
	number carrierCode: ''.
	self assert: (number nationalWithTypedCarrierCodeOr: '15') equals: '01234 15 12-5678'.
	number := (self number: '1 4241231234')
		          carrierCode: '99';
		          yourself.
	self assert: number national equals: '424 123 1234'.
	self assert: (number nationalWithTypedCarrierCodeOr: '15') equals: '424 123 1234'
]

{ #category : 'tests' }
PhoneNumberWritingTest >> usNumber [

	^ self number: '1 6502530000'
]
