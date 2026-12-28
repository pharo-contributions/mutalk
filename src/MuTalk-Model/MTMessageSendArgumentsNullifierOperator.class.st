Class {
	#name : 'MTMessageSendArgumentsNullifierOperator',
	#superclass : 'MTPredicateBasedMutantOperator',
	#category : 'MuTalk-Model-Operators - Message sender',
	#package : 'MuTalk-Model',
	#tag : 'Operators - Message sender'
}

{ #category : 'testing' }
MTMessageSendArgumentsNullifierOperator class >> isAbstract [

	^ self == MTMessageSendArgumentsNullifierOperator
]

{ #category : 'applying' }
MTMessageSendArgumentsNullifierOperator >> appliesToNode: aNode [

	^ aNode isMessage and: [ aNode arguments size >= self whichArgument ]
]

{ #category : 'printing' }
MTMessageSendArgumentsNullifierOperator >> description [

	^ 'Nullify the arguments of message sends'
]

{ #category : 'printing' }
MTMessageSendArgumentsNullifierOperator >> expressionToReplace [
	^ self subclassResponsibility 
]

{ #category : 'printing' }
MTMessageSendArgumentsNullifierOperator >> newExpression [
	^ self subclassResponsibility 
]

{ #category : 'applying' }
MTMessageSendArgumentsNullifierOperator >> newNodeFrom: anOldNode [

	| nodeCopy whichToReplace |
	nodeCopy := anOldNode copy.
	whichToReplace := nodeCopy arguments at: self whichArgument.
	whichToReplace replaceWith: ((self class astClassNamed: #LiteralValueNode) value: nil).
	^ nodeCopy
]

{ #category : 'applying' }
MTMessageSendArgumentsNullifierOperator >> whichArgument [
	^ self subclassResponsibility 
]
