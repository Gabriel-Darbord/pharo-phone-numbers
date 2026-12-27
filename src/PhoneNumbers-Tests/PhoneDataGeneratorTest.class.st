"
I test how the generator reads the XML files of libphonenumber.
"
Class {
	#name : 'PhoneDataGeneratorTest',
	#superclass : 'TestCase',
	#category : 'PhoneNumbers-Tests-Data',
	#package : 'PhoneNumbers-Tests',
	#tag : 'Data'
}

{ #category : 'private' }
PhoneDataGeneratorTest >> read: aString [

	^ PhoneTerritoryReader read: (PhoneTerritoryWriter textOf: (PhoneXMLReader read: aString))
]

{ #category : 'tests' }
PhoneDataGeneratorTest >> testFormats [

	| territory first second third |
	territory := self read: '<territory id="XX" countryCode="99" nationalPrefix="8" nationalPrefixFormattingRule="$NP ($FG)"
  nationalPrefixOptionalWhenFormatting="true">
<availableFormats>
<numberFormat pattern="(\d)(\d)"><leadingDigits>1</leadingDigits><leadingDigits>12|
 13</leadingDigits><format>$1 $2</format></numberFormat>
<numberFormat pattern="(\d)(\d\d)" nationalPrefixFormattingRule="$FG" nationalPrefixOptionalWhenFormatting="false"
  carrierCodeFormattingRule="$NP$CC $FG"><format>$1-$2</format><intlFormat>NA</intlFormat></numberFormat>
<numberFormat pattern="(\d)(\d{3})"><format>$1-$2</format><intlFormat>$1/$2</intlFormat></numberFormat>
</availableFormats></territory>'.
	first := territory formats first.
	second := territory formats second.
	third := territory formats third.
	self assert: first nationalPrefixRule equals: '8 ($1)'.
	self assert: first isNationalPrefixOptional.
	self assert: (first leadingDigits collect: [ :each | each source ]) equals: #( '1' '12|13' ).
	self assert: second nationalPrefixRule equals: '$1'.
	self deny: second isNationalPrefixOptional.
	self assert: second carrierRule equals: '8$CC $1'.
	self assert: (territory internationalFormats collect: [ :each | each template ] as: Array) equals: #( '$1 $2' '$1/$2' ).
	self assert: third nationalPrefixRule equals: '8 ($1)'.
	self assert: territory internationalFormats last nationalPrefixRule equals: ''
]

{ #category : 'tests' }
PhoneDataGeneratorTest >> testLengths [

	| territory |
	territory := self read: '<territory id="XX" countryCode="99">
<generalDesc><nationalNumberPattern>\d+</nationalNumberPattern></generalDesc>
<noInternationalDialling><possibleLengths national="3"/></noInternationalDialling>
<fixedLine><possibleLengths national="[6-8],10" localOnly="4,5"/><exampleNumber>123456</exampleNumber></fixedLine>
<mobile><possibleLengths national="9" localOnly="6"/><nationalNumberPattern>
  1(?:
    2|3)
</nationalNumberPattern></mobile>
<pager><possibleLengths national="[6-10]"/></pager></territory>'.
	self assert: territory general lengths equals: #( 6 7 8 9 10 ).
	self assert: territory general localLengths equals: #( 4 5 ).
	self assert: (territory rangeOf: #fixedLine) lengths equals: #( 6 7 8 10 ).
	self assert: (territory rangeOf: #fixedLine) example equals: '123456'.
	self assert: (territory rangeOf: #mobile) localLengths equals: #( 6 ).
	self assert: (territory rangeOf: #mobile) pattern source equals: '1(?:2|3)'.
	self assertEmpty: (territory rangeOf: #pager) lengths.
	self assert: (territory lengthsOf: #pager) equals: #( 6 7 8 9 10 ).
	self assert: (territory rangeOf: #voip) equals: nil.
	self assert: (territory lengthsOf: #fixedLineOrMobile) equals: #( 6 7 8 9 10 )
]

{ #category : 'tests' }
PhoneDataGeneratorTest >> testTerritory [

	| territory |
	territory := self read: '<!-- Some place (XX) --><!-- A note. --><territory id="XX" countryCode="99" internationalPrefix="00|99"
  preferredInternationalPrefix="00" nationalPrefix="8" nationalPrefixForParsing="8|
    (9)" nationalPrefixTransformRule="7$1" preferredExtnPrefix=" int " leadingDigits="7"
  mobileNumberPortableRegion="true"/>'.
	self assert: territory name equals: 'Some place'.
	self assert: territory region equals: 'XX'.
	self assert: territory countryCode equals: 99.
	self assert: territory internationalPrefix source equals: '00|99'.
	self assert: territory preferredInternationalPrefix equals: '00'.
	self assert: territory nationalPrefix equals: '8'.
	self assert: territory nationalPrefixForParsing source equals: '8|(9)'.
	self assert: territory nationalPrefixTransformRule equals: '7$1'.
	self assert: territory preferredExtensionPrefix equals: ' int '.
	self assert: territory leadingDigits source equals: '7'.
	self assert: territory isMobilePortable.
	self assertEmpty: territory formats
]

{ #category : 'tests' }
PhoneDataGeneratorTest >> testXML [

	| root |
	root := PhoneXMLReader read: '<?xml version="1.0"?>
<!-- a <licence> -->
<!DOCTYPE a [ <!ELEMENT a (b*)> <!ATTLIST a x CDATA #IMPLIED> ]>
<a x="1 &amp; 2"
   y = "3"><!-- first --><b/> <!-- second --><b z="4">te<!-- inside -->xt &lt;</b></a>'.
	self assert: root name equals: 'a'.
	self assert: (root attributeAt: 'x') equals: '1 & 2'.
	self assert: (root attributeAt: 'y') equals: '3'.
	self assert: (root attributeAt: 'z') equals: nil.
	self assert: root children size equals: 2.
	self assert: root children first comments asArray equals: #( 'first' ).
	self assert: root children last comments asArray equals: #( 'second' ).
	self assert: root children last text equals: 'text <'
]
