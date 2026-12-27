"
I hold the few places that the tests of libphonenumber use, from the folder `test/geocoding` of its resources. This data is Copyright (C) The Libphonenumber Authors, under the [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0), and not under the licence of the code of this project.
"
Class {
	#name : 'PhonePlaceTestData',
	#superclass : 'PhoneTranslatedPrefixData',
	#category : 'PhoneNumbers-Tests-Data',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Data'
}

{ #category : 'updating' }
PhonePlaceTestData class >> updateWith: aGenerator [

	aGenerator generateNamesFrom: 'test/geocoding' into: self
]

{ #category : 'generated data' }
PhonePlaceTestData class >> version [
	"PhoneDataGenerator writes this method."

	^ '9.0.46'
]

{ #category : 'generated data' }
PhonePlaceTestData >> keyList [
	"PhoneDataGenerator writes this method."

	^ 'de_1 en_1 en_54 en_82 ko_82 '
]

{ #category : 'generated data' }
PhonePlaceTestData >> textde1 [
	"PhoneDataGenerator writes this method."

	^ 'H4sIAAAAAAAAAPNLLVfwSi0qTq2ssTI0MjDk8k7MyUzLL8rLTM0DipiZGnABAIQr/+YjAAAA'
]

{ #category : 'generated data' }
PhonePlaceTestData >> texten1 [
	"PhoneDataGenerator writes this method."

	^ 'H4sIAAAAAAAAAPPzqrEyNDIw5PKLBDEMjbicHYEMM1MDLl8Qw9LCkssvtVwhMr8oW0cBpsgCqM4pv7gkP09HAazMzNDcxMiYyze/NK8kMTNPISwztVxHAWaU
pZkBFwCOST2RaQAAAA=='
]

{ #category : 'generated data' }
PhonePlaceTestData >> texten54 [
	"PhoneDataGenerator writes this method."

	^ 'H4sIAAAAAAAAAPNJVAjISSxJrLEyNTEyMjThAgBI5on2EQAAAA=='
]

{ #category : 'generated data' }
PhonePlaceTestData >> texten82 [
	"PhoneDataGenerator writes this method."

	^ 'H4sIAAAAAAAAADWOTQrCMBCF93OKHEDE/BVxqYWi4Eo8QNqOaWtNxBqq4OFN4ribb773mDmhD+NnsxYCjr7uR2T3B17614JNXTQtc/7JamQWfeNbbJcpy1dQ
vdE7a/uEksPeNV1cZBJQGWdnIgm7LjjrzC2h4lAaHCiqxE/W4ZpRwjZMJivN4Tz+Z5FKNuRZ0mnqaEVMB7SGQ0SigkM1x2eG3C1EdtQsZCQSCr7FEBFdCAEA
AA=='
]

{ #category : 'generated data' }
PhonePlaceTestData >> textko82 [
	"PhoneDataGenerator writes this method."

	^ 'H4sIAAAAAAAAADXNMQ6CQBAF0H5uszMsMZzNAgilhRY2gImJjSYWhOhmC7nQ7hyC3Q928/Lz/2g3au+P1YGZwrwEP+VbDOnN6zwCKZmuOpwBIXWv2D4zCkPx
VOu9AxiJawCh6GptsWbTWu//4NwJ3zcg+enesQWwTVtLaXdHaSh8Lvr4AYxk65RCKyMn+MrCAAAA'
]
