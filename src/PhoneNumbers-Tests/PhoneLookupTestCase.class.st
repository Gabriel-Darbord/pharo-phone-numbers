"
I am the superclass of the tests that look for something by the first digits of a number. As in libphonenumber, they use the real rules, and prefixes made for the tests.
"
Class {
	#name : 'PhoneLookupTestCase',
	#superclass : 'PhoneConvertedTestCase',
	#category : 'PhoneNumbers-Tests-Converted',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Converted'
}

{ #category : 'testing' }
PhoneLookupTestCase class >> isAbstract [

	^ self == PhoneLookupTestCase
]

{ #category : 'accessing' }
PhoneLookupTestCase >> plan [

	^ PhoneNumberPlan default
]
