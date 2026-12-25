"
I judge the short numbers of the file short.tsv and compare the answers with those of the Java library.
"
Class {
	#name : 'PhoneShortNumberComparison',
	#superclass : 'PhoneNumberComparison',
	#category : 'PhoneNumbers-Comparison-Records',
	#package : 'PhoneNumbers-Comparison',
	#tag : 'Records'
}

{ #category : 'private' }
PhoneShortNumberComparison >> answersFor: aShortNumber [

	| emergency |
	emergency := {
		             aShortNumber isEmergency.
		             aShortNumber connectsToEmergency }.
	^ (aShortNumber number ifNil: [ emergency ] ifNotNil: [ :number |
			   emergency , {
				   aShortNumber isPossible.
				   number isPossibleShortNumber.
				   aShortNumber isValid.
				   number isValidShortNumber.
				   (self javaCostOf: aShortNumber cost).
				   (self javaCostOf: number shortNumberCost).
				   number isCarrierSpecificShortNumber.
				   aShortNumber isCarrierSpecific.
				   aShortNumber isSmsService } ]) collect: [ :each | each asString ]
]

{ #category : 'comparing' }
PhoneShortNumberComparison >> compare: aRecord [
	"The first fields are the text and its region. The others are the answers, only two of them when the text cannot be read."

	self
		check: (aRecord first: 2)
		expected: (aRecord allButFirst: 2)
		actual: (self answersFor: (PhoneShortNumber fromString: aRecord first region: aRecord second plan: plan))
]

{ #category : 'accessing' }
PhoneShortNumberComparison >> fieldNameAt: anInteger [

	^ #( emergency connects possible possibleSomewhere valid validSomewhere cost costSomewhere carrierSomewhere carrier sms ) at:
		  anInteger
]

{ #category : 'private' }
PhoneShortNumberComparison >> javaCostOf: aSymbol [

	^ aSymbol = #unknown
		  ifTrue: [ 'unknownCost' ]
		  ifFalse: [ aSymbol ]
]
