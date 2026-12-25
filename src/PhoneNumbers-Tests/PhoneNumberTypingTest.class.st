"
I come from AsYouTypeFormatterTest of libphonenumber.

A test gives the characters typed and the texts to show after each of them, with a bar between two texts.
"
Class {
	#name : 'PhoneNumberTypingTest',
	#superclass : 'PhoneConvertedTestCase',
	#instVars : [
		'typing'
	],
	#category : 'PhoneNumbers-Tests-Converted',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Converted'
}

{ #category : 'tests' }
PhoneNumberTypingTest >> assertPlace: anInteger [

	self assert: typing rememberedPosition equals: anInteger
]

{ #category : 'tests' }
PhoneNumberTypingTest >> remember: aCharacter shows: aText [

	self assert: (typing typeAndRemember: aCharacter) equals: aText
]

{ #category : 'tests' }
PhoneNumberTypingTest >> startIn: aRegion [

	typing := PhoneNumberTyping plan: self plan region: aRegion
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFAR [

	self
		type: '01170313000'
		in: 'AR'
		shows: '0|01|011|011 7|011 70|011 703|011 7031|011 7031-3|011 7031-30|011 7031-300|011 7031-3000'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFARMobile [

	self
		type: '+5491123121234'
		in: 'AR'
		shows:
		'+|+5|+54 |+54 9|+54 91|+54 9 11|+54 9 11 2|+54 9 11 23|+54 9 11 231|+54 9 11 2312|+54 9 11 2312 1|+54 9 11 2312 12|+54 9 11 2312 123|+54 9 11 2312 1234'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFAndRememberPositionAfterLateIddExtraction [

	self
		type: '123049201234'
		in: 'CL'
		shows: '1|12|123|1230|1230 4|1230 49|1230 492|1230 492 0|1230 492 01|1230 492 012|1230 492 0123|123049201234'.
	self remember: $5 shows: '1230 49 201 2345'.
	self assertPlace: 16.
	self remember: $6 shows: '1230 49 201 23456'.
	self assertPlace: 17.
	self type: '7' shows: '1230 49 201 234567'.
	self assertPlace: 17.
	self type: '890' shows: '1230 49 201 2345678|1230 49 201 23456789|123049201234567890'.
	self assertPlace: 14
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFAndRememberPositionUS [

	self startIn: 'US'.
	self remember: $1 shows: '1'.
	self assertPlace: 1.
	self type: '65' shows: '16|1 65'.
	self assertPlace: 1.
	self remember: $0 shows: '1 650'.
	self assertPlace: 5.
	self type: '25' shows: '1 650 2|1 650 25'.
	self assertPlace: 5.
	self type: '322' shows: '1 650 253|1 650 253 2|1 650 253 22'.
	self assertPlace: 5.
	self remember: $2 shows: '1 650 253 222'.
	self assertPlace: 13.
	self type: '2' shows: '1 650 253 2222'.
	self assertPlace: 13.
	self type: '2' shows: '165025322222'.
	self assertPlace: 10.
	self type: '2' shows: '1650253222222'.
	self assertPlace: 10
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFAndRememberPositionUSAfterTwoDigits [
	"The second to the last parts of testAYTFAndRememberPositionUS."

	self type: '1' in: 'US' shows: '1'.
	self remember: $6 shows: '16'.
	self assertPlace: 2.
	self type: '50' shows: '1 65|1 650'.
	self assertPlace: 3.
	self type: '25322' shows: '1 650 2|1 650 25|1 650 253|1 650 253 2|1 650 253 22'.
	self assertPlace: 3.
	self type: '222' shows: '1 650 253 222|1 650 253 2222|165025322222'.
	self assertPlace: 2.
	self type: '2' shows: '1650253222222'.
	self assertPlace: 2
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFAndRememberPositionUSBeforePunctuation [

	self type: '650253' in: 'US' shows: '6|65|650|650 2|650 25|650 253'.
	self remember: $2 shows: '650 2532'.
	self assertPlace: 8.
	self type: '2' shows: '650 253 22'.
	self assertPlace: 9.
	self type: '2;' shows: '650 253 222|650253222;'.
	self assertPlace: 7.
	self type: '2' shows: '650253222;2'.
	typing reset.
	self type: '650-' shows: '6|65|650|650-'.
	self remember: $2 shows: '650-2'.
	self assertPlace: 5.
	self type: '53' shows: '650-25|650-253'.
	self assertPlace: 5.
	self type: '-2222' shows: '650-253-|650-253-2|650-253-22|650-253-222|650-253-2222'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFAndRememberPositionUSWithCountryCode [

	self type: '011' in: 'US' shows: '0|01|011 '.
	self remember: $4 shows: '011 4'.
	self type: '88' shows: '011 48 |011 48 8'.
	self assertPlace: 5.
	self
		type: '81231212'
		shows:
		'011 48 88|011 48 88 1|011 48 88 12|011 48 88 123|011 48 88 123 1|011 48 88 123 12|011 48 88 123 12 1|011 48 88 123 12 12'.
	typing reset.
	self type: '+1' shows: '+|+1'.
	self remember: $6 shows: '+1 6'.
	self type: '50' shows: '+1 65|+1 650'.
	self assertPlace: 4.
	self type: '25' shows: '+1 650 2|+1 650 25'.
	self assertPlace: 4.
	self remember: $3 shows: '+1 650 253'.
	self type: '222' shows: '+1 650 253 2|+1 650 253 22|+1 650 253 222'.
	self assertPlace: 10.
	typing reset.
	self type: '+1' shows: '+|+1'.
	self remember: $6 shows: '+1 6'.
	self type: '502' shows: '+1 65|+1 650|+1 650 2'.
	self assertPlace: 4.
	self type: '53222;' shows: '+1 650 25|+1 650 253|+1 650 253 2|+1 650 253 22|+1 650 253 222|+1650253222;'.
	self assertPlace: 3
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFClearNDDAfterIDDExtraction [

	self type: '00700' in: 'KR' shows: '0|00|007|0070|00700'.
	self assert: typing nationalPrefix equals: '0'.
	self type: '1' shows: '00700 1 '.
	self assert: typing nationalPrefix equals: ''.
	self
		type: '2345678901234567'
		shows:
		'00700 1 2|00700 1 23|00700 1 234|00700 1 234 5|00700 1 234 56|00700 1 234 567|00700 1 234 567 8|00700 1 234 567 89|00700 1 234 567 890|00700 1 234 567 8901|00700123456789012|007001234567890123|0070012345678901234|00700123456789012345|007001234567890123456|0070012345678901234567'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFDE [

	self type: '0301234' in: 'DE' shows: '0|03|030|030/1|030/12|030/123|030/1234'.
	typing reset.
	self type: '041341234' shows: '0|04|041|041 3|041 34|04134 1|04134 12|04134 123|04134 1234'.
	typing reset.
	self type: '080212345' shows: '0|08|080|080 2|080 21|08021 2|08021 23|08021 234|08021 2345'.
	typing reset.
	self
		type: '0016502532222'
		shows:
		'0|00|00 1 |00 1 6|00 1 65|00 1 650|00 1 650 2|00 1 650 25|00 1 650 253|00 1 650 253 2|00 1 650 253 22|00 1 650 253 222|00 1 650 253 2222'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFGBFixedLine [

	self type: '020' in: 'GB' shows: '0|02|020'.
	self remember: $7 shows: '020 7'.
	self assertPlace: 5.
	self type: '03' shows: '020 70|020 703'.
	self assertPlace: 5.
	self type: '13000' shows: '020 7031|020 7031 3|020 7031 30|020 7031 300|020 7031 3000'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFGBPremiumRate [

	self
		type: '09070313000'
		in: 'GB'
		shows: '0|09|090|090 7|090 70|090 703|090 7031|090 7031 3|090 7031 30|090 7031 300|090 7031 3000'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFGBTollFree [

	self
		type: '08070313000'
		in: 'GB'
		shows: '0|08|080|080 7|080 70|080 703|080 7031|080 7031 3|080 7031 30|080 7031 300|080 7031 3000'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFInternationalTollFree [

	self
		type: '+800123456789'
		in: 'US'
		shows: '+|+8|+80|+800 |+800 1|+800 12|+800 123|+800 1234|+800 1234 5|+800 1234 56|+800 1234 567|+800 1234 5678|+800123456789'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFKR [

	self
		type: '+82512345678'
		in: 'KR'
		shows: '+|+8|+82 |+82 5|+82 51|+82 51-2|+82 51-23|+82 51-234|+82 51-234-5|+82 51-234-56|+82 51-234-567|+82 51-234-5678'.
	typing reset.
	self type: '+8225315678' shows: '+|+8|+82 |+82 2|+82 25|+82 2-53|+82 2-531|+82 2-531-5|+82 2-531-56|+82 2-531-567|+82 2-531-5678'.
	typing reset.
	self
		type: '+82236655678'
		shows: '+|+8|+82 |+82 2|+82 23|+82 2-36|+82 2-366|+82 2-3665|+82 2-3665-5|+82 2-3665-56|+82 2-3665-567|+82 2-3665-5678'.
	typing reset.
	self type: '02114' shows: '0|02|021|02-11|02-114'.
	typing reset.
	self type: '021300' shows: '0|02|021|02-13|02-130|02-1300'.
	typing reset.
	self type: '0114567890' shows: '0|01|011|011-4|011-45|011-456|011-456-7|011-456-78|011-456-789|011-456-7890'.
	typing reset.
	self type: '01198767890' shows: '0|01|011|011-9|011-98|011-987|011-9876|011-9876-7|011-9876-78|011-9876-789|011-9876-7890'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFLongIDDAU [

	self
		type: '001116502532222'
		in: 'AU'
		shows:
		'0|00|001|0011|0011 1 |0011 1 6|0011 1 65|0011 1 650|0011 1 650 2|0011 1 650 25|0011 1 650 253|0011 1 650 253 2|0011 1 650 253 22|0011 1 650 253 222|0011 1 650 253 2222'.
	typing reset.
	self
		type: '001181333225678'
		shows:
		'0|00|001|0011|00118|0011 81 |0011 81 3|0011 81 33|0011 81 33 3|0011 81 3332|0011 81 3332 2|0011 81 3332 2 5|0011 81 3332 2 56|0011 81 3332 2 567|0011 81 3332 2 5678'.
	typing reset.
	self
		type: '0011244250253222'
		shows:
		'0|00|001|0011|00112|001124|0011 244 |0011 244 2|0011 244 25|0011 244 250|0011 244 250 2|0011 244 250 25|0011 244 250 253|0011 244 250 253 2|0011 244 250 253 22|0011 244 250 253 222'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFLongIDDKR [

	self
		type: '0030016502532222'
		in: 'KR'
		shows:
		'0|00|003|0030|00300|00300 1 |00300 1 6|00300 1 65|00300 1 650|00300 1 650 2|00300 1 650 25|00300 1 650 253|00300 1 650 253 2|00300 1 650 253 22|00300 1 650 253 222|00300 1 650 253 2222'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFLongNDDKR [

	self
		type: '0881198767890'
		in: 'KR'
		shows: '0|08|088|0881|08811|08811-9|08811-98|08811-987|08811-9876|08811-9876-7|08811-9876-78|08811-9876-789|08811-9876-7890'.
	typing reset.
	self
		type: '085001198767890'
		shows:
		'0|08|085|0850|08500 |08500 1|08500 11|08500 11-9|08500 11-98|08500 11-987|08500 11-9876|08500 11-9876-7|08500 11-9876-78|08500 11-9876-789|08500 11-9876-7890'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFLongNDDSG [

	self
		type: '77777798767890'
		in: 'SG'
		shows:
		'7|77|777|7777|77777|777777 |777777 9|777777 98|777777 987|777777 9876|777777 9876 7|777777 9876 78|777777 9876 789|777777 9876 7890'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFMX [

	self
		type: '+528001234567'
		in: 'MX'
		shows:
		'+|+5|+52 |+52 8|+52 80|+52 800|+52 800 1|+52 800 12|+52 800 123|+52 800 123 4|+52 800 123 45|+52 800 123 456|+52 800 123 4567'.
	typing reset.
	self type: '9011234567' shows: '9|90|901|9011|90112|901123|9011234|90112345|901123456|9011234567'.
	typing reset.
	self
		type: '+525512345678'
		shows:
		'+|+5|+52 |+52 5|+52 55|+52 55 1|+52 55 12|+52 55 123|+52 55 1234|+52 55 1234 5|+52 55 1234 56|+52 55 1234 567|+52 55 1234 5678'.
	typing reset.
	self
		type: '+522123456789'
		shows:
		'+|+5|+52 |+52 2|+52 21|+52 212|+52 212 3|+52 212 34|+52 212 345|+52 212 345 6|+52 212 345 67|+52 212 345 678|+52 212 345 6789'.
	typing reset.
	self
		type: '+5215512345678'
		shows:
		'+|+5|+52 |+52 1|+52 15|+52 1 55|+52 1 55 1|+52 1 55 12|+52 1 55 123|+52 1 55 1234|+52 1 55 1234 5|+52 1 55 1234 56|+52 1 55 1234 567|+52 1 55 1234 5678'.
	typing reset.
	self
		type: '+5215412345678'
		shows:
		'+|+5|+52 |+52 1|+52 15|+52 1 54|+52 1 541|+52 1 541 2|+52 1 541 23|+52 1 541 234|+52 1 541 234 5|+52 1 541 234 56|+52 1 541 234 567|+52 1 541 234 5678'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFMultipleLeadingDigitPatterns [

	self
		type: '+815023456789'
		in: 'JP'
		shows:
		'+|+8|+81 |+81 5|+81 50|+81 50 2|+81 50 23|+81 50 234|+81 50 2345|+81 50 2345 6|+81 50 2345 67|+81 50 2345 678|+81 50 2345 6789'.
	typing reset.
	self
		type: '+81222125678'
		shows: '+|+8|+81 |+81 2|+81 22|+81 22 2|+81 22 21|+81 2221 2|+81 222 12 5|+81 222 12 56|+81 222 12 567|+81 222 12 5678'.
	typing reset.
	self type: '011113' shows: '0|01|011|011 1|011 11|011113'.
	typing reset.
	self
		type: '+81333225678'
		shows: '+|+8|+81 |+81 3|+81 33|+81 33 3|+81 3332|+81 3332 2|+81 3332 2 5|+81 3332 2 56|+81 3332 2 567|+81 3332 2 5678'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFNZMobile [

	self type: '021123456' in: 'NZ' shows: '0|02|021|02-11|02-112|02-112 3|02-112 34|02-112 345|02-112 3456'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFNoNationalPrefix [

	self type: '333333' in: 'IT' shows: '3|33|333|333 3|333 33|333 333'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFNoNationalPrefixFormattingRule [

	self type: '333333' in: 'AO' shows: '3|33|333|333 3|333 33|333 333'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFNumberPatternsBecomingInvalidShouldNotResultInDigitLoss [

	self type: '+8698812345' in: 'CN' shows: '+|+8|+86 |+86 9|+86 98|+86 988|+86 988 1|+8698812|+86988123|+869881234|+8698812345'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFShortNumberFormattingFixAU [

	self type: '1234567890' in: 'AU' shows: '1|12|123|1234|1234 5|1234 56|1234 567|1234 567 8|1234 567 89|1234 567 890'.
	typing reset.
	self
		type: '+611234567890'
		shows:
		'+|+6|+61 |+61 1|+61 12|+61 123|+61 1234|+61 1234 5|+61 1234 56|+61 1234 567|+61 1234 567 8|+61 1234 567 89|+61 1234 567 890'.
	typing reset.
	self type: '0212345678' shows: '0|02|021|02 12|02 123|02 1234|02 1234 5|02 1234 56|02 1234 567|02 1234 5678'.
	typing reset.
	self type: '212345678' shows: '2|21|212|2123|21234|212345|2123456|21234567|212345678'.
	typing reset.
	self
		type: '+61212345678'
		shows: '+|+6|+61 |+61 2|+61 21|+61 2 12|+61 2 123|+61 2 1234|+61 2 1234 5|+61 2 1234 56|+61 2 1234 567|+61 2 1234 5678'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFShortNumberFormattingFixKR [

	self type: '111' in: 'KR' shows: '1|11|111'.
	typing reset.
	self type: '114' shows: '1|11|114'.
	typing reset.
	self type: '13121234' shows: '1|13|131|1312|13121|131212|1312123|13121234'.
	typing reset.
	self type: '+8213121234' shows: '+|+8|+82 |+82 1|+82 13|+82 131|+82 131-2|+82 131-2-1|+82 131-2-12|+82 131-2-123|+82 131-2-1234'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFShortNumberFormattingFixMX [

	self type: '911' in: 'MX' shows: '9|91|911'.
	typing reset.
	self type: '8001234567' shows: '8|80|800|800 1|800 12|800 123|800 123 4|800 123 45|800 123 456|800 123 4567'.
	typing reset.
	self
		type: '+528001234567'
		shows:
		'+|+5|+52 |+52 8|+52 80|+52 800|+52 800 1|+52 800 12|+52 800 123|+52 800 123 4|+52 800 123 45|+52 800 123 456|+52 800 123 4567'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFShortNumberFormattingFixUS [

	self type: '101' in: 'US' shows: '1|10|101'.
	typing reset.
	self type: '112' shows: '1|11|112'.
	typing reset.
	self type: '122' shows: '1|12|1 22'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFUS [

	self type: '6502532222' in: 'US' shows: '6|65|650|650 2|650 25|650 253|650 2532|650 253 22|650 253 222|650 253 2222'.
	typing reset.
	self
		type: '16502532222'
		shows: '1|16|1 65|1 650|1 650 2|1 650 25|1 650 253|1 650 253 2|1 650 253 22|1 650 253 222|1 650 253 2222'.
	typing reset.
	self
		type: '011446123123123'
		shows:
		'0|01|011 |011 4|011 44 |011 44 6|011 44 61|011 44 6 12|011 44 6 123|011 44 6 123 1|011 44 6 123 12|011 44 6 123 123|011 44 6 123 123 1|011 44 6 123 123 12|011 44 6 123 123 123'.
	typing reset.
	self
		type: '0115491123121234'
		shows:
		'0|01|011 |011 5|011 54 |011 54 9|011 54 91|011 54 9 11|011 54 9 11 2|011 54 9 11 23|011 54 9 11 231|011 54 9 11 2312|011 54 9 11 2312 1|011 54 9 11 2312 12|011 54 9 11 2312 123|011 54 9 11 2312 1234'.
	typing reset.
	self
		type: '011244280000000'
		shows:
		'0|01|011 |011 2|011 24|011 244 |011 244 2|011 244 28|011 244 280|011 244 280 0|011 244 280 00|011 244 280 000|011 244 280 000 0|011 244 280 000 00|011 244 280 000 000'.
	typing reset.
	self
		type: '+48881231212'
		shows: '+|+4|+48 |+48 8|+48 88|+48 88 1|+48 88 12|+48 88 123|+48 88 123 1|+48 88 123 12|+48 88 123 12 1|+48 88 123 12 12'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFUSFullWidthCharacters [

	self
		type: (self unescape: '\uFF16\uFF15\uFF10\uFF12\uFF15\uFF13\uFF12\uFF12\uFF12\uFF12')
		in: 'US'
		shows: (self unescape: '\uFF16|\uFF16\uFF15|650|650 2|650 25|650 253|650 2532|650 253 22|650 253 222|650 253 2222')
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFUSMobileShortCode [

	self type: '*121#' in: 'US' shows: '*|*1|*12|*121|*121#'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testAYTFUSVanityNumber [

	self
		type: '800 MY APPLE'
		in: 'US'
		shows: '8|80|800|800 |800 M|800 MY|800 MY |800 MY A|800 MY AP|800 MY APP|800 MY APPL|800 MY APPLE'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testCountryWithSpaceInNationalPrefixFormattingRule [

	self type: '88190123' in: 'BY' shows: '8|88|881|8 819|8 8190|881 901|8 819 012|88190123'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testCountryWithSpaceInNationalPrefixFormattingRuleAndLongNdd [

	self type: '9999912345' in: 'BY' shows: '9|99|999|9999|99999 |99999 1|99999 12|99999 123|99999 1234|99999 12 345'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testInvalidPlusSign [

	self
		type: '+48881231+2'
		in: 'ZZ'
		shows: '+|+4|+48 |+48 8|+48 88|+48 88 1|+48 88 12|+48 88 123|+48 88 123 1|+48881231+|+48881231+2'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testInvalidRegion [

	self type: '+488812312' in: 'ZZ' shows: '+|+4|+48 |+48 8|+48 88|+48 88 1|+48 88 12|+48 88 123|+48 88 123 1|+48 88 123 12'.
	typing reset.
	self type: '650253' shows: '6|65|650|6502|65025|650253'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> testTooLongNumberMatchingMultipleLeadingDigits [

	self
		type: '+819012345678901'
		in: 'ZZ'
		shows:
		'+|+8|+81 |+81 9|+81 90|+81 90 1|+81 90 12|+81 90 123|+81 90 1234|+81 90 1234 5|+81 90 1234 56|+81 90 1234 567|+81 90 1234 5678|+81 90 12 345 6789|+81901234567890|+819012345678901'
]

{ #category : 'tests' }
PhoneNumberTypingTest >> type: aString in: aRegion shows: someTexts [

	self startIn: aRegion.
	self type: aString shows: someTexts
]

{ #category : 'tests' }
PhoneNumberTypingTest >> type: aString shows: someTexts [

	self assert: ('|' join: (aString collect: [ :each | typing type: each ] as: Array)) equals: someTexts
]
