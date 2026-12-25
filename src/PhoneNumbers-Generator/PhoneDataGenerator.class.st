"
I read the directory `resources` of libphonenumber, and write what is in it as methods of the data classes (the subclasses of `PhoneData`).

```smalltalk
PhoneDataGenerator
	updateFrom: '/tmp/libphonenumber/resources' asFileReference
	version: '9.0.46'
	into: 'src' asFileReference
```

`scripts/update-data.sh` downloads a release and does this in a new image.

resources: the directory.
version: the release of libphonenumber that it comes from.
"
Class {
	#name : 'PhoneDataGenerator',
	#superclass : 'Object',
	#instVars : [
		'resources',
		'version'
	],
	#category : 'PhoneNumbers-Generator',
	#package : 'PhoneNumbers-Generator'
}

{ #category : 'instance creation' }
PhoneDataGenerator class >> on: aFileReference version: aString [

	^ self new setResources: aFileReference version: aString
]

{ #category : 'accessing' }
PhoneDataGenerator class >> protocolName [
	"Answer the protocol of the methods that I write."

	^ #'generated data'
]

{ #category : 'updating' }
PhoneDataGenerator class >> updateFrom: aSourceDirectory version: aString into: aCodeDirectory [
	"Read the files of a checkout of libphonenumber, and write the packages that hold data in aCodeDirectory, the `src` of this repository."

	(self on: aSourceDirectory version: aString)
		generateAll;
		writePackagesInto: aCodeDirectory
]

{ #category : 'generating' }
PhoneDataGenerator >> compile: aSelector value: aString in: aClass [

	| source |
	source := String streamContents: [ :stream |
			          stream
				          nextPutAll: aSelector;
				          cr;
				          tab;
				          nextPutAll: '"PhoneDataGenerator writes this method."';
				          cr;
				          cr;
				          tab;
				          nextPutAll: '^ ';
				          print: (aString withLineEndings: String cr) ].
	(aClass includesSelector: aSelector asSymbol) ifTrue: [ (aClass >> aSelector asSymbol) sourceCode = source ifTrue: [ ^ self ] ].
	aClass compile: source classified: self class protocolName
]

{ #category : 'generating' }
PhoneDataGenerator >> compress: aString [

	^ ZnBase64Encoder new
		  breakLinesAt: 120;
		  encode: aString utf8Encoded zipped
]

{ #category : 'reading' }
PhoneDataGenerator >> countryCodesOf: someTerritories [

	| regions |
	regions := Dictionary new.
	someTerritories do: [ :each |
			| list |
			list := regions at: (each attributeAt: 'countryCode') asInteger ifAbsentPut: [ OrderedCollection new ].
			(each attributeAt: 'mainCountryForCode') = 'true'
				ifTrue: [ list addFirst: (each attributeAt: 'id') ]
				ifFalse: [ list add: (each attributeAt: 'id') ] ].
	^ String streamContents: [ :stream |
			  regions associations sort do: [ :each |
					  stream
						  print: each key;
						  space;
						  nextPutAll: (' ' join: each value);
						  lf ] ]
]

{ #category : 'accessing' }
PhoneDataGenerator >> dataClasses [

	^ (PhoneData allSubclasses reject: [ :each | each isAbstract ]) sort: [ :a :b | a name < b name ]
]

{ #category : 'generating' }
PhoneDataGenerator >> generate: someAssociations into: aDataClass [
	"Each association goes from a key to a text. Remove the methods of the territories that are no longer in the data."

	| selectors |
	selectors := someAssociations collect: [ :each | aDataClass selectorFor: each key ] as: Set.
	(aDataClass selectorsInProtocol: self class protocolName) do: [ :each |
		(selectors includes: each) ifFalse: [ aDataClass removeSelector: each ] ].
	someAssociations do: [ :each | self compile: (aDataClass selectorFor: each key) value: each value in: aDataClass ].
	self compile: 'keyList' value: (self linesOf: (someAssociations collect: [ :each | each key ])) in: aDataClass.
	self compile: 'version' value: version in: aDataClass class
]

{ #category : 'generating' }
PhoneDataGenerator >> generateAll [
	"Write every data class that is in the image."

	self dataClasses do: [ :each | each updateWith: self ].
	PhoneNumberPlan reset.
	PhoneLookup reset
]

{ #category : 'generating' }
PhoneDataGenerator >> generateAlternateFormatsInto: aDataClass [

	self
		generate: ((self territoriesIn: 'PhoneNumberAlternateFormats.xml') collect: [ :each |
				 (each attributeAt: 'countryCode') -> (PhoneTerritoryWriter textOf: each) ])
		into: aDataClass
]

{ #category : 'generating' }
PhoneDataGenerator >> generateNamesFrom: aFolderName into: aDataClass [
	"The folder has a folder for each language, with a file for each country code."

	| names |
	names := (resources resolve: aFolderName) directories flatCollect: [ :folder | self namesIn: folder ] as: Array.
	self generate: (names sort: [ :a :b | a key <= b key ]) into: aDataClass
]

{ #category : 'generating' }
PhoneDataGenerator >> generateShortNumbersInto: aDataClass [

	self
		generate: ((self territoriesIn: 'ShortNumberMetadata.xml') collect: [ :each |
				 (each attributeAt: 'id') -> (PhoneTerritoryWriter textOfShortNumbers: each) ])
		into: aDataClass
]

{ #category : 'generating' }
PhoneDataGenerator >> generateTerritories: aFileName into: aDataClass [

	| territories |
	territories := self territoriesIn: aFileName.
	self generate: (territories collect: [ :each | (self keyOf: each) -> (PhoneTerritoryWriter textOf: each) ]) into: aDataClass.
	self compile: 'countryCodes' value: (self countryCodesOf: territories) in: aDataClass
]

{ #category : 'generating' }
PhoneDataGenerator >> generateTimeZonesFrom: aFileName into: aDataClass [

	self
		generate: ((PhonePrefixWriter new
				  readLines: (resources resolve: aFileName) contents;
				  yourself) textsByCountryCode: PhoneNumberPlan default countryCodes)
		into: aDataClass
]

{ #category : 'reading' }
PhoneDataGenerator >> keyOf: aTerritory [
	"The services of the whole world have the region 001 together: use their country code."

	| region |
	region := aTerritory attributeAt: 'id'.
	^ region = PhoneTerritory nonGeographicalRegion
		  ifTrue: [ aTerritory attributeAt: 'countryCode' ]
		  ifFalse: [ region ]
]

{ #category : 'private' }
PhoneDataGenerator >> linesOf: someWords [
	"Put 20 words in each line."

	^ String streamContents: [ :stream |
			  someWords doWithIndex: [ :word :index |
					  stream nextPutAll: word.
					  index \\ 20 = 0
						  ifTrue: [ stream lf ]
						  ifFalse: [ stream space ] ] ]
]

{ #category : 'generating' }
PhoneDataGenerator >> namesIn: aFolder [

	^ aFolder files select: [ :file | file extension = 'txt' ] thenCollect: [ :file |
			  ('_' join: {
					   aFolder basename.
					   file basenameWithoutExtension }) -> (self compress: (PhonePrefixWriter new
					    readLines: file contents;
					    text)) ]
]

{ #category : 'initialization' }
PhoneDataGenerator >> setResources: aFileReference version: aString [

	resources := aFileReference.
	version := aString
]

{ #category : 'reading' }
PhoneDataGenerator >> territoriesIn: aFileName [

	| root |
	root := PhoneXMLReader read: (resources / aFileName) contents.
	^ (root childNamed: 'territories') childrenNamed: 'territory'
]

{ #category : 'writing' }
PhoneDataGenerator >> writePackagesInto: aDirectory [
	"Write the packages that hold data to files, in the format Tonel."

	(self dataClasses collect: [ :each | each package name ] as: Set) do: [ :each |
			(aDirectory / each) ensureDeleteAll.
			(TonelWriter on: aDirectory) writeSnapshot: (MCPackage named: each) snapshot ]
]
