"
I am a phone number: a country code and a national number, and sometimes an extension.

```smalltalk
number := PhoneNumber fromString: '06 12 34 56 78' region: 'FR'.
number e164. ""'+33612345678'""
number isValid. ""true""
number type. ""#mobile""
number = (PhoneNumber fromString: '+33 (0)6 12 34 56 78'). ""true""
```

Two numbers are equal when their country code, national number and extension are. How they were typed does not count.

plan: the `PhoneNumberPlan` that judges and writes me.
countryCode: an integer such as 33, or nil when it is not known.
nationalNumber: the digits after the country code, as a string. A leading zero belongs to the number, as in Italy: the national prefix is not there.
extension: digits as a string, or nil.
carrierCode: the code of the carrier that was typed before the number, as in Brazil, or nil.
countryCodeOrigin: where the country code comes from: `#plus`, `#internationalPrefix`, `#plainCountryCode` for a code with nothing before it, `#region` when it was not in the text, or nil.
text: what was typed, or nil.
"
Class {
	#name : 'PhoneNumber',
	#superclass : 'Object',
	#instVars : [
		'plan',
		'countryCode',
		'nationalNumber',
		'extension',
		'carrierCode',
		'countryCodeOrigin',
		'text'
	],
	#category : 'PhoneNumbers-Numbers',
	#package : 'PhoneNumbers',
	#tag : 'Numbers'
}

