"
I search the long texts of the file texts.tsv with each of the four checks, and compare the numbers and their places with those that the Java library finds.
"
Class {
	#name : 'PhoneTextComparison',
	#superclass : 'PhoneNumberComparison',
	#category : 'PhoneNumbers-Comparison-Records',
	#package : 'PhoneNumbers-Comparison',
	#tag : 'Records'
}

{ #category : 'accessing' }
PhoneTextComparison class >> checks [

	^ {
		  ('possible' -> #acceptPossible).
		  ('valid' -> #acceptValid).
		  ('strictGrouping' -> #acceptGrouped).
		  ('exactGrouping' -> #acceptExactlyGrouped) } asDictionary
]

{ #category : 'comparing' }
PhoneTextComparison >> compare: aRecord [
	"The first fields are the region, how strict the search is and the text. Then come the place, the text and the number of each match. Java counts places from zero."

	self
		check: (aRecord first: 3)
		expected: (aRecord allButFirst: 3)
		actual: (self matchesIn: aRecord third region: aRecord first check: aRecord second)
]

{ #category : 'accessing' }
PhoneTextComparison >> fieldNameAt: anInteger [

	^ (#( 'place ' 'text ' 'number ' ) atWrap: anInteger) , (anInteger + 2 // 3) printString
]

{ #category : 'private' }
PhoneTextComparison >> matchesIn: aString region: aRegion check: aName [

	| finder |
	finder := PhoneNumberFinder on: aString region: aRegion plan: plan.
	finder perform: (self class checks at: aName).
	^ Array streamContents: [ :stream |
			  finder matchesDo: [ :match |
					  stream
						  nextPut: (match start - 1) printString;
						  nextPut: match contents;
						  nextPut: match number e164 ] ]
]
