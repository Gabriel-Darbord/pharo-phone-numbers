"
I hold the tests of `ExampleNumbersTest`. They use the real rules, not the test data.
"
Class {
	#name : 'PhoneExampleNumbersTest',
	#superclass : 'PhoneConvertedTestCase',
	#category : 'PhoneNumbers-Tests-Converted',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Converted'
}

{ #category : 'tests' }
PhoneExampleNumbersTest >> assertExamplesOf: aType haveTypeIn: someTypes [

	self plan regions do: [ :region |
			(self plan exampleFor: region type: aType) ifNotNil: [ :number |
					self assert: number isValid description: region.
					self assert: (someTypes includes: number type) description: region ] ]
]

{ #category : 'tests' }
PhoneExampleNumbersTest >> plan [

	^ PhoneNumberPlan default
]

{ #category : 'tests' }
PhoneExampleNumbersTest >> shortExamplesOf: aType do: aBlock [
	"Give the example of each region to the block, as a short number."

	self plan regions do: [ :region |
			((self plan shortNumbersAt: region) ifNotNil: [ :rules | rules exampleOf: aType ]) ifNotNil: [ :example |
				aBlock value: (PhoneShortNumber fromString: example region: region) ] ]
]

{ #category : 'tests' }
PhoneExampleNumbersTest >> testCanBeInternationallyDialled [

	self plan regions do: [ :region |
			((self plan territoryAt: region) exampleOf: #noInternationalDialling) ifNotNil: [ :example |
				self deny: (self read: example in: region) canBeDialledFromAbroad description: region ] ]
]

{ #category : 'tests' }
PhoneExampleNumbersTest >> testCarrierSpecificShortNumbers [

	self shortExamplesOf: #carrierSpecific do: [ :short |
			self assert: short isPossible description: short region.
			self assert: short isCarrierSpecific description: short region ]
]

{ #category : 'tests' }
PhoneExampleNumbersTest >> testEmergency [

	self shortExamplesOf: #emergency do: [ :short |
			self assert: short isPossible description: short region.
			self assert: short isEmergency description: short region.
			self assert: short cost equals: #tollFree ]
]

{ #category : 'tests' }
PhoneExampleNumbersTest >> testEveryRegionHasAnExampleNumber [

	self plan regions do: [ :region | self assert: (self plan exampleFor: region) isNotNil description: region ]
]

{ #category : 'tests' }
PhoneExampleNumbersTest >> testEveryRegionHasAnInvalidExampleNumber [

	self plan regions do: [ :region | self assert: (self plan invalidExampleFor: region) isNotNil description: region ]
]

{ #category : 'tests' }
PhoneExampleNumbersTest >> testEveryTypeHasAnExampleNumber [

	PhoneTerritory orderedTypes , #( #fixedLineOrMobile ) do: [ :type |
		self assert: (self plan exampleOfType: type) isNotNil description: type ]
]

{ #category : 'tests' }
PhoneExampleNumbersTest >> testFixedLine [

	self assertExamplesOf: #fixedLine haveTypeIn: #( #fixedLine #fixedLineOrMobile )
]

{ #category : 'tests' }
PhoneExampleNumbersTest >> testGlobalNetworkNumbers [

	self plan nonGeographicalCountryCodes do: [ :code |
		self assert: (self plan exampleForCountryCode: code) isValid description: code printString ]
]

{ #category : 'tests' }
PhoneExampleNumbersTest >> testMobile [

	self assertExamplesOf: #mobile haveTypeIn: #( #mobile #fixedLineOrMobile )
]

{ #category : 'tests' }
PhoneExampleNumbersTest >> testPager [

	self assertExamplesOf: #pager haveTypeIn: #( #pager )
]

{ #category : 'tests' }
PhoneExampleNumbersTest >> testPremiumRate [

	self assertExamplesOf: #premiumRate haveTypeIn: #( #premiumRate )
]

{ #category : 'tests' }
PhoneExampleNumbersTest >> testSharedCost [

	self assertExamplesOf: #sharedCost haveTypeIn: #( #sharedCost )
]

{ #category : 'tests' }
PhoneExampleNumbersTest >> testShortNumbersValidAndCorrectCost [

	self shortExamplesOf: #shortCode do: [ :short |
			self assert: short isValid description: short region.
			self assert: short number isValidShortNumber description: short region ].
	#( premiumRate standardRate tollFree ) do: [ :type |
		self shortExamplesOf: type do: [ :short | self assert: short cost equals: type ] ]
]

{ #category : 'tests' }
PhoneExampleNumbersTest >> testSmsServiceShortNumbers [

	self shortExamplesOf: #smsServices do: [ :short |
			self assert: short isPossible description: short region.
			self assert: short isSmsService description: short region ]
]

{ #category : 'tests' }
PhoneExampleNumbersTest >> testTollFree [

	self assertExamplesOf: #tollFree haveTypeIn: #( #tollFree )
]

{ #category : 'tests' }
PhoneExampleNumbersTest >> testUan [

	self assertExamplesOf: #uan haveTypeIn: #( #uan )
]

{ #category : 'tests' }
PhoneExampleNumbersTest >> testVoicemail [

	self assertExamplesOf: #voicemail haveTypeIn: #( #voicemail )
]

{ #category : 'tests' }
PhoneExampleNumbersTest >> testVoip [

	self assertExamplesOf: #voip haveTypeIn: #( #voip )
]
