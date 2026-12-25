"
I hold names that depend on the language, such as those of the cities. There is one text for each language and country code. These texts are long, so they are compressed: GZip, then Base64.

A language is a code such as `fr`. A locale such as `fr_CA` or `zh-Hant-TW` works too: I take the closest language that I have. Where a name is missing I answer the English one, except for Chinese, Japanese and Korean, as libphonenumber does.
"
Class {
	#name : 'PhoneTranslatedPrefixData',
	#superclass : 'PhonePrefixData',
	#category : 'PhoneNumbers-Prefixes',
	#package : 'PhoneNumbers',
	#tag : 'Prefixes'
}

{ #category : 'testing' }
PhoneTranslatedPrefixData class >> isAbstract [

	^ self == PhoneTranslatedPrefixData
]

{ #category : 'accessing' }
PhoneTranslatedPrefixData class >> languagesWithoutEnglish [

	^ #( 'zh' 'ja' 'ko' )
]

{ #category : 'accessing' }
PhoneTranslatedPrefixData class >> newLanguageCodes [
	"The data uses the old code of these languages."

	^ Dictionary newFromPairs: #( 'he' 'iw' 'in' 'id' )
]

{ #category : 'accessing' }
PhoneTranslatedPrefixData class >> selectorFor: aKey [

	^ super selectorFor: (aKey copyWithout: $_)
]

{ #category : 'accessing' }
PhoneTranslatedPrefixData >> languages [
	"Answer the codes of the languages, sorted. A language does not have names for every country."

	^ (self keys collect: [ :each | (each splitOn: $_) allButLast joinUsing: '_' ] as: Set) asArray sort
]

{ #category : 'private' }
PhoneTranslatedPrefixData >> mapFor: aCountryCode words: someWords [
	"Leave out words of the locale from the end, until there is a text for the rest."

	someWords size to: 1 by: -1 do: [ :size |
	(self at: ('_' join: (someWords first: size) , { aCountryCode })) ifNotNil: [ :map | ^ map ] ].
	^ nil
]

{ #category : 'private' }
PhoneTranslatedPrefixData >> read: aText [

	^ super read: aText base64Decoded unzipped utf8Decoded
]

{ #category : 'accessing' }
PhoneTranslatedPrefixData >> valueFor: aNumber in: aLanguage [
	"Answer the name in this language, or in English, or nil."

	| words |
	words := self wordsOf: aLanguage.
	(self valueFor: aNumber inExactly: words) ifNotNil: [ :value | ^ value ].
	^ (self class languagesWithoutEnglish includes: words first)
		  ifTrue: [ nil ]
		  ifFalse: [ self valueFor: aNumber inExactly: #( 'en' ) ]
]

{ #category : 'private' }
PhoneTranslatedPrefixData >> valueFor: aNumber inExactly: someWords [
	"The data has an empty name where it knows that a shorter prefix would be wrong."

	| code value |
	code := aNumber countryCode printString.
	value := ((self mapFor: code words: someWords) ifNil: [ ^ nil ]) at: code , aNumber nationalNumber.
	^ value isEmptyOrNil
		  ifTrue: [ nil ]
		  ifFalse: [ value ]
]

{ #category : 'private' }
PhoneTranslatedPrefixData >> wordsOf: aLanguage [
	"Answer the parts of a locale such as fr_CA. Chinese has two ways of writing, and the region says which one."

	| words language |
	words := aLanguage splitOn: [ :each | each = $_ or: [ each = $- ] ].
	language := words first asLowercase.
	words := { (self class newLanguageCodes at: language ifAbsent: [ language ]) } , words allButFirst.
	^ (words first = 'zh' and: [ #( 'TW' 'HK' 'MO' ) includes: words last ])
		  ifTrue: [ #( 'zh' 'Hant' ) ]
		  ifFalse: [ words ]
]
