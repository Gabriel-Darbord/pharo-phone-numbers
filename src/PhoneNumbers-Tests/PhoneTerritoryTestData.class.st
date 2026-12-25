"
I hold the rules that the tests of libphonenumber use. They look like the rules of real countries and are not: they stay the same when the real ones change.

`PhoneDataGenerator` writes my methods from the file `PhoneNumberMetadataForTesting.xml` of [libphonenumber](https://github.com/google/libphonenumber). `version` says from which release. This data is Copyright (C) The Libphonenumber Authors, under the [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0), and not under the licence of the code of this project.
"
Class {
	#name : 'PhoneTerritoryTestData',
	#superclass : 'PhoneData',
	#category : 'PhoneNumbers-Tests-Data',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Data'
}

{ #category : 'updating' }
PhoneTerritoryTestData class >> updateWith: aGenerator [

	aGenerator generateTerritories: 'PhoneNumberMetadataForTesting.xml' into: self
]

{ #category : 'generated data' }
PhoneTerritoryTestData class >> version [
	"PhoneDataGenerator writes this method."

	^ '9.0.46'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> countryCodes [
	"PhoneDataGenerator writes this method."

	^ '1 US BB BS CA
7 RU
33 FR
39 IT
44 GB GG
46 SE
48 PL
49 DE
52 MX
54 AR
55 BR
56 CL
57 CO
61 AU CC CX
64 NZ
65 SG
81 JP
82 KR
86 CN
244 AO
262 RE YT
290 TA
374 AM
375 BY
376 AD
800 001
882 001
971 AE
979 001
998 UZ
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> keyList [
	"PhoneDataGenerator writes this method."

	^ 'AD AE AM AO AR AU BB BR BS BY CA CC CL CN CO CX DE FR GB GG
IT JP KR MX NZ PL RE RU SE SG TA US UZ YT 800 882 979 '
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> text800 [
	"PhoneDataGenerator writes this method."

	^ 'region 001
countryCode 800
format (\d{4})(\d{4})
 template $1 $2
range general
 lengths 8
 pattern \d{8}
range tollFree
 example 12345678
 pattern \d{8}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> text882 [
	"PhoneDataGenerator writes this method."

	^ 'region 001
countryCode 882
format (\d)(\d{4})(\d{4})
 template $1 $2 $3
range general
 lengths 9
 pattern \d{9}
range mobile
 example 123456789
 pattern \d{9}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> text979 [
	"PhoneDataGenerator writes this method."

	^ 'region 001
countryCode 979
format (\d)(\d{4})(\d{4})
 template $1 $2 $3
range general
 lengths 9
 pattern \d{9}
range premiumRate
 example 123456789
 pattern \d{9}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textAD [
	"PhoneDataGenerator writes this method."

	^ 'region AD
countryCode 376
internationalPrefix 00
range general
 lengths 6
 pattern \d{6}
range fixedLine
 example 123456
 pattern \d{6}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textAE [
	"PhoneDataGenerator writes this method."

	^ 'region AE
countryCode 971
internationalPrefix 00
range general
 lengths 9
 pattern [1-9]\d{8}
range uan
 example 600123456
 pattern 600\d{6}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textAM [
	"PhoneDataGenerator writes this method."

	^ 'region AM
countryCode 374
internationalPrefix 00
nationalPrefix 0
range general
 lengths 8
 localLengths 5 6
 pattern [1-9]\d{7}
range fixedLine
 localLengths 5 6
 example 10123456
 pattern [1-9]\d{7}
range mobile
 localLengths 5 6
 example 10123456
 pattern [1-9]\d{7}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textAO [
	"PhoneDataGenerator writes this method."

	^ 'region AO
countryCode 244
internationalPrefix 00
nationalPrefix 0~0
format (\d{3})(\d{3})(\d{3})
 template $1 $2 $3
range general
 lengths 9
 pattern [29]\d{8}
range fixedLine
 example 222123456
 pattern 2\d(?:[26-9]\d|\d[26-9])\d{5}
range mobile
 example 923123456
 pattern 9[1-3]\d{7}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textAR [
	"PhoneDataGenerator writes this method."

	^ 'region AR
countryCode 54
internationalPrefix 00
nationalPrefix 0
nationalPrefixForParsing 0(?:(11|343|3715)15)?
nationalPrefixTransformRule 9$1
format (\d{2})(\d{4})(\d{4})
 template $1 $2-$3
 leadingDigits 11
 nationalPrefixRule 0$1
format (\d{4})(\d{2})(\d{4})
 template $1 $2-$3
 leadingDigits 1[02-9]|[23]
 nationalPrefixRule 0$1
format (\d)(\d{2})(\d{4})(\d{4})
 template $2 15 $3-$4
 internationalTemplate $1 $2 $3 $4
 leadingDigits 911
 nationalPrefixRule 0$1
format (\d)(\d{4})(\d{2})(\d{4})
 template $2 $3-$4
 internationalTemplate $1 $2 $3 $4
 leadingDigits 9(?:1[02-9]|[23])
 nationalPrefixRule 0$1
 carrierRule 0$1 $CC
format (\d{3})(\d{3})(\d{4})
 template $1-$2-$3
 leadingDigits [68]
 nationalPrefixRule 0$1
range general
 lengths 6 7 8 9 10 11
 pattern [1-3689]\d{9,10}
range fixedLine
 lengths 6 7 8 9 10
 example 1234567890
 pattern [1-3]\d{5,9}
range mobile
 lengths 10 11
 example 9234567890
 pattern 9\d{10}|[1-3]\d{9}
range tollFree
 lengths 10
 example 8034567890
 pattern 80\d{8}
range premiumRate
 lengths 10
 example 6234567890
 pattern 6(0\d|10)\d{7}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textAU [
	"PhoneDataGenerator writes this method."

	^ 'region AU
countryCode 61
internationalPrefix 001[12]
preferredInternationalPrefix 0011
nationalPrefix 0
format (\d{4})(\d{3})(\d{3})
 template $1 $2 $3
 leadingDigits 1
 nationalPrefixRule $1
format (\d)(\d{4})(\d{4})
 template $1 $2 $3
 leadingDigits [2-478]
 nationalPrefixRule 0$1
range general
 lengths 9 10
 pattern [1-578]\d{4,14}
range fixedLine
 lengths 9
 example 212345678
 pattern [2378]\d{8}
range mobile
 lengths 9
 example 412345678
 pattern 4\d{8}
range tollFree
 lengths 10
 example 1800123456
 pattern 1800\d{6}
range premiumRate
 lengths 10
 example 1900123456
 pattern 190[0126]\d{6}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textBB [
	"PhoneDataGenerator writes this method."

	^ 'region BB
countryCode 1
internationalPrefix 011
range general
 lengths 10
 localLengths 7
 pattern 246\d{7}
range fixedLine
 localLengths 7
 example 2464567890
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textBR [
	"PhoneDataGenerator writes this method."

	^ 'region BR
countryCode 55
internationalPrefix 00
range general
 lengths 10
 localLengths 8
 pattern \d{8,10}
range fixedLine
 localLengths 8
 example 12345678
 pattern \d{8,10}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textBS [
	"PhoneDataGenerator writes this method."

	^ 'region BS
countryCode 1
internationalPrefix 011
nationalPrefix 1
range general
 lengths 10
 localLengths 7
 pattern (242|8(00|66|77|88)|900)\d{7}
range fixedLine
 localLengths 7
 example 2425027890
 pattern 242(?:3(?:02|[236][1-9]|4[0-24-9]|5[0-68]|7[3-57]|9[2-5])|4(?:2[237]|51|64|77)|502|636|702)\d{4}
range mobile
 example 2423577890
 pattern 242(357|359|457|557)\d{4}
range tollFree
 example 8001234567
 pattern 8(00|66|77|88)\d{7}
range premiumRate
 example 9001234567
 pattern 900\d{7}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textBY [
	"PhoneDataGenerator writes this method."

	^ 'region BY
countryCode 375
internationalPrefix 810
nationalPrefix 8
nationalPrefixForParsing 80?|99999
format (\d{4})
 template $1
 leadingDigits [1-8]
 nationalPrefixRule 8 $1
format (\d{2})(\d{3})
 template $1 $2
 leadingDigits [1-8]
 nationalPrefixRule 8$1
format (\d{3})(\d{3})
 template $1 $2
 leadingDigits [1-8]
 nationalPrefixRule 8 $1
range general
 lengths 6
 pattern [1-9]\d{5}
range fixedLine
 example 112345
 pattern [1-9]\d{5}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textCA [
	"PhoneDataGenerator writes this method."

	^ 'region CA
countryCode 1
internationalPrefix 011
range general
 lengths 10
 localLengths 7
 pattern 226\d{7}
range fixedLine
 localLengths 7
 example 2261234567
 pattern 226\d{7}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textCC [
	"PhoneDataGenerator writes this method."

	^ 'region CC
countryCode 61
internationalPrefix 00
range general
 lengths 10
 localLengths 6
 pattern \d{6,10}
range fixedLine
 localLengths 6
 example 2261234567
 pattern \d{6,10}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textCL [
	"PhoneDataGenerator writes this method."

	^ 'region CL
countryCode 56
internationalPrefix (?:0|123)0
format (\d{4})(\d{3})(\d{4})
 template $1 $2 $3
 leadingDigits 1
range general
 lengths 11
 pattern 12300\d{6}
range tollFree
 example 12300123456
 pattern 12300\d{6}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textCN [
	"PhoneDataGenerator writes this method."

	^ 'region CN
countryCode 86
internationalPrefix 00
nationalPrefix 0
format (\d{3})(\d{5,6})
 template $1 $2
 leadingDigits [3-9]
 leadingDigits [3-9]\d{2}[19]
 leadingDigits [3-9]\d{2}(?:10|95)
 nationalPrefixRule 0$1
 carrierRule $CC $1
format (\d{3})(\d{8})
 template $1 $2
 leadingDigits 1
 nationalPrefixRule $1
range general
 lengths 11
 pattern [1-7]\d{6,11}|8[0-357-9]\d{6,9}|9\d{7,10}
range fixedLine
 example 91234567
 pattern [2-9]\d{10}
range mobile
 example 13123456789
 pattern 1(?:[38]\d|4[57]|5[0-35-9]|7[0136-8])\d{8}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textCO [
	"PhoneDataGenerator writes this method."

	^ 'name Colombia
region CO
countryCode 57
nationalPrefix 0
nationalPrefixForParsing 0(4(?:[14]4|56)|[579])?
mobilePortable
format (\d{3})(\d{7})
 template $1 $2
 leadingDigits 6
 nationalPrefixRule ($1)
 carrierRule 0$CC $1
format (\d{3})(\d{7})
 template $1 $2
 leadingDigits 3
 carrierRule 0$CC $1
range general
 lengths 10
 pattern (?:60|3\d)\d{8}
range fixedLine
 example 6012345678
 pattern 60\d{8}
range mobile
 example 3211234567
 pattern 3(?:0[0-5]|1\d|2[0-3]|5[01]|70)\d{7}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textCX [
	"PhoneDataGenerator writes this method."

	^ 'region CX
countryCode 61
internationalPrefix 00
range general
 lengths 10
 localLengths 8
 pattern \d{8,10}
range fixedLine
 localLengths 8
 example 2261234567
 pattern \d{8,10}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textDE [
	"PhoneDataGenerator writes this method."

	^ 'region DE
countryCode 49
internationalPrefix 00
nationalPrefix 0
format (\d{3})(\d{3,8})
 template $1 $2
 leadingDigits 2|3[3-9]|906|[4-9][1-9]1
 nationalPrefixRule 0$1
format (\d{2})(\d{4,11})
 template $1/$2
 leadingDigits [34]0|[68]9
 nationalPrefixRule 0$1
format (\d{2})(\d{2})
 template $1 $2
 leadingDigits [4-9]
 leadingDigits [4-6]|[7-9](?:\d[1-9]|[1-9]\d)
 nationalPrefixRule 0$1
format (\d{4})(\d{2,7})
 template $1 $2
 leadingDigits [4-9]
 leadingDigits [4-6]|[7-9](?:\d[1-9]|[1-9]\d)
 nationalPrefixRule 0$1
format (\d{3})(\d{1})(\d{6})
 template $1 $2 $3
 leadingDigits 800
 nationalPrefixRule 0$1
format (\d{3})(\d{3,4})(\d{4})
 template $1 $2 $3
 leadingDigits 900
 nationalPrefixRule 0$1
range general
 lengths 4 5 6 7 8 9 10 11
 localLengths 2 3
 pattern \d{4,14}
range fixedLine
 localLengths 2 3
 example 30123456
 pattern (?:[24-6]\d{2}|3[03-9]\d|[789](?:0[2-9]|[1-9]\d))\d{1,8}
range mobile
 lengths 10 11
 example 15123456789
 pattern 1(5\d{9}|7\d{8}|6[02]\d{8}|63\d{7})
range tollFree
 lengths 10
 example 8001234567
 pattern 800\d{7}
range premiumRate
 lengths 10 11
 example 9001234567
 pattern 900([135]\d{6}|9\d{7})
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textFR [
	"PhoneDataGenerator writes this method."

	^ 'region FR
countryCode 33
internationalPrefix 00
nationalPrefix 0
format (\d)(\d{2})(\d{2})(\d{2})
 template $1 $2 $3 $4
 leadingDigits 3
 nationalPrefixRule 0$1
range general
 lengths 7
 pattern 3\d{6}
range fixedLine
 example 3123456
 pattern 3\d{6}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textGB [
	"PhoneDataGenerator writes this method."

	^ 'region GB
countryCode 44
internationalPrefix 00
nationalPrefix 0
mobilePortable
format (\d{2})(\d{4})(\d{4})
 template $1 $2 $3
 leadingDigits [1-59]|[78]0
 nationalPrefixRule (0$1)
format (\d)(\d{3})(\d{3})(\d{3})
 template $1 $2 $3 $4
 leadingDigits 6
 nationalPrefixRule (0$1)
format (\d{4})(\d{3})(\d{3})
 template $1 $2 $3
 leadingDigits 7[1-57-9]
 nationalPrefixRule (0$1)
format (\d{3})(\d{3})(\d{4})
 template $1 $2 $3
 leadingDigits 8[47]
 nationalPrefixRule (0$1)
range general
 lengths 9 10
 localLengths 6 7 8
 pattern \d{10}
range fixedLine
 localLengths 6 7 8
 example 3123456789
 pattern [1-6]\d{9}
range mobile
 lengths 10
 example 7123456789
 pattern 7[1-57-9]\d{8}
range pager
 lengths 10
 example 7623456789
 pattern 76\d{8}
range tollFree
 lengths 10
 example 8023456789
 pattern 80\d{8}
range premiumRate
 lengths 10
 example 9023456789
 pattern 9[018]\d{8}
range sharedCost
 lengths 10
 example 8433456789
 pattern 8(?:4[3-5]|7[0-2])\d{7}
range voip
 lengths 10
 example 5633456789
 pattern 56\d{8}
range personalNumber
 lengths 10
 example 7033456789
 pattern 70\d{8}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textGG [
	"PhoneDataGenerator writes this method."

	^ 'region GG
countryCode 44
internationalPrefix 00
range general
 lengths 10
 localLengths 6
 pattern \d{6,10}
range fixedLine
 localLengths 6
 example 7033456789
 pattern \d{6,10}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textIT [
	"PhoneDataGenerator writes this method."

	^ 'region IT
countryCode 39
internationalPrefix 00
format (\d{2})(\d{4})(\d{4})
 template $1 $2 $3
 leadingDigits 0[26]
format (\d{3})(\d{4})(\d{3,4})
 template $1 $2 $3
 leadingDigits 0[13-57-9]
format (\d{3})(\d{3})(\d{3,4})
 template $1 $2 $3
 leadingDigits 3
format (\d{3})(\d{3,6})
 template $1 $2
 leadingDigits 8
range general
 lengths 6 9 10 11
 pattern [0389]\d{5,10}
range fixedLine
 lengths 10 11
 example 0123456789
 pattern 0\d{9,10}
range mobile
 lengths 9 10
 example 3123456789
 pattern 3\d{8,9}
range tollFree
 lengths 6 9
 example 800123456
 pattern 80(?:0\d{6}|3\d{3})
range premiumRate
 lengths 6 9
 example 892123
 pattern 89(?:2\d{3}|9\d{6})
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textJP [
	"PhoneDataGenerator writes this method."

	^ 'region JP
countryCode 81
internationalPrefix 010
nationalPrefix 0
format (\d{2})(\d{4})(\d{4})
 template $1 $2 $3
 leadingDigits [57-9]0
 nationalPrefixRule 0$1
format (\d{2})(\d{2})(\d{3})(\d{4})
 template $1 $2 $3 $4
 leadingDigits [57-9]0
 nationalPrefixRule 0$1
format (\d{2})(\d{3})(\d{4})
 template $1 $2 $3
 leadingDigits 111|222|333
 leadingDigits (?:111|222|333)1
 leadingDigits (?:111|222|333)11
 nationalPrefixRule 0$1
format (\d{4})(\d)(\d{4})
 template $1 $2 $3
 leadingDigits 222|333
 leadingDigits 2221|3332
 leadingDigits 22212|3332
 leadingDigits 222120|3332
 nationalPrefixRule 0$1
format (\d{3})(\d{2})(\d{4})
 template $1 $2 $3
 leadingDigits [23]
 nationalPrefixRule 0$1
format (\d{3})(\d{4})
 template $1-$2
 leadingDigits 077
 nationalPrefixRule 0$1
format (\d{4})
 template *$1
 leadingDigits [23]
 nationalPrefixRule $1
range general
 lengths 4 5 6 7 8 9 10 11
 pattern 07\d{5}|[1-357-9]\d{3,10}
range noInternationalDialling
 lengths 4
 example 2123
 pattern [23]\d{3}
range fixedLine
 example 0712345
 pattern 07\d{5}|[1-357-9]\d{3,10}
range tollFree
 lengths 7
 example 0777012
 pattern 0777[01]\d{2}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textKR [
	"PhoneDataGenerator writes this method."

	^ 'region KR
countryCode 82
internationalPrefix 00(?:[124-68]|[37]\d{2})
nationalPrefix 0
nationalPrefixForParsing 0(8[1-46-8]|85\d{2})?
format (\d{2})(\d{4})(\d{4})
 template $1-$2-$3
 leadingDigits 1(?:0|1[19]|[69]9|5[458])|[57]0
 leadingDigits 1(?:0|1[19]|[69]9|5(?:44|59|8))|[57]0
 nationalPrefixRule 0$1
format (\d{2})(\d{3})(\d{4})
 template $1-$2-$3
 leadingDigits 1(?:[169][2-8]|[78]|5[1-4])|[68]0|[3-6][1-9][2-9]
 leadingDigits 1(?:[169][2-8]|[78]|5(?:[1-3]|4[56]))|[68]0|[3-6][1-9][2-9]
 nationalPrefixRule 0$1
format (\d{3})(\d)(\d{4})
 template $1-$2-$3
 leadingDigits 131
 leadingDigits 1312
 nationalPrefixRule 0$1
format (\d{3})(\d{2})(\d{4})
 template $1-$2-$3
 leadingDigits 131
 leadingDigits 131[13-9]
 nationalPrefixRule 0$1
format (\d{3})(\d{3})(\d{4})
 template $1-$2-$3
 leadingDigits 13[2-9]
 nationalPrefixRule 0$1
format (\d{2})(\d{2})(\d{3})(\d{4})
 template $1-$2-$3-$4
 leadingDigits 30
 nationalPrefixRule 0$1
format (\d)(\d{4})(\d{4})
 template $1-$2-$3
 leadingDigits 2(?:[26]|3[0-467])
 leadingDigits 2(?:[26]|3(?:01|1[45]|2[17-9]|39|4|6[67]|7[078]))
 nationalPrefixRule 0$1
format (\d)(\d{3})(\d{4})
 template $1-$2-$3
 leadingDigits 2(?:3[0-35-9]|[457-9])
 leadingDigits 2(?:3(?:0[02-9]|1[0-36-9]|2[02-6]|3[0-8]|6[0-589]|7[1-69]|[589])|[457-9])
 nationalPrefixRule 0$1
format (\d)(\d{3})
 template $1-$2
 leadingDigits 21[0-46-9]
 leadingDigits 21(?:[0-247-9]|3[124]|6[1269])
 nationalPrefixRule 0$1
format (\d)(\d{4})
 template $1-$2
 leadingDigits 21[36]
 leadingDigits 21(?:3[035-9]|6[03-578])
 nationalPrefixRule 0$1
format (\d{2})(\d{3})
 template $1-$2
 leadingDigits [3-6][1-9]1
 leadingDigits [3-6][1-9]1(?:[0-46-9])
 leadingDigits [3-6][1-9]1(?:[0-247-9]|3[124]|6[1269])
 nationalPrefixRule 0$1
format (\d{2})(\d{4})
 template $1-$2
 leadingDigits [3-6][1-9]1
 leadingDigits [3-6][1-9]1[36]
 leadingDigits [3-6][1-9]1(?:3[035-9]|6[03-578])
 nationalPrefixRule 0$1
range general
 lengths 4 5 6 7 8 9 10
 pattern [1-7]\d{3,9}|8\d{8}
range fixedLine
 example 22123456
 pattern (?:2|[34][1-3]|5[1-5]|6[1-4])(?:1\d{2,3}|[2-9]\d{6,7})
range mobile
 lengths 9 10
 example 1023456789
 pattern 1[0-25-9]\d{7,8}
range tollFree
 lengths 9
 example 801234567
 pattern 80\d{7}
range premiumRate
 lengths 9
 example 602345678
 pattern 60[2-9]\d{6}
range personalNumber
 lengths 10
 example 5012345678
 pattern 50\d{8}
range voip
 lengths 10
 example 7012345678
 pattern 70\d{8}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textMX [
	"PhoneDataGenerator writes this method."

	^ 'region MX
countryCode 52
internationalPrefix 00
nationalPrefix 01
nationalPrefixForParsing 01|04[45](\d{10})
nationalPrefixTransformRule 1$1
format (\d{3})(\d{3})(\d{4})
 template $1 $2 $3
 leadingDigits [89]00
 nationalPrefixRule 01 $1
 nationalPrefixOptional
format (\d{3})(\d{2})(\d{5})
 template $2 $3
 internationalTemplate $2 $3
 leadingDigits 901
 nationalPrefixRule 01 $1
 nationalPrefixOptional
format (\d{2})(\d{4})(\d{4})
 template $1 $2 $3
 leadingDigits 33|55|81
 nationalPrefixRule 01 $1
 nationalPrefixOptional
format (\d{3})(\d{3})(\d{4})
 template $1 $2 $3
 leadingDigits [2467]|3[0-24-9]|5[0-46-9]|8[2-9]|9[1-9]
 nationalPrefixRule 01 $1
 nationalPrefixOptional
format (\d)(\d{2})(\d{4})(\d{4})
 template 045 $2 $3 $4
 internationalTemplate $1 $2 $3 $4
 leadingDigits 1(?:33|55|81)
 nationalPrefixRule $1
 nationalPrefixOptional
format (\d)(\d{3})(\d{3})(\d{4})
 template 045 $2 $3 $4
 internationalTemplate $1 $2 $3 $4
 leadingDigits 1(?:[124579]|3[0-24-9]|5[0-46-9]|8[02-9])
 nationalPrefixRule $1
 nationalPrefixOptional
range general
 lengths 10 11
 localLengths 7
 pattern [1-9]\d{9,10}
range fixedLine
 lengths 10
 localLengths 7
 example 2123456789
 pattern [2-9]\d{9}
range mobile
 lengths 11
 example 11234567890
 pattern 1\d{10}
range tollFree
 lengths 10
 example 8001234567
 pattern 800\d{7}
range premiumRate
 lengths 10
 example 9001234567
 pattern 900\d{7}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textNZ [
	"PhoneDataGenerator writes this method."

	^ 'region NZ
countryCode 64
internationalPrefix 00
nationalPrefix 0
format (\d)(\d{3})(\d{4})
 template $1-$2 $3
 leadingDigits 24|[34679]
 nationalPrefixRule 0$1
format (\d)(\d{3})(\d{3,5})
 template $1-$2 $3
 leadingDigits 2[179]
 nationalPrefixRule 0$1
format (\d{3})(\d{3})(\d{3,4})
 template $1 $2 $3
 leadingDigits [89]
 nationalPrefixRule 0$1
range general
 lengths 7 8 9 10
 pattern [289]\d{7,9}|[3-7]\d{7}
range fixedLine
 lengths 7 8
 example 24099123
 pattern 24099\d{3}|(?:3[2-79]|[479][2-689]|6[235-9])\d{6}
range mobile
 lengths 8 9 10
 example 201234567
 pattern 2(?:[027]\d{7}|9\d{6,7}|1(?:0\d{5,7}|[12]\d{5,6}|[3-9]\d{5})|4[1-9]\d{6}|8\d{7,8})
range tollFree
 lengths 9 10
 example 8001234567
 pattern 800\d{6,7}
range premiumRate
 lengths 9 10
 example 9001234567
 pattern 900\d{6,7}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textPL [
	"PhoneDataGenerator writes this method."

	^ 'region PL
countryCode 48
internationalPrefix 00
nationalPrefix 0
format (\d{2})(\d{3})(\d{2})(\d{2})
 template $1 $2 $3 $4
 nationalPrefixRule 0$1
range general
 lengths 9
 pattern [1-9]\d{8}
range mobile
 example 501234567
 pattern (?:5[01]|6[069]|7[289]|88)\d{7}
range tollFree
 example 800123456
 pattern 800\d{6}
range premiumRate
 example 701234567
 pattern 70\d{7}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textRE [
	"PhoneDataGenerator writes this method."

	^ 'region RE
countryCode 262
internationalPrefix 00
nationalPrefix 0
leadingDigits 262|6(?:9[23]|47)|8
format (\d{3})(\d{2})(\d{2})(\d{2})
 template $1 $2 $3 $4
 nationalPrefixRule 0$1
range general
 lengths 9
 pattern [268]\d{8}
range fixedLine
 example 262161234
 pattern 262\d{6}
range mobile
 example 692123456
 pattern 6(?:9[23]|47)\d{6}
range tollFree
 example 801234567
 pattern 80\d{7}
range premiumRate
 example 810123456
 pattern 8(?:1[01]|2[0156]|84|9[0-37-9])\d{6}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textRU [
	"PhoneDataGenerator writes this method."

	^ 'region RU
countryCode 7
internationalPrefix 810
nationalPrefix 8
range general
 lengths 10
 pattern [347-9]\d{9}
range fixedLine
 example 3011234567
 pattern [348]\d{9}
range mobile
 example 9123456789
 pattern 9\d{9}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textSE [
	"PhoneDataGenerator writes this method."

	^ 'region SE
countryCode 46
internationalPrefix 00
range general
 lengths 9
 pattern \d{9}
range fixedLine
 example 123456789
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textSG [
	"PhoneDataGenerator writes this method."

	^ 'region SG
countryCode 65
internationalPrefix 0[0-3][0-9]
nationalPrefixForParsing 777777
format (\d{4})(\d{4})
 template $1 $2
 leadingDigits [369]|8[1-9]
format (\d{4})(\d{3})(\d{4})
 template $1 $2 $3
 leadingDigits 1[89]
format (\d{3})(\d{3})(\d{4})
 template $1 $2 $3
 leadingDigits 800
range general
 lengths 8 10 11
 pattern [13689]\d{7,10}
range fixedLine
 lengths 8
 example 31234567
 pattern [36]\d{7}
range mobile
 lengths 8
 example 81234567
 pattern [89]\d{7}
range tollFree
 lengths 10 11
 example 8001234567
 pattern 1?800\d{7}
range premiumRate
 lengths 11
 example 19001234567
 pattern 1900\d{7}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textTA [
	"PhoneDataGenerator writes this method."

	^ 'region TA
countryCode 290
internationalPrefix 00
range general
 lengths 4 6 8
 pattern 8\d{3,7}
range fixedLine
 lengths 6
 example 812345
 pattern 8\d{5}
range mobile
 lengths 4
 example 8123
 pattern 8\d{3}
range tollFree
 lengths 8
 example 81234567
 pattern 8\d{7}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textUS [
	"PhoneDataGenerator writes this method."

	^ 'region US
countryCode 1
internationalPrefix 011
nationalPrefix 1
preferredExtensionPrefix  extn. 
mobilePortable
format (\d{3})(\d{4})
 template $1 $2
 internationalTemplate NA
format (\d{3})(\d{3})(\d{4})
 template $1 $2 $3
 nationalPrefixOptional
range general
 lengths 10
 localLengths 7
 pattern [13-689]\d{9}|2[0-35-9]\d{8}
range fixedLine
 localLengths 7
 example 1234567890
 pattern [13-689]\d{9}|2[0-35-9]\d{8}
range mobile
 localLengths 7
 example 1234567890
 pattern [13-689]\d{9}|2[0-35-9]\d{8}
range noInternationalDialling
 example 8004567890
 pattern 800\d{7}
range tollFree
 example 8004567890
 pattern 8(?:00|66|77|88)\d{7}
range premiumRate
 example 9004567890
 pattern 900\d{7}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textUZ [
	"PhoneDataGenerator writes this method."

	^ 'region UZ
countryCode 998
internationalPrefix 810
preferredInternationalPrefix 8~10
nationalPrefix 8
format (\d{2})(\d{3})(\d{2})(\d{2})
 template $1 $2 $3 $4
 leadingDigits [679]
 nationalPrefixRule 8 $1
range general
 lengths 9
 localLengths 7
 pattern [69]\d{8}
range fixedLine
 localLengths 7
 example 662345678
 pattern 6122\d{5}
range mobile
 example 912345678
 pattern 9[0-57-9]\d{7}
'
]

{ #category : 'generated data' }
PhoneTerritoryTestData >> textYT [
	"PhoneDataGenerator writes this method."

	^ 'region YT
countryCode 262
internationalPrefix 00
nationalPrefix 0
leadingDigits 269|639
range general
 lengths 9
 pattern [268]\d{8}
range fixedLine
 example 269601234
 pattern 2696[0-4]\d{4}
range mobile
 example 639123456
 pattern 639\d{6}
range tollFree
 example 801234567
 pattern 80\d{7}
'
]
