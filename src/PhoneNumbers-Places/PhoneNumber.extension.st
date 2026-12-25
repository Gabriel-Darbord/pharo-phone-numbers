Extension { #name : 'PhoneNumber' }

{ #category : '*PhoneNumbers-Places' }
PhoneNumber >> place [
	"Answer the English name of the city, the area or the country to which I was given, or nil."

	^ self placeIn: 'en'
]

{ #category : '*PhoneNumbers-Places' }
PhoneNumber >> placeIn: aLanguage [
	"Answer the name of my place in a language such as fr or pt_BR, or in English when the data has no other name."

	^ PhonePlaces default placeOf: self in: aLanguage
]

{ #category : '*PhoneNumbers-Places' }
PhoneNumber >> placeIn: aLanguage from: aRegion [
	"Answer my place for a person in this region: only my country when I am a number of another region."

	^ PhonePlaces default placeOf: self in: aLanguage from: aRegion
]
