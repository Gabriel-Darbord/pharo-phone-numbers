"
I hold texts of the data, one method for each key. My subclasses are made by the generator, from the files of libphonenumber.

I read a text when it is first asked, and keep the result.

entries: a dictionary from a key to what was read from its text, such as a `PhoneTerritory`.
mutex: it protects the dictionary when several processes use me.
keySet: the set of my keys.
"
Class {
	#name : 'PhoneData',
	#superclass : 'Object',
	#instVars : [
		'mutex',
		'keySet',
		'entries'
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
	"Answer what my text with this key says, or nil. The key of a territory is a region such as FR, or a country code such as 800 for a service that belongs to no region."

	(self keys includes: aKey) ifFalse: [ ^ nil ].
	^ mutex critical: [ entries at: aKey ifAbsentPut: [ self read: (self textAt: aKey) ] ]
]

{ #category : 'accessing' }
PhoneData >> countryCodes [
	"Answer a text with one line for each country code: the code, then its regions, the main one first."

	^ ''
]

{ #category : 'updating' }
PhoneData >> forgetTexts [
	"Forget what I have read. A new version of the data can have other keys."

	mutex critical: [
			entries := Dictionary new.
			keySet := nil ]
]

{ #category : 'initialization' }
PhoneData >> initialize [

	super initialize.
	mutex := Mutex new.
	entries := Dictionary new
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

	^ mutex critical: [ entries at: aKey put: aTerritory ]
]

{ #category : 'private' }
PhoneData >> read: aText [

	^ PhoneTerritoryReader read: aText
]

{ #category : 'accessing' }
PhoneData >> textAt: aKey [

	^ self perform: (self class selectorFor: aKey)
]
