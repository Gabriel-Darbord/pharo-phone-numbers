"
I have a fault, planted on purpose: I lose the zero at the start of Italian numbers. The comparison with the Java library must find it.

```smalltalk
PhoneExampleComparisonTest run: #testFindsLostItalianZero
```
"
Class {
	#name : 'PhoneZeroLosingPlan',
	#superclass : 'PhoneNumberPlan',
	#category : 'PhoneNumbers-Comparison-Records',
	#package : 'PhoneNumbers-Comparison',
	#tag : 'Records'
}

{ #category : 'reading' }
PhoneZeroLosingPlan >> numberFrom: aString region: aRegion [

	| number |
	number := super numberFrom: aString region: aRegion.
	(number countryCode = 39 and: [ number nationalNumber beginsWith: '0' ]) ifFalse: [ ^ number ].
	^ number withNationalNumber: number nationalNumber allButFirst
]
