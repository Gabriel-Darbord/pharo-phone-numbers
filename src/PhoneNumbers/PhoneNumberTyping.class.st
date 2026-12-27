"
I format a phone number while a person types it. I get one character after the other and answer the text to show after each.

```smalltalk
| typing |
typing := PhoneNumberTyping region: 'FR'.
'0612345678' do: [ :each | typing type: each ].
typing text. ""'06 12 34 56 78'""
```

A character that is not a digit, or a number that is too long for every format, stops the formatting: I then answer what was typed. A plus is welcome as the first character.

A field that shows my text has to put its cursor back at its place. `typeAndRemember:` marks the place after a character, and `rememberedPosition` says where this place is in the text to show.

region: where the person types, or nil when only numbers with a plus are expected.
territory: the rules in use. They change once the country code is known.
typed: what was typed, as it was.
dialled: the digits typed, in ASCII, with the plus.
prefix: the text to show before the national number.
nationalPrefix: the national prefix found at the start, or an empty text.
national: the digits of the national number.
formats: the formats that the digits typed so far allow.
currentPattern: the pattern of the format in use, or nil.
form: the text of the format in use, where the digits to come are blanks.
formPosition: where to look for the next blank.
isPlain: whether a character other than a digit was typed.
isComplete: whether the number starts with what one dials before it.
separatesPrefix: whether a space stands between the prefix and the number.
typedPosition, dialledPosition: the place to remember, in the characters typed and in the digits.
"
Class {
	#name : 'PhoneNumberTyping',
	#superclass : 'Object',
	#instVars : [
		'plan',
		'region',
		'territory',
		'typed',
		'dialled',
		'prefix',
		'nationalPrefix',
		'national',
		'formats',
		'currentPattern',
		'form',
		'formPosition',
		'canFormat',
		'isPlain',
		'isComplete',
		'awaitsCountryCode',
		'separatesPrefix',
		'text',
		'typedPosition',
		'dialledPosition'
	],
	#category : 'PhoneNumbers-Numbers',
	#package : 'PhoneNumbers',
	#tag : 'Numbers'
}

