"
I tell Metacello what to load. The group `default` is `Core`: the numbers of every country, with their data.

```smalltalk
Metacello new
	baseline: 'PhoneNumbers';
	repository: 'github://Gabriel-Darbord/pharo-phone-numbers:main/src';
	load
```
"
Class {
	#name : 'BaselineOfPhoneNumbers',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfPhoneNumbers',
	#package : 'BaselineOfPhoneNumbers'
}

{ #category : 'baselines' }
BaselineOfPhoneNumbers >> baseline: spec [

	<baseline>
	spec for: #common do: [
			spec postLoadDoIt: #forgetOldData.
			spec
				package: 'PhoneNumbers';
				package: 'PhoneNumbers-Places' with: [ spec requires: #( 'PhoneNumbers' ) ];
				package: 'PhoneNumbers-Carriers' with: [ spec requires: #( 'PhoneNumbers' ) ];
				package: 'PhoneNumbers-TimeZones' with: [ spec requires: #( 'PhoneNumbers' ) ];
				package: 'PhoneNumbers-Spec' with: [ spec requires: #( 'PhoneNumbers' ) ];
				package: 'PhoneNumbers-Generator' with: [ spec requires: #( 'PhoneNumbers' ) ];
				package: 'PhoneNumbers-Tests' with: [
						spec requires:
								#( 'PhoneNumbers-Places' 'PhoneNumbers-Carriers' 'PhoneNumbers-TimeZones' 'PhoneNumbers-Spec' 'PhoneNumbers-Generator' ) ];
				package: 'PhoneNumbers-Comparison'
				with: [ spec requires: #( 'PhoneNumbers-Places' 'PhoneNumbers-Carriers' 'PhoneNumbers-TimeZones' ) ].
			spec
				group: 'default' with: #( 'Core' );
				group: 'Core' with: #( 'PhoneNumbers' );
				group: 'Places' with: #( 'Core' 'PhoneNumbers-Places' );
				group: 'Carriers' with: #( 'Core' 'PhoneNumbers-Carriers' );
				group: 'TimeZones' with: #( 'Core' 'PhoneNumbers-TimeZones' );
				group: 'Spec' with: #( 'Core' 'PhoneNumbers-Spec' );
				group: 'All' with: #( 'Core' 'Places' 'Carriers' 'TimeZones' 'Spec' );
				group: 'Generator' with: #( 'All' 'PhoneNumbers-Generator' );
				group: 'Tests' with: #( 'All' 'Generator' 'PhoneNumbers-Tests' );
				group: 'Comparison' with: #( 'All' 'PhoneNumbers-Comparison' ) ]
]

{ #category : 'actions' }
BaselineOfPhoneNumbers >> forgetOldData [
	"The objects that everybody uses keep what they have read. A new version of the data says something else."

	#( PhoneNumberPlan PhoneLookup ) do: [ :name | self class environment at: name ifPresent: [ :class | class reset ] ]
]
