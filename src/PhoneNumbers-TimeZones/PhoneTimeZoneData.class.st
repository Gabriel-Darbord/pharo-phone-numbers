"
I hold the time zones of numbers. A value is one or several names of the time zone database, with `&` between them.

`PhoneDataGenerator` writes my methods from the file `timezones/map_data.txt` of [libphonenumber](https://github.com/google/libphonenumber). `version` says from which release. This data is Copyright (C) The Libphonenumber Authors, under the [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0), and not under the licence of the code of this project.

```smalltalk
PhoneTimeZoneData new textAt: '61'
```
"
Class {
	#name : 'PhoneTimeZoneData',
	#superclass : 'PhonePrefixData',
	#category : 'PhoneNumbers-TimeZones-Data',
	#package : 'PhoneNumbers-TimeZones',
	#tag : 'Data'
}

{ #category : 'updating' }
PhoneTimeZoneData class >> updateWith: aGenerator [

	aGenerator generateTimeZonesFrom: 'timezones/map_data.txt' into: self
]

{ #category : 'generated data' }
PhoneTimeZoneData class >> version [
	"PhoneDataGenerator writes this method."

	^ '9.0.46'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> keyList [
	"PhoneDataGenerator writes this method."

	^ '1 7 20 27 30 31 32 33 34 36 39 40 41 43 44 45 46 47 48 49
51 52 53 54 55 56 57 58 60 61 62 63 64 65 66 81 82 84 86 90
91 92 93 94 95 98 211 212 213 216 218 220 221 222 223 224 225 226 227 228
229 230 231 232 233 234 235 236 237 238 239 240 241 242 243 244 245 246 247 248
249 250 251 252 253 254 255 256 257 258 260 261 262 263 264 265 266 267 268 269
290 291 297 298 299 350 351 352 353 354 355 356 357 358 359 370 371 372 373 374
375 376 377 378 380 381 382 383 385 386 387 389 420 421 423 500 501 502 503 504
505 506 507 508 509 590 591 592 593 594 595 596 597 598 599 670 672 673 674 675
676 677 678 679 680 681 682 683 685 686 687 688 689 690 691 692 850 852 853 855
856 880 886 960 961 962 963 964 965 966 967 968 970 971 972 973 974 975 976 977
992 993 994 995 996 998 '
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text1 [
	"PhoneDataGenerator writes this method."

	^ 'America/Adak&America/Anchorage&America/Anguilla&America/Antigua&America/Barbados&America/Boise&America/Cayman&America/Chicago&America/Denver&America/Dominica&America/Edmonton&America/Fort_Nelson&America/Grand_Turk&America/Grenada&America/Halifax&America/Jamaica&America/Juneau&America/Los_Angeles&America/Lower_Princes&America/Montserrat&America/Nassau&America/New_York&America/North_Dakota/Center&America/Phoenix&America/Port_of_Spain&America/Puerto_Rico&America/Regina&America/Santo_Domingo&America/St_Johns&America/St_Kitts&America/St_Lucia&America/St_Thomas&America/St_Vincent&America/Toronto&America/Tortola&America/Vancouver&America/Winnipeg&Atlantic/Bermuda&Pacific/Guam&Pacific/Honolulu&Pacific/Pago_Pago&Pacific/Saipan|1
America/New_York|:1201-2 4 5 3-1 3-1 3 4 2 2 3 5-1 8 4 8 7 2-1 2 4 7 18-1 2-1 8 2 2 4 3 2 3-1 2 4 3 8 4-1 11-1 16 6 15 3 3 3 2-1 6 15 6 3 2 3 15 7 2 3 3 6 18 6 5 3-2 22 11 10 6 3-1 3 8 3-1 17 3-1 2-1 4 2-1 14 9 5-1 10 11 11 2-1 5 17-1 2 10-2 6 3-1 4 2 6 3 11 3 5 3 5-2 2 7 5 16-2 6 2-2 7 5 2 7 3-1 4 2 3 2 4 2-1 2-1 2-3 13 26 2 2 2 2 2 3 2 10-1 4 3 4 2 4-1 6 5 14 5 2 4 5 :142323 10 14 2 13 :1423202 7 8-1 6 21-2 6-1 3 5-1 2-2 5 6-1 3-1 3 2 8 9 2 10-1 5 5 15-3 3 8 8 13 13-1 4 6 19-1 2-1 6 3 5 3-1 8 2 14-1 17 2 16 4-1 2 11 4 6 7 4-1 4 6 6 3 4 3-1 3 5 3 4-2 8 7 8 3-1 17 3 2 2-1 4 5 4 11-1 3 30-1 4 6 2 12 3 2-1 5 2 8-3 6-1 3-1 3 4-1 3 4 3 3 6 3-1 2 4 4 2 2-1 2 16-1 3-1 13 3-2 3 7-1 2 10 2-1 5-3 6 2 6-2 5 8 6 2 6 5 2-1 4 19 2 14 7 4 10
America/Winnipeg|:1204 227 43 110 :1807223 51 193-1 14 66 179 10 197 59711
America/Chicago|:1205 5 4 3-1 6-1 3 7 16 3 2 6 12 7 27-1 3 2 2 2-2 5 2 4 3 3 9 7 8 41 3 4 5 3 6 7 2 15 17 5 10 22 3 3 5 3 16 3 5 18 6 9-1 7 21 7 4 3 3 2 9-1 6 5 10 8-1 2 20 7 19 4-1 2 11 4-1 6 26 6 4 6 6 21 9-2 13 2 15 23 2 29 2 10 5 2 11 5 2 2 5 7 4 16 3 4 6 :121988 4-2 5074 33465 2-1 33 9553-1 2 11117 5 3776 20 2 2 21 18 :1219226-1 15 19 2 22-1 13 23 2-2 19 17 3 4 5 18-1 2 2-1 29 13 22 2-1 7-2 2-1 36 18 17 10 37 64 2-2 27 6 11 21 5 3 2 17-2 2 3-2 2 3 9-1 6 2 4 12 33 2 6-1 7-1 11-2 6-2 4-1 77 6-1 9 5 3 3 4 2 7 50206 28 6-1 3 2 5 4 8 6 8-1 8 16 35 2 3 5 11 8 3 19 4-1 4 2 20 17 7 2-3 18 10 11 4 8 27 2 2-2 6-1 3 4 5 7 9 12 11 11-1 20 4 6-1 10-1 6 5 2 6 6 2 11 13 16 18-1 19-1 7-3 3 2-1 5 6 7-3 3 6-1 3-2 23 3-3 3-1 11-1 3 6 12 2 13 2 4-2 2 9 3 3 20 2-3 3 33 23 303784 124 30305 16 4 3-2 3 3 2 22 4-2 9 3-1 9 13 13 2 9-2 5 17 25-1 2 3 8 3 10 28-1 2 4 16 24 15 11 30 4 7 4 10 29 7 5 4 12 12 2 2-1 20 2 16 3-1 8 47-1 3 6 9 4 6 6 4 2 7-1 2 3 18 39 7 3 7-2 2 18 4 3-1 4 39 3-1 11-1 4-1 5 26 6 4-1 2 5-2 390 94813 5 7 2 27-1 19 4 6 6 3-2 2 4 5 4-1 8 17-1 4 15 4 2 3 3-1 5 3-1 2 4 2 12 3 2-1 9 25-1 2 9 7 2 2 4 2 8-1 8 5-2 14 7 28 3 2 8 9 17 6 5 18 14 18-1 8 6 10 10-2 3 16 41 6 8-1 3 4 2 3 3 2-1 9 6 2-3 3 6-2 5 2 2 2 34 4-2 3-1 2 7 2 3-1 8 7 10 10 54 5 13 3 110417-1 15-1 33 2 13 14 21 5-1 56 71 31 33 67 4 15 70 4 11 5 9 7 23 28 12 25-1 22 37215 6 2 5 2 2-1 3 4-2 2 11 3-1 4-2 6 2-1 2 2 2 2 2 2 5 3 12-1 9 5 8-1 4 5 3 5 9 20-1 6 8-1 3 4 3 6 3 2 18-1 3 3-1 5 15 16 2 4 3 12-1 2 8 2 2-1 2 2-1 3 11 6 3-2 2 6 2 6 4 25 9 4-3 4-1 2-1 11 15-2 2 11-3 10-1 3 5 5 10-1 2-1 18 3 9 4 10-1 6 4 14-1 15 6 15-1 6 5-1 17 5 11 2-1 2 2 18 2 14-1 2 9 7 2 5-1 14-2 2 16 2 2-1 2 2 3 7 17-1 3 2 7-2 11-1 55270 298 100 90 21 2 3 49 35-1 11 57
America/Los_Angeles|:1206 3 4 40 26 44 18 9 10 9 39 7 9-1 17 16 45 6-1 20 11 18 3 2 55 7 2 22 7 4 8 33 5 7 11 13 9 13 45 13 2 11 9 18 51 7 9 24 2 20 :13102-7 :120866 56666-1 2 47 3 3 :1208215 30 10 7-1 2 2 23 2 12-1 132 6 3 2 9 19 80 40 14 13 2 15 11 8 17 6-1 3-1 4 8 5 39 3 9 7 3 4 3-1 4 6-1 7 7-1 19-1 16 8 32 7-1 2 41 9 11 16 2 19 566217 30 2-1 4 3 6 4 15 2 6 11 3 2 9 15 32 3 12 16 8 7-1 31-2 3 4 13 5 3 8 2 7 3 9 43 12 7 31 2 9 2 34-4 9-1 21 16-1 3 7 2-3 31-2 4-1 10-1 4 4-1 3-3 9 8-2 5-1 4-2 2-1 13 30-3 2 6 2 4 2 18 3 75 26-1 10
America/Toronto|:1226 23 14 10 16 54 11 11 2 15 34 2 19-1 12 18 46 5 29 31 2 32 34 36 22 37 11 54 12 54 32 37 :1867979
America/Vancouver|:1236 14 7 347 68 106 :1867334 59 63 80 97 34-1 325
America/Nassau|:1242
America/Barbados|:1246
America/Anguilla|:1264
America/Antigua|:1268
America/Tortola|:1284
America/Denver|:1303 4 78 21 29 70 70 144-1 28 53 114 55 13 :12083 :120823 5 14 4 6 20-1 12-1 2-1 9935 :1208201 20 5-2 13-1 7-2 2-1 4 20 19 104-2 4 2 3 2 5 12 2 3 2 2 2 10-3 4 13-1 2 3 6 5 6 10 9-1 20-1 2-1 3-1 3-1 2 3 5-2 3 7-2 2 4-1 7 2-2 6 7 6 14 2 4-1 2 3 3 2 3 10 4 2 14 5-1 3 3 11 2 6 2-1 3 4 3 29 11 5 5 16 3 2-2 5 20 16 7 4 5-1 23-1 7-1 22 3 2 2 9-1 3-1 6 6 2 2-1 2 3 3 2 5-1 34 2 3-2 99239 19 8 20 2 43 25 42 29 9 4 110 77 7 2-1 2 30 97 10 102 8 232490 101 408 8 63320 14 32 24 62-2 4-1 7 19 7 7 2-1 2-1 5 16 15-1 24 29 90 4 6 9 48-1 2 22 7 12 31-7 22 10 32 4 32 14 22 8 25 31 41 14412 8 80841 2 63 166 27 40 44 8 9 39 141 60 48 73792 10188 38 9
America/Regina|:1306 333
America/St_Thomas|:1340
America/Cayman|:1345
America/Edmonton|:1368 35 184 193 45 :1250242 19-2 78-1 2 3 70 6 2-3 61 230 55 8 2-1 2-1 616799 82 26 82 95-2 46 63
America/Halifax|:1428 78 276 120 :1418937 49
Atlantic/Bermuda|:1441
America/Grenada|:1473
America/Phoenix|:1480 40 82 21 305
America/Denver&America/North_Dakota/Center|:1605 96
America/Grand_Turk|:1649
America/Jamaica|:1658 218
America/Montserrat|:1664
Pacific/Saipan|:1670
Pacific/Guam|:1671
Pacific/Pago_Pago|:1684
America/Halifax&America/St_Johns|:1709
America/Lower_Princes|:1721
America/St_Lucia|:1758
America/Dominica|:1767
America/Boise&America/Los_Angeles|:1775 211 :12082 3-1 3 :120830-1 10 7-1 22 3-1 2 2-5 :1208320 5 3-2 2 3 6 6-2 6 3 3 2-1 4-2 2 2 5-1 6-1 6-3 3-1 4-2 2 13 6-1 2 2 2-1 4 2 3-1 2 2-2 5 2 2 4 5-2 3 3 2 221-2 5-1 13 2 5-2 8-1 21 3-1 3-1 12-1 5 65 5-2 4 2-1 3 4-2 2-1 12 3-2 3
America/St_Vincent|:1784
America/Puerto_Rico|:1787 152
Pacific/Honolulu|:1808 :1907581
America/Santo_Domingo|:1809 20 20
America/Fort_Nelson|:1867
America/Port_of_Spain|:1868
America/St_Kitts|:1869
America/Puerto_Rico&America/St_Johns|:1879
America/Adak&America/Anchorage|:1907
America/Juneau|:190722 2 3 6 12 :1907209 3 18 2 3 15 2 5-1 2 2 2 5 14 16 2 5 11 26-3 3-3 5 3 13-3 2 10 36 18-1 20 2 9 5 7-2 2 5 27-1 20 18-2 4 2 11 6 36 9 13 2 31 6 5 6 2 18 9 4 2 4 9-1 2-2 19 4 2 4 4 3 3 3-1 32 4 4 5 6-1 10 16 6 9 9 3 34 37 17
America/Denver&America/Phoenix|:1928283 389-2 3 9 11-1 26-1 3-1 26 26 6 84
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text20 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Cairo|:20
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text211 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Nairobi|:211
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text212 [
	"PhoneDataGenerator writes this method."

	^ 'Atlantic/Canary|:212
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text213 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Paris|:213
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text216 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Tunis|:216
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text218 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Bucharest|:218
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text220 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Banjul|:220
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text221 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Dakar|:221
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text222 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Nouakchott|:222
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text223 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Bamako|:223
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text224 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Conakry|:224
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text225 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Abidjan|:225
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text226 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Ouagadougou|:226
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text227 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Niamey|:227
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text228 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Lome|:228
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text229 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Porto-Novo|:229
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text230 [
	"PhoneDataGenerator writes this method."

	^ 'Indian/Mauritius|:230
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text231 [
	"PhoneDataGenerator writes this method."

	^ 'Atlantic/Reykjavik|:231
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text232 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Freetown|:232
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text233 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Accra|:233
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text234 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Lagos|:234
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text235 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Ndjamena|:235
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text236 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Bangui|:236
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text237 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Douala|:237
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text238 [
	"PhoneDataGenerator writes this method."

	^ 'Atlantic/Cape_Verde|:238
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text239 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Sao_Tome|:239
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text240 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Malabo|:240
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text241 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Libreville|:241
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text242 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Brazzaville|:242
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text243 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Kinshasa&Africa/Lubumbashi|:243 :2438-1
Africa/Kinshasa|:2431 2-3
Africa/Lubumbashi|:2432
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text244 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Luanda|:244
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text245 [
	"PhoneDataGenerator writes this method."

	^ 'Atlantic/Reykjavik|:245
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text246 [
	"PhoneDataGenerator writes this method."

	^ 'Indian/Chagos|:246
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text247 [
	"PhoneDataGenerator writes this method."

	^ 'Atlantic/St_Helena|:247
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text248 [
	"PhoneDataGenerator writes this method."

	^ 'Indian/Mahe|:248
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text249 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Khartoum|:249
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text250 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Kigali|:250
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text251 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Addis_Ababa|:251
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text252 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Mogadishu|:252
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text253 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Djibouti|:253
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text254 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Nairobi|:254
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text255 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Dar_es_Salaam|:255
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text256 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Kampala|:256
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text257 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Bujumbura|:257
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text258 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Maputo|:258
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text260 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Lusaka|:260
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text261 [
	"PhoneDataGenerator writes this method."

	^ 'Indian/Antananarivo|:261
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text262 [
	"PhoneDataGenerator writes this method."

	^ 'Indian/Mayotte&Indian/Reunion|:262 :26280
Indian/Mayotte|:26263 :262269 :2622689 4404 2305 80 291
Indian/Reunion|:26269 12-1 6-1 :262262-1 :2622688 4404 2307 80 283-1
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text263 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Harare|:263
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text264 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Windhoek|:264
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text265 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Blantyre|:265
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text266 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Maseru|:266
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text267 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Gaborone|:267
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text268 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Mbabane|:268
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text269 [
	"PhoneDataGenerator writes this method."

	^ 'Indian/Comoro|:269
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text27 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Johannesburg|:27
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text290 [
	"PhoneDataGenerator writes this method."

	^ 'Atlantic/St_Helena|:290
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text291 [
	"PhoneDataGenerator writes this method."

	^ 'Africa/Asmera|:291
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text297 [
	"PhoneDataGenerator writes this method."

	^ 'America/Aruba|:297
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text298 [
	"PhoneDataGenerator writes this method."

	^ 'Atlantic/Faeroe|:298
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text299 [
	"PhoneDataGenerator writes this method."

	^ 'America/Godthab&America/Scoresbysund&America/Thule|:299
America/Godthab|:2991-5 2-1
America/Thule|:29997
America/Scoresbysund|:29999
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text30 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Athens|:30
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text31 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Amsterdam|:31
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text32 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Brussels|:32
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text33 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Paris|:33
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text34 [
	"PhoneDataGenerator writes this method."

	^ 'Atlantic/Canary&Europe/Madrid|:34
Europe/Madrid|:344-5
Atlantic/Canary|:34822 5-1 94 6
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text350 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Gibraltar|:350
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text351 [
	"PhoneDataGenerator writes this method."

	^ 'Atlantic/Azores&Europe/Lisbon|:351 :3511 2 3-3
Europe/Lisbon|:3512
Atlantic/Azores|:351292 3-1
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text352 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Luxembourg|:352
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text353 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Guernsey&Europe/Isle_of_Man&Europe/London|:353 :353539253
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text354 [
	"PhoneDataGenerator writes this method."

	^ 'Atlantic/Reykjavik|:354
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text355 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Tirane|:355
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text356 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Malta|:356
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text357 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Nicosia|:357
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text358 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Helsinki&Europe/Mariehamn|:358 :3584 3 :35810 10 9-1 9 11 10 20
Europe/Helsinki|:3581-2 2-1 2-1
Europe/Mariehamn|:35818
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text359 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Sofia|:359
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text36 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Budapest|:36
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text370 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Bucharest|:370
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text371 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Bucharest|:371
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text372 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Bucharest|:372
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text373 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Chisinau|:373
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text374 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Yerevan|:374
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text375 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Moscow|:375
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text376 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Andorra|:376
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text377 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Monaco|:377
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text378 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/San_Marino|:378
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text380 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Kyiv|:380
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text381 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Belgrade|:381
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text382 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Podgorica|:382
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text383 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Belgrade|:383
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text385 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Zagreb|:385
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text386 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Ljubljana|:386
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text387 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Sarajevo|:387
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text389 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Skopje|:389
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text39 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Rome&Europe/Vatican|:39 :391 2 2 3 :390878
Europe/Rome|:390 4 3
Europe/Vatican|:3906698
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text40 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Bucharest|:40
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text41 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Zurich|:41
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text420 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Prague|:420
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text421 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Bratislava|:421
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text423 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Vaduz|:423
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text43 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Vienna|:43
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text44 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Guernsey&Europe/Isle_of_Man&Europe/Jersey&Europe/London|:44
Europe/London|:441-1
Europe/Guernsey&Europe/Isle_of_Man&Europe/London|:443 2 3-1 :4470-5 2-2 :44760 2-1 2-3 :447640-1 2-1 2 47 6
Europe/Guernsey|:441481
Europe/Jersey|:441534
Europe/Isle_of_Man|:441624
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text45 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Copenhagen|:45
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text46 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Stockholm|:46
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text47 [
	"PhoneDataGenerator writes this method."

	^ 'Arctic/Longyearbyen&Europe/Oslo|:47
Europe/Oslo|:470 2-7
Arctic/Longyearbyen|:4779
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text48 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Warsaw|:48
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text49 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Berlin|:49
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text500 [
	"PhoneDataGenerator writes this method."

	^ 'Atlantic/Stanley|:500
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text501 [
	"PhoneDataGenerator writes this method."

	^ 'America/Belize|:501
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text502 [
	"PhoneDataGenerator writes this method."

	^ 'America/Guatemala|:502
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text503 [
	"PhoneDataGenerator writes this method."

	^ 'America/El_Salvador|:503
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text504 [
	"PhoneDataGenerator writes this method."

	^ 'America/Tegucigalpa|:504
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text505 [
	"PhoneDataGenerator writes this method."

	^ 'America/Chicago|:505
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text506 [
	"PhoneDataGenerator writes this method."

	^ 'America/Costa_Rica|:506
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text507 [
	"PhoneDataGenerator writes this method."

	^ 'America/Panama|:507
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text508 [
	"PhoneDataGenerator writes this method."

	^ 'America/Miquelon|:508
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text509 [
	"PhoneDataGenerator writes this method."

	^ 'America/Port-au-Prince|:509
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text51 [
	"PhoneDataGenerator writes this method."

	^ 'America/Lima|:51
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text52 [
	"PhoneDataGenerator writes this method."

	^ 'America/Cancun&America/Ciudad_Juarez&America/Matamoros&America/Mazatlan&America/Mexico_City&America/New_York&America/Ojinaga&America/Tijuana|:52
America/Mexico_City|:522-3 2-2 :52618 45 8 3-3
America/Mazatlan|:5262-2 5 :52311 8 4-2 2 62 223-3 36-2 4 2-1 2 5-2 3-1 14
America/Mexico_City&America/Tijuana|:52200
America/Mexico_City&America/New_York|:52201
America/Tijuana|:52616 30 12 3 3-1 21
America/Ojinaga|:52626
America/Mazatlan&America/Mexico_City|:52649
America/Ciudad_Juarez|:52656
America/Matamoros|:52867 10-1 16 5
America/Cancun|:52983-1 3 11
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text53 [
	"PhoneDataGenerator writes this method."

	^ 'America/Havana|:53
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text54 [
	"PhoneDataGenerator writes this method."

	^ 'America/Buenos_Aires|:54
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text55 [
	"PhoneDataGenerator writes this method."

	^ 'America/Manaus&America/Noronha&America/Rio_Branco&America/Sao_Paulo|:55
America/Sao_Paulo|:551-3 3-1 :5550-1 2-2 6-3 26 6 2-1 :559132 66 :5591301 7 3 23 10 2 26-1 2 2 23 591-2 5-1 1353-2 637 341 2-1 7 639 10-1 :55673480 20047 218594-2 869 12 24 3-2 5-1 33-1 2 45-1 10 50-1 2 10 5 112 10-2 28-2 2 11 31 14-1 11 2 4 5 22 25-4 9 27 35 49-1 11 4 12 3-1 21 3-1 3 27 2 17-1 29 3 2 18-1 2 14 2-1 11-1 2 4-1 6 2-1 5 4-2 6 211 2 61-1 3 34 5819-4 5045 7092 21 894-1 45-2 3 155 280 3 7 2-1 2-1 34 5-2 4 11 8 7 4 3-2 137-2 56 6017-3 27-1 39-1 39-4 41 25-1 4 2 2104 2 909-1 3 2 204 79 8 2-1 3 4 12-2 2 2 27-2 13 3 3-1 6 39-4 56 287-1 6-2 6053-2 38-1 49 36 24-2 3 2
America/Manaus|:559 :5565-2 2 :55553682
America/Rio_Branco|:5568
America/Noronha|:55812 2-1 2 2 :558131 4 2-2 :5581300 6 17 4-2 4 2-1 2-2 20-1 5 :55813013 3-2 4 2 3 2 13-2 3 7 2-2 12 15 13 102 6 2-3 4 3-2 20 5-3 2 8-5 37 6-4 3 2 6 3 5 11 6-3 21 3-1 36 5 2-1 2 10 10 10 10 10 10 5 3-2 6 124 3 7 2 8 10 9 11 2 2 3 3 10 6-2
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text56 [
	"PhoneDataGenerator writes this method."

	^ 'America/Santiago|:56 :561-8
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text57 [
	"PhoneDataGenerator writes this method."

	^ 'America/Bogota|:57
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text58 [
	"PhoneDataGenerator writes this method."

	^ 'America/Caracas|:58
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text590 [
	"PhoneDataGenerator writes this method."

	^ 'America/Guadeloupe|:590
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text591 [
	"PhoneDataGenerator writes this method."

	^ 'America/La_Paz|:591
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text592 [
	"PhoneDataGenerator writes this method."

	^ 'America/Guyana|:592
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text593 [
	"PhoneDataGenerator writes this method."

	^ 'America/Guayaquil&Pacific/Galapagos|:593 :5931 :59352
America/Guayaquil|:5932-5 2
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text594 [
	"PhoneDataGenerator writes this method."

	^ 'America/Cayenne|:594
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text595 [
	"PhoneDataGenerator writes this method."

	^ 'America/Asuncion|:595
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text596 [
	"PhoneDataGenerator writes this method."

	^ 'America/Martinique|:596
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text597 [
	"PhoneDataGenerator writes this method."

	^ 'America/Paramaribo|:597
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text598 [
	"PhoneDataGenerator writes this method."

	^ 'America/Montevideo|:598
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text599 [
	"PhoneDataGenerator writes this method."

	^ 'America/Curacao&America/Kralendijk|:599
America/Kralendijk|:5993-1 3
America/Curacao|:5996 3
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text60 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Kuching|:60
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text61 [
	"PhoneDataGenerator writes this method."

	^ 'Australia/Adelaide&Australia/Brisbane&Australia/Eucla&Australia/Lord_Howe&Australia/Perth&Australia/Sydney&Indian/Christmas&Indian/Cocos|:61
Australia/Sydney|:611-3 3 :618513-1 :6185124-2 :61851205 25 2-2
Australia/Adelaide&Australia/Perth|:6186-3 :61855 :618510 :6185112-1 8 6-2 :61851100 16 3 21-4 12 2 27 2 22 12 6-2 2 5-3
Australia/Brisbane|:61731 :617303 2 2-1 14-1 3 9-1 6 8 3 2 5 2-1 7-3 16 :6172101-3 914-1 21-1 5 15 5-3 27-1 194-1 3-1 4 16 3 3 8 3 9 61-4 4 3 20-1 8 9 3-2 3 33 47 6-2 65 33-2 18 82 29 34 4 8 5 59 13-1 3-1 5 4-1 2-1 4 2 75 :61721000-3 9597 40-1 2 8 8 264 15 54 2103 4 1874-3 702 726-2 3 268-3 1108 560 11 751-2 48-1 314 :617459978
Australia/Perth|:618511 :6185109 11 :61851087 137-2
Indian/Cocos|:6189162 :61851002 29 29 29 29 58 47 40480
Indian/Christmas|:6189164 :61851001 29 29 29 29 29 29 29 18 13 40723
Australia/Lord_Howe|:61255053 90 70 67 27 62 44 155 368-1 9143-2 17 65 87 45 45 265 26 366
Australia/Adelaide&Australia/Eucla&Australia/Perth|:61890393 2
Australia/Adelaide&Australia/Perth&Indian/Christmas|:61891006-3 140 29 3 28 54 49 14 49 81 41 203-1 9-2
Australia/Adelaide&Australia/Perth&Indian/Cocos|:61891010-2 17 93 28 29 3 28 54 44 14 46 60 70 204 257
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text62 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Jakarta&Asia/Jayapura&Asia/Makassar|:62
Asia/Jakarta&Asia/Makassar|:621 :6280 :62007 372 79 58 23 272 7-1 5 5 2 2-1 5 14 15 8 11
Asia/Jakarta|:622 4-2 :6231-4 18 3 :62513 2 4 3 3 3 392 38 5 16
Asia/Makassar|:624 :6236-2 16-1 :62511-1 5-1 8-1
Asia/Jayapura|:6290-2 6 :62951 4-2 5 4-1 2 2 4
Asia/Jayapura&Asia/Makassar|:62403
Asia/Jakarta&Asia/Jayapura|:62915 37
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text63 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Manila|:63
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text64 [
	"PhoneDataGenerator writes this method."

	^ 'Pacific/Auckland&Pacific/Chatham|:64
Pacific/Auckland|:641-8
Pacific/Chatham|:64330
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text65 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Singapore|:65
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text66 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Bangkok|:66
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text670 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Dili|:670
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text672 [
	"PhoneDataGenerator writes this method."

	^ 'Pacific/Norfolk|:672
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text673 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Brunei|:673
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text674 [
	"PhoneDataGenerator writes this method."

	^ 'Pacific/Nauru|:674
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text675 [
	"PhoneDataGenerator writes this method."

	^ 'Pacific/Port_Moresby|:675
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text676 [
	"PhoneDataGenerator writes this method."

	^ 'Pacific/Tongatapu|:676
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text677 [
	"PhoneDataGenerator writes this method."

	^ 'Pacific/Guadalcanal|:677
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text678 [
	"PhoneDataGenerator writes this method."

	^ 'Pacific/Efate|:678
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text679 [
	"PhoneDataGenerator writes this method."

	^ 'Pacific/Fiji|:679
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text680 [
	"PhoneDataGenerator writes this method."

	^ 'Pacific/Palau|:680
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text681 [
	"PhoneDataGenerator writes this method."

	^ 'Pacific/Wallis|:681
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text682 [
	"PhoneDataGenerator writes this method."

	^ 'Pacific/Rarotonga|:682
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text683 [
	"PhoneDataGenerator writes this method."

	^ 'Pacific/Niue|:683
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text685 [
	"PhoneDataGenerator writes this method."

	^ 'Pacific/Apia|:685
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text686 [
	"PhoneDataGenerator writes this method."

	^ 'Pacific/Enderbury&Pacific/Kiritimati&Pacific/Tarawa|:686
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text687 [
	"PhoneDataGenerator writes this method."

	^ 'Pacific/Noumea|:687
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text688 [
	"PhoneDataGenerator writes this method."

	^ 'Pacific/Funafuti|:688
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text689 [
	"PhoneDataGenerator writes this method."

	^ 'Pacific/Gambier&Pacific/Marquesas&Pacific/Tahiti|:689 :68980 7
Pacific/Tahiti|:6894 :68988-1
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text690 [
	"PhoneDataGenerator writes this method."

	^ 'Pacific/Fakaofo|:690
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text691 [
	"PhoneDataGenerator writes this method."

	^ 'Pacific/Kosrae&Pacific/Ponape&Pacific/Truk|:691 :6918-1
Pacific/Truk|:6913 :691933
Pacific/Ponape|:69132 :691920-1 3 2
Pacific/Kosrae|:69137
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text692 [
	"PhoneDataGenerator writes this method."

	^ 'Pacific/Majuro|:692
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text7 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Almaty&Asia/Anadyr&Asia/Aqtobe&Asia/Irkutsk&Asia/Kamchatka&Asia/Krasnoyarsk&Asia/Magadan&Asia/Novosibirsk&Asia/Omsk&Asia/Sakhalin&Asia/Vladivostok&Asia/Yakutsk&Asia/Yekaterinburg&Europe/Bucharest&Europe/Moscow&Europe/Samara|7
Asia/Almaty&Asia/Aqtobe|:77
Europe/Moscow|:79 :736 11-2 32-2 3-1 :7803-1 37 2-2 2 8-2
Asia/Yekaterinburg|:733-2
Europe/Bucharest|:740
Asia/Almaty|:771-1 7
Asia/Irkutsk|:7301 94
Asia/Yakutsk|:7302 109 5
Europe/Samara|:7341 501 4 2 3
Asia/Omsk|:7381
Asia/Novosibirsk|:7382-1
Asia/Krasnoyarsk|:7384-1 3 2-1 3
Asia/Magadan|:7413
Asia/Kamchatka|:7415
Asia/Vladivostok|:7421 2 3
Asia/Sakhalin|:7424
Asia/Anadyr|:7427
Asia/Aqtobe|:7711-2 16
Asia/Almaty&Asia/Aqtobe&Europe/Moscow|:7800 8-2
Europe/Bucharest&Europe/Moscow|:7840
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text81 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Tokyo|:81 :8170859
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text82 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Seoul|:82
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text84 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Ho_Chi_Minh|:84
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text850 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Seoul|:850
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text852 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Hong_Kong|:852
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text853 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Shanghai|:853
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text855 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Phnom_Penh|:855
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text856 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Vientiane|:856
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text86 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Shanghai|:86 :861-8
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text880 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Dhaka|:880
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text886 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Taipei|:886
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text90 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Istanbul|:90
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text91 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Calcutta|:91
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text92 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Karachi|:92
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text93 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Kabul|:93
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text94 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Colombo|:94
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text95 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Rangoon|:95
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text960 [
	"PhoneDataGenerator writes this method."

	^ 'Indian/Maldives|:960
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text961 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Beirut|:961
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text962 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Amman|:962
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text963 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Damascus|:963
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text964 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Baghdad|:964
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text965 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Kuwait|:965
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text966 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Riyadh|:966
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text967 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Aden|:967
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text968 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Muscat|:968
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text970 [
	"PhoneDataGenerator writes this method."

	^ 'Europe/Bucharest|:970
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text971 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Dubai|:971
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text972 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Jerusalem|:972
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text973 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Bahrain|:973
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text974 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Qatar|:974
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text975 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Thimphu|:975
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text976 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Choibalsan&Asia/Hovd&Asia/Ulaanbaatar|:976
Asia/Ulaanbaatar|:9765-4 :97611-2 2 6-2 2-1
Asia/Hovd|:97614 10
Asia/Choibalsan|:976158 100
Asia/Choibalsan&Asia/Ulaanbaatar|:9761362 1000
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text977 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Katmandu|:977
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text98 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Tehran|:98
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text992 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Dushanbe|:992
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text993 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Ashgabat|:993
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text994 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Baku|:994
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text995 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Tbilisi|:995
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text996 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Bishkek|:996
'
]

{ #category : 'generated data' }
PhoneTimeZoneData >> text998 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Tashkent|:998
'
]
