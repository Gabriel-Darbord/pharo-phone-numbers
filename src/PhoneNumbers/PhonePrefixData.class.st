"
I hold what is known of numbers from their first digits. There is one text for each country code, and I read it into a `PhonePrefixMap`.
"
Class {
	#name : 'PhonePrefixData',
	#superclass : 'PhoneData',
	#category : 'PhoneNumbers-Prefixes',
	#package : 'PhoneNumbers',
	#tag : 'Prefixes'
}

{ #category : 'testing' }
PhonePrefixData class >> isAbstract [

	^ self == PhonePrefixData
]

{ #category : 'private' }
PhonePrefixData >> read: aText [

	^ PhonePrefixMap fromText: aText
]

{ #category : 'accessing' }
PhonePrefixData >> valueFor: aNumber [
	"Answer what is known of this number, or nil."

	^ (self at: aNumber countryCode printString) ifNotNil: [ :map | map at: aNumber countryCode printString , aNumber nationalNumber ]
]
