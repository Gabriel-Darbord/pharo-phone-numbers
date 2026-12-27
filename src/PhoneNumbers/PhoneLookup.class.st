"
I say what the first digits of a number tell about it. My subclasses are in optional packages, because their data is large: places, carriers and time zones.

`default` is the object that uses the data of libphonenumber. It keeps the texts that it has read. `reset` forgets them, and they are read again when they are needed.

data: a `PhonePrefixData`.
"
Class {
	#name : 'PhoneLookup',
	#superclass : 'Object',
	#instVars : [
		'data'
	],
	#classInstVars : [
		'default'
	],
	#category : 'PhoneNumbers-Prefixes',
	#package : 'PhoneNumbers',
	#tag : 'Prefixes'
}

{ #category : 'cleanup' }
PhoneLookup class >> cleanUp [

	self reset
]

{ #category : 'accessing' }
PhoneLookup class >> dataClass [

	^ self subclassResponsibility
]

{ #category : 'accessing' }
PhoneLookup class >> default [

	^ default ifNil: [ default := self on: self dataClass new ]
]

{ #category : 'testing' }
PhoneLookup class >> isAbstract [

	^ self == PhoneLookup
]

{ #category : 'instance creation' }
PhoneLookup class >> on: aPrefixData [

	^ self new setData: aPrefixData
]

{ #category : 'class initialization' }
PhoneLookup class >> reset [
	"Forget the texts read so far, here and in my subclasses."

	<script>
	default ifNotNil: [ default forgetTexts ].
	self subclassesDo: [ :each | each reset ]
]

{ #category : 'updating' }
PhoneLookup >> forgetTexts [

	data forgetTexts
]

{ #category : 'initialization' }
PhoneLookup >> setData: aPrefixData [

	data := aPrefixData
]
