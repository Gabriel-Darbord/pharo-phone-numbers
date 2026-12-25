"
I accept the valid numbers whose groups are not cut: 650 2530000 is fine for the number 650-253-0000, but 65 02 53 00 00 is not.

The groups are those of the usual form of the number, or of one of the other forms that the data gives for its country.
"
Class {
	#name : 'PhoneGroupedNumberCheck',
	#superclass : 'PhoneValidNumberCheck',
	#category : 'PhoneNumbers-Search',
	#package : 'PhoneNumbers',
	#tag : 'Search'
}

{ #category : 'testing' }
PhoneGroupedNumberCheck >> accepts: aNumber writtenAs: aString [

	^ (super accepts: aNumber writtenAs: aString) and: [
		  (self hasTooManySlashes: aString for: aNumber) not and: [ self hasKnownGroups: aString for: aNumber ] ]
]

{ #category : 'private' }
PhoneGroupedNumberCheck >> continues: aCandidate at: aPosition for: aNumber [
	"Answer whether a digit follows the area code, in a country where one dials something before it."

	^ aPosition <= aCandidate size and: [
		  (aCandidate at: aPosition) isDigit and: [ (aNumber mainTerritory nationalPrefix ifNil: [ '' ]) isNotEmpty ] ]
]

{ #category : 'private' }
PhoneGroupedNumberCheck >> groupsIn: aString [

	^ (PhoneNumberSyntax withDashes: aString) substrings: '-'
]

{ #category : 'testing' }
PhoneGroupedNumberCheck >> hasKnownGroups: aString for: aNumber [

	| candidate |
	candidate := PhoneNumberSyntax withPlainDigits: aString.
	(self is: candidate of: aNumber groupedAs: (self usualGroupsOf: aNumber)) ifTrue: [ ^ true ].
	^ (aNumber plan alternateFormatsFor: aNumber countryCode) anySatisfy: [ :each |
			  (each leadingDigits isEmpty or: [ each leadingDigits first matchesStart: aNumber nationalNumber ]) and: [
				  self is: candidate of: aNumber groupedAs: (self groupsIn: (each write: aNumber nationalNumber)) ] ]
]

{ #category : 'testing' }
PhoneGroupedNumberCheck >> hasTooManySlashes: aString for: aNumber [
	"One slash can stand in a number, and another one after the country code."

	| first second |
	first := aString indexOf: $/.
	first = 0 ifTrue: [ ^ false ].
	second := aString indexOf: $/ startingAt: first + 1.
	second = 0 ifTrue: [ ^ false ].
	((#( plus plainCountryCode ) includes: aNumber countryCodeOrigin) and: [
		 (PhoneNumberSyntax digitsOf: (aString first: first - 1)) = aNumber countryCode printString ]) ifFalse: [ ^ true ].
	^ (aString indexOf: $/ startingAt: second + 1) > 0
]

{ #category : 'testing' }
PhoneGroupedNumberCheck >> is: aCandidate of: aNumber groupedAs: someGroups [
	"Answer whether each of the groups stands whole in the candidate. When nothing stands after the first group, the area code, nothing may stand after the others: people write only a part of the groups, but not two of them and then a third one cut."

	| position |
	position := self positionAfterCountryCodeOf: aNumber in: aCandidate.
	someGroups doWithIndex: [ :group :index |
			| start |
			start := aCandidate indexOfSubCollection: group startingAt: position.
			start = 0 ifTrue: [ ^ false ].
			position := start + group size.
			(index = 1 and: [ self continues: aCandidate at: position for: aNumber ]) ifTrue: [
				^ (aCandidate allButFirst: start - 1) beginsWith: aNumber nationalNumber ] ].
	^ aNumber extension isNil or: [ (aCandidate allButFirst: position - 1) includesSubstring: aNumber extension ]
]

{ #category : 'private' }
PhoneGroupedNumberCheck >> positionAfterCountryCodeOf: aNumber in: aCandidate [

	| code start |
	aNumber countryCodeOrigin = #region ifTrue: [ ^ 1 ].
	code := aNumber countryCode printString.
	start := aCandidate indexOfSubCollection: code.
	^ start = 0
		  ifTrue: [ 1 ]
		  ifFalse: [ start + code size ]
]

{ #category : 'private' }
PhoneGroupedNumberCheck >> usualGroupsOf: aNumber [
	"The address of a link has dashes between its groups. The first one is the country code."

	^ ((aNumber withExtension: nil) rfc3966 substrings: '-') allButFirst
]
