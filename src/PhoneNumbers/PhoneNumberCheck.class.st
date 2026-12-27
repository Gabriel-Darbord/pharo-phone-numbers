"
I decide whether digits in a long text are a phone number. I accept every number with a possible length. My subclasses ask for more.

`PhoneNumberFinder` uses me.
"
Class {
	#name : 'PhoneNumberCheck',
	#superclass : 'Object',
	#category : 'PhoneNumbers-Search',
	#package : 'PhoneNumbers',
	#tag : 'Search'
}

{ #category : 'testing' }
PhoneNumberCheck >> accepts: aNumber writtenAs: aString [

	^ aNumber isPossible
]

{ #category : 'testing' }
PhoneNumberCheck >> allowsBeside: aCharacter [
	"Answer whether this character can stand right before or right after a number."

	^ true
]
