"
I hold the few time zones that the tests of libphonenumber use, from the file `test/timezones/map_data.txt` of its resources. This data is Copyright (C) The Libphonenumber Authors, under the [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0), and not under the licence of the code of this project.
"
Class {
	#name : 'PhoneTimeZoneTestData',
	#superclass : 'PhonePrefixData',
	#category : 'PhoneNumbers-Tests-Data',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Data'
}

{ #category : 'updating' }
PhoneTimeZoneTestData class >> updateWith: aGenerator [

	aGenerator generateTimeZonesFrom: 'test/timezones/map_data.txt' into: self
]

{ #category : 'generated data' }
PhoneTimeZoneTestData class >> version [
	"PhoneDataGenerator writes this method."

	^ '9.0.46'
]

{ #category : 'generated data' }
PhoneTimeZoneTestData >> keyList [
	"PhoneDataGenerator writes this method."

	^ '1 61 82 '
]

{ #category : 'generated data' }
PhoneTimeZoneTestData >> text1 [
	"PhoneDataGenerator writes this method."

	^ 'America/New_York&America/Chicago&America/Winnipeg&America/Los_Angeles|1
America/New_York|:1201 33 :1212812
America/Winnipeg|:1604
Ameriac/Los_Angeles|:1989
America/Chicago|:1617423
America/Los_Angeles|:1650960
'
]

{ #category : 'generated data' }
PhoneTimeZoneTestData >> text61 [
	"PhoneDataGenerator writes this method."

	^ 'Australia/Sydney|:612
'
]

{ #category : 'generated data' }
PhoneTimeZoneTestData >> text82 [
	"PhoneDataGenerator writes this method."

	^ 'Asia/Seoul|:82
'
]
