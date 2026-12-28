Class {
	#name : 'MTAssignmentNullifierOperatorTest',
	#superclass : 'MTPredicateBasedMutantOperatorTest',
	#category : 'MuTalk-Tests',
	#package : 'MuTalk-Tests'
}

{ #category : 'accessing' }
MTAssignmentNullifierOperatorTest >> methodWithNoSenders [

	^ 1 + 2
]

{ #category : 'accessing' }
MTAssignmentNullifierOperatorTest >> methodWithOneSender [

	| i |
	i := 1
]

{ #category : 'accessing' }
MTAssignmentNullifierOperatorTest >> methodWithOneSenderModified [

	| i |
	i := nil
]

{ #category : 'accessing' }
MTAssignmentNullifierOperatorTest >> methodWithTwoSenders [

	| i j |
	i := 1.
	j := 2
]

{ #category : 'accessing' }
MTAssignmentNullifierOperatorTest >> methodWithTwoSendersModifiedFirst [

	| i j |
	i := nil.
	j := 2
]

{ #category : 'accessing' }
MTAssignmentNullifierOperatorTest >> methodWithTwoSendersModifiedSecond [

	| i j |
	i := 1.
	j := nil
]

{ #category : 'accessing' }
MTAssignmentNullifierOperatorTest >> newNodeOneSender [

	^ self parseExpression: 'i := nil'
]

{ #category : 'accessing' }
MTAssignmentNullifierOperatorTest >> newNodeTwoSendersFirst [

	^ self parseExpression: 'i := nil'
]

{ #category : 'accessing' }
MTAssignmentNullifierOperatorTest >> newNodeTwoSendersSecond [

	^ self parseExpression: 'j := nil'
]

{ #category : 'accessing' }
MTAssignmentNullifierOperatorTest >> operator [

	^ MTAssignmentNullifierOperator new
]
