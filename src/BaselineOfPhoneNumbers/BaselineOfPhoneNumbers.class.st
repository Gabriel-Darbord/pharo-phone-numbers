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
				package: 'PhoneNumbers-Generator' with: [ spec requires: #( 'PhoneNumbers' ) ];
				package: 'PhoneNumbers-Tests' with: [ spec requires: #( 'PhoneNumbers' 'PhoneNumbers-Generator' ) ].
			spec
				group: 'default' with: #( 'Core' );
				group: 'Core' with: #( 'PhoneNumbers' );
				group: 'Generator' with: #( 'Core' 'PhoneNumbers-Generator' );
				group: 'Tests' with: #( 'Core' 'Generator' 'PhoneNumbers-Tests' ) ]
]

{ #category : 'actions' }
BaselineOfPhoneNumbers >> forgetOldData [
	"The plan keeps the territories that it has read. A new version of the data has others."

	self class environment at: #PhoneNumberPlan ifPresent: [ :plan | plan reset ]
]
