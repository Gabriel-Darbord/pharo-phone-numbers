Extension { #name : 'PhoneNumber' }

{ #category : '*PhoneNumbers-TimeZones' }
PhoneNumber >> timeZones [
	"Answer the names of the time zones in which I can be, such as Europe/Paris. The array is empty when nothing is known."

	^ PhoneTimeZones default zonesOf: self
]
