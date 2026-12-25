"
I check that this library and the Java library answer the same. What the Java library answers is in the files of `comparison/references.sh`. Without these files my tests are skipped.

```smalltalk
OSEnvironment current at: 'PHONE_NUMBERS_COMPARISON' put: '/path/to/references'.
PhoneExampleComparisonTest suite run
```

I write in the Transcript how many records I have compared.
"
Class {
	#name : 'PhoneComparisonTestCase',
	#superclass : 'TestCase',
	#category : 'PhoneNumbers-Comparison-Tests',
	#package : 'PhoneNumbers-Comparison',
	#tag : 'Tests'
}

{ #category : 'asserting' }
PhoneComparisonTestCase >> assertNoDifferenceIn: aFileName with: aComparison [

	self compare: aFileName with: aComparison.
	self assertEmpty: aComparison differences
]

{ #category : 'running' }
PhoneComparisonTestCase >> compare: aFileName with: aComparison [
	"Say how much was compared: an empty file has no difference either."

	aComparison compareFile: (PhoneReferenceFile named: aFileName).
	Transcript
		show: aFileName;
		show: ': ';
		show: aComparison count;
		show: ' records, ';
		show: aComparison differences size;
		show: ' differences';
		cr.
	self assert: aComparison count > 0
]

{ #category : 'accessing' }
PhoneComparisonTestCase >> defaultTimeLimit [
	"The random texts take more than a minute."

	^ 30 minutes
]

{ #category : 'running' }
PhoneComparisonTestCase >> setUp [

	super setUp.
	PhoneReferenceFile folder ifNil: [ self skip: 'comparison/references.sh has written no files' ]
]
