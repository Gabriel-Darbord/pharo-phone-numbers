"
I say which carrier first gave the number of a mobile.

In many countries people keep their number when they change their carrier. The data cannot know it. `certainCarrierOf:in:` answers nil in these countries.

```smalltalk
| number |
number := PhoneNumber fromString: '06 12 34 56 78' region: 'FR'.
number carrier ""'SFR'"".
number certainCarrier ""nil""
```
"
Class {
	#name : 'PhoneCarriers',
	#superclass : 'PhoneLookup',
	#category : 'PhoneNumbers-Carriers-Carriers',
	#package : 'PhoneNumbers-Carriers',
	#tag : 'Carriers'
}

{ #category : 'accessing' }
PhoneCarriers class >> dataClass [

	^ PhoneCarrierData
]

{ #category : 'accessing' }
PhoneCarriers >> carrierOf: aNumber in: aLanguage [
	"Answer the name of the carrier that first gave this number, or nil when it is not known. Only mobiles and pagers have one."

	^ (#( mobile fixedLineOrMobile pager ) includes: aNumber type)
		  ifTrue: [ self firstCarrierOf: aNumber in: aLanguage ]
		  ifFalse: [ nil ]
]

{ #category : 'accessing' }
PhoneCarriers >> certainCarrierOf: aNumber in: aLanguage [
	"Answer the name of the carrier, or nil where people can keep their number when they change their carrier."

	^ (aNumber territory isNotNil and: [ aNumber territory isMobilePortable ])
		  ifTrue: [ nil ]
		  ifFalse: [ self carrierOf: aNumber in: aLanguage ]
]

{ #category : 'accessing' }
PhoneCarriers >> firstCarrierOf: aNumber in: aLanguage [
	"Answer the name that the data has for these digits, or nil. I do not check the type of the number."

	^ data valueFor: aNumber in: aLanguage
]

{ #category : 'accessing' }
PhoneCarriers >> languages [

	^ data languages
]
