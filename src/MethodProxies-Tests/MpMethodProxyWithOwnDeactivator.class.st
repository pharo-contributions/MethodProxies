"
I am a method proxy for testing that installs its own kind of deactivator.
"
Class {
	#name : 'MpMethodProxyWithOwnDeactivator',
	#superclass : 'MpMethodProxy',
	#category : 'MethodProxies-Tests',
	#package : 'MethodProxies-Tests'
}

{ #category : 'installation' }
MpMethodProxyWithOwnDeactivator >> deactivatorClass [

	^ MpRecordingDeactivator
]
