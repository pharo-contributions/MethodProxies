"
I am a handler for testing that overrides only an after hook, so that my proxies install a trap that runs no before hook.
"
Class {
	#name : 'MpAfterOnlyHandler',
	#superclass : 'MpHandler',
	#category : 'MethodProxies-Tests',
	#package : 'MethodProxies-Tests'
}

{ #category : 'evaluating' }
MpAfterOnlyHandler >> afterExecutionWithReceiver: anObject with: arg returnValue: aValue [

	^ aValue
]