{ #category : 'instance creation' }
PhoneNumberTyping class >> plan: aPlan region: aRegion [

	^ self basicNew
		  setPlan: aPlan region: aRegion;
		  initialize;
		  yourself
]

{ #category : 'instance creation' }
PhoneNumberTyping class >> region: aRegion [

	^ self plan: PhoneNumberPlan default region: aRegion
]

{ #category : 'private' }
PhoneNumberTyping >> allows: aFormat [

	nationalPrefix isEmpty ifFalse: [ ^ aFormat suitsNumberWithNationalPrefix ].
	^ isComplete or: [ aFormat suitsNumberWithoutNationalPrefix ]
]

{ #category : 'private' }
PhoneNumberTyping >> dial: aCharacter [

	(typed size = 1 and: [ PhoneNumberSyntax startsWithPlus: typed ]) ifTrue: [ ^ dialled := '+' ].
	(PhoneNumberSyntax digitFor: aCharacter)
		ifNil: [
				isPlain := true.
				canFormat := false ]
		ifNotNil: [ :digit |
				dialled := dialled , (String with: digit).
				national := national , (String with: digit) ]
]

{ #category : 'private' }
PhoneNumberTyping >> fillBlankWith: aDigit [
	"Answer the form up to this digit. Without a blank left, the only format possible is too short for the number."

	| position |
	position := form indexOf: PhoneFormat blank startingAt: formPosition.
	position = 0 ifTrue: [
			(formats size = 1 and: [ form isNotEmpty ]) ifTrue: [ canFormat := false ].
			currentPattern := nil.
			^ typed ].
	form := form copyReplaceFrom: position to: position with: (String with: aDigit).
	formPosition := position.
	^ form first: position
]

{ #category : 'private' }
PhoneNumberTyping >> forgetFormats [

	formats := #(  ).
	currentPattern := nil.
	form := ''.
	formPosition := 1
]

{ #category : 'private' }
PhoneNumberTyping >> formatsToTry [

	| candidates |
	candidates := (isComplete and: [ nationalPrefix isEmpty ])
		              ifTrue: [ territory internationalFormats ]
		              ifFalse: [ territory formats ].
	^ candidates select: [ :each | each isTypable and: [ self allows: each ] ]
]

{ #category : 'private' }
PhoneNumberTyping >> hasTrunkOfNorthAmerica [
	"In North America one dials 1 before a number, and no number starts with 0 or 1."

	^ territory countryCode = 1 and: [ national size > 1 and: [ national first = $1 and: [ ('01' includes: national second) not ] ] ]
]

{ #category : 'initialization' }
PhoneNumberTyping >> initialize [

	super initialize.
	self reset
]

{ #category : 'private' }
PhoneNumberTyping >> narrowFormats [

	formats := formats select: [ :each | each mayStartWith: national ]
]

{ #category : 'accessing' }
PhoneNumberTyping >> nationalPrefix [
	"Answer the national prefix that stands at the start of what was typed, or an empty text."

	^ nationalPrefix
]

{ #category : 'private' }
PhoneNumberTyping >> ownTerritory [
	"Answer the rules of the main territory with the country code of my region: the others with the same code have no formats of their own."

	^ ((plan countryCodeOf: region) ifNotNil: [ :code | plan territoryForCountryCode: code ]) ifNil: [ PhoneTerritory new ]
]

{ #category : 'accessing' }
PhoneNumberTyping >> rememberedPosition [
	"Answer how many characters of my text stand before the place to remember."

	| found |
	canFormat ifFalse: [ ^ typedPosition ].
	found := 0.
	text withIndexDo: [ :each :index |
			found = dialledPosition ifTrue: [ ^ index - 1 ].
			each = (dialled at: found + 1) ifTrue: [ found := found + 1 ] ].
	^ text size
]

{ #category : 'typing' }
PhoneNumberTyping >> reset [
	"Forget what was typed, to start another number."

	territory := self ownTerritory.
	typed := dialled := prefix := nationalPrefix := national := text := ''.
	typedPosition := dialledPosition := 0.
	canFormat := true.
	isPlain := isComplete := awaitsCountryCode := separatesPrefix := false.
	self forgetFormats
]

{ #category : 'initialization' }
PhoneNumberTyping >> setPlan: aPlan region: aRegion [

	plan := aPlan.
	region := aRegion
]

{ #category : 'private' }
PhoneNumberTyping >> sizeOfNationalPrefix [

	self hasTrunkOfNorthAmerica ifTrue: [ ^ 1 ].
	^ (territory nationalPrefixForParsing ifNotNil: [ :pattern | pattern matchStart: national ])
		  ifNil: [ 0 ]
		  ifNotNil: [ :match | match stop - 1 ]
]

{ #category : 'private' }
PhoneNumberTyping >> splitCountryCode [
	"Answer whether the national number starts with a country code. The rules of its territory then replace those in use.
	As in libphonenumber, the code of my own region replaces nothing. This shows only when a longer number makes me take its start for another one: 00 65 in Singapore is first read as 006 5."

	| size code |
	(national isEmpty or: [ national first = $0 ]) ifTrue: [ ^ false ].
	size := (1 to: (3 min: national size))
		        detect: [ :each | plan includesCountryCode: (national first: each) asInteger ]
		        ifNone: [ ^ false ].
	code := national first: size.
	(plan mainRegionForCountryCode: code asInteger) = region ifFalse: [ territory := plan territoryForCountryCode: code asInteger ].
	national := national allButFirst: size.
	prefix := prefix , code , ' '.
	nationalPrefix := ''.
	^ true
]

{ #category : 'private' }
PhoneNumberTyping >> splitInternationalPrefix [
	"Answer whether the digits start with a plus, or with what one dials here before a number of another country."

	| size |
	size := (dialled beginsWith: '+')
		        ifTrue: [ 1 ]
		        ifFalse: [
		        ((territory internationalPrefix ifNotNil: [ :pattern | pattern matchStart: dialled ]) ifNil: [ ^ false ]) stop - 1 ].
	isComplete := true.
	national := dialled allButFirst: size.
	prefix := dialled first: size.
	prefix = '+' ifFalse: [ prefix := prefix , ' ' ].
	^ true
]

{ #category : 'private' }
PhoneNumberTyping >> splitLongerNationalPrefix [
	"Look for the national prefix again, now that there are more digits. Answer whether it is another one than before. The one found first stays remembered, because it decides which formats to try."

	nationalPrefix isEmpty ifFalse: [
			national := nationalPrefix , national.
			prefix := prefix first: (prefix findLastOccurrenceOfString: nationalPrefix startingAt: 1) - 1 ].
	^ self splitNationalPrefix ~= nationalPrefix
]

{ #category : 'private' }
PhoneNumberTyping >> splitNationalPrefix [
	"Move the national prefix from the national number to the text before it. Answer it, or an empty text."

	| size found |
	size := self sizeOfNationalPrefix.
	size = 0 ifTrue: [ ^ '' ].
	found := national first: size.
	isComplete := true.
	prefix := prefix , found.
	self hasTrunkOfNorthAmerica ifTrue: [ prefix := prefix , ' ' ].
	national := national allButFirst: size.
	^ found
]

{ #category : 'private' }
PhoneNumberTyping >> takeNextForm [
	"Take the first format that has room for the number. Answer false when it is the one in use, or when there is none."

	[ formats isEmpty ] whileFalse: [
			| format |
			format := formats first.
			format pattern = currentPattern ifTrue: [ ^ false ].
			(format blankFormFor: national size) ifNotNil: [ :blankForm |
					form := blankForm.
					formPosition := 1.
					currentPattern := format pattern.
					separatesPrefix := format separatesNationalPrefix.
					^ true ].
			form := ''.
			formats := formats allButFirst ].
	canFormat := false.
	^ false
]

{ #category : 'accessing' }
PhoneNumberTyping >> text [
	"Answer the text to show for what was typed so far."

	^ text
]

{ #category : 'private' }
PhoneNumberTyping >> textAfterAnotherStart [
	"No format suits what was typed. Some prefixes are longer than three digits: with one more digit, one of them can stand at the start."

	self splitInternationalPrefix
		ifTrue: [ self splitCountryCode ifFalse: [ ^ typed ] ]
		ifFalse: [
				self splitLongerNationalPrefix ifFalse: [ ^ typed ].
				prefix := prefix , ' ' ].
	canFormat := true.
	awaitsCountryCode := false.
	self forgetFormats.
	^ self textInNewFormat
]

{ #category : 'private' }
PhoneNumberTyping >> textAfterDialling [
	"Nothing can be said of one or two digits. The third one shows how the number starts."

	isPlain ifTrue: [ ^ typed ].
	canFormat ifFalse: [ ^ self textAfterAnotherStart ].
	dialled size < 3 ifTrue: [ ^ typed ].
	dialled size = 3 ifTrue: [
			awaitsCountryCode := self splitInternationalPrefix.
			awaitsCountryCode ifFalse: [
					nationalPrefix := self splitNationalPrefix.
					^ self textInNewFormat ] ].
	awaitsCountryCode ifTrue: [
			awaitsCountryCode := self splitCountryCode not.
			^ prefix , national ].
	^ formats isEmpty
		  ifTrue: [ self textInNewFormat ]
		  ifFalse: [ self textAfterOneMoreDigit ]
]

{ #category : 'private' }
PhoneNumberTyping >> textAfterOneMoreDigit [

	| shown |
	shown := self fillBlankWith: dialled last.
	self textInExactFormat ifNotNil: [ :exact | ^ exact ].
	self narrowFormats.
	self takeNextForm ifTrue: [ ^ self textInForm ].
	^ canFormat
		  ifTrue: [ self withPrefix: shown ]
		  ifFalse: [ typed ]
]

{ #category : 'private' }
PhoneNumberTyping >> textInExactFormat [
	"Answer the text in the first format that takes the number as it stands, or nil. A format that would lose or add a digit does not count."

	formats do: [ :each |
			(each pattern matches: national) ifTrue: [
					| result |
					separatesPrefix := each separatesNationalPrefix.
					result := self withPrefix: (each write: national).
					(PhoneNumberSyntax dialledCharactersOf: result) = dialled ifTrue: [ ^ result ] ] ].
	^ nil
]

{ #category : 'private' }
PhoneNumberTyping >> textInForm [

	| shown |
	national do: [ :each | shown := self fillBlankWith: each ].
	^ canFormat
		  ifTrue: [ self withPrefix: shown ]
		  ifFalse: [ typed ]
]

{ #category : 'private' }
PhoneNumberTyping >> textInNewFormat [

	national size < 3 ifTrue: [ ^ self withPrefix: national ].
	formats := self formatsToTry.
	self narrowFormats.
	self textInExactFormat ifNotNil: [ :exact | ^ exact ].
	^ self takeNextForm
		  ifTrue: [ self textInForm ]
		  ifFalse: [ typed ]
]

{ #category : 'typing' }
PhoneNumberTyping >> type: aCharacter [
	"Add a character. Answer the text to show."

	typed := typed , (String with: aCharacter).
	self dial: aCharacter.
	^ text := self textAfterDialling
]

{ #category : 'typing' }
PhoneNumberTyping >> typeAll: aString [
	"Add the characters one after the other. Answer the text to show after the last one."

	aString do: [ :each | self type: each ].
	^ text
]

{ #category : 'typing' }
PhoneNumberTyping >> typeAndRemember: aCharacter [
	"Do the same and remember the place after this character."

	| result |
	result := self type: aCharacter.
	typedPosition := typed size.
	dialledPosition := dialled size.
	^ result
]

{ #category : 'accessing' }
PhoneNumberTyping >> typed [

	^ typed
]

{ #category : 'private' }
PhoneNumberTyping >> withPrefix: aString [

	^ (separatesPrefix and: [ prefix isNotEmpty and: [ prefix last ~= Character space ] ])
		  ifTrue: [ prefix , ' ' , aString ]
		  ifFalse: [ prefix , aString ]
]
