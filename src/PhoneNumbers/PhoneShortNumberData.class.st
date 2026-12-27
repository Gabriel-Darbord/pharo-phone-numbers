"
I hold the short numbers of each region, such as 112, with what they cost.

`PhoneDataGenerator` writes my methods from the file `ShortNumberMetadata.xml` of [libphonenumber](https://github.com/google/libphonenumber). `version` says from which release. This data is Copyright (C) The Libphonenumber Authors, under the [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0), and not under the licence of the code of this project.

```smalltalk
PhoneShortNumberData new textAt: 'FR'
```
"
Class {
	#name : 'PhoneShortNumberData',
	#superclass : 'PhoneData',
	#category : 'PhoneNumbers-Data',
	#package : 'PhoneNumbers',
	#tag : 'Data'
}

{ #category : 'updating' }
PhoneShortNumberData class >> updateWith: aGenerator [

	aGenerator generateShortNumbersInto: self
]

{ #category : 'generated data' }
PhoneShortNumberData class >> version [
	"PhoneDataGenerator writes this method."

	^ '9.0.46'
]

{ #category : 'generated data' }
PhoneShortNumberData >> keyList [
	"PhoneDataGenerator writes this method."

	^ 'AC AD AE AF AG AI AL AM AO AR AS AT AU AW AX AZ BA BB BD BE
BF BG BH BI BJ BL BM BN BO BQ BR BS BT BW BY BZ CA CC CD CF
CG CH CI CK CL CM CN CO CR CU CV CW CX CY CZ DE DJ DK DM DO
DZ EC EE EG EH ER ES ET FI FJ FK FM FO FR GA GB GD GE GF GG
GH GI GL GM GN GP GR GT GU GW GY HK HN HR HT HU ID IE IL IM
IN IQ IR IS IT JE JM JO JP KE KG KH KI KM KN KP KR KW KY KZ
LA LB LC LI LK LR LS LT LU LV LY MA MC MD ME MF MG MH MK ML
MM MN MO MP MQ MR MS MT MU MV MW MX MY MZ NA NC NE NF NG NI
NL NO NP NR NU NZ OM PA PE PF PG PH PK PL PM PR PS PT PW PY
QA RE RO RS RU RW SA SB SC SD SE SG SH SI SJ SK SL SM SN SO
SR SS ST SV SX SY SZ TC TD TG TH TJ TL TM TN TO TR TT TV TW
TZ UA UG US UY UZ VA VC VE VG VI VN VU WF WS XK YE YT ZA ZM
ZW '
]

{ #category : 'generated data' }
PhoneShortNumberData >> textAC [
	"PhoneDataGenerator writes this method."

	^ 'name Ascension Island
region AC
range general
 lengths 3
 pattern 9\d\d
range shortCode
 example 911
 pattern 9(?:11|99)
range tollFree
 example 911
 pattern 9(?:11|99)
range emergency
 example 911
 pattern 9(?:11|99)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textAD [
	"PhoneDataGenerator writes this method."

	^ 'name Andorra
region AD
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 110
 pattern 11[0268]
range tollFree
 example 110
 pattern 11[0268]
range emergency
 example 110
 pattern 11[0268]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textAE [
	"PhoneDataGenerator writes this method."

	^ 'name United Arab Emirates
region AE
range general
 lengths 3 4
 pattern [149]\d{2,3}
range shortCode
 example 112
 pattern 112|445[16]|99[7-9]
range tollFree
 lengths 3
 example 112
 pattern 112|99[7-9]
range emergency
 lengths 3
 example 112
 pattern 112|99[7-9]
range smsServices
 lengths 4
 example 4450
 pattern 445\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textAF [
	"PhoneDataGenerator writes this method."

	^ 'name Afghanistan
region AF
range general
 lengths 3 5
 pattern [14]\d\d(?:\d{2})?
range shortCode
 example 100
 pattern 1(?:0[02]|19)|40404
range tollFree
 lengths 3
 example 100
 pattern 1(?:0[02]|19)
range carrierSpecific
 lengths 5
 example 40400
 pattern 404\d\d
range emergency
 lengths 3
 example 100
 pattern 1(?:0[02]|19)
range smsServices
 lengths 5
 example 40400
 pattern 404\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textAG [
	"PhoneDataGenerator writes this method."

	^ 'name Antigua & Barbuda
region AG
range general
 lengths 3
 pattern [19]\d\d
range shortCode
 example 176
 pattern 176|9(?:11|88|99)
range tollFree
 example 911
 pattern 9(?:11|88|99)
range carrierSpecific
 example 176
 pattern 176
range emergency
 example 911
 pattern 9(?:11|99)
range smsServices
 example 176
 pattern 176
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textAI [
	"PhoneDataGenerator writes this method."

	^ 'name Anguilla
region AI
range general
 lengths 3
 pattern [19]\d\d
range shortCode
 example 176
 pattern 176|9(?:11|88)
range tollFree
 example 911
 pattern 9(?:11|88)
range carrierSpecific
 example 176
 pattern 176
range emergency
 example 911
 pattern 911
range smsServices
 example 176
 pattern 176
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textAL [
	"PhoneDataGenerator writes this method."

	^ 'name Albania
region AL
range general
 lengths 3 4 5 6
 pattern [15]\d{2,5}
range shortCode
 example 110
 pattern 1(?:1(?:6(?:000|1(?:06|11|23))|8\d\d)|65\d|89[12])|5\d{4}|1(?:[1349]\d|2[2-9])
range tollFree
 lengths 3 6
 example 112
 pattern 1(?:1(?:2|6[01]\d\d)|2[7-9]|3[15]|41)
range premiumRate
 lengths 5
 example 50000
 pattern 5\d{4}
range carrierSpecific
 lengths 3
 example 123
 pattern 123
range emergency
 lengths 3
 example 112
 pattern 1(?:12|2[7-9])
range smsServices
 lengths 3 5
 example 131
 pattern 131|5\d{4}
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textAM [
	"PhoneDataGenerator writes this method."

	^ 'name Armenia
region AM
range general
 lengths 3 4 5
 pattern [148]\d{2,4}
range shortCode
 example 100
 pattern (?:1|8[1-7])\d\d|40404
range tollFree
 lengths 3
 example 101
 pattern 10[1-3]
range carrierSpecific
 lengths 5
 example 40400
 pattern 404\d\d
range emergency
 lengths 3
 example 101
 pattern 10[1-3]
range smsServices
 lengths 5
 example 40400
 pattern 404\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textAO [
	"PhoneDataGenerator writes this method."

	^ 'name Angola
region AO
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 112
 pattern 11[235]
range tollFree
 example 112
 pattern 11[235]
range emergency
 example 112
 pattern 11[235]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textAR [
	"PhoneDataGenerator writes this method."

	^ 'name Argentina
region AR
range general
 lengths 2 3 4 5
 pattern [01389]\d{1,4}
range shortCode
 example 19
 pattern 000|1(?:0[0-35-7]|1[02-5]|2[015]|3[47]|4[478]|9)|3372|89338|911
range tollFree
 lengths 2 3
 example 19
 pattern 000|1(?:0[0-35-7]|1[0245]|2[015]|3[47]|4[478]|9)|911
range carrierSpecific
 lengths 5
 example 89300
 pattern 893\d\d
range emergency
 lengths 3
 example 100
 pattern 10[017]|911
range smsServices
 lengths 4 5
 example 3370
 pattern (?:337|893\d)\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textAS [
	"PhoneDataGenerator writes this method."

	^ 'name American Samoa
region AS
range general
 lengths 3 5
 pattern [49]\d\d(?:\d{2})?
range shortCode
 example 911
 pattern 40404|9(?:11|88)
range tollFree
 lengths 3
 example 911
 pattern 9(?:11|88)
range emergency
 lengths 3
 example 911
 pattern 911
range smsServices
 lengths 5
 example 40400
 pattern 404\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textAT [
	"PhoneDataGenerator writes this method."

	^ 'name Austria
region AT
range general
 lengths 3 4 5 6
 pattern [1268]\d{2,5}
range shortCode
 example 112
 pattern 1(?:1(?:2|6(?:00[06]|1(?:17|23)))|2[0238]|3[03]|4(?:[0-247]|5[05]|84))|(?:2(?:066|20)|61|8108[1-3])0
range tollFree
 lengths 3 4 6
 example 112
 pattern 1(?:12|2[0238]|3[03]|4[0-247])|1(?:16\d\d|4[58])\d
range carrierSpecific
 example 610
 pattern 220\d|610|(?:206|810\d)\d\d
range emergency
 lengths 3
 example 112
 pattern 1(?:[12]2|33|44)
range smsServices
 lengths 5
 example 20600
 pattern 206\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textAU [
	"PhoneDataGenerator writes this method."

	^ 'name Australia
region AU
range general
 lengths 3 4 5 6 7 8
 pattern [0-27]\d{2,7}
range shortCode
 example 000
 pattern 000|1(?:06|1(?:00|2|9[46])|2(?:014[1-3]|[23]\d|(?:4|5\d)\d{2,3}|68[689]|72(?:20|3\d\d)|8(?:[013-9]\d|2))|555|9\d{4,6})|225|7(?:33|67)
range tollFree
 lengths 3 4 7
 example 000
 pattern 000|1(?:06|12|258885|55\d)|733
range standardRate
 lengths 3 4 6
 example 225
 pattern 1(?:1[09]\d|24733)|225|767
range premiumRate
 lengths 4 5 6 7 8
 example 1234
 pattern 1(?:2(?:34|456)|9\d{4,6})
range carrierSpecific
 lengths 4 7
 example 1550
 pattern 1(?:258885|55\d)
range emergency
 lengths 3
 example 000
 pattern 000|1(?:06|12)
range smsServices
 lengths 6 7 8
 example 190000
 pattern 19\d{4,6}
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textAW [
	"PhoneDataGenerator writes this method."

	^ 'name Aruba
region AW
range general
 lengths 3
 pattern [19]\d\d
range shortCode
 example 100
 pattern 1(?:00|18|76)|91[13]
range tollFree
 example 100
 pattern 100|911
range carrierSpecific
 example 176
 pattern 176
range emergency
 example 100
 pattern 100|911
range smsServices
 example 176
 pattern 176
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textAX [
	"PhoneDataGenerator writes this method."

	^ 'name Åland Islands
region AX
range general
 lengths 3 5
 pattern [17]\d\d(?:\d{2})?
range shortCode
 example 112
 pattern 112|75[12]\d\d
range tollFree
 lengths 3
 example 112
 pattern 112
range emergency
 lengths 3
 example 112
 pattern 112
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textAZ [
	"PhoneDataGenerator writes this method."

	^ 'name Azerbaijan
region AZ
range general
 lengths 3 4
 pattern [148]\d{2,3}
range shortCode
 example 101
 pattern 1(?:0[1-3]|12)|(?:404|880)0
range tollFree
 lengths 3
 example 101
 pattern 1(?:0[1-3]|12)
range carrierSpecific
 lengths 4
 example 4040
 pattern (?:404|880)\d
range emergency
 lengths 3
 example 101
 pattern 1(?:0[1-3]|12)
range smsServices
 lengths 4
 example 4040
 pattern (?:404|880)\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textBA [
	"PhoneDataGenerator writes this method."

	^ 'name Bosnia & Herzegovina
region BA
range general
 lengths 3 4 5 6
 pattern 1\d{2,5}
range shortCode
 example 122
 pattern 1(?:16(?:00[06]|1(?:1[17]|23))|2(?:0[0-7]|[2-5]|6[0-26])|(?:[3-5]|7\d)\d\d)|1(?:18|2[78])\d\d?
range tollFree
 lengths 3 6
 example 122
 pattern 1(?:16\d{3}|2[2-4])
range emergency
 lengths 3
 example 122
 pattern 12[2-4]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textBB [
	"PhoneDataGenerator writes this method."

	^ 'name Barbados
region BB
range general
 lengths 3
 pattern [2-689]\d\d
range shortCode
 example 211
 pattern 988|[2-689]11
range tollFree
 example 211
 pattern 988|[2359]11
range carrierSpecific
 example 411
 pattern [468]11
range emergency
 example 211
 pattern [2359]11
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textBD [
	"PhoneDataGenerator writes this method."

	^ 'name Bangladesh
region BD
range general
 lengths 3 4 5
 pattern [1579]\d{2,4}
range shortCode
 example 100
 pattern 1(?:0(?:[0-369]|5[1-4]|7[0-4]|8[0-29])|1[16-9]|2(?:[134]|2[0-5])|3(?:1\d?|6[3-6])|5[2-9])|5012|786|9594|[19]99|1(?:0(?:50|6\d)|33|4(?:0|1\d))\d
range tollFree
 lengths 3
 example 100
 pattern 10[0-26]|[19]99
range carrierSpecific
 lengths 3 4
 example 111
 pattern 1(?:11|2[13])|(?:501|959)\d|786
range emergency
 lengths 3
 example 100
 pattern 10[0-2]|[19]99
range smsServices
 lengths 4
 example 9590
 pattern 959\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textBE [
	"PhoneDataGenerator writes this method."

	^ 'name Belgium
region BE
range general
 lengths 3 4 6
 pattern [1-9]\d\d(?:\d(?:\d{2})?)?
range shortCode
 example 100
 pattern 1(?:0[0-8]|16117|2(?:12|3[0-24])|313|414|5(?:1[05]|5[15]|66|95)|6(?:1[167]|36|6[16])|7(?:[07][017]|1[27-9]|22|33|65)|81[39])|[2-9]\d{3}|11[02679]|1(?:1600|45)0|1(?:[2-4]9|78)9|1[2-4]0[47]
range tollFree
 example 100
 pattern 1(?:0[0-35-8]|1[0269]|7(?:12|77)|813)|(?:116|8)\d{3}
range premiumRate
 lengths 4
 example 1204
 pattern 1(?:2[03]|40)4|(?:1(?:[24]1|3[01])|[2-79]\d\d)\d
range emergency
 lengths 3
 example 100
 pattern 1(?:0[01]|12)
range smsServices
 lengths 4
 example 2000
 pattern [2-9]\d{3}
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textBF [
	"PhoneDataGenerator writes this method."

	^ 'name Burkina Faso
region BF
range general
 lengths 2
 pattern 1\d
range shortCode
 example 17
 pattern 1[78]
range tollFree
 example 17
 pattern 1[78]
range emergency
 example 17
 pattern 1[78]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textBG [
	"PhoneDataGenerator writes this method."

	^ 'name Bulgaria
region BG
range general
 lengths 3 6
 pattern 1\d\d(?:\d{3})?
range shortCode
 example 112
 pattern 1(?:1(?:2|6(?:000|111))|50|6[06])
range tollFree
 example 112
 pattern 1(?:1(?:2|6\d{3})|50|6[06])
range emergency
 lengths 3
 example 112
 pattern 1(?:12|50|6[06])
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textBH [
	"PhoneDataGenerator writes this method."

	^ 'name Bahrain
region BH
range general
 lengths 3 5
 pattern [0189]\d\d(?:\d{2})?
range shortCode
 example 100
 pattern 1(?:[02]\d|12|4[01]|51|8[18]|9[169])|99[02489]|(?:0[167]|8[158]|9[148])\d{3}
range tollFree
 example 199
 pattern (?:0[167]|81)\d{3}|[19]99
range premiumRate
 lengths 5
 example 91000
 pattern 9[148]\d{3}
range carrierSpecific
 lengths 5
 example 06000
 pattern 0[67]\d{3}|88000|98555
range emergency
 lengths 3
 example 199
 pattern [19]99
range smsServices
 lengths 5
 example 88000
 pattern 88000|98555
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textBI [
	"PhoneDataGenerator writes this method."

	^ 'name Burundi
region BI
range general
 lengths 3 4
 pattern [16-9]\d{2,3}
range shortCode
 example 110
 pattern 1(?:1\d|5[2-9]|6[0-256])|611|7(?:10|77|979)|8[28]8|900
range tollFree
 lengths 3
 example 112
 pattern 11[237]|611
range carrierSpecific
 lengths 3
 example 611
 pattern 611|7(?:10|77)|888|900
range emergency
 lengths 3
 example 112
 pattern 11[237]
range smsServices
 lengths 3
 example 710
 pattern (?:71|90)0
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textBJ [
	"PhoneDataGenerator writes this method."

	^ 'name Benin
region BJ
range general
 lengths 3 4
 pattern [17]\d{2,3}
range shortCode
 example 105
 pattern 1(?:05|1[24-8]|2[02-5]|3[126-8]|5[05]|6[06]|89)|7[0-5]\d\d
range tollFree
 example 112
 pattern 1(?:1[246-8]|3[68]|6[06])|7[3-5]\d\d
range carrierSpecific
 lengths 3
 example 120
 pattern 12[02-5]
range emergency
 lengths 3
 example 112
 pattern 11[246-8]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textBL [
	"PhoneDataGenerator writes this method."

	^ 'name St. Barthélemy
region BL
range general
 lengths 2 4 6
 pattern [13]\d(?:\d\d(?:\d{2})?)?
range shortCode
 example 18
 pattern 18|3(?:00[0-79]|1[0-689]\d)|(?:118[02-9]|3[2469])\d\d
range tollFree
 lengths 2 4
 example 18
 pattern 18|3(?:00|1[0-689])\d
range premiumRate
 lengths 4
 example 3200
 pattern 3[2469]\d\d
range emergency
 lengths 2
 example 18
 pattern 18
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textBM [
	"PhoneDataGenerator writes this method."

	^ 'name Bermuda
region BM
range general
 lengths 3
 pattern [19]\d\d
range shortCode
 example 176
 pattern 176|9(?:11|88)
range tollFree
 example 911
 pattern 9(?:11|88)
range carrierSpecific
 example 176
 pattern 176
range emergency
 example 911
 pattern 911
range smsServices
 example 176
 pattern 176
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textBN [
	"PhoneDataGenerator writes this method."

	^ 'name Brunei
region BN
range general
 lengths 3
 pattern 9\d\d
range shortCode
 example 991
 pattern 99[135]
range tollFree
 example 991
 pattern 99[135]
range emergency
 example 991
 pattern 99[135]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textBO [
	"PhoneDataGenerator writes this method."

	^ 'name Bolivia
region BO
range general
 lengths 3 5
 pattern [14]\d\d(?:\d{2})?
range shortCode
 example 110
 pattern 11[089]|40404
range tollFree
 lengths 3
 example 110
 pattern 11[089]
range emergency
 lengths 3
 example 110
 pattern 11[089]
range smsServices
 lengths 5
 example 40400
 pattern 404\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textBQ [
	"PhoneDataGenerator writes this method."

	^ 'name Caribbean Netherlands
region BQ
range general
 lengths 3
 pattern [19]\d\d
range shortCode
 example 112
 pattern 1(?:12|76)|911
range tollFree
 example 112
 pattern 112|911
range carrierSpecific
 example 176
 pattern 176
range emergency
 example 112
 pattern 112|911
range smsServices
 example 176
 pattern 176
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textBR [
	"PhoneDataGenerator writes this method."

	^ 'name Brazil
region BR
range general
 lengths 3 4 5 6
 pattern [1-69]\d{2,5}
range shortCode
 example 100
 pattern 1(?:0(?:[02]|3(?:1[2-579]|2[13-9]|3[124-9]|4[1-3578]|5[1-468]|6[139]|8[149]|9[168])|5[0-35-9]|6(?:0|1[0-35-8]?|2[0145]|3[0137]?|4[37-9]?|5[0-35]|6[016]?|7[137]?|8[5-8]|9[1359]))|1[25-8]|2[357-9]|3[024-68]|4[12568]|5\d|6[0-8]|8[015]|9[0-47-9])|2(?:7(?:330|878)|85959?)|(?:32|91)1|4(?:0404?|57|828)|55555|6(?:0\d{4}|10000)|(?:133|411)[12]
range tollFree
 lengths 3 4
 example 100
 pattern 1(?:00|12|28|8[015]|9[0-47-9])|4(?:57|82\d)|911
range standardRate
 lengths 3 5
 example 102
 pattern 102|273\d\d|321
range carrierSpecific
 lengths 3 4 5
 example 151
 pattern 151|(?:278|555)\d\d|4(?:04\d\d?|11\d|57)
range emergency
 lengths 3
 example 112
 pattern 1(?:12|28|9[023])|911
range smsServices
 example 321
 pattern 285\d{2,3}|321|40404|(?:27[38]\d|482)\d|6(?:0\d|10)\d{3}
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textBS [
	"PhoneDataGenerator writes this method."

	^ 'name Bahamas
region BS
range general
 lengths 3
 pattern 9\d\d
range shortCode
 example 911
 pattern 9(?:1[19]|88)
range tollFree
 example 911
 pattern 9(?:1[19]|88)
range emergency
 example 911
 pattern 91[19]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textBT [
	"PhoneDataGenerator writes this method."

	^ 'name Bhutan
region BT
range general
 lengths 3 5
 pattern [14]\d\d(?:\d{2})?
range shortCode
 example 110
 pattern 11[0-6]|40404
range tollFree
 lengths 3
 example 110
 pattern 11[023]
range emergency
 lengths 3
 example 110
 pattern 11[023]
range smsServices
 lengths 5
 example 40400
 pattern 404\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textBW [
	"PhoneDataGenerator writes this method."

	^ 'name Botswana
region BW
range general
 lengths 3 4 5
 pattern [19]\d{2,4}
range shortCode
 example 100
 pattern 1(?:(?:[02]|[6-9]\d\d)\d|1[0-2469]|3123)|9(?:1[0-4]|2[02-69]|9\d)|1[0-28]\d\d
range tollFree
 lengths 3
 example 110
 pattern 11[0-246]|9(?:1[0-4]|2[02-69]|9[06-9])
range carrierSpecific
 example 100
 pattern 1(?:[0-2]|31)\d\d|9(?:1[02-4]|2[02-69]|9[0-3])|1(?:[02]\d|1[49])
range emergency
 lengths 3
 example 111
 pattern 11[12]|9(?:11|9[7-9])
range smsServices
 lengths 5
 example 13100
 pattern 131\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textBY [
	"PhoneDataGenerator writes this method."

	^ 'name Belarus
region BY
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 101
 pattern 1(?:0[1-79]|1[246]|35|5[1-35]|6[89]|7[5-7]|8[58]|9[1-7])
range tollFree
 example 101
 pattern 1(?:0[1-3]|12)
range emergency
 example 101
 pattern 1(?:0[1-3]|12)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textBZ [
	"PhoneDataGenerator writes this method."

	^ 'name Belize
region BZ
range general
 lengths 2 3
 pattern 9\d\d?
range shortCode
 example 90
 pattern 9(?:0|11|22|66|77|9[09])
range tollFree
 example 90
 pattern 9(?:0|11|22|66|77|9[09])
range emergency
 example 90
 pattern 9(?:0|11|90)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textCA [
	"PhoneDataGenerator writes this method."

	^ 'name Canada
region CA
range general
 lengths 3 5 6
 pattern [1-9]\d\d(?:\d{2,3})?
range shortCode
 example 112
 pattern [1-35-9]\d{4,5}|112|[2-8]11|9(?:11|88)
range tollFree
 lengths 3
 example 112
 pattern 112|988|[29]11
range carrierSpecific
 lengths 3
 example 211
 pattern [235-7]11
range emergency
 lengths 3
 example 112
 pattern 112|911
range smsServices
 lengths 5 6
 example 10000
 pattern [1-35-9]\d{4,5}
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textCC [
	"PhoneDataGenerator writes this method."

	^ 'name Cocos (Keeling) Islands
region CC
range general
 lengths 3
 pattern [01]\d\d
range shortCode
 example 000
 pattern 000|112
range tollFree
 example 000
 pattern 000|112
range emergency
 example 000
 pattern 000|112
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textCD [
	"PhoneDataGenerator writes this method."

	^ 'name Congo - Kinshasa
region CD
range general
 lengths 3 5
 pattern [14]\d\d(?:\d{2})?
range shortCode
 example 113
 pattern 1(?:1[348]|23|77|88)|40404
range tollFree
 lengths 3
 example 113
 pattern 1(?:1[348]|77|88)
range carrierSpecific
 lengths 5
 example 40400
 pattern 404\d\d
range emergency
 lengths 3
 example 113
 pattern 1(?:1[348]|77|88)
range smsServices
 lengths 5
 example 40400
 pattern 404\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textCF [
	"PhoneDataGenerator writes this method."

	^ 'name Central African Republic
region CF
range general
 lengths 3 4
 pattern 1\d{2,3}
range shortCode
 example 114
 pattern 1(?:1[478]|220)
range tollFree
 example 117
 pattern 1(?:1[78]|22\d)
range emergency
 example 117
 pattern 1(?:1[78]|220)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textCG [
	"PhoneDataGenerator writes this method."

	^ 'name Congo - Brazzaville
region CG
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 111
 pattern 11[126-8]
range tollFree
 example 111
 pattern 11[178]
range emergency
 example 117
 pattern 11[78]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textCH [
	"PhoneDataGenerator writes this method."

	^ 'name Switzerland
region CH
range general
 lengths 3 4 5 6
 pattern [1-9]\d{2,5}
range shortCode
 example 112
 pattern 1(?:0[78]\d\d|1(?:[278]|45|6(?:000|111))|4(?:[02-57]|1[0145])|6(?:00|[1-46])|8(?:02|1[189]|[25]0|7|8[08]|99))|[2-9]\d{2,4}
range tollFree
 lengths 3 4 6
 example 112
 pattern 1(?:1(?:[278]|6\d{3})|4[247])|5200
range standardRate
 lengths 3 4
 example 140
 pattern 1(?:4[035]|6[1-46])|1(?:41|60)\d
range premiumRate
 lengths 3 4 5
 example 543
 pattern 1(?:14|8[0-2589])\d|543|83111
range carrierSpecific
 lengths 3 4
 example 535
 pattern 5(?:200|35)
range emergency
 lengths 3
 example 112
 pattern 1(?:1[278]|44)
range smsServices
 lengths 3 4 5
 example 200
 pattern [2-9]\d{2,4}
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textCI [
	"PhoneDataGenerator writes this method."

	^ 'name Côte d’Ivoire
region CI
range general
 lengths 3 4
 pattern [14]\d{2,3}
range shortCode
 example 110
 pattern 1(?:1[01]|[78]0)|4443
range tollFree
 lengths 3
 example 110
 pattern 1(?:1[01]|[78]0)
range carrierSpecific
 lengths 4
 example 4440
 pattern 444\d
range emergency
 lengths 3
 example 110
 pattern 1(?:1[01]|[78]0)
range smsServices
 lengths 4
 example 4440
 pattern 444\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textCK [
	"PhoneDataGenerator writes this method."

	^ 'name Cook Islands
region CK
range general
 lengths 3
 pattern 9\d\d
range shortCode
 example 996
 pattern 99[689]
range tollFree
 example 996
 pattern 99[689]
range emergency
 example 996
 pattern 99[689]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textCL [
	"PhoneDataGenerator writes this method."

	^ 'name Chile
region CL
range general
 lengths 3 4 5
 pattern [1-9]\d{2,4}
range shortCode
 example 100
 pattern 1(?:00|21[13]|3(?:13|[348]0|5[01])|4(?:0[02-6]|17|[379])|818|919)|2(?:0(?:01|122)|22[47]|323|777|882)|3(?:0(?:51|99)|132|3(?:29|[37]7)|665)|43656|5(?:(?:00|415)4|5(?:66|77)|995)|6(?:131|222|366|699)|7878|8(?:011|11[28]|482|889)|9(?:01|1)1|13\d|4(?:[13]42|243|4(?:02|15|77)|554)|(?:1(?:[05]6|98)|339|6(?:07|[35])0|9(?:[12]0|33))0
range tollFree
 lengths 3 4
 example 131
 pattern 1(?:213|3[1-3])|434\d|911
range standardRate
 lengths 4
 example 2000
 pattern (?:200|333)\d
range premiumRate
 lengths 4 5
 example 1060
 pattern 1(?:211|3(?:13|[348]0|5[01]))|(?:1(?:[05]6|[48]1|9[18])|2(?:01\d|[23]2|77|88)|3(?:0[59]|13|3[279]|66)|4(?:[12]4|36\d|4[017]|55)|5(?:00|41\d|5[67]|99)|6(?:07\d|13|22|3[06]|50|69)|787|8(?:[01]1|[48]8)|9(?:01|[12]0|33))\d
range emergency
 lengths 3
 example 131
 pattern 13[1-3]|911
range smsServices
 lengths 4 5
 example 1060
 pattern 13(?:13|[348]0|5[01])|(?:1(?:[05]6|[28]1|4[01]|9[18])|2(?:0(?:0|1\d)|[23]2|77|88)|3(?:0[59]|13|3[2379]|66)|436\d|5(?:00|41\d|5[67]|99)|6(?:07\d|13|22|3[06]|50|69)|787|8(?:[01]1|[48]8)|9(?:01|[12]0|33))\d|4(?:[1-3]4|4[017]|55)\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textCM [
	"PhoneDataGenerator writes this method."

	^ 'name Cameroon
region CM
range general
 lengths 2 3 4
 pattern [18]\d{1,3}
range shortCode
 example 13
 pattern 1(?:1[37]|[37])|8711
range tollFree
 lengths 2 3
 example 13
 pattern 1(?:1[37]|[37])
range carrierSpecific
 lengths 4
 example 8710
 pattern 871\d
range emergency
 lengths 2 3
 example 13
 pattern 1(?:1[37]|[37])
range smsServices
 lengths 4
 example 8710
 pattern 871\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textCN [
	"PhoneDataGenerator writes this method."

	^ 'name China
region CN
range general
 lengths 3 4 5 6 8 11 12
 pattern [19]\d\d(?:\d(?:\d(?:\d(?:\d\d(?:\d{3,4})?)?)?)?)?
range shortCode
 example 100
 pattern 1(?:(?:0(?:[0-2]\d|6(?:(?:[268]\d|[39](?:[0-49]|[5-8]\d{4}))\d\d|5)|8)|2[13]\d)\d|1[0249]|6[08])|9[56]\d{3,4}|1(?:0(?:0|690\d{6})|2[023])
range tollFree
 lengths 3 5
 example 110
 pattern 1(?:1[09]|2(?:[02]|1\d\d|395))
range standardRate
 example 100
 pattern 1(?:0(?:(?:[0-2]\d|8)\d|6[3589]\d(?:\d{3}(?:\d{3,4})?)?)|1[24]|23(?:[0-8]\d|9[0-46-9])?|6[08])|9[56]\d{3,4}|100
range premiumRate
 lengths 8
 example 10620000
 pattern 106[26]\d{4}
range emergency
 lengths 3
 example 110
 pattern 1(?:1[09]|20)
range smsServices
 lengths 5 8 11 12
 example 10600
 pattern 1(?:06\d\d(?:\d{3}(?:\d{3,4})?)?|2110)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textCO [
	"PhoneDataGenerator writes this method."

	^ 'name Colombia
region CO
range general
 lengths 3 5 6
 pattern [1-589]\d\d(?:\d{2,3})?
range shortCode
 example 106
 pattern 1(?:06|1[2-9]|2[35-7]|3[27]|4[467]|5[36]|6[4-7]|95)|(?:29002|39003)9|40404|5930\d\d|89\d{4}|[23589][57]\d{3}
range tollFree
 lengths 3
 example 112
 pattern 1(?:1[29]|23|32|56)
range carrierSpecific
 lengths 5 6
 example 40400
 pattern 404\d\d|8(?:[57]|9\d)\d{3}
range emergency
 lengths 3
 example 112
 pattern 1(?:1[29]|23|32|56)
range smsServices
 lengths 5 6
 example 40400
 pattern 404\d\d|8(?:[57]|9\d)\d{3}
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textCR [
	"PhoneDataGenerator writes this method."

	^ 'name Costa Rica
region CR
range general
 lengths 3 4
 pattern [149]\d{2,3}
range shortCode
 example 112
 pattern 1(?:0(?:0[0-2]|1[015]|2[0-46-8]|4[08])|1(?:0[015]|1[135-9]|2[125]?|3[2-4]|4[6-9]|55|6[1569]|7[67]|8[07]|9[0-49])|2(?:00|1[235]|2[12]|34)|3(?:11|2[12]|33)|4(?:1[14-6]|21)|5(?:[02]0|15|5[05]|99)|6(?:00|93)|7(?:00|1[79]|2[02]|34|67|89)|818)|4(?:004|141)|911
range tollFree
 example 112
 pattern 1(?:02|1)2|911
range emergency
 example 112
 pattern 1(?:02|1)2|911
range smsServices
 lengths 4
 example 4000
 pattern 4(?:00|14)\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textCU [
	"PhoneDataGenerator writes this method."

	^ 'name Cuba
region CU
range general
 lengths 3 6 7
 pattern [12]\d\d(?:\d{3,4})?
range shortCode
 example 104
 pattern 1(?:0[4-7]|1(?:6111|8)|40)|2045252
range tollFree
 example 104
 pattern 10[4-7]|(?:116|204\d)\d{3}
range emergency
 lengths 3
 example 104
 pattern 10[4-6]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textCV [
	"PhoneDataGenerator writes this method."

	^ 'name Cape Verde
region CV
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 130
 pattern 13[0-2]
range tollFree
 example 130
 pattern 13[0-2]
range emergency
 example 130
 pattern 13[0-2]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textCW [
	"PhoneDataGenerator writes this method."

	^ 'name Curaçao
region CW
range general
 lengths 3
 pattern [19]\d\d
range shortCode
 example 112
 pattern 1(?:12|76)|911
range tollFree
 example 112
 pattern 112|911
range carrierSpecific
 example 176
 pattern 176
range emergency
 example 112
 pattern 112|911
range smsServices
 example 176
 pattern 176
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textCX [
	"PhoneDataGenerator writes this method."

	^ 'name Christmas Island
region CX
range general
 lengths 3
 pattern [01]\d\d
range shortCode
 example 000
 pattern 000|112
range tollFree
 example 000
 pattern 000|112
range emergency
 example 000
 pattern 000|112
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textCY [
	"PhoneDataGenerator writes this method."

	^ 'name Cyprus
region CY
range general
 lengths 3 6
 pattern 1\d\d(?:\d{3})?
range shortCode
 example 112
 pattern 1(?:1(?:2|6(?:000|111))|99)
range tollFree
 example 112
 pattern 1(?:1(?:2|6\d{3})|99)
range emergency
 lengths 3
 example 112
 pattern 1(?:12|99)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textCZ [
	"PhoneDataGenerator writes this method."

	^ 'name Czechia
region CZ
range general
 lengths 3 4 5 6
 pattern 1\d{2,5}
range shortCode
 example 112
 pattern 1(?:1(?:2|8\d)|(?:2|3\d)\d{2,3}|5\d|99)|1(?:16|4)\d{3}
range tollFree
 lengths 3 6
 example 112
 pattern 1(?:1(?:2|6(?:00[06]|1(?:11|23)))|5\d)
range emergency
 lengths 3
 example 112
 pattern 1(?:12|5\d)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textDE [
	"PhoneDataGenerator writes this method."

	^ 'name Germany
region DE
range general
 lengths 3 4 5 6
 pattern [1-46-8]\d{2,5}
range shortCode
 example 110
 pattern 11(?:[025]|6(?:00[06]|1(?:1[167]|23))|800\d)|22(?:044|5(?:43|80)|7700|922)|33(?:11|3[34])|44844|600\d\d|7(?:0\d{3}|464)|80808|118\d\d
range tollFree
 lengths 3 6
 example 110
 pattern 11(?:[02]|6\d{3})
range carrierSpecific
 lengths 4 5 6
 example 3310
 pattern (?:33[13]|746)\d|(?:22(?:[059]|7\d)|(?:44|80)8|600|70\d)\d\d
range emergency
 lengths 3
 example 110
 pattern 11[02]
range smsServices
 lengths 4 5 6
 example 3330
 pattern (?:333|746)\d|(?:22(?:[059]|7\d)|(?:44|80)8|600|70\d)\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textDJ [
	"PhoneDataGenerator writes this method."

	^ 'name Djibouti
region DJ
range general
 lengths 2
 pattern 1\d
range shortCode
 example 17
 pattern 1[78]
range tollFree
 example 17
 pattern 1[78]
range emergency
 example 17
 pattern 1[78]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textDK [
	"PhoneDataGenerator writes this method."

	^ 'name Denmark
region DK
range general
 lengths 3 4 5 6
 pattern 1\d{2,5}
range shortCode
 example 112
 pattern 1(?:1(?:[248]|6(?:00[06]|111))|619[0-2]|8(?:01|1[0238]|28|30|5[13]|8[18]))
range tollFree
 lengths 3 6
 example 112
 pattern 11(?:[24]|6\d{3})
range emergency
 lengths 3
 example 112
 pattern 11[24]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textDM [
	"PhoneDataGenerator writes this method."

	^ 'name Dominica
region DM
range general
 lengths 3
 pattern [39]\d\d
range shortCode
 example 333
 pattern 333|9(?:11|88|99)
range tollFree
 example 333
 pattern 333|9(?:11|88|99)
range emergency
 example 333
 pattern 333|9(?:11|99)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textDO [
	"PhoneDataGenerator writes this method."

	^ 'name Dominican Republic
region DO
range general
 lengths 3
 pattern [19]\d\d
range shortCode
 example 112
 pattern 112|9(?:11|88)
range tollFree
 example 112
 pattern 112|9(?:11|88)
range emergency
 example 112
 pattern 112|911
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textDZ [
	"PhoneDataGenerator writes this method."

	^ 'name Algeria
region DZ
range general
 lengths 2 3 4
 pattern [17]\d{1,3}
range shortCode
 example 14
 pattern 1(?:055|12|[47]|548)|730
range tollFree
 example 14
 pattern 1(?:12|[47]|54\d)
range carrierSpecific
 lengths 3
 example 730
 pattern 730
range emergency
 lengths 2 3
 example 14
 pattern 1(?:12|[47])
range smsServices
 lengths 3
 example 730
 pattern 730
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textEC [
	"PhoneDataGenerator writes this method."

	^ 'name Ecuador
region EC
range general
 lengths 3
 pattern [19]\d\d
range shortCode
 example 101
 pattern 1(?:0[12]|12)|911
range tollFree
 example 101
 pattern 1(?:0[12]|12)|911
range emergency
 example 101
 pattern 1(?:0[12]|12)|911
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textEE [
	"PhoneDataGenerator writes this method."

	^ 'name Estonia
region EE
range general
 lengths 3 4 5 6
 pattern 1\d{2,5}
range shortCode
 example 110
 pattern 1(?:1(?:[02-579]|6(?:000|111)|8(?:[09]\d|[1-8]))|2[36-9]|3[7-9]|4[05-7]|5[6-8]|6[05]|7[3-6]|8[02-7]|9[3-9])|1(?:2[0-245]|3[0-6]|4[1-489]|5[0-59]|6[1-46-9]|7[0-27-9]|8[189]|9[0-2])\d\d?
range tollFree
 example 110
 pattern 1(?:1(?:[02]|6\d{3})|2(?:05|28)|3(?:014|3(?:21|5\d?)|660)|492|5(?:1[03]|410|501)|6(?:112|333|644)|7(?:012|127|89)|8(?:10|8[57])|9(?:0[134]|14))
range premiumRate
 lengths 3 4 5
 example 123
 pattern 1(?:18(?:00|[12458]\d?)|2(?:0(?:[02-46-8]\d?|1[0-36])|1(?:[0-4]\d?|6[06])|2(?:[0-4]\d?|5[25])|[367]|4(?:0[04]|[12]\d?|4[24]|54)|55[12457])|3(?:0(?:[02]\d?|1[13578]|3[356])|1[1347]|2[02-5]|3(?:[01347]\d?|2[023]|88)|4(?:[35]\d?|4[34])|5(?:3[134]|5[035])|666)|4(?:2(?:00|4\d?)|4(?:0[01358]|1[024]|50|7\d?)|900)|5(?:0[0-35]|1(?:[1267]\d?|5[0-7]|82)|2(?:[014-6]\d?|22)|330|4(?:[35]\d?|44)|5(?:00|[1-69]\d?)|9(?:[159]\d?|[38]0|77))|6(?:1(?:00|1[19]|[35-9]\d?)|2(?:2[26]|[68]\d?)|3(?:22|36|6[36])|5|6(?:[0-359]\d?|6[0-26])|7(?:00|55|7\d?|8[89])|9(?:00|1\d?|69))|7(?:0(?:[023]\d?|1[0578])|1(?:00|2[034]|[4-9]\d?)|2(?:[07]\d?|20|44)|7(?:[0-57]\d?|9[79])|8(?:0[08]|2\d?|8[0178])|9(?:00|97))|8(?:1[127]|8[1268]|9[269])|9(?:0(?:[02]\d?|69|9[0269])|1[1-3689]|21))
range emergency
 lengths 3
 example 110
 pattern 11[02]
range smsServices
 lengths 3 4 5
 example 126
 pattern 1(?:18[1258]|2(?:0(?:1[036]|[46]\d?)|166|21|4(?:0[04]|1\d?|5[47])|[67])|3(?:0(?:1[13-578]|2\d?|3[56])|1[15]|2[045]|3(?:[13]\d?|2[13])|43|5(?:00|3[34]|53))|44(?:0[0135]|14|50|7\d?)|5(?:05|1(?:[12]\d?|5[1246]|8[12])|2(?:[01]\d?|22)|3(?:00|3[03])|4(?:15|5\d?)|500|9(?:5\d?|77|80))|6(?:1[35-8]|226|3(?:22|3[36]|66)|644|7(?:00|7\d?|89)|9(?:00|69))|7(?:01[258]|1(?:00|[15]\d?)|2(?:44|7\d?)|8(?:00|87|9\d?))|8(?:1[128]|8[56]|9(?:[26]\d?|77))|90(?:2\d?|69|92))
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textEG [
	"PhoneDataGenerator writes this method."

	^ 'name Egypt
region EG
range general
 lengths 3 5
 pattern [13]\d\d(?:\d{2})?
range shortCode
 example 122
 pattern 1(?:2[23]|[679]\d{3}|80)|34400
range tollFree
 lengths 3
 example 122
 pattern 1(?:2[23]|80)
range carrierSpecific
 lengths 5
 example 34400
 pattern 344\d\d
range emergency
 lengths 3
 example 122
 pattern 1(?:2[23]|80)
range smsServices
 lengths 5
 example 34400
 pattern 344\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textEH [
	"PhoneDataGenerator writes this method."

	^ 'name Western Sahara
region EH
range general
 lengths 2 3
 pattern 1\d\d?
range shortCode
 example 15
 pattern 1(?:[59]|77)
range tollFree
 example 15
 pattern 1(?:[59]|77)
range emergency
 example 15
 pattern 1(?:[59]|77)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textER [
	"PhoneDataGenerator writes this method."

	^ 'name Eritrea
region ER
range general
 lengths 3 6
 pattern [12]\d\d(?:\d{3})?
range shortCode
 example 112
 pattern 1(?:1[2-6]|24422)|20(?:1(?:606|917)|2914)|(?:1277|2020)99
range tollFree
 example 112
 pattern 11[2-46]|(?:12[47]|20[12])\d{3}
range emergency
 example 112
 pattern 1(?:1[2-46]|24422)|20(?:1(?:606|917)|2914)|(?:1277|2020)99
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textES [
	"PhoneDataGenerator writes this method."

	^ 'name Spain
region ES
range general
 lengths 3 4 5 6
 pattern [0-379]\d{2,5}
range shortCode
 example 010
 pattern 0(?:1[0-267]|2[0148]|6[0-257]|8[058]|9[12])|1(?:0[03-57]\d{1,3}|1(?:2|6(?:000|111)|8\d\d)|2\d{1,4}|[3-9]\d\d)|(?:2[0-2]\d|3[357]|[79]9[57])\d{3}|1(?:3[34]|77)|2(?:[2357]\d|80)\d\d|90(?:5[124578]|7)|2(?:2\d\d?|373)
range tollFree
 lengths 3 4 6
 example 016
 pattern 0(?:16|20|6[57]|8[58])|1(?:006|12|[3-7]\d\d)|2373|(?:116|20\d)\d{3}
range standardRate
 lengths 3 6
 example 010
 pattern 0(?:1[0-27]|2[148]|6[0-2]|80|9[12])|21\d{4}
range premiumRate
 example 120
 pattern [12]2\d{1,4}|90(?:5\d|7)|(?:118|2(?:[357]\d|80)|3[357]\d)\d\d|[79]9[57]\d{3}
range carrierSpecific
 example 120
 pattern 1(?:3[34]|77)|[12]2\d{1,4}
range emergency
 lengths 3
 example 085
 pattern 08[58]|112
range smsServices
 lengths 5 6
 example 22000
 pattern (?:2[0-2]\d|3[357]|[79]9[57])\d{3}|2(?:[2357]\d|80)\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textET [
	"PhoneDataGenerator writes this method."

	^ 'name Ethiopia
region ET
range general
 lengths 2 3
 pattern 9\d\d?
range shortCode
 example 91
 pattern 9(?:07|11?|2|39?|45|9[17])
range tollFree
 example 91
 pattern 9(?:07|11?|2|39?|9[17])
range emergency
 example 91
 pattern 9(?:11?|2|39?|9[17])
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textFI [
	"PhoneDataGenerator writes this method."

	^ 'name Finland
region FI
range general
 lengths 3 5 6
 pattern [17]\d\d(?:\d{2,3})?
range shortCode
 example 112
 pattern 11(?:2|6(?:00[06]|1(?:1[17]|23)))|(?:1[2-8]\d|75[12])\d\d
range tollFree
 lengths 3 6
 example 112
 pattern 11(?:2|6\d{3})
range standardRate
 lengths 5
 example 12000
 pattern 1[2-8]\d{3}
range emergency
 lengths 3
 example 112
 pattern 112
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textFJ [
	"PhoneDataGenerator writes this method."

	^ 'name Fiji
region FJ
range general
 lengths 2 3 5
 pattern [0-579]\d(?:\d(?:\d{2})?)?
range shortCode
 example 22
 pattern 0(?:1[34]|8[1-4])|1(?:0[1-3]|[25]9)|2[289]|30|40404|91[137]|[45]4|75
range tollFree
 lengths 3
 example 911
 pattern 91[17]
range emergency
 lengths 3
 example 911
 pattern 91[17]
range smsServices
 lengths 5
 example 40400
 pattern 404\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textFK [
	"PhoneDataGenerator writes this method."

	^ 'name Falkland Islands (Islas Malvinas)
region FK
range general
 lengths 3
 pattern [19]\d\d
range shortCode
 example 100
 pattern 1\d\d|999
range tollFree
 example 999
 pattern 999
range emergency
 example 999
 pattern 999
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textFM [
	"PhoneDataGenerator writes this method."

	^ 'name Micronesia
region FM
range general
 lengths 3 6
 pattern [39]\d\d(?:\d{3})?
range shortCode
 example 911
 pattern (?:32022|91)1
range tollFree
 example 911
 pattern 320\d{3}|911
range emergency
 example 911
 pattern (?:32022|91)1
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textFO [
	"PhoneDataGenerator writes this method."

	^ 'name Faroe Islands
region FO
range general
 lengths 3 4
 pattern 1\d{2,3}
range shortCode
 example 112
 pattern 11[248]|1(?:4[124]|71|8[17-9]|9\d)\d
range tollFree
 example 112
 pattern 1(?:1[24]|81\d)
range emergency
 lengths 3
 example 112
 pattern 11[24]
range smsServices
 lengths 4
 example 1900
 pattern 19\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textFR [
	"PhoneDataGenerator writes this method."

	^ 'name France
region FR
range general
 lengths 2 3 4 5 6
 pattern [1-8]\d{1,5}
range shortCode
 example 15
 pattern 1(?:0\d\d|1(?:[02459]|6(?:00[06]|11[17])|8\d{3})|[578]|9[167])|2(?:0(?:00|2)0|24)|[3-8]\d{4}|3\d{3}|6(?:1[14]|34)|7(?:0[06]|22|40)
range tollFree
 example 15
 pattern 1(?:1[02459]|[578]|9[167])|224|(?:3370|74)0|(?:116\d|3[01])\d\d
range standardRate
 lengths 3 4
 example 611
 pattern 202\d|6(?:1[14]|34)|70[06]
range premiumRate
 lengths 4 5 6
 example 1000
 pattern (?:1(?:0|18\d)|366|[4-8]\d\d)\d\d|3[2-9]\d\d
range carrierSpecific
 lengths 3 4 5 6
 example 224
 pattern 118777|224|6(?:1[14]|34)|7(?:0[06]|22|40)|20(?:0\d|2)\d
range emergency
 lengths 2 3
 example 15
 pattern 1(?:12|[578])
range smsServices
 lengths 3 5
 example 114
 pattern 114|[3-8]\d{4}
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textGA [
	"PhoneDataGenerator writes this method."

	^ 'name Gabon
region GA
range general
 lengths 2 4
 pattern 1\d(?:\d{2})?
range shortCode
 example 18
 pattern 1(?:3\d\d|730|8)
range tollFree
 example 18
 pattern 18|1(?:3\d|73)\d
range emergency
 example 18
 pattern 1(?:3\d\d|730|8)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textGB [
	"PhoneDataGenerator writes this method."

	^ 'name United Kingdom
region GB
range general
 lengths 3 4 5 6
 pattern [1-46-9]\d{2,5}
range shortCode
 example 100
 pattern 1(?:0[015]|1(?:[129]|6(?:000|1(?:11|23))|8\d{3})|2(?:[1-3]|50)|33|4(?:1|7\d)|571|7(?:0\d|[56]0)|800\d|9[15])|2(?:0202|1300|2(?:02|11)|3(?:02|336|45)|4(?:25|8))|3[13]3|4(?:0[02]|35[01]|44[45]|5\d)|(?:[68]\d|7[089])\d{3}|15\d|2[02]2|650|789|9(?:01|99)
range tollFree
 example 105
 pattern 1(?:05|1(?:[29]|6\d{3})|7[56]\d|8000)|2(?:20\d|48)|4444|999
range carrierSpecific
 lengths 3 4 5
 example 202
 pattern 1(?:(?:25|7[56])\d|571)|2(?:02(?:\d{2})?|[13]3\d\d|48)|4444|901
range emergency
 lengths 3
 example 112
 pattern 112|999
range smsServices
 lengths 4 5
 example 1250
 pattern (?:125|2(?:020|13\d)|(?:7[089]|8[01])\d\d)\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textGD [
	"PhoneDataGenerator writes this method."

	^ 'name Grenada
region GD
range general
 lengths 3
 pattern [19]\d\d
range shortCode
 example 176
 pattern 176|9(?:11|88)
range tollFree
 example 911
 pattern 9(?:11|88)
range carrierSpecific
 example 176
 pattern 176
range emergency
 example 911
 pattern 911
range smsServices
 example 176
 pattern 176
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textGE [
	"PhoneDataGenerator writes this method."

	^ 'name Georgia
region GE
range general
 lengths 3 5
 pattern [014]\d\d(?:\d{2})?
range shortCode
 example 011
 pattern 0(?:11|33)|11[1-3]|40404|[01]22
range tollFree
 lengths 3
 example 011
 pattern 0(?:11|33)|11[1-3]|[01]22
range carrierSpecific
 lengths 5
 example 40400
 pattern 404\d\d
range emergency
 lengths 3
 example 011
 pattern 0(?:11|33)|11[1-3]|[01]22
range smsServices
 lengths 5
 example 40400
 pattern 404\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textGF [
	"PhoneDataGenerator writes this method."

	^ 'name French Guiana
region GF
range general
 lengths 2 4 6
 pattern [13]\d(?:\d\d(?:\d{2})?)?
range shortCode
 example 15
 pattern 1[578]|300[0-79]|(?:118[02-9]\d|3(?:0[1-9]|1[0-689]|[2469]\d))\d
range tollFree
 lengths 2 4
 example 15
 pattern 1[578]|3(?:0\d|1[0-689])\d
range premiumRate
 lengths 4
 example 3200
 pattern 3[2469]\d\d
range emergency
 lengths 2
 example 15
 pattern 1[578]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textGG [
	"PhoneDataGenerator writes this method."

	^ 'name Guernsey
region GG
range general
 lengths 3 4 5 6
 pattern [19]\d{2,5}
range shortCode
 example 100
 pattern 1(?:0[01]|1[12]|23|41|55|9[05])|999|1(?:1[68]\d\d|47|800)\d
range tollFree
 lengths 3
 example 112
 pattern 112|999
range emergency
 lengths 3
 example 112
 pattern 112|999
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textGH [
	"PhoneDataGenerator writes this method."

	^ 'name Ghana
region GH
range general
 lengths 3 4 5
 pattern [14589]\d{2,4}
range shortCode
 example 191
 pattern 19[1-3]|40404|(?:54|83)00|999
range tollFree
 lengths 3
 example 191
 pattern 19[1-3]|999
range carrierSpecific
 lengths 4 5
 example 5400
 pattern 404\d\d|(?:54|83)0\d
range emergency
 lengths 3
 example 191
 pattern 19[1-3]|999
range smsServices
 lengths 4 5
 example 5400
 pattern 404\d\d|(?:54|83)0\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textGI [
	"PhoneDataGenerator writes this method."

	^ 'name Gibraltar
region GI
range general
 lengths 3 4 5 6
 pattern [158]\d{2,5}
range shortCode
 example 100
 pattern 1(?:00|1(?:[25]|6(?:00[06]|1(?:1[17]|23))|8\d\d)|23|4(?:1|7[014])|5[015]|9[02-49])|555|8[0-79]\d\d|8(?:00|4[0-2]|8[0-589])
range tollFree
 lengths 3 4 6
 example 100
 pattern 1(?:00|1[25]|23|4(?:1|7\d)|5[15]|9[02-49])|555|(?:116\d|80)\d\d
range standardRate
 lengths 3 4
 example 150
 pattern 150|87\d\d
range premiumRate
 lengths 4
 example 8100
 pattern 8[1-69]\d\d
range carrierSpecific
 lengths 3 5
 example 100
 pattern 1(?:00|1(?:5|8\d\d)|23|51|9[2-4])|555|8(?:00|4[0-2]|8[0-589])
range emergency
 lengths 3
 example 112
 pattern 1(?:12|9[09])
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textGL [
	"PhoneDataGenerator writes this method."

	^ 'name Greenland
region GL
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 110
 pattern 1[1-8]\d
range tollFree
 example 112
 pattern 112
range emergency
 example 112
 pattern 112
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textGM [
	"PhoneDataGenerator writes this method."

	^ 'name Gambia
region GM
range general
 lengths 2 3
 pattern 1\d\d?
range shortCode
 example 16
 pattern 1(?:1[6-8]|[6-8])
range tollFree
 example 16
 pattern 1(?:1[6-8]|[6-8])
range emergency
 example 16
 pattern 1(?:1[6-8]|[6-8])
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textGN [
	"PhoneDataGenerator writes this method."

	^ 'name Guinea
region GN
range general
 lengths 3 5
 pattern [14]\d\d(?:\d{2})?
range shortCode
 example 120
 pattern 12\d|40404
range carrierSpecific
 lengths 5
 example 40400
 pattern 404\d\d
range smsServices
 lengths 5
 example 40400
 pattern 404\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textGP [
	"PhoneDataGenerator writes this method."

	^ 'name Guadeloupe
region GP
range general
 lengths 2 4 6
 pattern [13]\d(?:\d\d(?:\d{2})?)?
range shortCode
 example 15
 pattern 1[578]|3(?:00[0-79]|1[0-689]\d)|(?:118[02-9]|3[2469])\d\d
range tollFree
 lengths 2 4
 example 15
 pattern 1[578]|3(?:00|1[0-689])\d
range premiumRate
 lengths 4
 example 3200
 pattern 3[2469]\d\d
range emergency
 lengths 2
 example 15
 pattern 1[578]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textGR [
	"PhoneDataGenerator writes this method."

	^ 'name Greece
region GR
range general
 lengths 3 5 6
 pattern 1\d\d(?:\d{2,3})?
range shortCode
 example 100
 pattern 1(?:0[089]|1(?:2|320|6(?:000|1(?:1[17]|23)))|(?:389|9)9|66)
range tollFree
 lengths 3 6
 example 100
 pattern 1(?:0[089]|1(?:2|6\d{3})|66|99)
range standardRate
 lengths 5
 example 11300
 pattern 113\d\d
range emergency
 lengths 3
 example 100
 pattern 1(?:00|12|66|99)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textGT [
	"PhoneDataGenerator writes this method."

	^ 'name Guatemala
region GT
range general
 lengths 3 4 5
 pattern [14]\d{2,4}
range shortCode
 example 110
 pattern 110|40404|1(?:2|[57]\d)\d
range tollFree
 lengths 3
 example 110
 pattern 1(?:10|2[03])
range carrierSpecific
 lengths 5
 example 40400
 pattern 404\d\d
range emergency
 lengths 3
 example 110
 pattern 1(?:10|2[03])
range smsServices
 lengths 5
 example 40400
 pattern 404\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textGU [
	"PhoneDataGenerator writes this method."

	^ 'name Guam
region GU
range general
 lengths 3
 pattern 9\d\d
range shortCode
 example 911
 pattern 9(?:11|88)
range tollFree
 example 911
 pattern 9(?:11|88)
range emergency
 example 911
 pattern 911
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textGW [
	"PhoneDataGenerator writes this method."

	^ 'name Guinea-Bissau
region GW
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 113
 pattern 11[378]
range tollFree
 example 113
 pattern 11[378]
range emergency
 example 113
 pattern 11[378]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textGY [
	"PhoneDataGenerator writes this method."

	^ 'name Guyana
region GY
range general
 lengths 3 4
 pattern [019]\d{2,3}
range shortCode
 example 002
 pattern 0(?:02|(?:17|80)1|444|7(?:[67]7|9)|9(?:0[78]|[2-47]))|1(?:443|5[568])|91[1-4]
range tollFree
 lengths 3
 example 911
 pattern 91[1-4]
range carrierSpecific
 lengths 4
 example 1440
 pattern 144\d
range emergency
 lengths 3
 example 911
 pattern 91[1-3]
range smsServices
 lengths 4
 example 1440
 pattern 144\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textHK [
	"PhoneDataGenerator writes this method."

	^ 'name Hong Kong
region HK
range general
 lengths 3 4 5 6 7
 pattern [19]\d{2,6}
range shortCode
 example 100
 pattern 1(?:0(?:(?:[0136]\d|2[14])\d{0,3}|8[138])|12|2(?:[0-3]\d{0,4}|(?:58|8[13])\d{0,3})|7(?:[135-9]\d{0,4}|219\d{0,2})|8(?:0(?:(?:[13]|60\d)\d|8)|1(?:0\d|[2-8])|2(?:0[5-9]|(?:18|2)2|3|8[128])|(?:(?:3[0-689]\d|7(?:2[1-389]|8[0235-9]|93))\d|8)\d|50[138]|6(?:1(?:11|86)|8)))|99[29]|10[0139]
range tollFree
 lengths 3
 example 112
 pattern 112|99[29]
range carrierSpecific
 lengths 3 4 5
 example 109
 pattern 109|1(?:08|85\d)\d
range emergency
 lengths 3
 example 112
 pattern 112|99[29]
range smsServices
 lengths 3
 example 992
 pattern 992
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textHN [
	"PhoneDataGenerator writes this method."

	^ 'name Honduras
region HN
range general
 lengths 3 5
 pattern [14]\d\d(?:\d{2})?
range shortCode
 example 199
 pattern 199|40404
range tollFree
 lengths 3
 example 199
 pattern 199
range carrierSpecific
 lengths 5
 example 40400
 pattern 404\d\d
range emergency
 lengths 3
 example 199
 pattern 199
range smsServices
 lengths 5
 example 40400
 pattern 404\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textHR [
	"PhoneDataGenerator writes this method."

	^ 'name Croatia
region HR
range general
 lengths 2 3 4 5 6
 pattern [016-9]\d{1,5}
range shortCode
 example 93
 pattern (?:06|[6-8]\d{4})\d|1(?:1(?:2|6(?:00[06]|1(?:1[17]|23))|8\d\d)|3977|9(?:[2-5]|87))|9[34]
range tollFree
 lengths 2 3 5 6
 example 93
 pattern 1(?:12|9[2-4])|9[34]|1(?:16\d|39)\d\d
range premiumRate
 lengths 3 5 6
 example 060
 pattern 06\d|(?:118|[6-8]\d{3})\d\d
range carrierSpecific
 lengths 5
 example 13900
 pattern 139\d\d
range emergency
 lengths 2 3
 example 93
 pattern 1(?:12|9[2-4])|9[34]
range smsServices
 lengths 5
 example 13900
 pattern 139\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textHT [
	"PhoneDataGenerator writes this method."

	^ 'name Haiti
region HT
range general
 lengths 3 5
 pattern [14]\d\d(?:\d{2})?
range shortCode
 example 114
 pattern 11[48]|40404
range tollFree
 lengths 3
 example 114
 pattern 11[48]
range carrierSpecific
 lengths 5
 example 40400
 pattern 404\d\d
range emergency
 lengths 3
 example 114
 pattern 11[48]
range smsServices
 lengths 5
 example 40400
 pattern 404\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textHU [
	"PhoneDataGenerator writes this method."

	^ 'name Hungary
region HU
range general
 lengths 3 4 5 6
 pattern 1\d{2,5}
range shortCode
 example 104
 pattern 1(?:0[457]|1(?:2|6(?:000|1(?:11|23))|800)|2(?:0[0-4]|1[013489]|2[0-5]|3[0-46]|4[0-24-68]|5[0-2568]|6[06]|7[0-25-7]|8[028]|9[08])|37(?:00|37|7[07])|4(?:0[0-5]|1[013-8]|2[034]|3[23]|4[02-9]|5(?:00|41|67))|777|8(?:1[27-9]|2[04]|40|[589]))
range tollFree
 example 104
 pattern 1(?:0[457]|12|4[0-4]\d)|1(?:16\d|37|45)\d\d
range carrierSpecific
 lengths 4 5
 example 1200
 pattern 1(?:4[0-4]|77)\d|1(?:18|2|45)\d\d
range emergency
 lengths 3
 example 104
 pattern 1(?:0[457]|12)
range smsServices
 lengths 4
 example 1840
 pattern 184\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textID [
	"PhoneDataGenerator writes this method."

	^ 'name Indonesia
region ID
range general
 lengths 3 5 6
 pattern [178]\d\d(?:\d{2,3})?
range shortCode
 example 110
 pattern 1(?:1[02389]|40\d\d|50264)|71400|89887
range tollFree
 lengths 3
 example 110
 pattern 11[02389]
range carrierSpecific
 lengths 5
 example 71400
 pattern (?:714|898)\d\d
range emergency
 lengths 3
 example 110
 pattern 11[02389]
range smsServices
 lengths 5
 example 71400
 pattern 714\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textIE [
	"PhoneDataGenerator writes this method."

	^ 'name Ireland
region IE
range general
 lengths 3 4 5 6
 pattern [159]\d{2,5}
range shortCode
 example 112
 pattern 11(?:2|6(?:00[06]|1(?:1[17]|23)))|999|(?:1(?:18|9)|5[0137]\d)\d\d
range tollFree
 lengths 3 6
 example 112
 pattern 11(?:2|6\d{3})|999
range standardRate
 lengths 5
 example 51000
 pattern 51\d{3}
range premiumRate
 lengths 5
 example 53000
 pattern 5[37]\d{3}
range carrierSpecific
 lengths 5
 example 51210
 pattern 51210
range emergency
 lengths 3
 example 112
 pattern 112|999
range smsServices
 lengths 5
 example 11800
 pattern 51210|(?:118|5[037]\d)\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textIL [
	"PhoneDataGenerator writes this method."

	^ 'name Israel
region IL
range general
 lengths 3 4 5
 pattern [12]\d{2,4}
range shortCode
 example 100
 pattern 1(?:0[0-2]|1(?:[013-9]\d|2)|[2-9]\d\d)|2407|(?:104|27)00
range tollFree
 lengths 3
 example 100
 pattern 1(?:0[0-2]|12)
range carrierSpecific
 lengths 5
 example 10400
 pattern 104\d\d
range emergency
 lengths 3
 example 100
 pattern 1(?:0[0-2]|12)
range smsServices
 lengths 5
 example 10400
 pattern 104\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textIM [
	"PhoneDataGenerator writes this method."

	^ 'name Isle of Man
region IM
range general
 lengths 3 5 6
 pattern [189]\d\d(?:\d{2,3})?
range shortCode
 example 100
 pattern 1\d\d(?:\d{3})?|8(?:6444|9887)|999
range tollFree
 lengths 3
 example 999
 pattern 999
range emergency
 lengths 3
 example 999
 pattern 999
range smsServices
 lengths 5
 example 86400
 pattern 8(?:64|98)\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textIN [
	"PhoneDataGenerator writes this method."

	^ 'name India
region IN
range general
 lengths 3 4 5 6 7 8 9
 pattern [12578]\d{2,8}
range shortCode
 example 100
 pattern 1(?:0(?:[0-248]|3[39]|5(?:010|6)|6[3468]|7(?:[01357]|[28]0?|4[01])|9[0135-9])|1(?:00|[289])|2(?:1|98)|3(?:11|2[0-2]|63|[89])|4[01]|5(?:1(?:0[0-36]|[127])|54)|6(?:1|6[01]?)|7000|8[12]|9(?:0[013-59]|12|25|4[4-9]\d?|50|6[1347]|[89]))|2611|5(?:0(?:0(?:0\d|1|20?)|325|5[2-79]\d{3,5})|1(?:234|555|717|818|96[49])|2(?:0(?:0[01]|[14]0)|151|555|666|888|9(?:06|99\d?))|3(?:0[01]0|131|553|(?:66|77)6)|(?:464|55[05])\d{1,3}|6(?:070|3[68]|43)|717\d)|777|800|5(?:05(?:0|1\d)|221|3(?:03|3[23]))\d{1,4}|5(?:(?:04|88)0|2(?:2[0267]|3[16])|4(?:1[04]|20|3[02])|5(?:3[16]|67)|6(?:06|[67]\d)|787|9(?:64|90))\d\d?|(?:1(?:05[79]|(?:1[67][0-2]|802)\d|55[23])\d|5(?:(?:00(?:0\d|1)|(?:304|616)\d\d)\d|1(?:0[12]|4[2-4])|2(?:2[3589]|3(?:1\d{3}|2)|4[04]|7[78])|4(?:[02]4|32\d{4}|4[04]|99)|5(?:1[25]|[36]5|4[45]|93)|7(?:(?:17\d|57)\d\d|[27]7|88)|8(?:3[4-69]|4[01]|5[58]|88(?:8\d\d|9)|99)|9(?:0(?:0|2\d{3})|55|6[67]|77|88)))\d
range tollFree
 lengths 3 4 5 6
 example 100
 pattern 1(?:0[0-248]|1[289]|21|[39][89]|4[01]|6(?:1|6\d?)|8[12])|777|800|1[05]5\d|1(?:07|51|94)\d\d?|(?:1(?:[05]5\d|70)\d|261)\d|1(?:0[369]|10|29|3[126]|9[0-256])\d
range standardRate
 lengths 5 7
 example 51425
 pattern 5(?:14(?:2[5-9]|[34]\d)|757555)
range premiumRate
 lengths 7 8
 example 1160000
 pattern 11[67]\d{4}|56161561
range carrierSpecific
 lengths 3 4 5 6 7 8
 example 118
 pattern 1(?:(?:1[67]\d\d|70)\d\d|55330|909)|5(?:300\d|6161(?:17[89]|561))|1(?:[19][89]|21|4[01])
range emergency
 lengths 3 4
 example 100
 pattern 1(?:0[0-28]|12|298)|2611
range smsServices
 lengths 3 4 5 7 8
 example 139
 pattern 1(?:39|90[019])|5(?:14(?:2[5-9]|[34]\d)|6161(?:17[89]|561)|757555)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textIQ [
	"PhoneDataGenerator writes this method."

	^ 'name Iraq
region IQ
range general
 lengths 3 4 5
 pattern [1479]\d{2,4}
range shortCode
 example 100
 pattern 1(?:0[04]|15|22)|4432|71117|9988
range tollFree
 lengths 3
 example 100
 pattern 1(?:0[04]|15|22)
range carrierSpecific
 lengths 4 5
 example 4430
 pattern (?:443|711\d|998)\d
range emergency
 lengths 3
 example 100
 pattern 1(?:0[04]|15|22)
range smsServices
 lengths 4 5
 example 4430
 pattern (?:443|711\d|998)\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textIR [
	"PhoneDataGenerator writes this method."

	^ 'name Iran
region IR
range general
 lengths 3 4 5 6
 pattern [129]\d{2,5}
range shortCode
 example 110
 pattern 1(?:1[0-68]|2[0-59]|3[346-8]|4(?:[0147]|[289]0)|5(?:0[14]|1[02479]|2[0-3]|39|[49]0|65)|6(?:[16]6|[27]|90)|8(?:03|1[18]|22|3[37]|4[28]|88|99)|9[0-579])|20(?:[09]0|1(?:[038]|1[079]|26|9[69])|2[01])|9(?:11|9(?:0009|90))
range tollFree
 lengths 3
 example 110
 pattern 1(?:1[0-68]|2[0-59]|9[0-579])|911
range standardRate
 lengths 4
 example 1500
 pattern 1(?:5[0-469]|8[0-489])\d
range carrierSpecific
 lengths 4 6
 example 1500
 pattern (?:1(?:5[0-469]|8[0-489])|99(?:0\d\d|9))\d
range emergency
 lengths 3
 example 110
 pattern 1(?:1[025]|25)|911
range smsServices
 lengths 6
 example 990000
 pattern 990\d{3}
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textIS [
	"PhoneDataGenerator writes this method."

	^ 'name Iceland
region IS
range general
 lengths 3 4 6
 pattern 1\d\d(?:\d(?:\d{2})?)?
range shortCode
 example 112
 pattern 1(?:1(?:[28]|61(?:16|23))|4(?:00|1[145]|4[0146])|55|7(?:00|17|7[07-9])|8(?:[02]0|1[16-9]|88)|900)
range tollFree
 lengths 3 4
 example 112
 pattern 1(?:12|71\d)
range carrierSpecific
 lengths 4
 example 1400
 pattern 14(?:0\d|41)
range emergency
 lengths 3
 example 112
 pattern 112
range smsServices
 lengths 4
 example 1415
 pattern 1(?:415|90\d)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textIT [
	"PhoneDataGenerator writes this method."

	^ 'name Italy
region IT
range general
 lengths 3 4 5 6 7
 pattern [14]\d{2,6}
range shortCode
 example 112
 pattern 1(?:0\d{2,3}|1(?:[2-57-9]|6(?:000|111))|3[39]|4(?:82|9\d{1,3})|5(?:00|1[58]|2[25]|3[03]|44|[59])|60|8[67]|9(?:[01]|2[2-9]|4\d|696))|4(?:2323|5045)|14\d|(?:1(?:2|92[01])|4(?:3(?:[01]|[45]\d\d)|[478](?:[0-4]|[5-9]\d\d)|55))\d\d
range tollFree
 lengths 3 6
 example 112
 pattern 1(?:1(?:[2358]|6\d{3})|46|87)
range premiumRate
 lengths 4 5 7
 example 1200
 pattern (?:12|4(?:[478](?:[0-4]|[5-9]\d\d)|55))\d\d
range emergency
 lengths 3
 example 112
 pattern 11[2358]
range smsServices
 lengths 5 7
 example 43000
 pattern 4(?:3(?:[01]|[45]\d\d)|[478](?:[0-4]|[5-9]\d\d)|5[05])\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textJE [
	"PhoneDataGenerator writes this method."

	^ 'name Jersey
region JE
range general
 lengths 3 4 6
 pattern [129]\d\d(?:\d(?:\d{2})?)?
range shortCode
 example 100
 pattern 1(?:00|1(?:2|8\d{3})|23|4(?:[14]|28|7\d)|5\d|7(?:0[12]|[128]|35?)|808|9[0135])|23[2-4]|999
range tollFree
 lengths 3
 example 112
 pattern 112|999
range emergency
 lengths 3
 example 112
 pattern 112|999
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textJM [
	"PhoneDataGenerator writes this method."

	^ 'name Jamaica
region JM
range general
 lengths 3
 pattern [19]\d\d
range shortCode
 example 110
 pattern 1(?:1[029]|76)|9(?:11|88)
range tollFree
 example 110
 pattern 11[029]|9(?:11|88)
range carrierSpecific
 example 176
 pattern 176
range emergency
 example 110
 pattern 11[029]|911
range smsServices
 example 176
 pattern 176
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textJO [
	"PhoneDataGenerator writes this method."

	^ 'name Jordan
region JO
range general
 lengths 3 5
 pattern [19]\d\d(?:\d{2})?
range shortCode
 example 102
 pattern 1(?:0[2359]|1[0-68]|9[0-24-79])|9[0-4689]\d{3}|911
range tollFree
 lengths 3
 example 102
 pattern 1(?:0[235]|1[2-6]|9[127])|911
range premiumRate
 lengths 5
 example 90000
 pattern 9[0-4689]\d{3}
range carrierSpecific
 lengths 5
 example 90000
 pattern 9[0-4689]\d{3}
range emergency
 lengths 3
 example 112
 pattern 1(?:12|9[127])|911
range smsServices
 lengths 5
 example 90000
 pattern 9[0-4689]\d{3}
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textJP [
	"PhoneDataGenerator writes this method."

	^ 'name Japan
region JP
range general
 lengths 3 8 9 10
 pattern [01]\d\d(?:\d{5,7})?
range shortCode
 example 102
 pattern 000[2569]\d{4,6}|1(?:0[24]|1[089]|44|89)
range tollFree
 lengths 3
 example 110
 pattern 11[089]
range emergency
 lengths 3
 example 110
 pattern 11[09]
range smsServices
 lengths 8 9 10
 example 00020000
 pattern 000[2569]\d{4,6}
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textKE [
	"PhoneDataGenerator writes this method."

	^ 'name Kenya
region KE
range general
 lengths 3 4 5
 pattern [1-9]\d{2,4}
range shortCode
 example 100
 pattern 1(?:0(?:[07-9]|1[0-25]|400)|1(?:[024-6]|9[0-579])|2[1-3]|3[01]|4[14]|5(?:[01][01]|2[0-24-79]|33|4[05]|5[59]|6(?:00|29|6[67]))|(?:6[035]\d|[78])\d|9(?:[02-9]\d\d|19))|(?:(?:2[0-79]|[37][0-29]|4[0-4]|6[2357]|8\d)\d|5(?:[0-7]\d|99))\d\d|9(?:09\d\d|99)|8988
range tollFree
 example 112
 pattern 1(?:1(?:[246]|9\d)|5(?:01|2[127]|6[26]\d))|999
range premiumRate
 lengths 5
 example 90900
 pattern 909\d\d
range carrierSpecific
 example 130
 pattern 1(?:(?:04|6[35])\d\d|3[01]|4[14]|5(?:1\d|2[25]))|(?:(?:2[0-79]|[37][0-29]|4[0-4]|6[2357]|8\d)\d|5(?:[0-7]\d|99)|909)\d\d|898\d
range emergency
 lengths 3
 example 112
 pattern 11[24]|999
range smsServices
 example 141
 pattern 1(?:(?:04|6[035])\d\d|4[14]|5(?:01|55|6[26]\d))|40404|8988|909\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textKG [
	"PhoneDataGenerator writes this method."

	^ 'name Kyrgyzstan
region KG
range general
 lengths 3 4
 pattern [14]\d{2,3}
range shortCode
 example 101
 pattern 10[1-3]|4040
range tollFree
 lengths 3
 example 101
 pattern 10[1-3]
range carrierSpecific
 lengths 4
 example 4040
 pattern 404\d
range emergency
 lengths 3
 example 101
 pattern 10[1-3]
range smsServices
 lengths 4
 example 4040
 pattern 404\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textKH [
	"PhoneDataGenerator writes this method."

	^ 'name Cambodia
region KH
range general
 lengths 3 5
 pattern [146]\d\d(?:\d{2})?
range shortCode
 example 117
 pattern 11[7-9]|40404|666
range tollFree
 lengths 3
 example 117
 pattern 11[7-9]|666
range carrierSpecific
 lengths 5
 example 40400
 pattern 404\d\d
range emergency
 lengths 3
 example 117
 pattern 11[7-9]|666
range smsServices
 lengths 5
 example 40400
 pattern 404\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textKI [
	"PhoneDataGenerator writes this method."

	^ 'name Kiribati
region KI
range general
 lengths 3 4
 pattern [179]\d{2,3}
range shortCode
 example 100
 pattern 1(?:05[0-259]|88|9[2-5])|777|99[2-4]|10[0-8]
range tollFree
 lengths 3
 example 192
 pattern 19[2-5]|99[2-4]
range standardRate
 lengths 3
 example 103
 pattern 103
range emergency
 lengths 3
 example 192
 pattern 19[2-5]|99[2-4]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textKM [
	"PhoneDataGenerator writes this method."

	^ 'name Comoros
region KM
range general
 lengths 2
 pattern 1\d
range shortCode
 example 17
 pattern 1[78]
range tollFree
 example 17
 pattern 1[78]
range emergency
 example 17
 pattern 1[78]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textKN [
	"PhoneDataGenerator writes this method."

	^ 'name St. Kitts & Nevis
region KN
range general
 lengths 3
 pattern [39]\d\d
range shortCode
 example 333
 pattern 333|9(?:11|88|99)
range tollFree
 example 333
 pattern 333|9(?:11|88|99)
range emergency
 example 333
 pattern 333|9(?:11|99)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textKP [
	"PhoneDataGenerator writes this method."

	^ 'name North Korea
region KP
range general
 lengths 3
 pattern [18]\d\d
range shortCode
 example 112
 pattern 11[29]|819
range tollFree
 example 112
 pattern 11[29]|819
range emergency
 example 112
 pattern 11[29]|819
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textKR [
	"PhoneDataGenerator writes this method."

	^ 'name South Korea
region KR
range general
 lengths 3 4 5 8
 pattern 1\d\d(?:\d(?:\d(?:\d{3})?)?)?
range shortCode
 example 100
 pattern 1(?:0[015]|1\d|2[01357-9]|3(?:0[01]|2|3[0-35-9]|45?|5[057]|6[569]|7[79]|8[2589]|9[0189])|41|[6-9]114)|18[28]|1811\d{4}|1[01]114
range tollFree
 lengths 3 4
 example 112
 pattern 1(?:1[27-9]|28|330|82)
range carrierSpecific
 lengths 3 5
 example 100
 pattern 1(?:0[01]|1[4-6]|41|8114)|1(?:[0679]1\d|111)\d
range emergency
 lengths 3
 example 112
 pattern 11[29]
range smsServices
 lengths 8
 example 18100000
 pattern 181\d{5}
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textKW [
	"PhoneDataGenerator writes this method."

	^ 'name Kuwait
region KW
range general
 lengths 3 5
 pattern [18]\d\d(?:\d{2})?
range shortCode
 example 100
 pattern 1[0-7]\d|89887
range tollFree
 lengths 3
 example 112
 pattern 112
range carrierSpecific
 lengths 5
 example 89800
 pattern 898\d\d
range emergency
 lengths 3
 example 112
 pattern 112
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textKY [
	"PhoneDataGenerator writes this method."

	^ 'name Cayman Islands
region KY
range general
 lengths 3
 pattern 9\d\d
range shortCode
 example 911
 pattern 9(?:11|88)
range tollFree
 example 911
 pattern 9(?:11|88)
range emergency
 example 911
 pattern 911
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textKZ [
	"PhoneDataGenerator writes this method."

	^ 'name Kazakhstan
region KZ
range general
 lengths 3 4 5
 pattern [1-4]\d{2,4}
range shortCode
 example 101
 pattern 1(?:0[1-4]|12)|2121|(?:3040|404)0
range tollFree
 lengths 3 4
 example 101
 pattern 1(?:0[1-3]|12)|212\d
range carrierSpecific
 lengths 4 5
 example 4040
 pattern (?:304\d|404)\d
range emergency
 lengths 3
 example 101
 pattern 1(?:0[1-3]|12)
range smsServices
 lengths 4 5
 example 4040
 pattern (?:304\d|404)\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textLA [
	"PhoneDataGenerator writes this method."

	^ 'name Laos
region LA
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 190
 pattern 19[015]
range tollFree
 example 190
 pattern 19[015]
range emergency
 example 190
 pattern 19[015]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textLB [
	"PhoneDataGenerator writes this method."

	^ 'name Lebanon
region LB
range general
 lengths 3
 pattern [19]\d\d
range shortCode
 example 112
 pattern 1(?:12|40|75)|999
range tollFree
 example 112
 pattern 1(?:12|40|75)|999
range emergency
 example 112
 pattern 1(?:12|40|75)|999
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textLC [
	"PhoneDataGenerator writes this method."

	^ 'name St. Lucia
region LC
range general
 lengths 3
 pattern 9\d\d
range shortCode
 example 911
 pattern 9(?:11|88|99)
range tollFree
 example 911
 pattern 9(?:11|88|99)
range emergency
 example 911
 pattern 9(?:11|99)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textLI [
	"PhoneDataGenerator writes this method."

	^ 'name Liechtenstein
region LI
range general
 lengths 3 4
 pattern 1\d{2,3}
range shortCode
 example 112
 pattern 1(?:1(?:[278]|45)|4[3-57]|50|75|81[18])
range tollFree
 lengths 3
 example 112
 pattern 1(?:1[278]|44)
range emergency
 lengths 3
 example 112
 pattern 1(?:1[278]|44)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textLK [
	"PhoneDataGenerator writes this method."

	^ 'name Sri Lanka
region LK
range general
 lengths 3 4
 pattern 1\d{2,3}
range shortCode
 example 110
 pattern 1(?:1[024-9]|3(?:00|1[2-49]|2[23]|3[1-3]|44|5[07]|[67]9|88|9[039])|9(?:0[0-2589]|1[0-357-9]|2[0-25689]|3[0389]|4[0489]|5[014-69]|6[0-2689]|7[03579]|8[02457-9]|9[0-2569]))
range tollFree
 lengths 3
 example 110
 pattern 11[02689]
range emergency
 lengths 3
 example 110
 pattern 11[02689]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textLR [
	"PhoneDataGenerator writes this method."

	^ 'name Liberia
region LR
range general
 lengths 3 4
 pattern [3489]\d{2,3}
range shortCode
 example 355
 pattern 355|4040|8(?:400|933)|911
range tollFree
 lengths 3
 example 355
 pattern 355|911
range carrierSpecific
 lengths 4
 example 4040
 pattern (?:404|8(?:40|93))\d
range emergency
 lengths 3
 example 355
 pattern 355|911
range smsServices
 lengths 4
 example 4040
 pattern (?:404|8(?:40|93))\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textLS [
	"PhoneDataGenerator writes this method."

	^ 'name Lesotho
region LS
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 112
 pattern 11[257]
range tollFree
 example 112
 pattern 11[257]
range emergency
 example 112
 pattern 11[257]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textLT [
	"PhoneDataGenerator writes this method."

	^ 'name Lithuania
region LT
range general
 lengths 2 3 6
 pattern [01]\d(?:\d(?:\d{3})?)?
range shortCode
 example 01
 pattern 0(?:11?|22?|33?)|1(?:0[1-3]|1(?:[27-9]|6(?:000|1(?:1[17]|23))))
range tollFree
 example 01
 pattern 0(?:11?|22?|33?)|1(?:0[1-3]|1(?:2|6111))|116(?:0\d|12)\d
range emergency
 lengths 2 3
 example 01
 pattern 0(?:11?|22?|33?)|1(?:0[1-3]|12)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textLU [
	"PhoneDataGenerator writes this method."

	^ 'name Luxembourg
region LU
range general
 lengths 3 4 5 6
 pattern 1\d{2,5}
range shortCode
 example 112
 pattern 11(?:[23]|6(?:000|111))|1(?:18|[25]\d|3)\d\d
range tollFree
 lengths 3 6
 example 112
 pattern 11(?:[23]|6\d{3})
range emergency
 lengths 3
 example 112
 pattern 11[23]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textLV [
	"PhoneDataGenerator writes this method."

	^ 'name Latvia
region LV
range general
 lengths 2 3 4 5 6
 pattern [018]\d{1,5}
range shortCode
 example 01
 pattern 0[1-4]|1(?:1(?:[02-4]|6(?:000|111)|8[0189])|(?:5|65)5|77)|821[57]4
range tollFree
 lengths 2 3 6
 example 01
 pattern 0[1-3]|11(?:[023]|6\d{3})
range standardRate
 lengths 4
 example 1181
 pattern 1181
range premiumRate
 lengths 4 5
 example 1180
 pattern 1180|821\d\d
range carrierSpecific
 lengths 4
 example 1650
 pattern 165\d
range emergency
 lengths 2 3
 example 01
 pattern 0[1-3]|11[023]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textLY [
	"PhoneDataGenerator writes this method."

	^ 'name Libya
region LY
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 190
 pattern 19[013]
range tollFree
 example 190
 pattern 19[013]
range emergency
 example 190
 pattern 19[013]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textMA [
	"PhoneDataGenerator writes this method."

	^ 'name Morocco
region MA
range general
 lengths 2 3
 pattern 1\d\d?
range shortCode
 example 15
 pattern 1(?:[59]|77)
range tollFree
 example 15
 pattern 1(?:[59]|77)
range emergency
 example 15
 pattern 1(?:[59]|77)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textMC [
	"PhoneDataGenerator writes this method."

	^ 'name Monaco
region MC
range general
 lengths 2 3
 pattern 1\d\d?
range shortCode
 example 15
 pattern 1(?:12|41|[578])
range tollFree
 example 15
 pattern 1(?:12|[578])
range emergency
 example 15
 pattern 1(?:12|[578])
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textMD [
	"PhoneDataGenerator writes this method."

	^ 'name Moldova
region MD
range general
 lengths 3 4 5 6
 pattern [19]\d{2,5}
range shortCode
 example 112
 pattern 1(?:1(?:2|6(?:00[06]|1(?:1[17]|23))|8\d\d?|99)|90[04-9])|90[1-3]|1(?:4\d\d|6[0-389]|9[1-4])\d
range tollFree
 lengths 3 6
 example 112
 pattern 11(?:2|6(?:000|1(?:11|2\d)))|90[1-3]
range emergency
 lengths 3
 example 112
 pattern 112|90[1-3]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textME [
	"PhoneDataGenerator writes this method."

	^ 'name Montenegro
region ME
range general
 lengths 3 4 5 6
 pattern 1\d{2,5}
range shortCode
 example 112
 pattern 1(?:1(?:(?:[013-57-9]|6\d\d)\d|2)|[249]\d{3}|5999|8(?:0[089]|1[0-8]|888))|1(?:[02-5]\d\d|60[06]|700)|12\d
range tollFree
 lengths 3
 example 112
 pattern 1(?:12|2[2-4])
range emergency
 lengths 3
 example 112
 pattern 1(?:12|2[2-4])
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textMF [
	"PhoneDataGenerator writes this method."

	^ 'name St. Martin
region MF
range general
 lengths 2 4 6
 pattern [13]\d(?:\d\d(?:\d{2})?)?
range shortCode
 example 15
 pattern 1[578]|3(?:00[0-79]|1[0-689]\d)|(?:118[02-9]|3[2469])\d\d
range tollFree
 lengths 2 4
 example 15
 pattern 1[578]|3(?:00|1[0-689])\d
range premiumRate
 lengths 4
 example 3200
 pattern 3[2469]\d\d
range emergency
 lengths 2
 example 15
 pattern 1[578]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textMG [
	"PhoneDataGenerator writes this method."

	^ 'name Madagascar
region MG
range general
 lengths 2 3
 pattern 1\d\d?
range shortCode
 example 17
 pattern 1(?:1[78]|[78])
range tollFree
 example 17
 pattern 1(?:1[78]|[78])
range emergency
 example 17
 pattern 1(?:1[78]|[78])
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textMH [
	"PhoneDataGenerator writes this method."

	^ 'name Marshall Islands
region MH
range general
 lengths 3
 pattern 9\d\d
range shortCode
 example 911
 pattern 911
range tollFree
 example 911
 pattern 911
range emergency
 example 911
 pattern 911
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textMK [
	"PhoneDataGenerator writes this method."

	^ 'name North Macedonia
region MK
range general
 lengths 3 4 6
 pattern 1\d\d(?:\d(?:\d{2})?)?
range shortCode
 example 112
 pattern 1(?:1(?:2|8\d)|3\d|9[2-4])|1(?:16|2\d)\d{3}
range tollFree
 lengths 3 6
 example 112
 pattern 1(?:1(?:2|6\d{3})|9[2-4])
range emergency
 lengths 3
 example 112
 pattern 1(?:12|9[2-4])
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textML [
	"PhoneDataGenerator writes this method."

	^ 'name Mali
region ML
range general
 lengths 2 3 4 5
 pattern [136-8]\d{1,4}
range shortCode
 example 15
 pattern 1(?:1(?:[013-9]\d|2)|2(?:1[02-469]|2[13])|[578])|350(?:35|57)|67(?:0[09]|[59]9|77|8[89])|74(?:0[02]|44|55)|800[0-2][12]|3(?:52|[67]\d)\d\d
range tollFree
 lengths 2 4 5
 example 15
 pattern 1[578]|(?:352|67)00|7402|(?:677|744|8000)\d
range standardRate
 lengths 4 5
 example 7400
 pattern 37(?:433|575)|7400|8001\d
range premiumRate
 lengths 4 5
 example 1220
 pattern (?:12|800)2\d|3(?:52(?:11|2[02]|3[04-6]|99)|7574)
range carrierSpecific
 lengths 5
 example 35030
 pattern 3503\d|(?:3[67]\d|800)\d\d
range emergency
 lengths 2
 example 15
 pattern 1[578]
range smsServices
 lengths 4 5
 example 7400
 pattern 374(?:0[24-9]|[1-9]\d)|7400|3(?:6\d|75)\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textMM [
	"PhoneDataGenerator writes this method."

	^ 'name Myanmar (Burma)
region MM
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 199
 pattern 199
range tollFree
 example 199
 pattern 199
range emergency
 example 199
 pattern 199
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textMN [
	"PhoneDataGenerator writes this method."

	^ 'name Mongolia
region MN
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 100
 pattern 10[0-35]
range tollFree
 example 100
 pattern 10[0-35]
range emergency
 example 100
 pattern 10[0-35]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textMO [
	"PhoneDataGenerator writes this method."

	^ 'name Macao
region MO
range general
 lengths 3
 pattern 9\d\d
range shortCode
 example 999
 pattern 999
range tollFree
 example 999
 pattern 999
range emergency
 example 999
 pattern 999
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textMP [
	"PhoneDataGenerator writes this method."

	^ 'name Northern Mariana Islands
region MP
range general
 lengths 3
 pattern 9\d\d
range shortCode
 example 911
 pattern 9(?:11|88)
range tollFree
 example 911
 pattern 9(?:11|88)
range emergency
 example 911
 pattern 911
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textMQ [
	"PhoneDataGenerator writes this method."

	^ 'name Martinique
region MQ
range general
 lengths 2 3 4 6
 pattern [13]\d(?:\d(?:\d(?:\d{2})?)?)?
range shortCode
 example 15
 pattern 1(?:12|[578])|(?:118[02-9]|3[0-2469])\d\d
range tollFree
 lengths 2 3 4
 example 15
 pattern 1(?:12|[578])|3[01]\d\d
range standardRate
 lengths 6
 example 118000
 pattern 118\d{3}
range premiumRate
 lengths 4
 example 3200
 pattern 3[2469]\d\d
range emergency
 lengths 2 3
 example 15
 pattern 1(?:12|[578])
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textMR [
	"PhoneDataGenerator writes this method."

	^ 'name Mauritania
region MR
range general
 lengths 2
 pattern 1\d
range shortCode
 example 17
 pattern 1[78]
range tollFree
 example 17
 pattern 1[78]
range emergency
 example 17
 pattern 1[78]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textMS [
	"PhoneDataGenerator writes this method."

	^ 'name Montserrat
region MS
range general
 lengths 3
 pattern [29]\d\d
range shortCode
 example 211
 pattern 211|9(?:11|88|99)
range tollFree
 example 911
 pattern 9(?:11|88|99)
range emergency
 example 911
 pattern 9(?:11|99)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textMT [
	"PhoneDataGenerator writes this method."

	^ 'name Malta
region MT
range general
 lengths 3 6
 pattern 1\d\d(?:\d{3})?
range shortCode
 example 112
 pattern 11(?:2|6(?:000|1(?:11|23)))
range tollFree
 example 112
 pattern 11(?:2|6\d{3})
range emergency
 lengths 3
 example 112
 pattern 112
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textMU [
	"PhoneDataGenerator writes this method."

	^ 'name Mauritius
region MU
range general
 lengths 3 4 5
 pattern [189]\d{2,4}
range shortCode
 example 100
 pattern 1\d{2,4}|(?:8\d\d|99)\d
range tollFree
 lengths 3
 example 114
 pattern 11[45]|99[59]
range emergency
 lengths 3
 example 114
 pattern 11[45]|99[59]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textMV [
	"PhoneDataGenerator writes this method."

	^ 'name Maldives
region MV
range general
 lengths 3 4
 pattern [14]\d{2,3}
range shortCode
 example 100
 pattern 1(?:[0-37-9]|[4-6]\d)\d|4040|1[45]1
range tollFree
 lengths 3
 example 102
 pattern 1(?:02|1[89])
range carrierSpecific
 lengths 3
 example 141
 pattern 1[45]1
range emergency
 lengths 3
 example 102
 pattern 1(?:02|1[89])
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textMW [
	"PhoneDataGenerator writes this method."

	^ 'name Malawi
region MW
range general
 lengths 3 5
 pattern [189]\d\d(?:\d{2})?
range shortCode
 example 199
 pattern 199|80400|99[7-9]
range tollFree
 lengths 3
 example 199
 pattern 199|99[7-9]
range carrierSpecific
 lengths 5
 example 80400
 pattern 804\d\d
range emergency
 lengths 3
 example 199
 pattern 199|99[7-9]
range smsServices
 lengths 5
 example 80400
 pattern 804\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textMX [
	"PhoneDataGenerator writes this method."

	^ 'name Mexico
region MX
range general
 lengths 3 4 5
 pattern [0579]\d{2,4}
range shortCode
 example 010
 pattern 0[1-9]\d|53053|7766|911
range tollFree
 lengths 3
 example 060
 pattern 0(?:6[0568]|80)|911
range premiumRate
 lengths 4 5
 example 7760
 pattern (?:530\d|776)\d
range carrierSpecific
 lengths 3
 example 020
 pattern 0(?:[249]0|[35][01])
range emergency
 lengths 3
 example 060
 pattern 0(?:6[0568]|80)|911
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textMY [
	"PhoneDataGenerator writes this method."

	^ 'name Malaysia
region MY
range general
 lengths 3 4 5
 pattern [1369]\d{2,4}
range shortCode
 example 100
 pattern 1(?:0[01348]|1(?:[02]|1[128]|311)|2(?:0[125]|[13-6]|2\d{0,2})|(?:3[1-35-79]|7[45])\d\d?|5(?:454|5\d\d?|77|888|999?)|8(?:18?|2|8[18])|9(?:[124]\d?|68|71|9[0679]))|66628|99[1-469]|13[5-7]|(?:1(?:0[569]|309|5[12]|7[136-9]|9[03])|3[23679]\d\d)\d
range tollFree
 lengths 3
 example 112
 pattern 112|999
range standardRate
 lengths 5
 example 66600
 pattern 666\d\d
range emergency
 lengths 3
 example 112
 pattern 112|999
range smsServices
 lengths 5
 example 32000
 pattern (?:3[23679]\d|666)\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textMZ [
	"PhoneDataGenerator writes this method."

	^ 'name Mozambique
region MZ
range general
 lengths 3 4
 pattern 1\d{2,3}
range shortCode
 example 117
 pattern 1(?:[02-5]\d\d|1[79]|9[78])
range tollFree
 lengths 3
 example 117
 pattern 1(?:1[79]|9[78])
range emergency
 lengths 3
 example 117
 pattern 1(?:1[79]|9[78])
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textNA [
	"PhoneDataGenerator writes this method."

	^ 'name Namibia
region NA
range general
 lengths 3 4 5
 pattern [19]\d{2,4}
range shortCode
 example 900
 pattern (?:10|93)111|(?:1\d|9)\d\d
range tollFree
 lengths 5
 example 10111
 pattern 10111
range emergency
 lengths 5
 example 10111
 pattern 10111
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textNC [
	"PhoneDataGenerator writes this method."

	^ 'name New Caledonia
region NC
range general
 lengths 2 3 4
 pattern [135]\d{1,3}
range shortCode
 example 15
 pattern 1(?:0(?:0[06]|1[02-46]|20|3[0-25]|42|5[058]|77|88)|[5-8])|3631|5[6-8]\d
range tollFree
 example 15
 pattern 1(?:0(?:00|1[23]|3[0-2]|8\d)|[5-8])|363\d|577
range standardRate
 lengths 3
 example 567
 pattern 5(?:67|88)
range emergency
 lengths 2
 example 15
 pattern 1[5-8]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textNE [
	"PhoneDataGenerator writes this method."

	^ 'name Niger
region NE
range general
 lengths 2 3 6
 pattern [1-3578]\d(?:\d(?:\d{3})?)?
range shortCode
 example 15
 pattern 1(?:0[01]|1[128]|2[034]|3[013]|[46]0|55?|[78])|222|333|555|723141|888
range tollFree
 example 15
 pattern 1(?:18|[578])|723\d{3}
range carrierSpecific
 lengths 3
 example 100
 pattern 1(?:0[01]|1[12]|2[034]|3[013]|[46]0|55)|222|333|555|888
range emergency
 example 15
 pattern 1(?:18|[578])|723141
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textNF [
	"PhoneDataGenerator writes this method."

	^ 'name Norfolk Island
region NF
range general
 lengths 3
 pattern 9\d\d
range shortCode
 example 911
 pattern 9(?:11|55|77)
range tollFree
 example 911
 pattern 9(?:11|55|77)
range emergency
 example 911
 pattern 9(?:11|55|77)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textNG [
	"PhoneDataGenerator writes this method."

	^ 'name Nigeria
region NG
range general
 lengths 3 5
 pattern [14]\d\d(?:\d{2})?
range shortCode
 example 199
 pattern 199|40700
range tollFree
 lengths 3
 example 199
 pattern 199
range carrierSpecific
 lengths 5
 example 40700
 pattern 407\d\d
range emergency
 lengths 3
 example 199
 pattern 199
range smsServices
 lengths 5
 example 40700
 pattern 407\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textNI [
	"PhoneDataGenerator writes this method."

	^ 'name Nicaragua
region NI
range general
 lengths 3 4
 pattern [12467]\d{2,3}
range shortCode
 example 115
 pattern 1(?:1[58]|200)|4878|7(?:010|373)|12[0158]|(?:19|[267]1)00
range tollFree
 example 115
 pattern 1(?:1[58]|2[08])|737\d
range emergency
 lengths 3
 example 115
 pattern 1(?:1[58]|2[08])
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textNL [
	"PhoneDataGenerator writes this method."

	^ 'name Netherlands
region NL
range general
 lengths 3 4 6
 pattern [1349]\d\d(?:\d(?:\d{2})?)?
range shortCode
 example 112
 pattern 1(?:1(?:2|6(?:00[06]|1(?:11|23)))|2(?:0[0-4]|3[34]|44)|3[03-9]\d|400|8(?:[02-9]\d|1[0-79]))|[34]000|911
range tollFree
 lengths 3 6
 example 112
 pattern 11(?:2|6\d{3})|911
range carrierSpecific
 lengths 4
 example 1200
 pattern 120\d
range emergency
 lengths 3
 example 112
 pattern 112|911
range smsServices
 lengths 4
 example 3000
 pattern [34]00\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textNO [
	"PhoneDataGenerator writes this method."

	^ 'name Norway
region NO
range general
 lengths 3 4 5 6
 pattern [01]\d{2,5}
range shortCode
 example 110
 pattern 04\d{3}|1(?:1(?:[0239]|61(?:1[17]|23))|2[048]|4(?:12|[59])|7[57]|8\d\d|90)
range tollFree
 lengths 3 6
 example 110
 pattern 11(?:[023]|6\d{3})
range emergency
 lengths 3
 example 110
 pattern 11[023]
range smsServices
 lengths 5
 example 04000
 pattern 04\d{3}
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textNP [
	"PhoneDataGenerator writes this method."

	^ 'name Nepal
region NP
range general
 lengths 3 4
 pattern 1\d{2,3}
range shortCode
 example 100
 pattern 1(?:0(?:[0-36]|98)|1(?:1[1-4]|2))
range tollFree
 example 100
 pattern 1(?:0[0-36]|12)|1(?:09|11)\d
range emergency
 lengths 3
 example 100
 pattern 1(?:0[0-3]|12)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textNR [
	"PhoneDataGenerator writes this method."

	^ 'name Nauru
region NR
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 110
 pattern 1(?:1[0-2]|23|92)
range tollFree
 example 110
 pattern 11[0-2]
range emergency
 example 110
 pattern 11[0-2]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textNU [
	"PhoneDataGenerator writes this method."

	^ 'name Niue
region NU
range general
 lengths 3
 pattern [019]\d\d
range shortCode
 example 010
 pattern 01[05]|101|999
range tollFree
 example 999
 pattern 999
range carrierSpecific
 example 010
 pattern 010
range emergency
 example 999
 pattern 999
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textNZ [
	"PhoneDataGenerator writes this method."

	^ 'name New Zealand
region NZ
range general
 lengths 3 4
 pattern \d{3,4}
range shortCode
 example 018
 pattern 018|1(?:11|(?:23|94)4|3\d\d|7[03]7)|[2-57-9]\d{2,3}|6(?:161|26[0-3]|742)
range tollFree
 lengths 3
 example 111
 pattern 111
range premiumRate
 lengths 3
 example 018
 pattern 018
range emergency
 lengths 3
 example 111
 pattern 111
range smsServices
 example 018
 pattern 018|(?:1(?:23|3\d|7[03]|94)|6(?:[12]6|74))\d|[2-57-9]\d{2,3}
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textOM [
	"PhoneDataGenerator writes this method."

	^ 'name Oman
region OM
range general
 lengths 4
 pattern [19]\d{3}
range shortCode
 example 1111
 pattern 1(?:111|222|4(?:4[0-5]|50|66|7[7-9])|51[0-8])|9999|1(?:2[3-5]|3[0-2]|50)\d
range tollFree
 example 1444
 pattern 1444|999\d
range emergency
 example 1444
 pattern 1444|9999
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textPA [
	"PhoneDataGenerator writes this method."

	^ 'name Panama
region PA
range general
 lengths 3
 pattern [19]\d\d
range shortCode
 example 102
 pattern 10[2-4]|911
range tollFree
 example 911
 pattern 911
range emergency
 example 911
 pattern 911
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textPE [
	"PhoneDataGenerator writes this method."

	^ 'name Peru
region PE
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 105
 pattern 1(?:05|1[67])
range tollFree
 example 105
 pattern 1(?:05|1[67])
range emergency
 example 105
 pattern 1(?:05|1[67])
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textPF [
	"PhoneDataGenerator writes this method."

	^ 'name French Polynesia
region PF
range general
 lengths 2
 pattern 1\d
range shortCode
 example 15
 pattern 1[578]
range tollFree
 example 15
 pattern 1[578]
range emergency
 example 15
 pattern 1[578]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textPG [
	"PhoneDataGenerator writes this method."

	^ 'name Papua New Guinea
region PG
range general
 lengths 3 4 5 6 7
 pattern [01]\d{2,6}
range shortCode
 example 000
 pattern 000|1(?:1[01]|5\d\d|6\d{2,5})
range tollFree
 lengths 3
 example 000
 pattern 000|11[01]
range emergency
 lengths 3
 example 000
 pattern 000|11[01]
range smsServices
 lengths 4 5 6 7
 example 1600
 pattern 16\d{2,5}
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textPH [
	"PhoneDataGenerator writes this method."

	^ 'name Philippines
region PH
range general
 lengths 3
 pattern [19]\d\d
range shortCode
 example 112
 pattern 11[27]|911
range tollFree
 example 112
 pattern 11[27]|911
range emergency
 example 112
 pattern 11[27]|911
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textPK [
	"PhoneDataGenerator writes this method."

	^ 'name Pakistan
region PK
range general
 lengths 2 3 4
 pattern 1\d{1,3}
range shortCode
 example 15
 pattern 1(?:122|3[014]|[56])|11[2457-9]
range tollFree
 example 15
 pattern 1(?:1(?:2\d?|5)|[56])
range emergency
 example 15
 pattern 1(?:1(?:22?|5)|[56])
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textPL [
	"PhoneDataGenerator writes this method."

	^ 'name Poland
region PL
range general
 lengths 3 5 6
 pattern [19]\d\d(?:\d{2,3})?
range shortCode
 example 112
 pattern 1(?:1(?:2|61(?:11|23)|891[23])|9\d{3})|9(?:8[4-7]|9[1-9])|11[68]000
range tollFree
 lengths 3 6
 example 112
 pattern 11(?:2|6\d{3})|99[7-9]
range emergency
 lengths 3
 example 112
 pattern 112|99[7-9]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textPM [
	"PhoneDataGenerator writes this method."

	^ 'name St. Pierre & Miquelon
region PM
range general
 lengths 2 4 6
 pattern [13]\d(?:\d\d(?:\d{2})?)?
range shortCode
 example 15
 pattern 1[578]|31(?:0[0-5]|[1-689]\d)|(?:118[02-9]|3[02469])\d\d
range tollFree
 lengths 2 4
 example 15
 pattern 1[578]|310[0-245]|3(?:0\d|1[1-689])\d
range standardRate
 lengths 6
 example 118000
 pattern 118\d{3}
range premiumRate
 lengths 4
 example 3200
 pattern 3[2469]\d\d
range carrierSpecific
 lengths 4
 example 3103
 pattern 3103
range emergency
 lengths 2
 example 15
 pattern 1[578]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textPR [
	"PhoneDataGenerator writes this method."

	^ 'name Puerto Rico
region PR
range general
 lengths 3
 pattern 9\d\d
range shortCode
 example 911
 pattern 9(?:11|88)
range tollFree
 example 911
 pattern 9(?:11|88)
range emergency
 example 911
 pattern 911
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textPS [
	"PhoneDataGenerator writes this method."

	^ 'name Palestine
region PS
range general
 lengths 3 4
 pattern 1\d{2,3}
range shortCode
 example 100
 pattern 1(?:0[0-2]|122|44|66|99)
range tollFree
 lengths 3
 example 100
 pattern 1(?:0[0-2]|66)
range carrierSpecific
 lengths 4
 example 1120
 pattern 112\d
range emergency
 lengths 3
 example 100
 pattern 10[0-2]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textPT [
	"PhoneDataGenerator writes this method."

	^ 'name Portugal
region PT
range general
 lengths 3 4 6
 pattern 1\d\d(?:\d(?:\d{2})?)?
range shortCode
 example 112
 pattern 1(?:0(?:45|5[01])|1(?:[2578]|600[06])|4(?:1[45]|4)|583|6(?:1[0236]|3[02]|9[169]))|1(?:1611|59)1|1[068]78|1[08]9[16]|1(?:0[1-38]|40|5[15]|6[258]|82)0
range tollFree
 example 112
 pattern 11[257]|1(?:16\d\d|5[1589]|8[279])\d
range emergency
 lengths 3
 example 112
 pattern 11[25]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textPW [
	"PhoneDataGenerator writes this method."

	^ 'name Palau
region PW
range general
 lengths 3
 pattern 9\d\d
range shortCode
 example 911
 pattern 911
range tollFree
 example 911
 pattern 911
range emergency
 example 911
 pattern 911
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textPY [
	"PhoneDataGenerator writes this method."

	^ 'name Paraguay
region PY
range general
 lengths 3 6 7
 pattern [12459]\d\d(?:\d{3,4})?
range shortCode
 example 110
 pattern [1245][01]\d{5}|(?:1[1-9]|[245]0\d{3})\d|911
range tollFree
 lengths 3
 example 128
 pattern 128|911
range carrierSpecific
 lengths 6 7
 example 200000
 pattern [1245][01]\d{5}|[245]0\d{4}
range emergency
 lengths 3
 example 128
 pattern 128|911
range smsServices
 lengths 6 7
 example 200000
 pattern [1245][01]\d{5}|[245]0\d{4}
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textQA [
	"PhoneDataGenerator writes this method."

	^ 'name Qatar
region QA
range general
 lengths 3 4 5
 pattern [129]\d{2,4}
range shortCode
 example 100
 pattern 9(?:00|[19]\d)|(?:1|20|9[27]\d)\d\d
range tollFree
 lengths 3
 example 990
 pattern 99\d
range premiumRate
 lengths 3
 example 900
 pattern 900
range emergency
 lengths 3
 example 999
 pattern 999
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textRE [
	"PhoneDataGenerator writes this method."

	^ 'name Réunion
region RE
range general
 lengths 2 3
 pattern 1\d\d?
range shortCode
 example 15
 pattern 1(?:12|[578])
range tollFree
 example 15
 pattern 1(?:12|[578])
range emergency
 example 15
 pattern 1(?:12|[578])
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textRO [
	"PhoneDataGenerator writes this method."

	^ 'name Romania
region RO
range general
 lengths 3 4 5 6
 pattern [18]\d{2,5}
range shortCode
 example 112
 pattern 1(?:1(?:[23]|6(?:000|1(?:11|23))|8(?:(?:01|8[18])1|119|[23]00|932))|[24]\d\d|9(?:0(?:00|19)|1[19]|21|3[02]|5[178]))|8[48]\d\d
range tollFree
 lengths 3 6
 example 112
 pattern 11(?:[23]|6\d{3})
range premiumRate
 lengths 4 6
 example 1200
 pattern (?:1(?:18[39]|[24])|8[48])\d\d
range emergency
 lengths 3
 example 112
 pattern 112
range smsServices
 lengths 3 4
 example 113
 pattern 113|(?:1[24]|8[48])\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textRS [
	"PhoneDataGenerator writes this method."

	^ 'name Serbia
region RS
range general
 lengths 2 3 4 5 6
 pattern [19]\d{1,5}
range shortCode
 example 92
 pattern 1[189]\d{1,4}|9[2-4]
range tollFree
 lengths 2 3
 example 92
 pattern 112|9[2-4]
range emergency
 lengths 2 3
 example 92
 pattern 112|9[2-4]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textRU [
	"PhoneDataGenerator writes this method."

	^ 'name Russia
region RU
range general
 lengths 2 3
 pattern [01]\d\d?
range shortCode
 example 01
 pattern 112|(?:0|10)[1-4]
range tollFree
 example 01
 pattern 112|(?:0|10)[1-3]
range emergency
 example 01
 pattern 112|(?:0|10)[1-3]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textRW [
	"PhoneDataGenerator writes this method."

	^ 'name Rwanda
region RW
range general
 lengths 3
 pattern [14]\d\d
range shortCode
 example 100
 pattern 1(?:0[0-2]|1[0-24-6]|2[13]|70|99)|456
range tollFree
 example 111
 pattern 11[1245]
range emergency
 example 111
 pattern 11[12]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textSA [
	"PhoneDataGenerator writes this method."

	^ 'name Saudi Arabia
region SA
range general
 lengths 3 4 5 6
 pattern [19]\d{2,5}
range shortCode
 example 112
 pattern 1(?:1(?:00|2|6111)|410|9(?:00|1[89]|9(?:099|22|9[0-3])))|9(?:0[24-79]|11|3[379]|40|66|8[5-9]|9[02-9])
range tollFree
 lengths 3 6
 example 112
 pattern 11(?:2|6\d{3})|9(?:11|37|9[7-9])
range standardRate
 lengths 4
 example 1410
 pattern 141\d
range carrierSpecific
 lengths 3 4
 example 902
 pattern 1(?:10|41)\d|90[24679]
range emergency
 lengths 3
 example 112
 pattern 112|9(?:11|9[79])
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textSB [
	"PhoneDataGenerator writes this method."

	^ 'name Solomon Islands
region SB
range general
 lengths 3
 pattern [127-9]\d\d
range shortCode
 example 100
 pattern 1(?:[02]\d|1[12]|[35][01]|[49][1-9]|6[2-9]|7[7-9]|8[0-8])|269|777|835|9(?:[01]1|22|33|55|77|88|99)
range tollFree
 example 999
 pattern 999
range emergency
 example 999
 pattern 999
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textSC [
	"PhoneDataGenerator writes this method."

	^ 'name Seychelles
region SC
range general
 lengths 3 4
 pattern [19]\d{2,3}
range shortCode
 example 100
 pattern 1(?:[06]\d|1[0-246-8]|2[0-8]|3[13]|4[0-2]|5[15]|7[124-6]|8[158]|9[015])|9(?:6\d\d|99)
range tollFree
 lengths 3
 example 111
 pattern 1(?:1[1468]|60)|999
range emergency
 lengths 3
 example 999
 pattern 999
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textSD [
	"PhoneDataGenerator writes this method."

	^ 'name Sudan
region SD
range general
 lengths 3
 pattern 9\d\d
range shortCode
 example 999
 pattern 999
range tollFree
 example 999
 pattern 999
range emergency
 example 999
 pattern 999
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textSE [
	"PhoneDataGenerator writes this method."

	^ 'name Sweden
region SE
range general
 lengths 3 4 5 6
 pattern [1-37-9]\d{2,5}
range shortCode
 example 112
 pattern 11(?:[25]|313|6(?:00[06]|1(?:1[17]|23))|7[0-8])|2(?:2[02358]|33|4[01]|50|6[1-4])|32[13]|8(?:22|88)|9(?:0(?:00|51)0|12)|(?:11(?:4|8[02-46-9])|7\d\d|90[2-4])\d\d|(?:118|90)1(?:[02-9]\d|1[013-9])
range tollFree
 example 112
 pattern 11(?:2|(?:3|6\d)\d\d|414|77)|900\d\d
range premiumRate
 lengths 5 6
 example 72000
 pattern 11811[89]|72\d{3}
range carrierSpecific
 lengths 3
 example 220
 pattern 2(?:2[02358]|33|4[01]|50|6[1-4])|32[13]|8(?:22|88)|912
range emergency
 lengths 3 5
 example 112
 pattern 112|90000
range smsServices
 lengths 5
 example 70000
 pattern 7\d{4}
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textSG [
	"PhoneDataGenerator writes this method."

	^ 'name Singapore
region SG
range general
 lengths 3 4 5
 pattern [179]\d{2,4}
range shortCode
 example 100
 pattern 1(?:(?:[01368]\d|44)\d|[57]\d{2,3}|9(?:0[1-9]|[1-9]\d))|77222|99[02-9]|100
range tollFree
 lengths 3
 example 993
 pattern 99[359]
range emergency
 lengths 3
 example 993
 pattern 99[359]
range smsServices
 lengths 5
 example 77200
 pattern 772\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textSH [
	"PhoneDataGenerator writes this method."

	^ 'name St. Helena, Ascension & Tristan da Cunha
region SH
range general
 lengths 3 4 5
 pattern [129]\d{2,4}
range shortCode
 example 100
 pattern 1\d{2,3}|26[01]\d\d|9(?:11|99)
range tollFree
 lengths 3
 example 911
 pattern 9(?:11|99)
range emergency
 lengths 3
 example 911
 pattern 9(?:11|99)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textSI [
	"PhoneDataGenerator writes this method."

	^ 'name Slovenia
region SI
range general
 lengths 3 4 5 6
 pattern 1\d{2,5}
range shortCode
 example 112
 pattern 1(?:1(?:00[146]|[23]|6(?:000|1(?:11|23))|8(?:[08]|99))|9(?:059|1(?:0[12]|16)|5|70|87|9(?:00|[149])))|19(?:08|81)[09]
range tollFree
 example 112
 pattern 11(?:(?:0|6\d)\d\d|[23]|8\d\d?)
range emergency
 lengths 3
 example 112
 pattern 11[23]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textSJ [
	"PhoneDataGenerator writes this method."

	^ 'name Svalbard & Jan Mayen
region SJ
range general
 lengths 3 5
 pattern [01]\d\d(?:\d{2})?
range shortCode
 example 110
 pattern 04\d{3}|11[023]
range tollFree
 lengths 3
 example 110
 pattern 11[023]
range emergency
 lengths 3
 example 110
 pattern 11[023]
range smsServices
 lengths 5
 example 04000
 pattern 04\d{3}
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textSK [
	"PhoneDataGenerator writes this method."

	^ 'name Slovakia
region SK
range general
 lengths 3 4 5 6
 pattern 1\d{2,5}
range shortCode
 example 112
 pattern 1(?:1(?:2|6(?:000|111)|8[0-8])|[248]\d{3}|5[0589])
range tollFree
 lengths 3 6
 example 112
 pattern 1(?:1(?:2|6\d{3})|5[058])
range emergency
 lengths 3
 example 112
 pattern 1(?:12|5[058])
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textSL [
	"PhoneDataGenerator writes this method."

	^ 'name Sierra Leone
region SL
range general
 lengths 3 5
 pattern [069]\d\d(?:\d{2})?
range shortCode
 example 019
 pattern (?:01|99)9|60400
range tollFree
 lengths 3
 example 019
 pattern (?:01|99)9
range carrierSpecific
 lengths 5
 example 60400
 pattern 604\d\d
range emergency
 lengths 3
 example 019
 pattern (?:01|99)9
range smsServices
 lengths 5
 example 60400
 pattern 604\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textSM [
	"PhoneDataGenerator writes this method."

	^ 'name San Marino
region SM
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 113
 pattern 11[358]
range tollFree
 example 113
 pattern 11[358]
range emergency
 example 113
 pattern 11[358]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textSN [
	"PhoneDataGenerator writes this method."

	^ 'name Senegal
region SN
range general
 lengths 2 3 4 5 6
 pattern [12]\d{1,5}
range shortCode
 example 12
 pattern 1(?:1[69]|(?:[246]\d|51)\d)|2(?:0[0-246]|[12468])\d{3}|1[278]
range tollFree
 lengths 2 4 5 6
 example 17
 pattern 1(?:515|[78])|2(?:00|1)\d{3}
range standardRate
 lengths 5 6
 example 22000
 pattern 2(?:01|2)\d{3}
range premiumRate
 lengths 5 6
 example 24000
 pattern 2(?:0[246]|[468])\d{3}
range carrierSpecific
 lengths 4
 example 1400
 pattern 1[46]\d\d
range emergency
 lengths 2
 example 17
 pattern 1[78]
range smsServices
 lengths 5
 example 24000
 pattern 2[468]\d{3}
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textSO [
	"PhoneDataGenerator writes this method."

	^ 'name Somalia
region SO
range general
 lengths 3
 pattern [57-9]\d\d
range shortCode
 example 555
 pattern 555|777|888|999
range tollFree
 example 555
 pattern 555|888|999
range emergency
 example 555
 pattern 555|888|999
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textSR [
	"PhoneDataGenerator writes this method."

	^ 'name Suriname
region SR
range general
 lengths 3 4
 pattern 1\d{2,3}
range shortCode
 example 100
 pattern 1\d{2,3}
range tollFree
 lengths 3
 example 115
 pattern 115
range emergency
 lengths 3
 example 115
 pattern 115
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textSS [
	"PhoneDataGenerator writes this method."

	^ 'name South Sudan
region SS
range general
 lengths 3
 pattern 9\d\d
range shortCode
 example 999
 pattern 999
range tollFree
 example 999
 pattern 999
range emergency
 example 999
 pattern 999
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textST [
	"PhoneDataGenerator writes this method."

	^ 'name São Tomé & Príncipe
region ST
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 112
 pattern 112
range tollFree
 example 112
 pattern 112
range emergency
 example 112
 pattern 112
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textSV [
	"PhoneDataGenerator writes this method."

	^ 'name El Salvador
region SV
range general
 lengths 3 5 6
 pattern [149]\d\d(?:\d{2,3})?
range shortCode
 example 112
 pattern 1(?:1(?:2|6111)|2[136-8]|3[0-6]|9[05])|40404|9(?:1\d|29)
range tollFree
 lengths 3 6
 example 911
 pattern 116\d{3}|911
range carrierSpecific
 lengths 5
 example 40400
 pattern 404\d\d
range emergency
 lengths 3
 example 911
 pattern 91[13]
range smsServices
 lengths 5
 example 40400
 pattern 404\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textSX [
	"PhoneDataGenerator writes this method."

	^ 'name Sint Maarten
region SX
range general
 lengths 3
 pattern 9\d\d
range shortCode
 example 919
 pattern 9(?:19|88)
range tollFree
 example 919
 pattern 9(?:19|88)
range emergency
 example 919
 pattern 919
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textSY [
	"PhoneDataGenerator writes this method."

	^ 'name Syria
region SY
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 110
 pattern 11[023]
range tollFree
 example 110
 pattern 11[023]
range emergency
 example 110
 pattern 11[023]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textSZ [
	"PhoneDataGenerator writes this method."

	^ 'name Eswatini
region SZ
range general
 lengths 3
 pattern 9\d\d
range shortCode
 example 999
 pattern 999
range tollFree
 example 999
 pattern 999
range emergency
 example 999
 pattern 999
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textTC [
	"PhoneDataGenerator writes this method."

	^ 'name Turks & Caicos Islands
region TC
range general
 lengths 3
 pattern 9\d\d
range shortCode
 example 911
 pattern 9(?:11|88|99)
range tollFree
 example 911
 pattern 9(?:11|88|99)
range emergency
 example 911
 pattern 9(?:11|99)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textTD [
	"PhoneDataGenerator writes this method."

	^ 'name Chad
region TD
range general
 lengths 2
 pattern 1\d
range shortCode
 example 17
 pattern 1[78]
range tollFree
 example 17
 pattern 1[78]
range emergency
 example 17
 pattern 1[78]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textTG [
	"PhoneDataGenerator writes this method."

	^ 'name Togo
region TG
range general
 lengths 3 4
 pattern 1\d{2,3}
range shortCode
 example 110
 pattern 1(?:011|1[078]|7[127])
range tollFree
 lengths 3
 example 117
 pattern 1(?:1[78]|7[127])
range emergency
 lengths 3
 example 117
 pattern 1(?:1[78]|7[127])
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textTH [
	"PhoneDataGenerator writes this method."

	^ 'name Thailand
region TH
range general
 lengths 3 4
 pattern 1\d{2,3}
range shortCode
 example 100
 pattern 1(?:0[0-2]|1(?:0[03]|1[1-35]|2[0358]|3[03-79]|4[02-489]|5[04-9]|6[04-79]|7[03-9]|8[027-9]|9[02-9])|2(?:22|3[89]|66)|3(?:18|2[23]|3[013]|5[56]|6[45]|73)|477|5(?:0\d|4[0-37-9]|5[1-8]|6[01679]|7[12568]|8[0-24589]|9[013589])|6(?:0[0-29]|2[03]|4[3-6]|6[1-9]|7[0257-9]|8[0158]|9[014-9])|7(?:[14]9|7[27]|90)|888|9[19])
range tollFree
 example 191
 pattern 1(?:1(?:00|2[03]|3[3479]|7[67]|9[0246])|578|6(?:44|6[79]|88|9[16])|88\d|9[19])|1[15]55
range standardRate
 lengths 4
 example 1103
 pattern 1(?:1(?:03|1[15]|2[58]|3[056]|4[02-49]|5[046-9]|7[03-589]|9[57-9])|5(?:0[0-8]|4[0-378]|5[1-478]|7[156])|6(?:20|4[356]|6[1-68]|7[057-9]|8[015]|9[0457-9]))|1(?:1[68]|26|3[1-35]|5[689]|60|7[17])\d
range premiumRate
 lengths 4
 example 1113
 pattern 1(?:113|2[23]\d|5(?:09|56))
range carrierSpecific
 lengths 4
 example 1148
 pattern 114[89]
range emergency
 example 191
 pattern 1(?:669|9[19])
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textTJ [
	"PhoneDataGenerator writes this method."

	^ 'name Tajikistan
region TJ
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 101
 pattern 1(?:0[1-3]|12)
range tollFree
 example 101
 pattern 1(?:0[1-3]|12)
range emergency
 example 101
 pattern 1(?:0[1-3]|12)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textTL [
	"PhoneDataGenerator writes this method."

	^ 'name Timor-Leste
region TL
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 100
 pattern 1(?:0[02]|1[25]|2[0138]|72|9[07])
range tollFree
 example 112
 pattern 11[25]
range emergency
 example 112
 pattern 11[25]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textTM [
	"PhoneDataGenerator writes this method."

	^ 'name Turkmenistan
region TM
range general
 lengths 2
 pattern 0\d
range shortCode
 example 01
 pattern 0[1-49]
range tollFree
 example 01
 pattern 0[1-49]
range emergency
 example 01
 pattern 0[1-3]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textTN [
	"PhoneDataGenerator writes this method."

	^ 'name Tunisia
region TN
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 190
 pattern 19[078]
range tollFree
 example 190
 pattern 19[078]
range emergency
 example 190
 pattern 19[078]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textTO [
	"PhoneDataGenerator writes this method."

	^ 'name Tonga
region TO
range general
 lengths 3
 pattern 9\d\d
range shortCode
 example 911
 pattern 9(?:11|22|33|99)
range tollFree
 example 911
 pattern 9(?:11|22|33|99)
range emergency
 example 911
 pattern 9(?:11|22|33|99)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textTR [
	"PhoneDataGenerator writes this method."

	^ 'name Türkiye
region TR
range general
 lengths 3 4 5
 pattern [1-9]\d{2,4}
range shortCode
 example 110
 pattern 1(?:1(?:[02-79]|8(?:1[018]|2[0245]|3[2-4]|42|5[058]|6[06]|7[07]|8[01389]|9[089]))|3(?:37|[58]6|65)|471|5(?:07|78)|6(?:[02]6|99)|8(?:63|95))|2(?:077|268|4(?:17|23)|5(?:7[26]|82)|6[14]4|8\d\d|9(?:30|89))|3(?:0(?:05|72)|353|4(?:06|30|64)|502|674|747|851|9(?:1[29]|60))|4(?:0(?:25|3[12]|[47]2)|3(?:3[13]|[89]1)|439|5(?:43|55)|717|832)|5(?:145|290|[4-6]\d\d|772|833|9(?:[06]1|92))|6(?:236|6(?:12|39|8[59])|769)|7890|8(?:688|7(?:28|65)|85[06])|9(?:159|290)|1[2-9]\d
range tollFree
 lengths 3
 example 110
 pattern 1(?:1[02]|22|3[126]|4[04]|5[15-9]|6[18]|77|83)
range standardRate
 lengths 4
 example 2850
 pattern (?:285|542)0
range emergency
 lengths 3
 example 110
 pattern 1(?:1[02]|55)
range smsServices
 lengths 3 4
 example 144
 pattern 1(?:3(?:37|[58]6|65)|4(?:4|71)|5(?:07|78)|6(?:[02]6|99)|8(?:3|63|95))|(?:2(?:07|26|4[12]|5[78]|6[14]|8\d|9[38])|3(?:0[07]|[38]5|4[036]|50|67|74|9[16])|4(?:0[2-47]|3[389]|[48]3|5[45]|71)|5(?:14|29|[4-6]\d|77|83|9[069])|6(?:23|6[138]|76)|789|8(?:68|7[26]|85)|9(?:15|29))\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textTT [
	"PhoneDataGenerator writes this method."

	^ 'name Trinidad & Tobago
region TT
range general
 lengths 3
 pattern 9\d\d
range shortCode
 example 988
 pattern 9(?:88|9[09])
range tollFree
 example 988
 pattern 9(?:88|9[09])
range emergency
 example 990
 pattern 99[09]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textTV [
	"PhoneDataGenerator writes this method."

	^ 'name Tuvalu
region TV
range general
 lengths 3
 pattern [19]\d\d
range shortCode
 example 100
 pattern 1\d\d|911
range tollFree
 example 911
 pattern 911
range emergency
 example 911
 pattern 911
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textTW [
	"PhoneDataGenerator writes this method."

	^ 'name Taiwan
region TW
range general
 lengths 3 4
 pattern 1\d{2,3}
range shortCode
 example 100
 pattern 1(?:0[04-6]|1[0237-9]|3[389]|6[05-8]|7[07]|8(?:0|11)|9(?:1[019]|2[25]|5[057]|68|8[05]|9[15689]))
range tollFree
 example 110
 pattern 1(?:1[0289]|81\d|9(?:1[01]|2\d))
range standardRate
 example 165
 pattern 1(?:65|9(?:19|50|85|98))
range premiumRate
 lengths 3
 example 105
 pattern 10[56]
range emergency
 lengths 3
 example 110
 pattern 11[029]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textTZ [
	"PhoneDataGenerator writes this method."

	^ 'name Tanzania
region TZ
range general
 lengths 3 5
 pattern [149]\d\d(?:\d{2})?
range shortCode
 example 110
 pattern 1(?:1\d|9[09])|46400|999
range tollFree
 lengths 3
 example 110
 pattern 1(?:1[0-79]|9[09])|999
range carrierSpecific
 lengths 5
 example 46400
 pattern 464\d\d
range emergency
 lengths 3
 example 110
 pattern 11[0-245]|999
range smsServices
 lengths 5
 example 46400
 pattern 464\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textUA [
	"PhoneDataGenerator writes this method."

	^ 'name Ukraine
region UA
range general
 lengths 3 4 5 6
 pattern [189]\d{2,5}
range shortCode
 example 101
 pattern 1(?:0[1-49]|1(?:2|6(?:000|1(?:11|23))|8\d\d?)|(?:[278]|5\d)\d)|[89]00\d\d?|151|1(?:06|4\d|6)\d\d
range tollFree
 lengths 3 6
 example 101
 pattern 1(?:0[1-3]|1(?:2|6\d{3}))
range carrierSpecific
 lengths 4 5
 example 1180
 pattern (?:118|[89]00)\d\d?
range emergency
 lengths 3
 example 101
 pattern 1(?:0[1-3]|12)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textUG [
	"PhoneDataGenerator writes this method."

	^ 'name Uganda
region UG
range general
 lengths 3
 pattern 9\d\d
range shortCode
 example 999
 pattern 999
range tollFree
 example 999
 pattern 999
range emergency
 example 999
 pattern 999
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textUS [
	"PhoneDataGenerator writes this method."

	^ 'name United States
region US
range general
 lengths 3 4 5 6
 pattern [1-9]\d{2,5}
range shortCode
 example 112
 pattern 11(?:2|5[1-47]|[68]\d|7[0-57]|98)|[2-9]\d{3,5}|[2-8]11|9(?:11|33|88)
range tollFree
 lengths 3
 example 112
 pattern 112|611|9(?:11|33|88)
range standardRate
 lengths 5 6
 example 23333
 pattern 2(?:3333|(?:4224|7562|900)2|56447|6688)|3(?:1010|2665|7404)|40404|560560|6(?:0060|22639|5246|7622)|7(?:0701|3822|4666)|8(?:(?:3825|7226)5|4816)|99099
range premiumRate
 lengths 5
 example 24280
 pattern 24280|(?:381|968)35|4(?:3355|7553|8221)|5(?:(?:489|934)2|5928)|72078|(?:323|960)40|(?:276|414)63|(?:2(?:520|744)|7390|9968)9|(?:693|732|976)88|(?:3(?:556|825)|5294|8623|9729)4|(?:3378|4136|7642|8961|9979)6|(?:4(?:6(?:15|32)|827)|(?:591|720)8|9529)7
range carrierSpecific
 lengths 3 4 5
 example 211
 pattern 336\d\d|[2-9]\d{3}|[2356]11
range emergency
 lengths 3
 example 112
 pattern 112|911
range smsServices
 lengths 5 6
 example 20000
 pattern [2-9]\d{4,5}
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textUY [
	"PhoneDataGenerator writes this method."

	^ 'name Uruguay
region UY
range general
 lengths 3 4 5
 pattern [19]\d{2,4}
range shortCode
 example 104
 pattern 1(?:0[4-9]|1[2368]|2[0-3568]|787|997\d?)|911
range tollFree
 lengths 3
 example 128
 pattern 128|911
range standardRate
 lengths 4
 example 1780
 pattern 178\d
range emergency
 lengths 3
 example 128
 pattern 128|911
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textUZ [
	"PhoneDataGenerator writes this method."

	^ 'name Uzbekistan
region UZ
range general
 lengths 2 3 5
 pattern [04]\d(?:\d(?:\d{2})?)?
range shortCode
 example 01
 pattern 0(?:0[1-3]|[1-3]|50)|45400
range tollFree
 lengths 2 3
 example 01
 pattern 0(?:0[1-3]|[1-3]|50)
range carrierSpecific
 lengths 5
 example 45400
 pattern 454\d\d
range emergency
 lengths 2 3
 example 01
 pattern 0(?:0[1-3]|[1-3]|50)
range smsServices
 lengths 5
 example 45400
 pattern 454\d\d
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textVA [
	"PhoneDataGenerator writes this method."

	^ 'name Vatican City
region VA
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 112
 pattern 11[2358]
range tollFree
 example 112
 pattern 11[2358]
range emergency
 example 112
 pattern 11[2358]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textVC [
	"PhoneDataGenerator writes this method."

	^ 'name St. Vincent & Grenadines
region VC
range general
 lengths 3
 pattern 9\d\d
range shortCode
 example 911
 pattern 9(?:11|88|99)
range tollFree
 example 911
 pattern 9(?:11|88|99)
range emergency
 example 911
 pattern 9(?:11|99)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textVE [
	"PhoneDataGenerator writes this method."

	^ 'name Venezuela
region VE
range general
 lengths 3
 pattern [19]\d\d
range shortCode
 example 112
 pattern 1(?:12|71)|911
range tollFree
 example 112
 pattern 1(?:12|71)|911
range emergency
 example 112
 pattern 1(?:12|71)|911
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textVG [
	"PhoneDataGenerator writes this method."

	^ 'name British Virgin Islands
region VG
range general
 lengths 3
 pattern 9\d\d
range shortCode
 example 911
 pattern 9(?:11|88|99)
range tollFree
 example 911
 pattern 9(?:11|88|99)
range emergency
 example 911
 pattern 9(?:11|99)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textVI [
	"PhoneDataGenerator writes this method."

	^ 'name U.S. Virgin Islands
region VI
range general
 lengths 3
 pattern 9\d\d
range shortCode
 example 911
 pattern 9(?:11|88)
range tollFree
 example 911
 pattern 9(?:11|88)
range emergency
 example 911
 pattern 911
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textVN [
	"PhoneDataGenerator writes this method."

	^ 'name Vietnam
region VN
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 113
 pattern 11[3-5]
range tollFree
 example 113
 pattern 11[3-5]
range emergency
 example 113
 pattern 11[3-5]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textVU [
	"PhoneDataGenerator writes this method."

	^ 'name Vanuatu
region VU
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 112
 pattern 112
range tollFree
 example 112
 pattern 112
range emergency
 example 112
 pattern 112
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textWF [
	"PhoneDataGenerator writes this method."

	^ 'name Wallis & Futuna
region WF
range general
 lengths 2
 pattern 1\d
range shortCode
 example 15
 pattern 1[578]
range tollFree
 example 15
 pattern 1[578]
range emergency
 example 15
 pattern 1[578]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textWS [
	"PhoneDataGenerator writes this method."

	^ 'name Samoa
region WS
range general
 lengths 3
 pattern [19]\d\d
range shortCode
 example 111
 pattern 1(?:1[12]|2[0-6]|[39]0)|9(?:11|9[4-79])
range tollFree
 example 911
 pattern 9(?:11|9[4-69])
range carrierSpecific
 example 120
 pattern 12[0-6]
range emergency
 example 911
 pattern 9(?:11|9[4-69])
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textXK [
	"PhoneDataGenerator writes this method."

	^ 'name Kosovo
region XK
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 112
 pattern 1(?:12|9[2-4])
range tollFree
 example 112
 pattern 1(?:12|9[2-4])
range emergency
 example 112
 pattern 1(?:12|9[2-4])
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textYE [
	"PhoneDataGenerator writes this method."

	^ 'name Yemen
region YE
range general
 lengths 3
 pattern 1\d\d
range shortCode
 example 191
 pattern 19[1459]
range tollFree
 example 191
 pattern 19[1459]
range emergency
 example 191
 pattern 19[1459]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textYT [
	"PhoneDataGenerator writes this method."

	^ 'name Mayotte
region YT
range general
 lengths 2 3
 pattern 1\d\d?
range shortCode
 example 15
 pattern 1(?:12|5)
range tollFree
 example 15
 pattern 1(?:12|5)
range emergency
 example 15
 pattern 1(?:12|5)
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textZA [
	"PhoneDataGenerator writes this method."

	^ 'name South Africa
region ZA
range general
 lengths 3 4 5
 pattern [134]\d{2,4}
range shortCode
 example 107
 pattern 1(?:0(?:1(?:11|77)|20|7)|1[12]|77(?:3[237]|[45]7|6[279]|9[26]))|[34]\d{4}
range tollFree
 lengths 3 5
 example 112
 pattern 1(?:01\d\d|12)
range standardRate
 lengths 5
 example 30782
 pattern 3(?:078[23]|7(?:064|567)|8126)|4(?:394[16]|7751|8837)|4[23]699
range premiumRate
 lengths 5
 example 41348
 pattern 41(?:348|851)
range carrierSpecific
 lengths 3
 example 111
 pattern 111
range emergency
 lengths 3 5
 example 112
 pattern 1(?:01(?:11|77)|12)
range smsServices
 lengths 5
 example 30000
 pattern [34]\d{4}
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textZM [
	"PhoneDataGenerator writes this method."

	^ 'name Zambia
region ZM
range general
 lengths 3
 pattern [19]\d\d
range shortCode
 example 112
 pattern 112|99[139]
range tollFree
 example 112
 pattern 112|99[139]
range emergency
 example 112
 pattern 112|99[139]
'
]

{ #category : 'generated data' }
PhoneShortNumberData >> textZW [
	"PhoneDataGenerator writes this method."

	^ 'name Zimbabwe
region ZW
range general
 lengths 3 5
 pattern [139]\d\d(?:\d{2})?
range shortCode
 example 112
 pattern 11[2469]|3[013-57-9]\d{3}|9(?:5[023]|6[0-25]|9[3-59])
range tollFree
 lengths 3
 example 112
 pattern 112|9(?:5[023]|61|9[3-59])
range premiumRate
 lengths 5
 example 30000
 pattern 3[013-57-9]\d{3}
range carrierSpecific
 lengths 3
 example 114
 pattern 114|9(?:5[023]|6[0-25])
range emergency
 lengths 3
 example 112
 pattern 112|99[3-59]
'
]