{ #category : 'comparing' }
PhoneNumber class >> compare: aString with: anotherString [
	"Say how surely two texts are the same number: see compareWith:. Answer #notANumber when one of them cannot be read."

	^ PhoneNumberPlan default compare: aString with: anotherString
]

{ #category : 'instance creation' }
PhoneNumber class >> countryCode: anInteger nationalNumber: aString [
	"Answer a number from what a database has. Nothing is checked."

	^ self new
		  countryCode: anInteger;
		  nationalNumber: aString;
		  yourself
]

{ #category : 'searching' }
PhoneNumber class >> findAllIn: aString region: aRegion [
	"Answer a `PhoneNumberMatch` for each valid number in a long text. `PhoneNumberFinder` can be more strict, or less."

	^ (PhoneNumberFinder on: aString region: aRegion) matches
]

{ #category : 'instance creation' }
PhoneNumber class >> fromString: aString [
	"Read a number that starts with a country code, such as +33 6 12 34 56 78."

	^ self fromString: aString region: nil
]

{ #category : 'instance creation' }
PhoneNumber class >> fromString: aString region: aRegion [
	"Read a number that was typed in this region: two capital letters, such as FR. A text that is not a number is a PhoneNumberError."

	^ PhoneNumberPlan default numberFrom: aString region: aRegion
]

{ #category : 'instance creation' }
PhoneNumber class >> fromString: aString region: aRegion ifUnreadable: aBlock [
	"Read a number, or answer the value of the block, that can take the PhoneNumberError."

	^ [ self fromString: aString region: aRegion ]
		  on: PhoneNumberError
		  do: [ :error | error return: (aBlock cull: error) ]
]

{ #category : 'comparing' }
PhoneNumber >> = anObject [

	self == anObject ifTrue: [ ^ true ].
	^ self class = anObject class and: [
		  countryCode = anObject countryCode and: [ nationalNumber = anObject nationalNumber and: [ extension = anObject extension ] ] ]
]

{ #category : 'judging' }
PhoneNumber >> areaCode [
	"Answer the first digits when they say where the number is, such as 212 for New York, or nil. They are a part of the national number, without the national prefix."

	| territory |
	territory := self territory ifNil: [ ^ nil ].
	"Most countries without a national prefix have no area codes: one always dials the whole number."
	(territory nationalPrefix isNil and: [ (self startsWithZero or: [ countryCode = 52 ]) not ]) ifTrue: [ ^ nil ].
	(countryCode = 86 and: [ self type = #mobile ]) ifTrue: [ ^ nil ].
	^ self isGeographical ifTrue: [ self destinationCode ]
]

{ #category : 'writing' }
PhoneNumber >> asTypedIn: aRegion [
	"Answer the number with the prefixes that were typed in this region, and with the usual spaces: a national number stays national, +33 stays +33."

	^ self writer asTypedIn: aRegion
]

{ #category : 'judging' }
PhoneNumber >> canBeDialledFromAbroad [
	"Answer false for the numbers that work only in their own country. When nothing is known, answer true."

	^ self territory ifNil: [ true ] ifNotNil: [ :territory | (territory is: nationalNumber in: #noInternationalDialling) not ]
]

{ #category : 'accessing' }
PhoneNumber >> carrierCode [

	^ carrierCode
]

{ #category : 'initialization' }
PhoneNumber >> carrierCode: aString [

	carrierCode := aString isEmptyOrNil ifFalse: [ aString ]
]

{ #category : 'private' }
PhoneNumber >> compareEndWith: aNumber [

	| digits otherDigits |
	digits := self significantDigits.
	otherDigits := aNumber significantDigits.
	^ ((digits endsWith: otherDigits) or: [ otherDigits endsWith: digits ])
		  ifTrue: [ #ending ]
		  ifFalse: [ #different ]
]

{ #category : 'comparing' }
PhoneNumber >> compareWith: aNumber [
	"Say how surely this is the same number:
	#exact: everything is the same;
	#nationalNumber: the national number and the extension are the same, but a country code is missing;
	#ending: one is the end of the other, as when an area code is missing, or only one has an extension;
	#different."

	| other |
	(extension isNotNil and: [ aNumber extension isNotNil and: [ extension ~= aNumber extension ] ]) ifTrue: [ ^ #different ].
	(countryCode isNotNil and: [ aNumber countryCode isNotNil ]) ifTrue: [
			self = aNumber ifTrue: [ ^ #exact ].
			countryCode = aNumber countryCode ifFalse: [ ^ #different ].
			^ self compareEndWith: aNumber ].
	other := aNumber copy
		         countryCode: countryCode;
		         yourself.
	self = other ifTrue: [ ^ #nationalNumber ].
	^ self compareEndWith: aNumber
]

{ #category : 'accessing' }
PhoneNumber >> countryCode [

	^ countryCode
]

{ #category : 'initialization' }
PhoneNumber >> countryCode: anInteger [

	countryCode := anInteger
]

{ #category : 'accessing' }
PhoneNumber >> countryCodeOrigin [

	^ countryCodeOrigin
]

{ #category : 'initialization' }
PhoneNumber >> countryCodeOrigin: aSymbol [

	countryCodeOrigin := aSymbol
]

{ #category : 'judging' }
PhoneNumber >> destinationCode [
	"Answer the first digits, that say to which place or which network the number goes, or nil when it is written in one group. A number of only zeros goes nowhere."

	| groups |
	self significantDigits = '0' ifTrue: [ ^ nil ].
	groups := (self withExtension: nil) writer digitGroups.
	groups size < 2 ifTrue: [ ^ nil ].
	"In Argentina a 9 stands before the area code of a mobile number."
	^ (countryCode = 54 and: [ self type = #mobile ])
		  ifTrue: [ groups first , groups second ]
		  ifFalse: [ groups first ]
]

{ #category : 'writing' }
PhoneNumber >> dialledFrom: aRegion [
	"Answer what one dials on a fixed line of this region, such as 011 33 6 12 34 56 78 from US."

	^ self writer dialledFrom: aRegion
]

{ #category : 'writing' }
PhoneNumber >> dialledFromMobileIn: aRegion [
	"Answer what one dials on a mobile phone of this region, or an empty string when the number cannot be reached from there."

	^ self writer dialledFromMobileIn: aRegion
]

{ #category : 'writing' }
PhoneNumber >> dialledWithLettersFrom: aRegion [
	"Answer the same with the letters that were typed, such as 1 800-FLOWERS."

	^ self writer dialledWithLettersFrom: aRegion
]

{ #category : 'writing' }
PhoneNumber >> e164 [
	"Answer the form to store and to compare, such as +33612345678. It has no extension."

	^ self writer e164
]

{ #category : 'accessing' }
PhoneNumber >> extension [

	^ extension
]

{ #category : 'initialization' }
PhoneNumber >> extension: aString [

	extension := aString isEmptyOrNil ifFalse: [ aString ]
]

{ #category : 'comparing' }
PhoneNumber >> hash [

	^ countryCode hash bitXor: nationalNumber hash
]

{ #category : 'initialization' }
PhoneNumber >> initialize [

	super initialize.
	plan := PhoneNumberPlan default
]

{ #category : 'writing' }
PhoneNumber >> international [
	"Answer the form for people of all countries, such as +33 6 12 34 56 78."

	^ self writer international
]

{ #category : 'writing' }
PhoneNumber >> internationalWith: someFormats [

	^ self writer internationalWith: someFormats
]

{ #category : 'short numbers' }
PhoneNumber >> isCarrierSpecificShortNumber [
	"Answer whether the first region that uses me as a short number says that I work only with some carriers."

	| candidates |
	candidates := self shortNumbers.
	candidates size = 1 ifTrue: [ ^ candidates first isCarrierSpecific ].
	^ candidates detect: [ :each | each isValid ] ifFound: [ :each | each isCarrierSpecific ] ifNone: [ false ]
]

{ #category : 'judging' }
PhoneNumber >> isGeographical [
	"Answer whether my first digits say where I am."

	| type |
	type := self type.
	^ type = #fixedLine or: [ type = #fixedLineOrMobile or: [ type = #mobile and: [ plan hasGeographicalMobiles: countryCode ] ] ]
]

{ #category : 'judging' }
PhoneNumber >> isPossible [
	"Answer whether I have as many digits as a number of my country can have. It is faster than isValid, and stays true when a country opens new ranges."

	^ self isPossibleAs: #general
]

{ #category : 'judging' }
PhoneNumber >> isPossibleAs: aType [

	^ #( #possible #possibleLocalOnly ) includes: (self possibilityAs: aType)
]

{ #category : 'short numbers' }
PhoneNumber >> isPossibleShortNumber [
	"Answer whether I can be a short number in one of the regions with my country code."

	^ self shortNumbers anySatisfy: [ :each | each isPossible ]
]

{ #category : 'judging' }
PhoneNumber >> isValid [
	"Answer whether I am in a range of numbers that my region gives to people. It does not say that somebody has me."

	^ self type ~= #unknown
]

{ #category : 'judging' }
PhoneNumber >> isValidForRegion: aRegion [
	"Answer whether I am a valid number of this region, and not of another one with the same country code."

	^ ((plan regionsForCountryCode: countryCode) includes: aRegion) and: [
		  (plan territoryAt: aRegion countryCode: countryCode) includes: nationalNumber ]
]

{ #category : 'short numbers' }
PhoneNumber >> isValidShortNumber [
	"Answer whether one of the regions with my country code uses me as a short number."

	^ self shortNumbers anySatisfy: [ :each | each isValid ]
]

{ #category : 'judging' }
PhoneNumber >> mainTerritory [
	"Answer the rules of the main region with my country code, or nil. All the regions that share a country code write their numbers as it says."

	^ plan territoryForCountryCode: countryCode
]

{ #category : 'writing' }
PhoneNumber >> national [
	"Answer the form for people of my country, such as 06 12 34 56 78."

	^ self writer national
]

{ #category : 'accessing' }
PhoneNumber >> nationalNumber [

	^ nationalNumber
]

{ #category : 'initialization' }
PhoneNumber >> nationalNumber: aString [

	nationalNumber := aString
]

{ #category : 'writing' }
PhoneNumber >> nationalWith: someFormats [
	"Answer the national form with formats of your own, a collection of PhoneFormat."

	^ self writer nationalWith: someFormats
]

{ #category : 'writing' }
PhoneNumber >> nationalWithCarrierCode: aString [
	"Answer the national form with the code of a carrier, as people dial it in Brazil or Colombia."

	^ self writer nationalWithCarrierCode: aString
]

{ #category : 'writing' }
PhoneNumber >> nationalWithTypedCarrierCodeOr: aString [
	"Answer the same with the carrier code that was typed, or this one when there was none."

	^ self nationalWithCarrierCode: (carrierCode ifNil: [ aString ])
]

{ #category : 'accessing' }
PhoneNumber >> plan [

	^ plan
]

{ #category : 'initialization' }
PhoneNumber >> plan: aPlan [

	plan := aPlan
]

{ #category : 'judging' }
PhoneNumber >> possibility [
	"Look only at how many digits I have. Answer #possible, #possibleLocalOnly for a number that can be dialled only from the same area, #invalidCountryCode, #tooShort, #tooLong, or #invalidLength when there are shorter and longer numbers."

	^ self possibilityAs: #general
]

{ #category : 'judging' }
PhoneNumber >> possibilityAs: aType [
	"Answer the same for a number of this type."

	^ self mainTerritory
		  ifNil: [ #invalidCountryCode ]
		  ifNotNil: [ :territory | territory possibilityOf: nationalNumber type: aType ]
]

{ #category : 'printing' }
PhoneNumber >> printOn: aStream [

	aStream
		nextPutAll: self class name;
		nextPut: $(;
		nextPutAll: (nationalNumber ifNil: [ 'empty' ] ifNotNil: [ self international ]);
		nextPut: $)
]

{ #category : 'judging' }
PhoneNumber >> region [
	"Answer the region that I belong to, such as FR, 001 for a service of the whole world, or nil. When several regions share my country code, some are known by the first digits alone, also when I am not valid. The others need a valid number."

	| territories |
	territories := plan territoriesForCountryCode: countryCode.
	territories size = 1 ifTrue: [ ^ territories first region ].
	^ (territories detect: [ :each | each claims: nationalNumber ] ifNone: [ ^ nil ]) region
]

{ #category : 'writing' }
PhoneNumber >> rfc3966 [
	"Answer the address of a link in a page, such as tel:+33-6-12-34-56-78."

	^ self writer rfc3966
]

{ #category : 'writing' }
PhoneNumber >> rfc3966With: someFormats [

	^ self writer rfc3966With: someFormats
]

{ #category : 'short numbers' }
PhoneNumber >> shortNumberCost [
	"Answer the worst case of the regions with my country code: #premiumRate when one of them says so, else #unknown when one does not know, else #standardRate, else #tollFree."

	| costs |
	costs := self shortNumbers collect: [ :each | each cost ].
	^ #( premiumRate unknown standardRate tollFree ) detect: [ :each | costs includes: each ] ifNone: [ #unknown ]
]

{ #category : 'short numbers' }
PhoneNumber >> shortNumbers [
	"Answer a `PhoneShortNumber` for each region with my country code."

	^ (plan regionsForCountryCode: countryCode) collect: [ :each | PhoneShortNumber of: self region: each ]
]

{ #category : 'accessing' }
PhoneNumber >> significantDigits [
	"Answer my national number without its leading zeros."

	^ nationalNumber asInteger printString
]

{ #category : 'testing' }
PhoneNumber >> startsWithZero [

	^ nationalNumber size > 1 and: [ nationalNumber beginsWith: '0' ]
]

{ #category : 'judging' }
PhoneNumber >> territory [
	"Answer the rules of my region, or nil."

	^ self region ifNotNil: [ :region | plan territoryAt: region countryCode: countryCode ]
]

{ #category : 'accessing' }
PhoneNumber >> text [

	^ text
]

{ #category : 'initialization' }
PhoneNumber >> text: aString [

	text := aString
]

{ #category : 'judging' }
PhoneNumber >> type [
	"Answer what kind of number I am: #fixedLine, #mobile, #fixedLineOrMobile where nobody can tell from the digits, #tollFree, #premiumRate, #sharedCost, #voip, #personalNumber, #pager, #uan, #voicemail, or #unknown for a number that is not valid."

	^ self territory ifNil: [ #unknown ] ifNotNil: [ :territory | territory typeOf: nationalNumber ]
]

{ #category : 'judging' }
PhoneNumber >> validity [
	"Answer #valid, or why I am not valid: a possibility such as #tooShort, or #unknownRange when my length is right but no range of my country has me."

	self isValid ifTrue: [ ^ #valid ].
	^ self possibility in: [ :possibility |
			  possibility = #possible
				  ifTrue: [ #unknownRange ]
				  ifFalse: [ possibility ] ]
]

{ #category : 'converting' }
PhoneNumber >> withExtension: aString [
	"Answer the same number with another extension, or without one for nil."

	^ self copy
		  extension: aString;
		  yourself
]

{ #category : 'converting' }
PhoneNumber >> withNationalNumber: aString [

	^ self copy
		  nationalNumber: aString;
		  yourself
]

{ #category : 'converting' }
PhoneNumber >> withoutExtraDigits [
	"Answer the valid number that is left after some digits are taken from the end, or nil when there is none. It helps when somebody typed too many digits."

	| shorter |
	self isValid ifTrue: [ ^ self ].
	shorter := self.
	[
		shorter := shorter withNationalNumber: shorter nationalNumber allButLast.
		shorter possibility = #tooShort or: [ shorter nationalNumber allSatisfy: [ :each | each = $0 ] ] ] whileFalse: [
		shorter isValid ifTrue: [ ^ shorter ] ].
	^ nil
]

{ #category : 'converting' }
PhoneNumber >> withoutTypedText [
	"Answer the same number without what I remember of the way in which it was typed."

	^ self copy
		  text: nil;
		  countryCodeOrigin: nil;
		  carrierCode: nil;
		  yourself
]

{ #category : 'writing' }
PhoneNumber >> writer [

	^ PhoneNumberWriter on: self
]
