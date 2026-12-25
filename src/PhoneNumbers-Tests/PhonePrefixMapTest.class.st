"
I come from PhonePrefixMapTest, PrefixTimeZonesMapTest and MappingFileProviderTest of libphonenumber. The tests of what the generator writes, and of the names of languages, are ours.
"
Class {
	#name : 'PhonePrefixMapTest',
	#superclass : 'PhoneConvertedTestCase',
	#category : 'PhoneNumbers-Tests-Converted',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Converted'
}

{ #category : 'tests' }
PhonePrefixMapTest >> mapOf: someAssociations [

	| writer |
	writer := PhonePrefixWriter new.
	someAssociations do: [ :each | writer at: each key put: each value ].
	^ PhonePrefixMap fromText: writer text
]

{ #category : 'tests' }
PhonePrefixMapTest >> testGetFileName [
	"The text for a language is the one that the Java library takes for the same locale."

	| data |
	data := PhonePlaceData new.
	#( #( 'zh' 'zh' ) #( 'zh-Hans' 'zh' ) #( 'zh_CN' 'zh' ) #( 'zh-Hans-CN' 'zh' ) #( 'zh-Hans-SG' 'zh' ) #( 'zh_SG' 'zh' )
	   #( 'zh_TW' 'zh_Hant' ) #( 'zh_HK' 'zh_Hant' ) #( 'zh-Hant-TW' 'zh_Hant' ) #( 'en_GB' 'en' ) ) do: [ :each |
		self assert: (data mapFor: '886' words: (data wordsOf: each first)) identicalTo: (data at: each second , '_886') ].
	self assert: (data mapFor: '86' words: (data wordsOf: '')) equals: nil.
	self assert: (data mapFor: '999' words: (data wordsOf: 'en')) equals: nil
]

{ #category : 'tests' }
PhonePrefixMapTest >> testLanguagesWithAnotherCode [

	| data |
	data := PhonePlaceData new.
	self assert: (data wordsOf: 'he_IL') asArray equals: #( 'iw' 'IL' ).
	self assert: (data languages includes: 'iw').
	self assert: (data languages includes: 'zh_Hant')
]

{ #category : 'tests' }
PhonePrefixMapTest >> testLookupInvalidNumberUS [

	self assert: (self unitedStates at: '12121234567') equals: 'New York'
]

{ #category : 'tests' }
PhonePrefixMapTest >> testLookupNumberCA1 [

	self assert: (self unitedStates at: '16503451234') equals: 'San Mateo, CA'
]

{ #category : 'tests' }
PhonePrefixMapTest >> testLookupNumberCA2 [

	self assert: (self unitedStates at: '16502531234') equals: 'California'
]

{ #category : 'tests' }
PhonePrefixMapTest >> testLookupNumberCH [

	self assert: (self unitedStates at: '41446681300') equals: nil
]

{ #category : 'tests' }
PhonePrefixMapTest >> testLookupNumberFoundTX [

	self assert: (self unitedStates at: '19724801234') equals: 'Richardson, TX'
]

{ #category : 'tests' }
PhonePrefixMapTest >> testLookupNumberIT [

	| italy |
	italy := self mapOf: {
			         (3902 -> 'Milan').
			         (3906 -> 'Rome').
			         (39010 -> 'Genoa').
			         (390131 -> 'Alessandria').
			         (390321 -> 'Novara').
			         (390975 -> 'Potenza') }.
	self assert: (italy at: '390212345678') equals: 'Milan'.
	self assert: (italy at: '390612345678') equals: 'Rome'.
	self assert: (italy at: '3903211234') equals: 'Novara'.
	"The same digits without the zero are another number."
	self assert: (italy at: '39321123456') equals: nil.
	self assert: (italy at: '390321123') equals: 'Novara'
]

{ #category : 'tests' }
PhonePrefixMapTest >> testLookupNumberNJ [

	self assert: (self unitedStates at: '12016641234') equals: 'Westwood, NJ'
]

{ #category : 'tests' }
PhonePrefixMapTest >> testLookupNumberNY [

	self assert: (self unitedStates at: '12126641234') equals: 'New York'
]

{ #category : 'tests' }
PhonePrefixMapTest >> testLookupNumberNotFoundTX [

	self assert: (self unitedStates at: '19724811234') equals: nil
]

{ #category : 'tests' }
PhonePrefixMapTest >> testLookupTimeZonesForNumberRU [

	| map |
	map := self mapOf: {
			       (7421 -> 'Asia/Vladivostok').
			       (7879 -> 'Europe/Moscow').
			       (7342 -> 'Asia/Yekaterinburg').
			       (7395 -> 'Asia/Irkutsk') }.
	self assert: (map at: '787945154') equals: 'Europe/Moscow'.
	self assert: (map at: '7421548578') equals: 'Asia/Vladivostok'.
	self assert: (map at: '7342457897') equals: 'Asia/Yekaterinburg'.
	self assert: (map at: '79342457897') equals: nil.
	self assert: (map at: '73951') equals: 'Asia/Irkutsk'
]

{ #category : 'tests' }
PhonePrefixMapTest >> testLookupTimeZonesForNumberUS [
	"It holds testLookupTimeZonesForNumberCountryLevel_US, and those of Chicago, LA, NY and CH."

	| map all |
	all := 'America/New_York&America/Chicago&America/Los_Angeles&America/Denver'.
	map := self mapOf: {
			       (1 -> all).
			       (1201 -> 'America/New_York').
			       (1205 -> 'America/Chicago').
			       (1208292 -> 'America/Los_Angeles').
			       (1208234 -> 'America/Denver').
			       (1541367 -> 'America/Los_Angeles').
			       (1423843 -> 'America/New_York').
			       (1402721 -> 'America/Chicago').
			       (1208888 -> 'America/Denver') }.
	self assert: (map at: '11000000000') equals: all.
	self assert: (map at: '12051235458') equals: 'America/Chicago'.
	self assert: (map at: '12082924565') equals: 'America/Los_Angeles'.
	self assert: (map at: '12016641234') equals: 'America/New_York'.
	self assert: (map at: '41446681300') equals: nil
]

{ #category : 'tests' }
PhonePrefixMapTest >> testPrefixesAreThoseOfTheFile [
	"The text has runs of prefixes, and says where the size of the prefixes changes."

	| writer map prefixes |
	writer := PhonePrefixWriter new readLines: '# A comment, then a line without a value.
998|a
999|a
1000|a
1001|b
1002|a
1003|a
2005|b
77'.
	self assert: writer text lines asArray equals: #( 'a|:998-1 :1000 2-1' 'b|:1001 1004' ).
	map := PhonePrefixMap fromText: writer text.
	prefixes := OrderedCollection new.
	map prefixesDo: [ :prefix :value | prefixes add: prefix -> value ].
	self assert: prefixes asArray equals: {
			(998 -> 'a').
			(999 -> 'a').
			(1000 -> 'a').
			(1001 -> 'b').
			(1002 -> 'a').
			(1003 -> 'a').
			(2005 -> 'b') }.
	self assert: (map at: '9971') equals: nil.
	self assert: (map at: '99') equals: nil.
	self assert: (map at: '') equals: nil
]

{ #category : 'tests' }
PhonePrefixMapTest >> unitedStates [

	^ self mapOf: {
			  (1212 -> 'New York').
			  (1480 -> 'Arizona').
			  (1650 -> 'California').
			  (1907 -> 'Alaska').
			  (1201664 -> 'Westwood, NJ').
			  (1480893 -> 'Phoenix, AZ').
			  (1501372 -> 'Little Rock, AR').
			  (1626308 -> 'Alhambra, CA').
			  (1650345 -> 'San Mateo, CA').
			  (1867993 -> 'Dawson, YT').
			  (1972480 -> 'Richardson, TX') }
]
