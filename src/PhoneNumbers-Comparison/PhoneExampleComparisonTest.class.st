"
I compare the example number of every territory and every type, in all its forms. I am fast, so CI runs me on every version of Pharo.

I also plant faults in the rules, one at a time, and check that the comparison finds each of them.
"
Class {
	#name : 'PhoneExampleComparisonTest',
	#superclass : 'PhoneComparisonTestCase',
	#category : 'PhoneNumbers-Comparison-Tests',
	#package : 'PhoneNumbers-Comparison',
	#tag : 'Tests'
}

{ #category : 'asserting' }
PhoneExampleComparisonTest >> assertFaultIn: aFieldName of: aPlan [
	"The comparison must see that this field is wrong."

	| comparison |
	comparison := PhoneNumberComparison on: aPlan.
	self compare: 'examples.tsv' with: comparison.
	self assert: (comparison differences anySatisfy: [ :each | each includesSubstring: (' {1} expected: ' format: { aFieldName }) ])
]

{ #category : 'accessing' }
PhoneExampleComparisonTest >> examples [
	"Answer the type, the text and the region of every example of the data. The number of a service of the whole world has its country code."

	| plan |
	plan := PhoneNumberPlan default.
	^ Array streamContents: [ :stream |
			  plan countryCodes do: [ :code |
					  (plan territoriesForCountryCode: code) do: [ :territory |
							  PhoneTerritory exampleTypes do: [ :type |
									  (territory exampleOf: type) ifNotNil: [ :example |
											  stream nextPut: {
													  type asString.
													  (territory isNonGeographical
														   ifTrue: [ '+' , code printString , example ]
														   ifFalse: [ example ]).
													  territory region } ] ] ] ] ]
]

{ #category : 'running' }
PhoneExampleComparisonTest >> exchange: aRegion and: anotherRegion in: someTerritories [
	"Give to each of the two territories the region of the other."

	(someTerritories at: aRegion) region: anotherRegion.
	(someTerritories at: anotherRegion) region: aRegion
]

{ #category : 'running' }
PhoneExampleComparisonTest >> planWith: aBlock [
	"Answer a new plan, after the block has changed its territories. The default plan stays as it is."

	| territories |
	territories := PhoneTerritoryData new.
	aBlock value: territories.
	^ PhoneNumberPlan territories: territories shortNumbers: PhoneShortNumberData new alternateFormats: PhoneAlternateFormatData new
]

{ #category : 'tests' }
PhoneExampleComparisonTest >> testEveryExampleIsCompared [
	"The file must have the example of each type of each territory, and also of the services of the whole world."

	| compared |
	compared := Set new.
	(PhoneReferenceFile named: 'examples.tsv') recordsDo: [ :record | compared add: (record first: 3) ].
	self assertCollection: compared includesAll: self examples
]

{ #category : 'tests' }
PhoneExampleComparisonTest >> testExampleNumbers [

	self assertNoDifferenceIn: 'examples.tsv' with: (PhoneNumberComparison on: PhoneNumberPlan default)
]

{ #category : 'tests - planted faults' }
PhoneExampleComparisonTest >> testFindsLostItalianZero [

	self assertFaultIn: 'nationalNumber' of: (PhoneZeroLosingPlan
			 territories: PhoneTerritoryData new
			 shortNumbers: PhoneShortNumberData new
			 alternateFormats: PhoneAlternateFormatData new)
]

{ #category : 'tests - planted faults' }
PhoneExampleComparisonTest >> testFindsOldLengthRule [
	"Until 2021 the numbers of Ivory Coast had 8 digits."

	self
		assertFaultIn: 'possibility'
		of: (self planWith: [ :territories | ((territories at: 'CI') rangeOf: #general) lengths: #( 8 ) ])
]

{ #category : 'tests - planted faults' }
PhoneExampleComparisonTest >> testFindsWrongRegionOfPlus1 [

	self assertFaultIn: 'region' of: (self planWith: [ :territories | self exchange: 'CA' and: 'JM' in: territories ])
]

{ #category : 'tests - planted faults' }
PhoneExampleComparisonTest >> testFindsWrongRegionOfPlus44 [

	self assertFaultIn: 'region' of: (self planWith: [ :territories | self exchange: 'GG' and: 'JE' in: territories ])
]
