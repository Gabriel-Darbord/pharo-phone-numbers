"
I accept the valid numbers. A number must not touch a Latin letter, a percent sign or the sign of a currency, and it must have its national prefix where one always writes it.
"
Class {
	#name : 'PhoneValidNumberCheck',
	#superclass : 'PhoneNumberCheck',
	#category : 'PhoneNumbers-Search',
	#package : 'PhoneNumbers',
	#tag : 'Search'
}

{ #category : 'testing' }
PhoneValidNumberCheck >> accepts: aNumber writtenAs: aString [

	^ aNumber isValid and: [ (self understandsLettersIn: aString of: aNumber) and: [ self hasNationalPrefixIfNeeded: aNumber ] ]
]

{ #category : 'testing' }
PhoneValidNumberCheck >> allowsBeside: aCharacter [

	^ (aCharacter = $% or: [ (Unicode isCurrencySymbol: aCharacter) or: [ self isLatinLetter: aCharacter ] ]) not
]

{ #category : 'testing' }
PhoneValidNumberCheck >> hasNationalPrefixIfNeeded: aNumber [
	"A number such as 20 7031 3000 is written with a 0 before it in its country. Without it, the digits are probably something else."

	| territory format |
	aNumber countryCodeOrigin = #region ifFalse: [ ^ true ].
	territory := aNumber mainTerritory.
	format := (territory formatFor: aNumber nationalNumber among: territory formats) ifNil: [ ^ true ].
	(format isNationalPrefixOptional or: [ format rulePlacesOnlyTheFirstGroup ]) ifTrue: [ ^ true ].
	^ territory startsWithNationalPrefix: (PhoneNumberSyntax digitsOf: aNumber text)
]

{ #category : 'testing' }
PhoneValidNumberCheck >> isLatinLetter: aCharacter [
	"Latin letters have several blocks in Unicode. An accent after a letter counts too."

	| code |
	code := aCharacter charCode.
	^ (aCharacter isLetter or: [ Unicode isNonspacingMark: aCharacter ]) and: [
		  code < 16r250 or: [ (code between: 16r300 and: 16r36F) or: [ code between: 16r1E00 and: 16r1EFF ] ] ]
]

{ #category : 'testing' }
PhoneValidNumberCheck >> isX: aCharacter [

	^ aCharacter asLowercase = $x
]

{ #category : 'testing' }
PhoneValidNumberCheck >> understandsLettersIn: aString of: aNumber [
	"An x stands before an extension, and xx stands for the digits of a carrier. Another x means that the text is something else."

	| position |
	position := 1.
	[ position < aString size ] whileTrue: [
			(self isX: (aString at: position)) ifTrue: [
					((self isX: (aString at: position + 1))
						 ifTrue: [
								 position := position + 1.
								 (aNumber plan compareNumber: aNumber with: (aString allButFirst: position - 1)) = #nationalNumber ]
						 ifFalse: [ (PhoneNumberSyntax digitsOf: (aString allButFirst: position - 1)) = (aNumber extension ifNil: [ '' ]) ])
						ifFalse: [ ^ false ] ].
			position := position + 1 ].
	^ true
]
