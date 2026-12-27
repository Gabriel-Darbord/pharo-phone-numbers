Extension { #name : 'PhoneNumber' }

{ #category : '*PhoneNumbers-Carriers' }
PhoneNumber >> carrier [
	"Answer the English name of the carrier that first gave me, or nil. My owner may have another one today."

	^ self carrierIn: 'en'
]

{ #category : '*PhoneNumbers-Carriers' }
PhoneNumber >> carrierIn: aLanguage [
	"See carrier."

	^ PhoneCarriers default carrierOf: self in: aLanguage
]

{ #category : '*PhoneNumbers-Carriers' }
PhoneNumber >> certainCarrier [
	"Answer the English name of my carrier, or nil where people can keep their number when they change their carrier."

	^ self certainCarrierIn: 'en'
]

{ #category : '*PhoneNumbers-Carriers' }
PhoneNumber >> certainCarrierIn: aLanguage [
	"See certainCarrier."

	^ PhoneCarriers default certainCarrierOf: self in: aLanguage
]
