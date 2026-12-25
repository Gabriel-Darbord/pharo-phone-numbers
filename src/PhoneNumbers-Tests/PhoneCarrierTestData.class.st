"
I hold the few carriers that the tests of libphonenumber use, from the folder `test/carrier` of its resources. This data is Copyright (C) The Libphonenumber Authors, under the [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0), and not under the licence of the code of this project.
"
Class {
	#name : 'PhoneCarrierTestData',
	#superclass : 'PhoneTranslatedPrefixData',
	#category : 'PhoneNumbers-Tests-Data',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Data'
}

{ #category : 'updating' }
PhoneCarrierTestData class >> updateWith: aGenerator [

	aGenerator generateNamesFrom: 'test/carrier' into: self
]

{ #category : 'generated data' }
PhoneCarrierTestData class >> version [
	"PhoneDataGenerator writes this method."

	^ '9.0.46'
]

{ #category : 'generated data' }
PhoneCarrierTestData >> keyList [
	"PhoneDataGenerator writes this method."

	^ 'en_1 en_244 en_44 sv_44 '
]

{ #category : 'generated data' }
PhoneCarrierTestData >> texten1 [
	"PhoneDataGenerator writes this method."

	^ 'H4sIAAAAAAAAAAsNVkhOLCrKTC2qsTI0MzUwMjTiQogZwQSNuQBsszWPKQAAAA=='
]

{ #category : 'generated data' }
PhoneCarrierTestData >> texten244 [
	"PhoneDataGenerator writes this method."

	^ 'H4sIAAAAAAAAAHPMS8/PScxTSMusSE1RyMnMS1VITiwqykwtqrEyMjExMjPigilBFrc0NOcCABRVRjo7AAAA'
]

{ #category : 'generated data' }
PhoneCarrierTestData >> texten44 [
	"PhoneDataGenerator writes this method."

	^ 'H4sIAAAAAAAAAHMqyizJLM5QSMusSE1RyMnMS1VITiwqykwtqrEyMTE05IIpQBI1N4aLFiSmQ8XMDLgAR9f4OUwAAAA='
]

{ #category : 'generated data' }
PhoneCarrierTestData >> textsv44 [
	"PhoneDataGenerator writes this method."

	^ 'H4sIAAAAAAAAAHMqyiwpySzOVsgvSC1KLDm8rajGysTE3JgLAM4O4t0ZAAAA'
]
