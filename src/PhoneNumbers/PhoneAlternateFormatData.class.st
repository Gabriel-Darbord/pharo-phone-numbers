"
I hold other ways in which people write the numbers of a country code. They help to know a number in a text. My keys are country codes.

`PhoneDataGenerator` writes my methods from the file `PhoneNumberAlternateFormats.xml` of [libphonenumber](https://github.com/google/libphonenumber). `version` says from which release. This data is Copyright (C) The Libphonenumber Authors, under the [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0), and not under the licence of the code of this project.

```smalltalk
PhoneAlternateFormatData new textAt: '49'
```
"
Class {
	#name : 'PhoneAlternateFormatData',
	#superclass : 'PhoneData',
	#category : 'PhoneNumbers-Data',
	#package : 'PhoneNumbers',
	#tag : 'Data'
}

{ #category : 'updating' }
PhoneAlternateFormatData class >> updateWith: aGenerator [

	aGenerator generateAlternateFormatsInto: self
]

{ #category : 'generated data' }
PhoneAlternateFormatData class >> version [
	"PhoneDataGenerator writes this method."

	^ '9.0.46'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> keyList [
	"PhoneDataGenerator writes this method."

	^ '971 54 43 61 359 55 506 49 372 34 358 679 44 995 350 30 385 36 62 972
91 39 81 855 856 94 352 373 95 52 505 31 64 675 351 595 381 7 66 676
90 255 380 58 84 27 '
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text255 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 255
format (\d{2})(\d{3})(\d{4})
 template $1 $2 $3
 leadingDigits [67]
format (\d{2})(\d{4})(\d{3})
 template $1 $2 $3
 leadingDigits [67]
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text27 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 27
format (\d{3})(\d{3})(\d{3})
 template $1 $2 $3
 leadingDigits 86[1-9]
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text30 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 30
format (\d{3})(\d{3})(\d{4})
 template $1 $2 $3
 leadingDigits 21
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text31 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 31
format (\d{2})(\d{4})(\d{3})
 template $1 $2 $3
 leadingDigits 1[035]|2[0346]|3[03568]|4[0356]|5[0358]|7|8[4578]|91
format (\d{3})(\d{2})(\d{2})(\d{2})
 template $1 $2 $3 $4
 leadingDigits 1[16-8]|2[259]|3[124]|4[17-9]|5[124679]
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text34 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 34
format (\d{3})(\d{3})(\d{3})
 template $1 $2 $3
 leadingDigits [4-7]|80[367]|90[12589]|[89][1-8]
format (\d{2})(\d{3})(\d{2})(\d{2})
 template $1 $2 $3 $4
 leadingDigits 9(?:0[12589]|[1-8])
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text350 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 350
format (\d{4})(\d{4})
 template $1 $2
 leadingDigits 2
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text351 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 351
format (\d{3})(\d{3})(\d{3})
 template $1 $2 $3
 leadingDigits 2[12]
format (\d{2})(\d{3})(\d{2})(\d{2})
 template $1 $2 $3 $4
 leadingDigits 2[12]|9
format (\d{2})(\d{3})(\d{4})
 template $1 $2 $3
 leadingDigits 9
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text352 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 352
format (\d{2})(\d{3})(\d{3})
 template $1 $2 $3
 leadingDigits 20
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text358 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 358
format (\d)(\d{3})(\d{3,4})
 template $1 $2 $3
 leadingDigits [2568][1-8]|3(?:0[1-9]|[1-9])|9
format (\d{2})(\d{3})(\d{3,4})
 template $1 $2 $3
 leadingDigits [12]0[1-9]|4|1[3-9]|29|50|7[15]
format (\d)(\d{4})(\d{3})
 template $1 $2 $3
 leadingDigits [2568][1-8]|3(?:0[1-9]|[1-9])|9
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text359 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 359
format (\d)(\d{3})(\d{2})(\d{2})
 template $1 $2 $3 $4
 leadingDigits 2
format (\d{3})(\d{3})(\d{3})
 template $1 $2 $3
 leadingDigits 8|98
format (\d{3})(\d{2})(\d{2})(\d{2})
 template $1 $2 $3 $4
 leadingDigits 8|98
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text36 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 36
format (\d)(\d{4})(\d{3})
 template $1 $2 $3
 leadingDigits 1
format (\d{2})(\d{4})(\d{3})
 template $1 $2 $3
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text372 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 372
format (\d)(\d{3})(\d{3})
 template $1 $2 $3
 leadingDigits 6
format (\d{2})(\d{2})(\d{3})
 template $1 $2 $3
 leadingDigits [4-79]
format (\d{2})(\d{3})(\d{2})
 template $1 $2 $3
 leadingDigits [4-79]
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text373 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 373
format (\d{2})(\d{2})(\d{2})(\d{2})
 template $1 $2 $3 $4
 leadingDigits 22|[367]
format (\d{2})(\d{3})(\d{3})
 template $1 $2 $3
 leadingDigits [67]
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text380 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 380
format (\d{2})(\d{3})(\d{2})(\d{2})
 template $1 $2 $3 $4
 leadingDigits [38]9|4[45][0-5]|5(?:0|6(?:3[14-7]|7))|6(?:[12][018]|[36-8])|7|9[1-9]|(?:48|57)[0137-9]
format (\d{2})(\d{2})(\d{3})(\d{2})
 template $1 $2 $3 $4
 leadingDigits [38]9|4[45][0-5]|5(?:0|6(?:3[14-7]|7))|6(?:[12][018]|[36-8])|7|9[1-9]|(?:48|57)[0137-9]
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text381 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 381
format (\d{2})(\d{3})(\d{3})
 template $1 $2 $3
 leadingDigits [16]|2[0-24-7]|3[0-8]|(?:2[389]|39)[2-9]
format (\d{2})(\d{2})(\d{2})(\d{3})
 template $1 $2 $3 $4
 leadingDigits 1|2[0-24-7]|3[0-8]|(?:2[389]|39)[2-9]
format (\d{2})(\d{3})(\d{2})(\d{2})
 template $1 $2 $3 $4
 leadingDigits 6
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text385 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 385
format (\d)(\d{3})(\d{4})
 template $1 $2 $3
 leadingDigits 1
format (\d)(\d{3})(\d{2})(\d{2})
 template $1 $2 $3 $4
 leadingDigits 1
format (\d{2})(\d{2})(\d{4})
 template $1 $2 $3
 leadingDigits [2-69]|7[67]
format (\d{2})(\d{3})(\d{4})
 template $1 $2 $3
 leadingDigits 6
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text39 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 39
format (\d{4})(\d{2})(\d{2})(\d{2})
 template $1 $2 $3 $4
 leadingDigits 0(?:[13-579][2-46-8]|8[236-8])
format (\d{4})(\d{2})(\d{3})
 template $1 $2 $3
 leadingDigits 0(?:[13-579][2-46-8]|8[236-8])
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text43 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 43
format (\d)(\d{3})(\d{2})(\d{2,3})
 template $1 $2 $3 $4
 leadingDigits 1
format (\d)(\d{4,6})
 template $1 $2
 leadingDigits 5[079]
format (\d)(\d{7,8})
 template $1 $2
 leadingDigits 5[079]
format (\d{2})(\d{2})(\d{2})(\d{2,3})
 template $1 $2 $3 $4
 leadingDigits 5[079]
format (\d{2})(\d{6,7})
 template $1 $2
 leadingDigits 5[079]
format (\d)(\d{9,12})
 template $1 $2
 leadingDigits 5[079]
format (\d{2})(\d{2})(\d{2})(\d{4})
 template $1 $2 $3 $4
 leadingDigits 5[079]
format (\d{2})(\d{2})(\d{2})(\d{2})(\d{2,4})
 template $1 $2 $3 $4 $5
 leadingDigits 5[079]
format (\d{2})(\d{5})(\d{4,6})
 template $1 $2 $3
 leadingDigits 5[079]
format (\d{3})(\d{3})(\d{3})(\d{3,4})
 template $1 $2 $3 $4
 leadingDigits (?:31|4)6|51|6(?:485|5[0-3579]|[6-9])|7(?:20|32|8)|[89]
format (\d{3})(\d{3})(\d{2})(\d{2,3})
 template $1 $2 $3 $4
 leadingDigits (?:31|4)6|51|6(?:485|5[0-3579]|[6-9])|7(?:20|32|8)|[89]
format (\d{3})(\d{2})(\d{2})(\d{2,3})
 template $1 $2 $3 $4
 leadingDigits (?:31|4)6|51|6(?:485|5[0-3579]|[6-9])|7(?:20|32|8)|[89]
format (\d{4})(\d{3})(\d{3,4})
 template $1 $2 $3
 leadingDigits 2|3(?:1[1-578]|[3-68])|4[2378]|5[2-6]|6(?:[12]|4(?:[135-7]|8[34])|5[468])|7(?:2[1-8]|35|[4-79])
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text44 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 44
format (\d{3})(\d{3})(\d{4})
 template $1 $2 $3
 leadingDigits 20
format (\d{3})(\d{4})(\d{3})
 template $1 $2 $3
 leadingDigits 1(?:1|[2-69]1)|20|[389]|7(?:[1-57-9]|62[04])
format (\d{2})(\d{4})(\d{2})(\d{2})
 template $1 $2 $3 $4
 leadingDigits 20
format (\d{4})(\d{3})(\d{3})
 template $1 $2 $3
 leadingDigits 1(?:[2-69][02-9]|[78])|3|7(?:[1-57-9]|62[04])
format (\d{3})(\d{3})(\d{3})
 template $1 $2 $3
 leadingDigits 8
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text49 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 49
format (\d{2})(\d{3})(\d{3,4})
 template $1 $2 $3
 leadingDigits 3[02]|40|[68]9
format (\d{2})(\d{2})(\d{2})(\d{2})(\d{2})
 template $1 $2 $3 $4 $5
 leadingDigits 2(?:0[4-6]|1(?:[035-9]|29)|3[0235-9]|7[2-7])|3(?:0|3(?:0[1-467]|2[127-9]|3[124578]|7[1257-9]|8[1256]|9[145])|4(?:2[135]|4[13578]|9[1346])|5(?:0[14]|2[1-3589]|6[1-4]|7[13468]|8[13568])|6(?:2[1-489]|3[124-6]|6[13]|7[12579]|8[1-356]|9[135])|7(?:2[1-7]|4[145]|6[1-5]|7[1-4])|8(?:21|6|7[1467]|8[136])|9(?:0[12479]|2[1358]|4[134679]|6[1-9]|7[136]|8[147]))|4[01]|50|6[09]|7(?:0|8[02-5]|9[03-7])|8(?:3[02-46-9]|5[03-9]|6[2-8]|8[024-6]|9)|9(?:0[7-9]|7[02-467])|(?:45|84)[02-6]|3(?:83|99)[1468]|3[68]4[1347]|3(?:47|60)[1356]|(?:66|71|80)[2-9]|3(?:3[46]|46|5[49])[1246]|(?:22|47|81)[02-79]|3[4579]3[1357]|(?:28|49|5[79]|7[27]|9[589])[02-7]|(?:2[569]|4[2-48]|5[124-6]|6[1-358]|73|82|9[1-4])[02-9]|(?:24|[49]6|5[38]|6[47]|7[4-6]|87)[02-8]
format (\d{2})(\d{4})(\d{3,4})
 template $1 $2 $3
 leadingDigits 3[02]|40|[68]9
format (\d{2})(\d{3})(\d{2})(\d{1,2})
 template $1 $2 $3 $4
 leadingDigits 3[02]|40|[68]9
format (\d{2})(\d{3})(\d{3})(\d{2,3})
 template $1 $2 $3 $4
 leadingDigits 3[02]|40|[68]9
format (\d{2})(\d{2})(\d{2})(\d)(\d{2})(\d{2})
 template $1 $2 $3 $4 $5 $6
 leadingDigits 3[02]|40|[68]9
format (\d{3})(\d{3})(\d{2,4})
 template $1 $2 $3
 leadingDigits 2(?:0[1-389]|12[0-8])|3(?:[35-9][15]|4[015])|906|2(?:[13][14]|2[18])|(?:2[4-9]|4[2-9]|[579][1-9]|[68][1-8])1
format (\d{3})(\d{4})(\d{3,4})
 template $1 $2 $3
 leadingDigits 2(?:0[1-389]|12[0-8])|3(?:[35-9][15]|4[015])|906|2(?:[13][14]|2[18])|(?:2[4-9]|4[2-9]|[579][1-9]|[68][1-8])1
format (\d{3})(\d{2})(\d{2})(\d{1,2})
 template $1 $2 $3 $4
 leadingDigits 2(?:0[1-389]|12[0-8])|3(?:[35-9][15]|4[015])|906|2(?:[13][14]|2[18])|(?:2[4-9]|4[2-9]|[579][1-9]|[68][1-8])1
format (\d{3})(\d{2})(\d{2})(\d{2})(\d{2})
 template $1 $2 $3 $4 $5
 leadingDigits 2(?:0[1-389]|12[0-8])|3(?:[35-9][15]|4[015])|906|2(?:[13][14]|2[18])|(?:2[4-9]|4[2-9]|[579][1-9]|[68][1-8])1
format (\d{3})(\d{3})(\d{2})(\d{2})
 template $1 $2 $3 $4
 leadingDigits 2(?:0[1-389]|12[0-8])|3(?:[35-9][15]|4[015])|906|2(?:[13][14]|2[18])|(?:2[4-9]|4[2-9]|[579][1-9]|[68][1-8])1
format (\d{3})(\d{3})(\d{2})(\d{2})(\d)
 template $1 $2 $3 $4 $5
 leadingDigits 2(?:0[1-389]|12[0-8])|3(?:[35-9][15]|4[015])|906|2(?:[13][14]|2[18])|(?:2[4-9]|4[2-9]|[579][1-9]|[68][1-8])1
format (\d{3})(\d{3})(\d{3})(\d{2,3})
 template $1 $2 $3 $4
 leadingDigits 2(?:0[1-389]|12[0-8])|3(?:[35-9][15]|4[015])|906|2(?:[13][14]|2[18])|(?:2[4-9]|4[2-9]|[579][1-9]|[68][1-8])1
format (\d{4})(\d{3})(\d{1,4})
 template $1 $2 $3
 leadingDigits 2(?:0[4-6]|1(?:[035-9]|29)|3[0235-9]|7[2-7])|3(?:3(?:0[1-467]|2[127-9]|3[124578]|7[1257-9]|8[1256]|9[145])|4(?:2[135]|4[13578]|9[1346])|5(?:0[14]|2[1-3589]|6[1-4]|7[13468]|8[13568])|6(?:2[1-489]|3[124-6]|6[13]|7[12579]|8[1-356]|9[135])|7(?:2[1-7]|4[145]|6[1-5]|7[1-4])|8(?:21|6|7[1467]|8[136])|9(?:0[12479]|2[1358]|4[134679]|6[1-9]|7[136]|8[147]))|41|[56]0|7(?:0[2-8]|8[02-5]|9[03-7])|8(?:3[02-46-9]|5[03-9]|6[2-8]|8[024-6])|9(?:0[7-9]|7[02-467])|(?:45|84)[02-6]|3(?:83|99)[1468]|3[68]4[1347]|3(?:47|60)[1356]|(?:66|71|80)[2-9]|3(?:3[46]|46|5[49])[1246]|(?:22|47|81)[02-79]|3[4579]3[1357]|(?:28|49|5[79]|7[27]|9[589])[02-7]|(?:2[569]|4[2-48]|5[124-6]|6[1-358]|73|82|9[1-4])[02-9]|(?:24|[49]6|5[38]|6[47]|7[4-6]|87)[02-8]
format (\d{2})(\d{2})(\d{2})(\d{2})
 template $1 $2 $3 $4
 leadingDigits 2(?:0[4-6]|1(?:[035-9]|29)|3[0235-9]|7[2-7])|3(?:3(?:0[1-467]|2[127-9]|3[124578]|7[1257-9]|8[1256]|9[145])|4(?:2[135]|4[13578]|9[1346])|5(?:0[14]|2[1-3589]|6[1-4]|7[13468]|8[13568])|6(?:2[1-489]|3[124-6]|6[13]|7[12579]|8[1-356]|9[135])|7(?:2[1-7]|4[145]|6[1-5]|7[1-4])|8(?:21|6|7[1467]|8[136])|9(?:0[12479]|2[1358]|4[134679]|6[1-9]|7[136]|8[147]))|41|66[2-9]|7(?:1[2-9]|8[02-5]|9[03-7])|8(?:3[02-46-9]|5[03-9]|6[2-8]|8[024-6])|9(?:0[7-9]|7[02-467])|[5-8]0|(?:45|84)[02-6]|3(?:83|99)[1468]|3[68]4[1347]|3(?:47|60)[1356]|3(?:3[46]|46|5[49])[1246]|(?:22|47|81)[02-79]|3[4579]3[1357]|(?:28|49|5[79]|7[27]|9[589])[02-7]|(?:2[569]|4[2-48]|5[124-6]|6[1-358]|73|82|9[1-4])[02-9]|(?:24|[49]6|5[38]|6[47]|7[4-6]|87)[02-8]
format (\d{2})(\d{2})(\d)(\d{2})(\d{2})
 template $1 $2 $3 $4 $5
 leadingDigits 2(?:0[4-6]|1(?:[035-9]|29)|3[0235-9]|7[2-7])|3(?:3(?:0[1-467]|2[127-9]|3[124578]|7[1257-9]|8[1256]|9[145])|4(?:2[135]|4[13578]|9[1346])|5(?:0[14]|2[1-3589]|6[1-4]|7[13468]|8[13568])|6(?:2[1-489]|3[124-6]|6[13]|7[12579]|8[1-356]|9[135])|7(?:2[1-7]|4[145]|6[1-5]|7[1-4])|8(?:21|6|7[1467]|8[136])|9(?:0[12479]|2[1358]|4[134679]|6[1-9]|7[136]|8[147]))|41|66[2-9]|7(?:1[2-9]|8[02-5]|9[03-7])|8(?:3[02-46-9]|5[03-9]|6[2-8]|8[024-6])|9(?:0[7-9]|7[02-467])|[5-8]0|(?:45|84)[02-6]|3(?:83|99)[1468]|3[68]4[1347]|3(?:47|60)[1356]|3(?:3[46]|46|5[49])[1246]|(?:22|47|81)[02-79]|3[4579]3[1357]|(?:28|49|5[79]|7[27]|9[589])[02-7]|(?:2[569]|4[2-48]|5[124-6]|6[1-358]|73|82|9[1-4])[02-9]|(?:24|[49]6|5[38]|6[47]|7[4-6]|87)[02-8]
format (\d{2})(\d{2})(\d)(\d{2})(\d{2})(\d{2})
 template $1 $2 $3 $4 $5 $6
 leadingDigits 2(?:0[4-6]|1(?:[035-9]|29)|3[0235-9]|7[2-7])|3(?:3(?:0[1-467]|2[127-9]|3[124578]|7[1257-9]|8[1256]|9[145])|4(?:2[135]|4[13578]|9[1346])|5(?:0[14]|2[1-3589]|6[1-4]|7[13468]|8[13568])|6(?:2[1-489]|3[124-6]|6[13]|7[12579]|8[1-356]|9[135])|7(?:2[1-7]|4[145]|6[1-5]|7[1-4])|8(?:21|6|7[1467]|8[136])|9(?:0[12479]|2[1358]|4[134679]|6[1-9]|7[136]|8[147]))|41|[56]0|7(?:0[2-8]|8[02-5]|9[03-7])|8(?:3[02-46-9]|5[03-9]|6[2-8]|8[024-6])|9(?:0[7-9]|7[02-467])|(?:45|84)[02-6]|3(?:83|99)[1468]|3[68]4[1347]|3(?:47|60)[1356]|(?:66|71|80)[2-9]|3(?:3[46]|46|5[49])[1246]|(?:22|47|81)[02-79]|3[4579]3[1357]|(?:28|49|5[79]|7[27]|9[589])[02-7]|(?:2[569]|4[2-48]|5[124-6]|6[1-358]|73|82|9[1-4])[02-9]|(?:24|[49]6|5[38]|6[47]|7[4-6]|87)[02-8]
format (\d{2})(\d{2})(\d{2})(\d{2})(\d{2})(\d{2})
 template $1 $2 $3 $4 $5 $6
 leadingDigits 2(?:0[4-6]|1(?:[035-9]|29)|3[0235-9]|7[2-7])|3(?:3(?:0[1-467]|2[127-9]|3[124578]|7[1257-9]|8[1256]|9[145])|4(?:2[135]|4[13578]|9[1346])|5(?:0[14]|2[1-3589]|6[1-4]|7[13468]|8[13568])|6(?:2[1-489]|3[124-6]|6[13]|7[12579]|8[1-356]|9[135])|7(?:2[1-7]|4[145]|6[1-5]|7[1-4])|8(?:21|6|7[1467]|8[136])|9(?:0[12479]|2[1358]|4[134679]|6[1-9]|7[136]|8[147]))|41|7(?:8[02-5]|9[03-7])|8(?:3[02-46-9]|5[03-9]|6[2-8]|8[024-6])|9(?:0[7-9]|7[02-467])|[5-7]0|(?:45|84)[02-6]|3(?:83|99)[1468]|3[68]4[1347]|3(?:47|60)[1356]|(?:66|71|80)[2-9]|3(?:3[46]|46|5[49])[1246]|(?:22|47|81)[02-79]|3[4579]3[1357]|(?:28|49|5[79]|7[27]|9[589])[02-7]|(?:2[569]|4[2-48]|5[124-6]|6[1-358]|73|82|9[1-4])[02-9]|(?:24|[49]6|5[38]|6[47]|7[4-6]|87)[02-8]
format (\d{4})(\d{4})(\d{1,4})
 template $1 $2 $3
 leadingDigits 2(?:0[4-6]|1(?:[035-9]|29)|3[0235-9]|7[2-7])|3(?:3(?:0[1-467]|2[127-9]|3[124578]|7[1257-9]|8[1256]|9[145])|4(?:2[135]|4[13578]|9[1346])|5(?:0[14]|2[1-3589]|6[1-4]|7[13468]|8[13568])|6(?:2[1-489]|3[124-6]|6[13]|7[12579]|8[1-356]|9[135])|7(?:2[1-7]|4[145]|6[1-5]|7[1-4])|8(?:21|6|7[1467]|8[136])|9(?:0[12479]|2[1358]|4[134679]|6[1-9]|7[136]|8[147]))|41|[56]0|7(?:0[2-8]|8[02-5]|9[03-7])|8(?:3[02-46-9]|5[03-9]|6[2-8]|8[024-6])|9(?:0[7-9]|7[02-467])|(?:45|84)[02-6]|3(?:83|99)[1468]|3[68]4[1347]|3(?:47|60)[1356]|(?:66|71|80)[2-9]|3(?:3[46]|46|5[49])[1246]|(?:22|47|81)[02-79]|3[4579]3[1357]|(?:28|49|5[79]|7[27]|9[589])[02-7]|(?:2[569]|4[2-48]|5[124-6]|6[1-358]|73|82|9[1-4])[02-9]|(?:24|[49]6|5[38]|6[47]|7[4-6]|87)[02-8]
format (\d{4})(\d{3})(\d{3})(\d{3})
 template $1 $2 $3 $4
 leadingDigits 2(?:0[4-6]|1(?:[035-9]|29)|3[0235-9]|7[2-7])|3(?:3(?:0[1-467]|2[127-9]|3[124578]|7[1257-9]|8[1256]|9[145])|4(?:2[135]|4[13578]|9[1346])|5(?:0[14]|2[1-3589]|6[1-4]|7[13468]|8[13568])|6(?:2[1-489]|3[124-6]|6[13]|7[12579]|8[1-356]|9[135])|7(?:2[1-7]|4[145]|6[1-5]|7[1-4])|8(?:21|3[1468]|6|7[1467]|8[136])|9(?:0[12479]|2[1358]|4[134679]|6[1-9]|7[136]|8[147]|9[1468]))|4(?:1|5[02-6]|9[2-6])|7(?:8[02-5]|9[03-7])|8(?:3[02-46-9]|4[02-6]|5[03-9]|6[2-8]|8[024-6])|9(?:0[7-9]|7[02-467])|[5-7]0|3[68]4[1347]|3(?:47|60)[1356]|(?:66|71|80)[2-9]|3(?:3[46]|46|5[49])[1246]|(?:22|47|81)[02-79]|3[4579]3[1357]|(?:28|5[79]|7[27]|9[589])[02-7]|(?:2[569]|4[2-48]|5[124-6]|6[1-358]|73|82|9[1-4])[02-9]|(?:24|[49]6|5[38]|6[47]|7[4-6]|87)[02-8]
format (\d{4})(\d{2})(\d{3})(\d{2})
 template $1 $2 $3 $4
 leadingDigits 15[1279]|2(?:0[4-6]|1(?:[035-9]|29)|3[0235-9]|7[2-7])|3(?:3(?:0[1-467]|2[127-9]|3[124578]|7[1257-9]|8[1256]|9[145])|4(?:2[135]|4[13578]|9[1346])|5(?:0[14]|2[1-3589]|6[1-4]|7[13468]|8[13568])|6(?:2[1-489]|3[124-6]|6[13]|7[12579]|8[1-356]|9[135])|7(?:2[1-7]|4[145]|6[1-5]|7[1-4])|8(?:21|6|7[1467]|8[136])|9(?:0[12479]|2[1358]|4[134679]|6[1-9]|7[136]|8[147]))|41|[56]0|7(?:0[2-8]|8[02-5]|9[03-7])|8(?:3[02-46-9]|5[03-9]|6[2-8]|8[024-6])|9(?:0[7-9]|7[02-467])|(?:45|84)[02-6]|3(?:83|99)[1468]|3[68]4[1347]|3(?:47|60)[1356]|(?:66|71|80)[2-9]|3(?:3[46]|46|5[49])[1246]|(?:22|47|81)[02-79]|3[4579]3[1357]|(?:28|49|5[79]|7[27]|9[589])[02-7]|(?:2[569]|4[2-48]|5[124-6]|6[1-358]|73|82|9[1-4])[02-9]|(?:24|[49]6|5[38]|6[47]|7[4-6]|87)[02-8]
format (\d{4})(\d{3})(\d{2})(\d{2})
 template $1 $2 $3 $4
 leadingDigits 2(?:0[4-6]|1(?:[035-9]|29)|3[0235-9]|7[2-7])|3(?:3(?:0[1-467]|2[127-9]|3[124578]|7[1257-9]|8[1256]|9[145])|4(?:2[135]|4[13578]|9[1346])|5(?:0[14]|2[1-3589]|6[1-4]|7[13468]|8[13568])|6(?:2[1-489]|3[124-6]|6[13]|7[12579]|8[1-356]|9[135])|7(?:2[1-7]|4[145]|6[1-5]|7[1-4])|8(?:21|6|7[1467]|8[136])|9(?:0[12479]|2[1358]|4[134679]|6[1-9]|7[136]|8[147]))|41|[56]0|7(?:0[2-8]|8[02-5]|9[03-7])|8(?:3[02-46-9]|5[03-9]|6[2-8]|8[024-6])|9(?:0[7-9]|7[02-467])|(?:45|84)[02-6]|3(?:83|99)[1468]|3[68]4[1347]|3(?:47|60)[1356]|(?:66|71|80)[2-9]|3(?:3[46]|46|5[49])[1246]|(?:22|47|81)[02-79]|3[4579]3[1357]|(?:28|49|5[79]|7[27]|9[589])[02-7]|(?:2[569]|4[2-48]|5[124-6]|6[1-358]|73|82|9[1-4])[02-9]|(?:24|[49]6|5[38]|6[47]|7[4-6]|87)[02-8]
format (\d{4})(\d{2})(\d{2})(\d{2,3})
 template $1 $2 $3 $4
 leadingDigits 2(?:0[4-6]|1(?:[035-9]|29)|3[0235-9]|7[2-7])|3(?:3(?:0[1-467]|2[127-9]|3[124578]|7[1257-9]|8[1256]|9[145])|4(?:2[135]|4[13578]|9[1346])|5(?:0[14]|2[1-3589]|6[1-4]|7[13468]|8[13568])|6(?:2[1-489]|3[124-6]|6[13]|7[12579]|8[1-356]|9[135])|7(?:2[1-7]|4[145]|6[1-5]|7[1-4])|8(?:21|6|7[1467]|8[136])|9(?:0[12479]|2[1358]|4[134679]|6[1-9]|7[136]|8[147]))|41|[56]0|7(?:0[2-8]|8[02-5]|9[03-7])|8(?:3[02-46-9]|5[03-9]|6[2-8]|8[024-6])|9(?:0[7-9]|7[02-467])|(?:45|84)[02-6]|3(?:83|99)[1468]|3[68]4[1347]|3(?:47|60)[1356]|(?:66|71|80)[2-9]|3(?:3[46]|46|5[49])[1246]|(?:22|47|81)[02-79]|3[4579]3[1357]|(?:28|49|5[79]|7[27]|9[589])[02-7]|(?:2[569]|4[2-48]|5[124-6]|6[1-358]|73|82|9[1-4])[02-9]|(?:24|[49]6|5[38]|6[47]|7[4-6]|87)[02-8]
format (\d{5})(\d{3})(\d{3,4})
 template $1 $2 $3
 leadingDigits 3(?:3(?:0[589]|2[03]|3[369]|4[357]|6[0357]|7[0346]|8[347]|9[236-8])|4(?:4[2469]|6[03579]|9[0257])|5(?:0[235]|2[046]|[49][357]|6[09]|7[2579]|8[2479])|6(?:2[05]|3[37]|6[02459]|7[03468]|8[47]|9[246])|7(?:2[09]|4[236]|60|75)|8(?:2[0239]|3[023579]|7[23589]|8[2457])|9(?:0[03568]|3[24689]|4[0258]|60|7[2457]|8[23568]|9[23579]))|3[68]4[2568]|3(?:47|60)[2478]|3[49]2[02469]|3[457]3[2468]
format (\d{5})(\d{4})(\d{3,4})
 template $1 $2 $3
 leadingDigits 3(?:3(?:0[589]|2[03]|3[369]|4[357]|6[0357]|7[0346]|8[347]|9[236-8])|4(?:4[2469]|6[03579]|9[0257])|5(?:0[235]|2[046]|[49][357]|6[09]|7[2579]|8[2479])|6(?:2[05]|3[37]|6[02459]|7[03468]|8[47]|9[246])|7(?:2[09]|4[236]|60|75)|8(?:2[0239]|3[023579]|7[23589]|8[2457])|9(?:0[03568]|3[24689]|4[0258]|60|7[2457]|8[23568]|9[23579]))|3[68]4[2568]|3(?:47|60)[2478]|3[49]2[02469]|3[457]3[2468]
format (\d{5})(\d{3})(\d{3})(\d{3})
 template $1 $2 $3 $4
 leadingDigits 3(?:3(?:0[589]|2[03]|3[369]|4[357]|6[0357]|7[0346]|8[347]|9[236-8])|4(?:4[2469]|6[03579]|9[0257])|5(?:0[235]|2[046]|[49][357]|6[09]|7[2579]|8[2479])|6(?:2[05]|3[37]|6[02459]|7[03468]|8[47]|9[246])|7(?:2[09]|4[236]|60|75)|8(?:2[0239]|3[023579]|7[23589]|8[2457])|9(?:0[03568]|3[24689]|4[0258]|60|7[2457]|8[23568]|9[23579]))|3[68]4[2568]|3(?:47|60)[2478]|3[49]2[02469]|3[457]3[2468]
format (\d{4})(\d{3})(\d{4})
 template $1 $2 $3
 leadingDigits 15[1279]
format (\d{4})(\d{4})(\d{3})
 template $1 $2 $3
 leadingDigits 15[1279]
format (\d{3})(\d{8})
 template $1 $2
 leadingDigits 15[1279]
format (\d{3})(\d{3})(\d{3})(\d{2})
 template $1 $2 $3 $4
 leadingDigits 15[1279]
format (\d{3})(\d{3})(\d{3})(\d)
 template $1 $2 $3 $4
 leadingDigits 1[67]|800
format (\d{3})(\d{2,3})(\d{3})(\d{2})
 template $1 $2 $3 $4
 leadingDigits 1[67]|800
format (\d{3})(\d{4})(\d{3})
 template $1 $2 $3
 leadingDigits 800
format (\d{3})(\d{3})(\d{2})(\d{2,3})
 template $1 $2 $3 $4
 leadingDigits 800
format (\d{3})(\d{6})(\d{2})(\d{1,4})
 template $1 $2 $3 $4
 leadingDigits 800
format (\d{3})(\d)(\d{3})(\d{3,4})
 template $1 $2 $3 $4
 leadingDigits 900
format (\d{3})(\d)(\d{4})(\d{3,4})
 template $1 $2 $3 $4
 leadingDigits 900
format (\d{3})(\d)(\d{3})(\d{3})
 template $1 $2 $3 $4
 leadingDigits 180
format (\d{4})(\d{4,6})
 template $1 $2
 leadingDigits 180
format (\d{4})(\d{2})(\d{2})(\d{2})
 template $1 $2 $3 $4
 leadingDigits 180
format (\d{4})(\d{4,10})
 template $1 $2
 leadingDigits 900
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text505 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 505
format (\d)(\d{3})(\d{4})
 template $1 $2 $3
 leadingDigits 2
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text506 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 506
format (\d{4})(\d{2})(\d{2})
 template $1 $2 $3
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text52 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 52
format (\d{2})(\d{2})(\d{2})(\d{2})(\d{2})
 template $1 $2 $3 $4 $5
 leadingDigits 33|5[56]|81
format (\d{3})(\d{3})(\d{2})(\d{2})
 template $1 $2 $3 $4
 leadingDigits [24679]|3[0-2457-9]|5[089]|8[02-46-9]
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text54 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 54
format (\d{4})(\d{3})(\d{3})
 template $1 $2 $3
 leadingDigits 2(?:[23]02|6(?:[25]|4[6-8])|9(?:[02356]|4[02568]|72|8[23]))|3(?:3[28]|4(?:[04-79]|3[5-8]|8[2379])|5(?:[2467]|3[237]|8[2-5])|7[1-578]|8(?:[2469]|3[2578]|5[4-8]|7[36-8]|8[5-8]))|2(?:2[24-9]|3[1-59]|47)
format (\d)(\d{4})(\d{3})(\d{3})
 template $1 $2 $3 $4
 leadingDigits 9(?:2(?:2[024-9]|3[0-59]|47|6[245]|9[02-8])|3(?:3[28]|4[03-9]|5[2-46-8]|7[1-578]|8[2-9]))
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text55 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 55
format (\d{2})(\d{8})
 template $1 $2
 leadingDigits [12467]|3[1-578]|5[13-5]|[89][1-9]
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text58 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 58
format (\d{3})(\d{3})(\d{4})
 template $1 $2 $3
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text595 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 595
format (\d{2})(\d{2})(\d{3})
 template $1 $2 $3
 leadingDigits 3[289]|4|61|7[1-3]|8[1-36]
format (\d{2})(\d{6,7})
 template $1 $2
 leadingDigits 2[14-68]|3[26-9]|4[1246-8]|6(?:1|75)|7[1-35]|8[1-36]
format (\d{3})(\d{6})
 template $1 $2
 leadingDigits 2[279]|3[13-5]|4[359]|5[1-5]|6(?:[34]|7[1-46-8])|7[46-8]|85
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text61 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 61
format (\d{4})(\d{2})(\d{2})(\d{2})
 template $1 $2 $3 $4
format (\d{4})(\d{6})
 template $1 $2
format (\d)(\d{3})(\d{3})(\d{3})
 template $1 $2 $3 $4
format (\d)(\d{8})
 template $1 $2
 leadingDigits [2378]
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text62 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 62
format (\d{2})(\d{3,4})(\d{4})
 template $1 $2 $3
 leadingDigits 2[124]|[36]1
format (\d{2})(\d{3})(\d{5})
 template $1 $2 $3
 leadingDigits 2[124]|[36]1
format (\d{2})(\d{2})(\d{3})(\d{3})
 template $1 $2 $3 $4
 leadingDigits 2[124]|[36]1
format (\d{3})(\d{3})(\d{4})
 template $1 $2 $3
 leadingDigits 8[1-35-9]
format (\d{3})(\d{3})(\d{5,6})
 template $1 $2 $3
 leadingDigits 8
format (\d{3})(\d{3})(\d{2})(\d{3})
 template $1 $2 $3 $4
 leadingDigits 8
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text64 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 64
format (\d)(\d{4})(\d{3})
 template $1 $2 $3
 leadingDigits [3467]|9[2-9]
format (\d{3})(\d{3})(\d{2})
 template $1 $2 $3
 leadingDigits [89]0
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text66 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 66
format (\d{4})(\d{4})
 template $1 $2
 leadingDigits 2
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text675 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 675
format (\d{3})(\d{2})(\d{3})
 template $1 $2 $3
 leadingDigits 7
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text676 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 676
format (\d{2})(\d{5})
 template $1 $2
 leadingDigits [5-9]
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text679 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 679
format (\d{2})(\d{3})(\d{2})
 template $1 $2 $3
 leadingDigits 7
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text7 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 7
format (\d{4})(\d{3})(\d{3})
 template $1 $2 $3
 leadingDigits [3489]|7(?:1(?:[0-356]2|4[29]|7|8[27])|2(?:1[23]|[2-9]2))
format (\d{5})(\d{5})
 template $1 $2
 leadingDigits [3489]|72(?:6|7[457])|7(?:12|2[49])[35]|7(?:1[13-58]|2[1-38])[3-5]|7(?:1[06]|25)[3-6]
format (\d{3})(\d{3})(\d{2})(\d{2})
 template $1 $2 $3 $4
 leadingDigits 7(?:1|2(?:[1-689]|7[2457]))
format (\d{3})(\d{2})(\d{2})(\d{3})
 template $1 $2 $3 $4
 leadingDigits [3489]|7(?:[04-9]|1(?:04|[236]3|4[3-5]|5[34])|2(?:13|34|7[39]))
format (\d{3})(\d)(\d{2})(\d{2})(\d{2})
 template $1 $2 $3 $4 $5
 leadingDigits [3489]|7(?:[04-9]|1(?:04|[236]3|4[3-5]|5[34])|2(?:13|34|7[39]))
format (\d{4})(\d{2})(\d{2})(\d{2})
 template $1 $2 $3 $4
 leadingDigits [3489]
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text81 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 81
format (\d{3})(\d{2})(\d{4})
 template $1 $2 $3
 leadingDigits (?:12|57|99)0
format (\d{3})(\d{2})(\d{2})(\d{2})
 template $1 $2 $3 $4
 leadingDigits (?:12|57|99)0
format (\d{3})(\d{4})(\d{2})
 template $1 $2 $3
 leadingDigits (?:12|57|99)0
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text84 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 84
format (\d{3})(\d{3})(\d{3})
 template $1 $2 $3
 leadingDigits 1[26]|6
format (\d{2})(\d{2})(\d{3})(\d{3})
 template $1 $2 $3 $4
 leadingDigits 2[48]
format (\d{4})(\d{3})(\d{3})
 template $1 $2 $3
 leadingDigits 1
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text855 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 855
format (\d{2})(\d{2})(\d{2})(\d{2,3})
 template $1 $2 $3 $4
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text856 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 856
format (\d{3})(\d{3})(\d{4})
 template $1 $2 $3
format (\d{2})(\d{4})(\d{4})
 template $1 $2 $3
format (\d{2})(\d{8})
 template $1 $2
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text90 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 90
format (\d{3})(\d{3})(\d{4})
 template $1 $2 $3
 leadingDigits [2-4]|5(?:[02-9]|1[06])
format (\d{3})(\d{3})(\d{2})(\d{2})
 template $1 $2 $3 $4
 leadingDigits 512|[89]
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text91 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 91
format (\d{2})(\d{2})(\d{6})
 template $1 $2 $3
 leadingDigits 160[01]|6(?:[09]|2(?:[02-7]|8[0-35-9])|4[02-9]|5[02-689]|6[024-9]|7[0235-9]|8[124-9])|7(?:[0247]|3[025-9]|6(?:[02-9]|1[0-257-9])|8[0-79]|9(?:[06-9]|31))|8(?:0(?:[01589]|6[67]|7[02-9])|1[0-57-9]|2[235-9]|3[03-57-9]|[45]|6[02457-9]|7[1-69]|8(?:[0-25-9]|4[0147-9])|9(?:[02-9]|1[0-27-9]))|9|[67]1[013-9]|(?:63|75)[02-46-9]|6(?:29|35)[0-46-9]|(?:6(?:[2-4]1|5[17]|6[13]|7[14]|80)|7(?:12|88))[0189]|(?:612|7(?:3[134]|5[15])|8(?:16|2[014]|3[126]|6[136]|7[078]|83))[017-9]
format (\d{2})(\d{2})(\d{2})(\d{2})(\d{2})
 template $1 $2 $3 $4 $5
 leadingDigits 160[01]|6(?:[09]|2(?:[02-7]|8[0-35-9])|4[02-9]|5[02-689]|6[024-9]|7[0235-9]|8[124-9])|7(?:[0247]|3[025-9]|6(?:[02-9]|1[0-257-9])|8[0-79]|9(?:[06-9]|31))|8(?:0(?:[01589]|6[67]|7[02-9])|1[0-57-9]|2[235-9]|3[03-57-9]|[45]|6[02457-9]|7[1-69]|8(?:[0-25-9]|4[0147-9])|9(?:[02-9]|1[0-27-9]))|9|[67]1[013-9]|(?:63|75)[02-46-9]|6(?:29|35)[0-46-9]|(?:6(?:[2-4]1|5[17]|6[13]|7[14]|80)|7(?:12|88))[0189]|(?:612|7(?:3[134]|5[15])|8(?:16|2[014]|3[126]|6[136]|7[078]|83))[017-9]
format (\d{2})(\d{4})(\d{4})
 template $1 $2 $3
 leadingDigits 79(?:[06-9]|31)|80(?:[01589]|6[67]|7[02-9])
format (\d{3})(\d{3})(\d{4})
 template $1 $2 $3
 leadingDigits 7(?:1[013-9]|[247]|3[025-9]|5[02-46-9]|6(?:[02-9]|1[0-257-9])|8[0-79])|8(?:1[0-57-9]|2[235-9]|3[03-57-9]|[45]|6[02457-9]|7[1-69]|8(?:[0-25-9]|4[0147-9])|9(?:[02-9]|1[0-27-9]))|7(?:12|88)[0189]|(?:7(?:3[134]|5[15])|8(?:16|2[014]|3[126]|6[136]|7[078]|83))[017-9]
format (\d{4})(\d{3})(\d{3})
 template $1 $2 $3
 leadingDigits 7(?:1(?:[013-9]|2[0189])|[247]|3[025-9]|5[02-46-9]|6(?:[02-9]|1[0-257-9]))|80(?:[01589]|6[67]|7[02-9])|7(?:3[134]|5[15])[017-9]
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text94 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 94
format (\d{2})(\d)(\d{6})
 template $1 $2 $3
 leadingDigits [1-689]
format (\d{3})(\d{6})
 template $1 $2
 leadingDigits [1-689]
format (\d{3})(\d{3})(\d{3})
 template $1 $2 $3
 leadingDigits 7
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text95 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 95
format (\d)(\d{4})(\d{5})
 template $1 $2 $3
 leadingDigits 92
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text971 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 971
format (\d{2})(\d{4})(\d{3})
 template $1 $2 $3
 leadingDigits 5
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text972 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 972
format (\d)(\d{3})(\d{2})(\d{2})
 template $1 $2 $3 $4
 leadingDigits [2-489]
'
]

{ #category : 'generated data' }
PhoneAlternateFormatData >> text995 [
	"PhoneDataGenerator writes this method."

	^ 'countryCode 995
format (\d{3})(\d{2})(\d{2})(\d{2})
 template $1 $2 $3 $4
 leadingDigits 32
format (\d{2})(\d)(\d{2})(\d{2})(\d{2})
 template $1 $2 $3 $4 $5
 leadingDigits 32
format (\d{3})(\d{6})
 template $1 $2
 leadingDigits [348]
format (\d{3})(\d{3})(\d{3})
 template $1 $2 $3
 leadingDigits [348]
format (\d{2})(\d{2})(\d{3})(\d{2})
 template $1 $2 $3 $4
 leadingDigits 32
format (\d{5})(\d{2})(\d{2})
 template $1 $2 $3
 leadingDigits 32
'
]
