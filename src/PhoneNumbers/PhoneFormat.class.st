"
I say how some numbers of a territory are written: where the groups of digits are, and what stands between them.

This is the usual form in France, `06 12 34 56 78`. The `0` comes from my national prefix rule.

```smalltalk
PhoneFormat
	pattern: '(\d)(\d{2})(\d{2})(\d{2})(\d{2})'
	template: '$1 $2 $3 $4 $5'
```

pattern: the pattern of a whole national number, with one group for each group of digits.
template: the text to write, where `$1` stands for the first group.
internationalTemplate: the template after a country code when it is another one, `NA` when the number is not written in this form, or nil.
leadingDigits: patterns for the start of the national number. The last one is the most precise, and decides if I am the format of a number. The others are for a number that is not typed to its end.
nationalPrefixRule: what stands in the place of the first group in the national form, such as `0$1`, or an empty string.
carrierRule: the same with a carrier code, such as `0$CC $1`, or an empty string.
isNationalPrefixOptional: true when people also write the number without its national prefix.
"
Class {
	#name : 'PhoneFormat',
	#superclass : 'Object',
	#instVars : [
		'pattern',
		'template',
		'internationalTemplate',
		'leadingDigits',
		'nationalPrefixRule',
		'carrierRule',
		'isNationalPrefixOptional'
	],
	#category : 'PhoneNumbers-Rules',
	#package : 'PhoneNumbers',
	#tag : 'Rules'
}

{ #category : 'instance creation' }
PhoneFormat class >> pattern: aPatternString template: aTemplate [

	^ self new
		  pattern: aPatternString;
		  template: aTemplate;
		  yourself
]

{ #category : 'converting' }
PhoneFormat >> asInternational [
	"Answer the format to use after a country code, or nil when there is none."

	internationalTemplate ifNil: [ ^ self ].
	internationalTemplate = 'NA' ifTrue: [ ^ nil ].
	^ self copy beInternational
]

{ #category : 'converting' }
PhoneFormat >> beInternational [

	template := internationalTemplate.
	nationalPrefixRule := ''.
	carrierRule := ''.
	isNationalPrefixOptional := false
]

{ #category : 'accessing' }
PhoneFormat >> carrierRule [

	^ carrierRule
]

{ #category : 'accessing' }
PhoneFormat >> carrierRule: aString [

	carrierRule := aString
]

{ #category : 'testing' }
PhoneFormat >> hasInternationalTemplate [

	^ internationalTemplate isNotNil
]

{ #category : 'initialization' }
PhoneFormat >> initialize [

	super initialize.
	leadingDigits := #(  ).
	nationalPrefixRule := ''.
	carrierRule := ''.
	isNationalPrefixOptional := false
]

{ #category : 'accessing' }
PhoneFormat >> internationalTemplate [

	^ internationalTemplate
]

{ #category : 'accessing' }
PhoneFormat >> internationalTemplate: aString [

	internationalTemplate := aString
]

{ #category : 'accessing' }
PhoneFormat >> isNationalPrefixOptional [

	^ isNationalPrefixOptional
]

{ #category : 'accessing' }
PhoneFormat >> isNationalPrefixOptional: aBoolean [

	isNationalPrefixOptional := aBoolean
]

{ #category : 'accessing' }
PhoneFormat >> leadingDigits [

	^ leadingDigits
]

{ #category : 'accessing' }
PhoneFormat >> leadingDigits: someStrings [

	leadingDigits := someStrings collect: [ :each | PhonePattern on: each ] as: Array
]

{ #category : 'accessing' }
PhoneFormat >> nationalPrefixRule [

	^ nationalPrefixRule
]

{ #category : 'accessing' }
PhoneFormat >> nationalPrefixRule: aString [

	nationalPrefixRule := aString
]

{ #category : 'accessing' }
PhoneFormat >> pattern [

	^ pattern
]

{ #category : 'accessing' }
PhoneFormat >> pattern: aString [

	pattern := PhonePattern on: aString
]

{ #category : 'printing' }
PhoneFormat >> printOn: aStream [

	super printOn: aStream.
	aStream
		nextPut: $(;
		print: pattern source;
		nextPutAll: ' -> ';
		print: template;
		nextPut: $)
]

{ #category : 'reading' }
PhoneFormat >> readIsNationalPrefixOptional: aString [

	isNationalPrefixOptional := true
]

{ #category : 'reading' }
PhoneFormat >> readLeadingDigits: aString [
	"Add one more pattern."

	leadingDigits := leadingDigits copyWith: (PhonePattern on: aString)
]

{ #category : 'testing' }
PhoneFormat >> rulePlacesOnlyTheFirstGroup [
	"Answer whether my national prefix rule adds nothing but parentheses to the first group."

	^ nationalPrefixRule isEmpty or: [ #( '$1' '($1' '$1)' '($1)' ) includes: nationalPrefixRule ]
]

{ #category : 'testing' }
PhoneFormat >> suits: aNationalNumber [
	"Answer whether this national number is written in my form."

	^ (leadingDigits isEmpty or: [ leadingDigits last matchesStart: aNationalNumber ]) and: [ pattern matches: aNationalNumber ]
]

{ #category : 'accessing' }
PhoneFormat >> template [

	^ template
]

{ #category : 'accessing' }
PhoneFormat >> template: aString [

	template := aString
]

{ #category : 'converting' }
PhoneFormat >> withNationalPrefixRule: aString [

	^ self copy
		  nationalPrefixRule: aString;
		  yourself
]

{ #category : 'writing' }
PhoneFormat >> write: aNationalNumber [
	"Answer the number as it stands after a country code."

	^ pattern replaceAllIn: aNationalNumber with: template
]

{ #category : 'writing' }
PhoneFormat >> write: aNationalNumber firstGroup: aRule [
	"The rule stands in the place of the first group of the template. This is not always $1: in Argentina, the first group in the text can be the second one of the number."

	| start |
	start := template indexOf: $$.
	(aRule isEmpty or: [ start = 0 ]) ifTrue: [ ^ self write: aNationalNumber ].
	^ pattern
		  replaceAllIn: aNationalNumber
		  with:
		  (template
			   copyReplaceFrom: start
			   to: start + 1
			   with: (aRule copyReplaceAll: '$1' with: (template copyFrom: start to: start + 1)))
]

{ #category : 'writing' }
PhoneFormat >> writeNational: aNationalNumber [
	"Answer the number as one dials it in its country, with the national prefix."

	^ self write: aNationalNumber firstGroup: nationalPrefixRule
]

{ #category : 'writing' }
PhoneFormat >> writeNational: aNationalNumber carrierCode: aString [
	"Answer the same with the code of a carrier, where the country has them."

	^ (aString isEmptyOrNil or: [ carrierRule isEmpty ])
		  ifTrue: [ self writeNational: aNationalNumber ]
		  ifFalse: [ self write: aNationalNumber firstGroup: (carrierRule copyReplaceAll: '$CC' with: aString) ]
]
