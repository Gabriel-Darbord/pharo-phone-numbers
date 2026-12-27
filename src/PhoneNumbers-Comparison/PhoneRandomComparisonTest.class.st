"
I compare what the two libraries answer for random texts, made with a seed from valid numbers: read at once, typed character after character, and hidden in long texts. I also compare all the short numbers, and the places, carriers and time zones.

I take some minutes, so CI runs me on one version of Pharo.
"
Class {
	#name : 'PhoneRandomComparisonTest',
	#superclass : 'PhoneComparisonTestCase',
	#category : 'PhoneNumbers-Comparison-Tests',
	#package : 'PhoneNumbers-Comparison',
	#tag : 'Tests'
}

{ #category : 'tests' }
PhoneRandomComparisonTest >> testLongTexts [

	self assertNoDifferenceIn: 'texts.tsv' with: (PhoneTextComparison on: PhoneNumberPlan default)
]

{ #category : 'tests' }
PhoneRandomComparisonTest >> testNames [
	"Places, carriers and time zones."

	self assertNoDifferenceIn: 'names.tsv' with: (PhoneNameComparison on: PhoneNumberPlan default)
]

{ #category : 'tests' }
PhoneRandomComparisonTest >> testRandomTexts [

	self assertNoDifferenceIn: 'random.tsv' with: (PhoneNumberComparison on: PhoneNumberPlan default)
]

{ #category : 'tests' }
PhoneRandomComparisonTest >> testShortNumbers [

	self assertNoDifferenceIn: 'short.tsv' with: (PhoneShortNumberComparison on: PhoneNumberPlan default)
]

{ #category : 'tests' }
PhoneRandomComparisonTest >> testTypedTexts [

	self assertNoDifferenceIn: 'typed.tsv' with: (PhoneTypingComparison on: PhoneNumberPlan default)
]
