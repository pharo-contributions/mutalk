Class {
	#name : 'MTLiteralBooleanNegateOperator',
	#superclass : 'MTPredicateBasedMutantOperator',
	#category : 'MuTalk-Model-Operators - Literal manipulation',
	#package : 'MuTalk-Model',
	#tag : 'Operators - Literal manipulation'
}

{ #category : 'applying' }
MTLiteralBooleanNegateOperator >> appliesToNode: aNode [

	^ aNode isLiteralNode & aNode isLiteralArray not and: [
		  { true. false } includes: aNode value ]
]

{ #category : 'printing' }
MTLiteralBooleanNegateOperator >> description [

	^ 'Negate a literal boolean'
]

{ #category : 'applying' }
MTLiteralBooleanNegateOperator >> newNodeFrom: anOldNode [

	^ (self class astClassNamed: #LiteralValueNode) value: anOldNode value not
]
