"
I say why a text is not a phone number.

```smalltalk
[ PhoneNumber fromString: 'hello' region: 'FR' ]
	on: PhoneNumberError
	do: [ :error | error reason ]. ""#notANumber""
```

reason: one of
- `#notANumber`: the text does not look like a phone number;
- `#invalidCountryCode`: the country code does not exist, or there is none and the region is unknown;
- `#tooShortAfterPrefix`: nearly nothing comes after the international prefix;
- `#tooShort`: the number has less than two digits;
- `#tooLong`: the text or the number is too long.
text: the text.
"
Class {
	#name : 'PhoneNumberError',
	#superclass : 'Error',
	#instVars : [
		'reason',
		'text'
	],
	#category : 'PhoneNumbers-Numbers',
	#package : 'PhoneNumbers',
	#tag : 'Numbers'
}

{ #category : 'accessing' }
PhoneNumberError class >> explanationOf: aReason [

	^ self explanations at: aReason ifAbsent: [ aReason printString ]
]

{ #category : 'accessing' }
PhoneNumberError class >> explanations [

	^ {
		  (#notANumber -> 'it does not look like one').
		  (#invalidCountryCode -> 'its country code does not exist, or it has none and the region is not known').
		  (#tooShortAfterPrefix -> 'nearly nothing comes after the international prefix').
		  (#tooShort -> 'it has too few digits').
		  (#tooLong -> 'it is too long') } asDictionary
]

{ #category : 'signaling' }
PhoneNumberError class >> signal: aReason text: aString [

	^ self new
		  reason: aReason;
		  text: aString;
		  signal
]

{ #category : 'accessing' }
PhoneNumberError >> messageText [

	^ messageText ifNil: [
			  String streamContents: [ :stream |
					  stream
						  nextPutAll: 'Cannot read ';
						  print: (text ifNil: [ '' ] ifNotNil: [ text contractTo: 40 ]);
						  nextPutAll: ' as a phone number: ';
						  nextPutAll: (self class explanationOf: reason) ] ]
]

{ #category : 'accessing' }
PhoneNumberError >> reason [

	^ reason
]

{ #category : 'accessing' }
PhoneNumberError >> reason: aSymbol [

	reason := aSymbol
]

{ #category : 'accessing' }
PhoneNumberError >> text [

	^ text
]

{ #category : 'accessing' }
PhoneNumberError >> text: aString [

	text := aString
]
