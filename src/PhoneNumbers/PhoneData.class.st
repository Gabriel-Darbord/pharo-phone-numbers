"
I hold rules as texts, one method for each territory. My subclasses are made by the generator, from the files of libphonenumber.

I read the text of a territory when it is first asked, and keep the result.

territories: a dictionary from a key to the `PhoneTerritory` read from its text.
mutex: it protects the dictionary when several processes use me.
keySet: the set of my keys.
"
Class {
	#name : 'PhoneData',
	#superclass : 'Object',
	#instVars : [
		'territories',
		'mutex',
		'keySet'
	],
	#category : 'PhoneNumbers-Rules',
	#package : 'PhoneNumbers',
	#tag : 'Rules'
}

{ #category : 'accessing' }
PhoneData class >> selectorFor: aKey [
	"Answer the name of the method with the text of this territory."

	^ ('text' , aKey) asSymbol
]

{ #category : 'updating' }
PhoneData class >> updateWith: aGenerator [
	"Ask the generator for my methods, from the file that I come from."

	self subclassResponsibility
]

{ #category : 'accessing' }
PhoneData class >> version [
	"Answer the version of libphonenumber from which the data comes."

	^ self subclassResponsibility
]

{ #category : 'accessing' }
PhoneData >> at: aKey [
	"Answer the rules with this key, or nil. The key is a region such as FR, or a country code such as 800 for a service that belongs to no region."

	(self keys includes: aKey) ifFalse: [ ^ nil ].
	^ mutex critical: [ territories at: aKey ifAbsentPut: [ PhoneTerritoryReader read: (self textAt: aKey) ] ]
]

{ #category : 'accessing' }
PhoneData >> countryCodes [
	"Answer a text with one line for each country code: the code, then its regions, the main one first."

	^ ''
]

{ #category : 'initialization' }
PhoneData >> initialize [

	super initialize.
	mutex := Mutex new.
	territories := Dictionary new
]

{ #category : 'accessing' }
PhoneData >> keyList [
	"Answer a text with the keys of all the territories."

	^ self subclassResponsibility
]

{ #category : 'accessing' }
PhoneData >> keys [

	^ keySet ifNil: [ keySet := self keyList substrings asSet ]
]

{ #category : 'accessing' }
PhoneData >> putTerritory: aTerritory at: aKey [
	"Use other rules than those of the data, for example in a test."

	^ mutex critical: [ territories at: aKey put: aTerritory ]
]

{ #category : 'accessing' }
PhoneData >> textAt: aKey [

	^ self perform: (self class selectorFor: aKey)
]
