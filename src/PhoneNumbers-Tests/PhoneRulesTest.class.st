"
I hold tests of `PhoneNumberUtilTest`, and those of `GeoEntityUtilityTest`, which ask the default plan as in Java.
"
Class {
	#name : 'PhoneRulesTest',
	#superclass : 'PhoneConvertedTestCase',
	#category : 'PhoneNumbers-Tests-Converted',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Converted'
}

{ #category : 'tests' }
PhoneRulesTest >> assert: aString without: aPrefixPattern in: aTerritory gives: aNationalNumber carrier: aCarrierCode [

	aTerritory nationalPrefixForParsing: aPrefixPattern.
	aTerritory splitNationalPrefixOf: aString do: [ :rest :carrierCode |
			self assert: rest equals: aNationalNumber.
			self assert: carrierCode equals: aCarrierCode ]
]

{ #category : 'tests' }
PhoneRulesTest >> testGetCountryCodeForRegion [

	self assert: (self plan countryCodeOf: 'US') equals: 1.
	self assert: (self plan countryCodeOf: 'NZ') equals: 64.
	#( nil 'ZZ' '001' 'CS' ) do: [ :region | self assert: (self plan countryCodeOf: region) equals: nil ]
]

{ #category : 'tests' }
PhoneRulesTest >> testGetExampleNumber [

	| german |
	german := self number: '49 30123456'.
	self assert: (self plan exampleFor: 'DE') equals: german.
	self assert: (self plan exampleFor: 'DE' type: #fixedLine) equals: german.
	self assert: (self plan exampleFor: 'DE' type: #fixedLineOrMobile) equals: german.
	self assert: (self plan exampleFor: 'US' type: #fixedLine) isNotNil.
	self assert: (self plan exampleFor: 'US' type: #mobile) isNotNil.
	self assert: (self plan exampleFor: 'US' type: #voicemail) equals: nil.
	self assert: (self plan exampleFor: 'CS' type: #mobile) equals: nil.
	self assert: (self plan exampleFor: '001') equals: nil
]

{ #category : 'tests' }
PhoneRulesTest >> testGetExampleNumberForNonGeoEntity [

	self assert: (self plan exampleForCountryCode: 800) equals: (self number: '800 12345678').
	self assert: (self plan exampleForCountryCode: 979) equals: (self number: '979 123456789')
]

{ #category : 'tests' }
PhoneRulesTest >> testGetExampleNumberWithoutRegion [

	#( #fixedLine #mobile #premiumRate ) do: [ :type | self assert: (self plan exampleOfType: type) isNotNil ]
]

{ #category : 'tests' }
PhoneRulesTest >> testGetInstanceLoadARMetadata [

	| argentina international |
	argentina := self plan territoryAt: 'AR'.
	self assert: argentina region equals: 'AR'.
	self assert: argentina countryCode equals: 54.
	self assert: argentina internationalPrefix source equals: '00'.
	self assert: argentina nationalPrefix equals: '0'.
	self assert: argentina nationalPrefixForParsing source equals: '0(?:(11|343|3715)15)?'.
	self assert: argentina nationalPrefixTransformRule equals: '9$1'.
	self assert: argentina formats third template equals: '$2 15 $3-$4'.
	self assert: argentina formats fourth pattern source equals: '(\d)(\d{4})(\d{2})(\d{4})'.
	international := argentina internationalFormats fourth.
	self assert: international pattern source equals: '(\d)(\d{4})(\d{2})(\d{4})'.
	self assert: international template equals: '$1 $2 $3 $4'
]

{ #category : 'tests' }
PhoneRulesTest >> testGetInstanceLoadBadMetadata [

	self assert: (self plan territoryAt: 'No Such Region') equals: nil.
	self assert: (self plan territoryForCountryCode: -1) equals: nil
]

{ #category : 'tests' }
PhoneRulesTest >> testGetInstanceLoadDEMetadata [

	| germany format |
	germany := self plan territoryAt: 'DE'.
	self assert: germany region equals: 'DE'.
	self assert: germany countryCode equals: 49.
	self assert: germany internationalPrefix source equals: '00'.
	self assert: germany nationalPrefix equals: '0'.
	self assert: germany formats size equals: 6.
	format := germany formats sixth.
	self assert: format leadingDigits size equals: 1.
	self assert: format leadingDigits first source equals: '900'.
	self assert: format pattern source equals: '(\d{3})(\d{3,4})(\d{4})'.
	self assert: format template equals: '$1 $2 $3'.
	self assert: germany general localLengths size equals: 2.
	self assert: germany general lengths size equals: 8.
	self assertEmpty: (germany rangeOf: #fixedLine) lengths.
	self assert: (germany rangeOf: #mobile) lengths size equals: 2.
	self assert: (germany rangeOf: #fixedLine) pattern source equals: '(?:[24-6]\d{2}|3[03-9]\d|[789](?:0[2-9]|[1-9]\d))\d{1,8}'.
	self assert: (germany rangeOf: #fixedLine) example equals: '30123456'.
	self assert: (germany rangeOf: #tollFree) lengths first equals: 10.
	self assert: (germany rangeOf: #premiumRate) pattern source equals: '900([135]\d{6}|9\d{7})'
]

{ #category : 'tests' }
PhoneRulesTest >> testGetInstanceLoadInternationalTollFreeMetadata [

	| service |
	service := self plan territoryForCountryCode: 800.
	self assert: service region equals: '001'.
	self assert: service countryCode equals: 800.
	self assert: service formats first template equals: '$1 $2'.
	self assert: service formats first pattern source equals: '(\d{4})(\d{4})'.
	self assertEmpty: service general localLengths.
	self assert: service general lengths size equals: 1.
	self assert: (service rangeOf: #tollFree) example equals: '12345678'
]

{ #category : 'tests' }
PhoneRulesTest >> testGetInstanceLoadUSMetadata [

	| usa |
	usa := self plan territoryAt: 'US'.
	self assert: usa region equals: 'US'.
	self assert: usa countryCode equals: 1.
	self assert: usa internationalPrefix source equals: '011'.
	self assert: usa nationalPrefix isNotNil.
	self assert: usa formats size equals: 2.
	self assert: usa formats second pattern source equals: '(\d{3})(\d{3})(\d{4})'.
	self assert: usa formats second template equals: '$1 $2 $3'.
	self assert: usa general pattern source equals: '[13-689]\d{9}|2[0-35-9]\d{8}'.
	self assert: (usa rangeOf: #fixedLine) pattern source equals: '[13-689]\d{9}|2[0-35-9]\d{8}'.
	self assert: usa general lengths asArray equals: #( 10 ).
	self assertEmpty: (usa rangeOf: #tollFree) lengths.
	self assert: (usa rangeOf: #premiumRate) pattern source equals: '900\d{7}'.
	self assert: (usa rangeOf: #sharedCost) equals: nil
]

{ #category : 'tests' }
PhoneRulesTest >> testGetInvalidExampleNumber [

	| american |
	self assert: (self plan invalidExampleFor: '001') equals: nil.
	self assert: (self plan invalidExampleFor: 'CS') equals: nil.
	american := self plan invalidExampleFor: 'US'.
	self assert: american countryCode equals: 1.
	self deny: american isValid
]

{ #category : 'tests' }
PhoneRulesTest >> testGetMetadataForRegionForNonGeoEntityShouldBeNull [

	self assert: (self plan territoryAt: '001') equals: nil
]

{ #category : 'tests' }
PhoneRulesTest >> testGetMetadataForRegionForUnknownRegionShouldBeNull [

	self assert: (self plan territoryAt: 'ZZ') equals: nil
]

{ #category : 'tests' }
PhoneRulesTest >> testGetNationalDiallingPrefixForRegion [
	"The tilde stands for a tone to wait for. Java can take it away. Here the digits are asked for."

	self assert: (self plan territoryAt: 'US') nationalPrefix equals: '1'.
	self assert: (self plan territoryAt: 'BS') nationalPrefix equals: '1'.
	self assert: (self plan territoryAt: 'NZ') nationalPrefix equals: '0'.
	self assert: (self plan territoryAt: 'AO') nationalPrefix equals: '0~0'.
	self assert: (PhoneNumberSyntax digitsOf: (self plan territoryAt: 'AO') nationalPrefix) equals: '00'.
	#( nil 'ZZ' '001' 'CS' ) do: [ :region | self assert: (self plan territoryAt: region) equals: nil ]
]

{ #category : 'tests' }
PhoneRulesTest >> testGetRegionCodeForCountryCode [

	{
		(1 -> 'US').
		(44 -> 'GB').
		(49 -> 'DE').
		(800 -> '001').
		(979 -> '001') } do: [ :each | self assert: (self plan mainRegionForCountryCode: each key) equals: each value ]
]

{ #category : 'tests' }
PhoneRulesTest >> testGetRegionCodesForCountryCode [

	self assertCollection: (self plan regionsForCountryCode: 1) includesAll: #( 'US' 'BS' ).
	self assertCollection: (self plan regionsForCountryCode: 44) includesAll: #( 'GB' ).
	self assertCollection: (self plan regionsForCountryCode: 49) includesAll: #( 'DE' ).
	self assertCollection: (self plan regionsForCountryCode: 800) includesAll: #( '001' ).
	self assertEmpty: (self plan regionsForCountryCode: -1)
]

{ #category : 'tests' }
PhoneRulesTest >> testGetSupportedCallingCodes [

	self denyEmpty: self plan countryCodes.
	self plan countryCodes do: [ :code |
			self assert: code > 0.
			self assert: (self plan mainRegionForCountryCode: code) isNotNil ].
	self assert: self plan countryCodes size > self plan nonGeographicalCountryCodes size.
	self assert: (self plan includesCountryCode: 979)
]

{ #category : 'tests' }
PhoneRulesTest >> testGetSupportedGlobalNetworkCallingCodes [

	self denyEmpty: self plan nonGeographicalCountryCodes.
	self plan nonGeographicalCountryCodes do: [ :code |
			self assert: code > 0.
			self assert: (self plan mainRegionForCountryCode: code) equals: '001' ]
]

{ #category : 'tests' }
PhoneRulesTest >> testGetSupportedRegions [

	self denyEmpty: self plan regions
]

{ #category : 'tests' }
PhoneRulesTest >> testGetSupportedTypesForNonGeoEntity [

	| types |
	self assert: (self plan territoryForCountryCode: 999) equals: nil.
	types := (self plan territoryForCountryCode: 979) types.
	self assert: (types includes: #premiumRate).
	self deny: (types includes: #mobile).
	self deny: (types includes: #unknown)
]

{ #category : 'tests' }
PhoneRulesTest >> testGetSupportedTypesForRegion [

	| brazil usa |
	brazil := (self plan territoryAt: 'BR') types.
	self assert: (brazil includes: #fixedLine).
	self deny: (brazil includes: #mobile).
	self deny: (brazil includes: #unknown).
	usa := (self plan territoryAt: 'US') types.
	self assertCollection: usa includesAll: #( #fixedLine #mobile ).
	self deny: (usa includes: #fixedLineOrMobile).
	self assert: (self plan territoryAt: 'ZZ') equals: nil
]

{ #category : 'tests' }
PhoneRulesTest >> testIsGeoEntityShouldReturnFalseForInternationalSharedCostServiceCallingCode [

	self assert: (PhoneNumberPlan default isNonGeographical: 808)
]

{ #category : 'tests' }
PhoneRulesTest >> testIsGeoEntityShouldReturnFalseForNonExistingCountryCallingCode [

	self deny: (PhoneNumberPlan default includesCountryCode: 111111111).
	self deny: (PhoneNumberPlan default isNonGeographical: 111111111)
]

{ #category : 'tests' }
PhoneRulesTest >> testIsGeoEntityShouldReturnFalseForWorldRegionCode [

	self deny: (PhoneNumberPlan default includesRegion: '001')
]

{ #category : 'tests' }
PhoneRulesTest >> testIsGeoEntityShouldReturnTrueForCountryCallingCode [

	self assert: (PhoneNumberPlan default includesCountryCode: 41).
	self deny: (PhoneNumberPlan default isNonGeographical: 41)
]

{ #category : 'tests' }
PhoneRulesTest >> testIsGeoEntityShouldReturnTrueForCountryRegionCode [

	self assert: (PhoneNumberPlan default includesRegion: 'DE')
]

{ #category : 'tests' }
PhoneRulesTest >> testIsMobileNumberPortableRegion [

	#( 'US' 'GB' ) do: [ :region | self assert: (self plan territoryAt: region) isMobilePortable ].
	#( 'AE' 'BS' ) do: [ :region | self deny: (self plan territoryAt: region) isMobilePortable ]
]

{ #category : 'tests' }
PhoneRulesTest >> testIsNANPACountry [
	"The countries of the North American plan are those with the country code 1."

	#( 'US' 'BS' ) do: [ :region | self assert: (self plan countryCodeOf: region) equals: 1 ].
	#( 'DE' 'ZZ' '001' nil ) do: [ :region | self deny: (self plan countryCodeOf: region) equals: 1 ]
]

{ #category : 'tests' }
PhoneRulesTest >> testMaybeStripNationalPrefix [

	| territory |
	territory := PhoneTerritory new
		             addRange: ((PhoneNumberRange type: #general)
				              pattern: '\d{4,8}';
				              yourself);
		             nationalPrefixForParsing: '34';
		             yourself.
	self
		assert: '34356778'
		without: '34'
		in: territory
		gives: '356778'
		carrier: nil.
	self
		assert: '356778'
		without: '34'
		in: territory
		gives: '356778'
		carrier: nil.
	self
		assert: '3123'
		without: '3'
		in: territory
		gives: '3123'
		carrier: nil.
	self
		assert: '08122123456'
		without: '0(81)?'
		in: territory
		gives: '22123456'
		carrier: '81'.
	territory nationalPrefixTransformRule: '5$15'.
	self
		assert: '031123'
		without: '0(\d{2})'
		in: territory
		gives: '5315123'
		carrier: nil
]
