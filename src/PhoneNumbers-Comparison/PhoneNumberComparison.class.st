"
I read texts as the Java library has read them, and keep the records where we do not agree.

```smalltalk
(PhoneNumberComparison on: PhoneNumberPlan default)
	compareFile: (PhoneReferenceFile named: 'random.tsv');
	differences
```

plan: the `PhoneNumberPlan` to compare.
differences: a collection of strings, one for each record with a difference. It stops growing at 50.
count: how many records I have compared.
"
Class {
	#name : 'PhoneNumberComparison',
	#superclass : 'Object',
	#instVars : [
		'plan',
		'differences',
		'count'
	],
	#category : 'PhoneNumbers-Comparison-Records',
	#package : 'PhoneNumbers-Comparison',
	#tag : 'Records'
}

{ #category : 'accessing' }
PhoneNumberComparison class >> fieldNames [

	^ #( comparison error countryCode nationalNumber extension carrierCode countryCodeOrigin possibility mobilePossibility
	     type region validForRegion geographical dialledFromAbroad areaCodeSize destinationCodeSize e164 international national
	     rfc3966 dialledFrom dialledWithLettersFrom asTyped mobileFrom mobileHome carrier typedCarrier withoutExtraDigits )
]

{ #category : 'accessing' }
PhoneNumberComparison class >> javaNames [
	"Answer the names of the Java library that are not ours."

	^ {
		  (#possible -> 'isPossible').
		  (#possibleLocalOnly -> 'isPossibleLocalOnly').
		  (#tooShortAfterPrefix -> 'tooShortAfterIdd').
		  (#exact -> 'exactMatch').
		  (#nationalNumber -> 'nsnMatch').
		  (#ending -> 'shortNsnMatch').
		  (#different -> 'noMatch').
		  (#plus -> 'fromNumberWithPlusSign').
		  (#internationalPrefix -> 'fromNumberWithIdd').
		  (#plainCountryCode -> 'fromNumberWithoutPlusSign').
		  (#region -> 'fromDefaultCountry') } asDictionary
]

{ #category : 'instance creation' }
PhoneNumberComparison class >> on: aPlan [

	^ self new setPlan: aPlan
]

{ #category : 'private' }
PhoneNumberComparison >> answersFor: aText region: aRegion from: anotherRegion other: anotherText [

	| comparison number |
	comparison := self javaNameOf: (plan compare: aText with: anotherText).
	number := plan numberFrom: aText region: aRegion ifUnreadable: [ :error |
			          ^ {
				            comparison.
				            (error reason = #tooShort
					             ifTrue: [ 'tooShortNsn' ]
					             ifFalse: [ self javaNameOf: error reason ]) } ].
	^ {
		  comparison.
		  '' } , (self factsAbout: number region: aRegion) , (self formsOf: number region: aRegion from: anotherRegion)
]

{ #category : 'comparing' }
PhoneNumberComparison >> check: aRecord expected: expected actual: actual [

	count := count + 1.
	(expected = actual or: [ differences size >= 50 ]) ifFalse: [
		differences add: (self describe: aRecord expected: expected actual: actual) ]
]

{ #category : 'comparing' }
PhoneNumberComparison >> compare: aRecord [
	"The first fields are the kind of the example, the text, its region, another region and another text. The others are the answers."

	self check: (aRecord first: 5) expected: (aRecord allButFirst: 5) actual: (self
			 answersFor: (aRecord at: 2)
			 region: (aRecord at: 3)
			 from: (aRecord at: 4)
			 other: (aRecord at: 5))
]

{ #category : 'comparing' }
PhoneNumberComparison >> compareFile: aReferenceFile [

	aReferenceFile recordsDo: [ :record | self compare: record ]
]

{ #category : 'accessing' }
PhoneNumberComparison >> count [

	^ count
]

{ #category : 'private' }
PhoneNumberComparison >> describe: aRecord expected: expected actual: actual [

	^ String streamContents: [ :stream |
			  stream print: aRecord.
			  expected size = actual size
				  ifTrue: [ self describeFieldsOf: expected actual: actual on: stream ]
				  ifFalse: [
						  stream
							  nextPutAll: ' expected: ';
							  print: expected;
							  nextPutAll: ' actual: ';
							  print: actual ] ]
]

{ #category : 'private' }
PhoneNumberComparison >> describeFieldsOf: expected actual: actual on: aStream [

	expected doWithIndex: [ :each :index |
			each = (actual at: index) ifFalse: [
					aStream
						space;
						nextPutAll: (self fieldNameAt: index);
						nextPutAll: ' expected: ';
						print: each;
						nextPutAll: ' actual: ';
						print: (actual at: index) ] ]
]

{ #category : 'accessing' }
PhoneNumberComparison >> differences [

	^ differences
]

{ #category : 'private' }
PhoneNumberComparison >> factsAbout: aNumber region: aRegion [

	^ {
		  aNumber countryCode.
		  aNumber nationalNumber.
		  aNumber extension.
		  aNumber carrierCode.
		  (self javaNameOf: aNumber countryCodeOrigin).
		  (self javaNameOf: aNumber possibility).
		  (self javaNameOf: (aNumber possibilityAs: #mobile)).
		  aNumber type.
		  aNumber region.
		  (aNumber isValidForRegion: aRegion).
		  aNumber isGeographical.
		  aNumber canBeDialledFromAbroad.
		  (aNumber areaCode ifNil: [ '' ]) size.
		  (aNumber destinationCode ifNil: [ '' ]) size } collect: [ :each | each ifNil: [ '' ] ifNotNil: [ each asString ] ]
]

{ #category : 'accessing' }
PhoneNumberComparison >> fieldNameAt: anInteger [

	^ self class fieldNames at: anInteger
]

{ #category : 'private' }
PhoneNumberComparison >> formsOf: aNumber region: aRegion from: anotherRegion [

	^ {
		  aNumber e164.
		  aNumber international.
		  aNumber national.
		  aNumber rfc3966.
		  (aNumber dialledFrom: anotherRegion).
		  (aNumber dialledWithLettersFrom: anotherRegion).
		  (aNumber asTypedIn: aRegion).
		  (aNumber dialledFromMobileIn: anotherRegion).
		  (aNumber dialledFromMobileIn: aNumber mainTerritory region).
		  (aNumber nationalWithCarrierCode: '15').
		  (aNumber nationalWithTypedCarrierCodeOr: '').
		  (aNumber withoutExtraDigits ifNil: [ '' ] ifNotNil: [ :shorter | shorter nationalNumber ]) }
]

{ #category : 'private' }
PhoneNumberComparison >> javaNameOf: aSymbol [

	aSymbol ifNil: [ ^ '' ].
	^ self class javaNames at: aSymbol ifAbsent: [ aSymbol asString ]
]

{ #category : 'initialization' }
PhoneNumberComparison >> setPlan: aPlan [

	plan := aPlan.
	differences := OrderedCollection new.
	count := 0
]
