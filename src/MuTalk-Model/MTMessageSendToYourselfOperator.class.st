Class {
	#name : 'MTMessageSendToYourselfOperator',
	#superclass : 'MTPredicateBasedMutantOperator',
	#category : 'MuTalk-Model-Operators - Message sender',
	#package : 'MuTalk-Model',
	#tag : 'Operators - Message sender'
}

{ #category : 'applying' }
MTMessageSendToYourselfOperator >> appliesToNode: aNode [

	^ aNode isMessage and: [ aNode selector ~= #yourself ]
]

{ #category : 'printing' }
MTMessageSendToYourselfOperator >> description [

	^ 'Change a message send with #yourself'
]

{ #category : 'applying' }
MTMessageSendToYourselfOperator >> newNodeFrom: anOldNode [

	| nodeCopy |
	nodeCopy := anOldNode copy.
	^ (self class astClassNamed: #MessageNode) receiver: nodeCopy receiver selector: ((self class astClassNamed: #SelectorNode) value: #yourself)
]
