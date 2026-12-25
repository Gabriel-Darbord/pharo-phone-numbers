"
I am the superclass of the tests that come from the Java tests of libphonenumber 9.0.46, commit 15ae408750dccae67aad8a4ecae13a014da7d3d2, under the Apache License 2.0. See the file NOTICE.

A test keeps the name that it has in Java. The numbers belong to nobody: they come from libphonenumber.

My plan has the rules of the test data of libphonenumber, not the real rules. A test writes a number as its country code and its national number, such as `'39 0236618300'`.
"
Class {
	#name : 'PhoneConvertedTestCase',
	#superclass : 'TestCase',
	#classInstVars : [
		'testPlan'
	],
	#category : 'PhoneNumbers-Tests-Converted',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Converted'
}

{ #category : 'cleanup' }
PhoneConvertedTestCase class >> cleanUp [

	testPlan := nil
]

{ #category : 'testing' }
PhoneConvertedTestCase class >> isAbstract [

	^ self == PhoneConvertedTestCase
]

{ #category : 'accessing' }
PhoneConvertedTestCase class >> testPlan [

	self == PhoneConvertedTestCase ifFalse: [ ^ PhoneConvertedTestCase testPlan ].
	^ testPlan ifNil: [
			  testPlan := PhoneNumberPlan
				              territories: PhoneTerritoryTestData new
				              shortNumbers: PhoneShortNumberData new
				              alternateFormats: PhoneAlternateFormatData new ]
]

{ #category : 'asserting' }
PhoneConvertedTestCase >> assert: aString in: aRegion failsWith: aReason [

	| error |
	error := [
		         self plan numberFrom: aString region: aRegion.
		         nil ]
		         on: PhoneNumberError
		         do: [ :signal | signal return: signal ].
	self assert: error isNotNil description: [ 'Read: ' , aString ].
	self assert: error reason equals: aReason
]

{ #category : 'asserting' }
PhoneConvertedTestCase >> assert: aString in: aRegion reads: aNumber [

	self assert: (self read: aString in: aRegion) equals: aNumber
]

{ #category : 'asserting' }
PhoneConvertedTestCase >> assertAll: someStrings in: aRegion read: aNumber [

	someStrings do: [ :each | self assert: each in: aRegion reads: aNumber ]
]

{ #category : 'accessing' }
PhoneConvertedTestCase >> number: aString [
	"Answer the number for a country code, a space and a national number."

	| words |
	words := aString substrings.
	^ self plan numberWithCountryCode: words first asInteger nationalNumber: words second
]

{ #category : 'accessing' }
PhoneConvertedTestCase >> number: aString extension: anExtension [

	^ (self number: aString) withExtension: anExtension
]

{ #category : 'accessing' }
PhoneConvertedTestCase >> number: aString typed: aText [

	^ (self number: aString)
		  text: aText;
		  yourself
]

{ #category : 'accessing' }
PhoneConvertedTestCase >> plan [

	^ self class testPlan
]

{ #category : 'accessing' }
PhoneConvertedTestCase >> read: aString in: aRegion [

	^ self plan numberFrom: aString region: aRegion
]

{ #category : 'accessing' }
PhoneConvertedTestCase >> unescape: aString [
	"Answer the text with the characters that the escapes such as \u00AD stand for."

	^ String streamContents: [ :out |
			  | in |
			  in := aString readStream.
			  [ in atEnd ] whileFalse: [
					  out nextPutAll: (in upTo: $\).
					  in atEnd ifFalse: [
							  in next.
							  out nextPut: (Character value: (Integer readFrom: (in next: 4) base: 16)) ] ] ]
]
