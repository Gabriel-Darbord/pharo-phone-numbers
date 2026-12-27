"
I test the data that comes with the library: every text can be read, and its patterns too.
"
Class {
	#name : 'PhoneDataTest',
	#superclass : 'TestCase',
	#category : 'PhoneNumbers-Tests-Data',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Data'
}

{ #category : 'tests' }
PhoneDataTest >> assertPatternsOf: aTerritory [
	"A pattern is compiled when it is first used."

	aTerritory types do: [ :type | (aTerritory rangeOf: type) matches: '1' ].
	aTerritory formats do: [ :format |
			format leadingDigits do: [ :each | each matches: '1' ].
			(PhonePattern on: '\$(\d)')
				matchesIn: format template
				do: [ :match | self assert: (match group: 1) asInteger <= format pattern groupCount description: format template ] ]
]

{ #category : 'tests' }
PhoneDataTest >> testAllDataHasOneVersion [

	self
		assert: ((PhoneData allSubclasses reject: [ :each | each isAbstract ]) collect: [ :each | each version ] as: Set) size
		equals: 1
]

{ #category : 'tests' }
PhoneDataTest >> testCountryCodesGoWithTheirTerritories [

	| plan |
	plan := PhoneNumberPlan default.
	plan countryCodes do: [ :code |
		(plan territoriesForCountryCode: code) do: [ :territory | self assert: territory countryCode equals: code ] ].
	plan regions do: [ :region | self assert: (plan territoryAt: region) region equals: region ]
]

{ #category : 'tests' }
PhoneDataTest >> testEveryPrefixCanBeRead [

	{
		PhonePlaceData new.
		PhoneCarrierData new.
		PhoneTimeZoneData new } do: [ :data |
			self denyEmpty: data keys.
			data keys do: [ :key |
					| code |
					code := (key splitOn: $_) last.
					(data at: key) prefixesDo: [ :prefix :value | self assert: (prefix printString beginsWith: code) description: key ] ] ]
]

{ #category : 'tests' }
PhoneDataTest >> testEveryTerritoryCanBeRead [

	{
		PhoneTerritoryData new.
		PhoneShortNumberData new.
		PhoneAlternateFormatData new } do: [ :data |
			self denyEmpty: data keys.
			data keys do: [ :key | self assertPatternsOf: (data at: key) ] ]
]

{ #category : 'tests' }
PhoneDataTest >> testExamplesAreInTheirRange [
	"The data gives an example for nearly every range."

	PhoneNumberPlan default in: [ :plan |
			plan countryCodes do: [ :code |
					(plan territoriesForCountryCode: code) do: [ :territory |
							territory types do: [ :type |
									(territory rangeOf: type) example ifNotNil: [ :example |
										self assert: (territory is: example in: type) description: territory printString , type ] ] ] ] ]
]

{ #category : 'tests' }
PhoneDataTest >> testMainRegionComesFirst [

	self assert: (PhoneNumberPlan default mainRegionForCountryCode: 1) equals: 'US'.
	self assert: (PhoneNumberPlan default mainRegionForCountryCode: 44) equals: 'GB'.
	self assert: (PhoneNumberPlan default mainRegionForCountryCode: 800) equals: '001'.
	self assert: (PhoneNumberPlan default mainRegionForCountryCode: 999) equals: nil
]

{ #category : 'tests' }
PhoneDataTest >> testTimeZonesHaveAForm [

	| data |
	data := PhoneTimeZoneData new.
	data keys do: [ :key |
			(data at: key) prefixesDo: [ :prefix :value |
				(value splitOn: $&) do: [ :zone | self assert: (zone includes: $/) description: zone ] ] ]
]

{ #category : 'tests' }
PhoneDataTest >> testUnknownKey [

	self assert: (PhoneNumberPlan default territoryAt: 'ZZ') equals: nil.
	self assert: (PhoneNumberPlan default territoryAt: nil) equals: nil.
	self assert: (PhoneNumberPlan default territoryAt: '001') equals: nil.
	self assert: (PhoneNumberPlan default territoryForCountryCode: 999) equals: nil
]
