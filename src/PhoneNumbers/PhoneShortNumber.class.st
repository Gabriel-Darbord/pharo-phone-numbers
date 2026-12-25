"
I am a short number as one dials it in one region, such as 112. The rules of the usual numbers do not know short numbers: for them, 112 is too short.

```smalltalk
(PhoneShortNumber fromString: '112' region: 'FR') isEmergency. ""true""
(PhoneShortNumber fromString: '9-1-1' region: 'US') cost. ""#tollFree""
(PhoneShortNumber fromString: '911' region: 'FR') isValid. ""false""
```

A short number means something only in its region. When only the country code is known, ask a `PhoneNumber` instead: see `PhoneNumber>>#isValidShortNumber` and `PhoneNumber>>#shortNumberCost`.

Do not use me to decide whether a phone may call an emergency service: the data can be old, and some networks have other numbers. Let the phone call.

text: what was typed.
region: where it is dialled.
number: the `PhoneNumber` for the text, or nil when it cannot be read.
"
Class {
	#name : 'PhoneShortNumber',
	#superclass : 'Object',
	#instVars : [
		'text',
		'region',
		'plan',
		'number'
	],
	#category : 'PhoneNumbers-Numbers',
	#package : 'PhoneNumbers',
	#tag : 'Numbers'
}

{ #category : 'accessing' }
PhoneShortNumber class >> costTypes [
	"Answer the types that say what a call costs, the surest one first. An emergency call is free where the data says nothing else."

	^ {
		  (#premiumRate -> #premiumRate).
		  (#standardRate -> #standardRate).
		  (#tollFree -> #tollFree).
		  (#emergency -> #tollFree) }
]

{ #category : 'instance creation' }
PhoneShortNumber class >> fromString: aString region: aRegion [

	^ self fromString: aString region: aRegion plan: PhoneNumberPlan default
]

{ #category : 'instance creation' }
PhoneShortNumber class >> fromString: aString region: aRegion plan: aPlan [

	^ self new
		  setText: aString
		  number: (aPlan numberFrom: aString region: aRegion ifUnreadable: [ nil ])
		  region: aRegion
		  plan: aPlan;
		  yourself
]

{ #category : 'instance creation' }
PhoneShortNumber class >> of: aNumber region: aRegion [
	"Answer how this number looks when it is dialled in this region."

	^ self new
		  setText: aNumber nationalNumber
		  number: aNumber
		  region: aRegion
		  plan: aNumber plan;
		  yourself
]

{ #category : 'accessing' }
PhoneShortNumber class >> regionsWithExactEmergencyNumbers [
	"Answer the regions where more digits after an emergency number make it another number."

	^ #( 'BR' 'CL' 'NI' )
]

{ #category : 'judging' }
PhoneShortNumber >> connectsToEmergency [
	"Answer whether dialling this calls an emergency service. In most regions 9116666666 does, because 911 is enough."

	(self class regionsWithExactEmergencyNumbers includes: region) ifTrue: [ ^ self isEmergency ].
	^ self matchesEmergency: [ :range :digits | range matchesStart: digits ]
]

{ #category : 'judging' }
PhoneShortNumber >> cost [
	"Answer #tollFree, #standardRate, #premiumRate, or #unknown. A carrier can ask another price."

	self class costTypes do: [ :each | (self is: each key) ifTrue: [ ^ each value ] ].
	^ #unknown
]

{ #category : 'private' }
PhoneShortNumber >> is: aType [
	"Answer whether my number is of this type. A number of another country is of no type here."

	^ self isPossible and: [ self rules is: number nationalNumber in: aType ]
]

{ #category : 'judging' }
PhoneShortNumber >> isCarrierSpecific [
	"Answer whether the number works only with some carriers, or not the same way with all of them."

	^ self is: #carrierSpecific
]

{ #category : 'judging' }
PhoneShortNumber >> isEmergency [
	"Answer whether this is exactly an emergency number. Signs between the digits do not count, but a plus does: +112 is no emergency number."

	^ self matchesEmergency: [ :range :digits | range matches: digits ]
]

{ #category : 'judging' }
PhoneShortNumber >> isPossible [
	"Answer whether a short number of my region can have as many digits. Look at nothing else."

	^ number isNotNil and: [
			  (plan countryCodeOf: region) = number countryCode and: [
				  self rules isNotNil and: [ self rules general lengths includes: number nationalNumber size ] ] ]
]

{ #category : 'judging' }
PhoneShortNumber >> isSmsService [
	"Answer whether the number is there for messages. One can sometimes call it too."

	^ self is: #smsServices
]

{ #category : 'judging' }
PhoneShortNumber >> isValid [
	"Answer whether my region uses this short number. It does not say that somebody answers."

	^ (self is: #general) and: [ self is: #shortCode ]
]

{ #category : 'private' }
PhoneShortNumber >> matchesEmergency: aBlock [

	| candidate range |
	candidate := PhoneNumberSyntax candidateIn: text.
	(PhoneNumberSyntax startsWithPlus: candidate) ifTrue: [ ^ false ].
	range := (self rules ifNil: [ ^ false ]) rangeOf: #emergency.
	^ range isNotNil and: [ aBlock value: range value: (PhoneNumberSyntax digitsOf: candidate) ]
]

{ #category : 'accessing' }
PhoneShortNumber >> number [

	^ number
]

{ #category : 'printing' }
PhoneShortNumber >> printOn: aStream [

	super printOn: aStream.
	aStream
		nextPut: $(;
		nextPutAll: text asString;
		nextPutAll: ' in ';
		nextPutAll: region asString;
		nextPut: $)
]

{ #category : 'accessing' }
PhoneShortNumber >> region [

	^ region
]

{ #category : 'private' }
PhoneShortNumber >> rules [
	"Answer the short numbers of my region, or nil."

	^ region ifNotNil: [ plan shortNumbersAt: region ]
]

{ #category : 'initialization' }
PhoneShortNumber >> setText: aString number: aNumber region: aRegion plan: aPlan [

	text := aString.
	number := aNumber.
	region := aRegion.
	plan := aPlan
]
