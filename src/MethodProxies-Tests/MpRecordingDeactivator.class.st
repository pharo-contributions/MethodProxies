"
I am a deactivator for testing that remembers whether a stack unwind ran me.
"
Class {
	#name : 'MpRecordingDeactivator',
	#superclass : 'MpDeactivator',
	#instVars : [
		'unwound'
	],
	#category : 'MethodProxies-Tests',
	#package : 'MethodProxies-Tests'
}

{ #category : 'accessing' }
MpRecordingDeactivator >> unwound [

	^ unwound ifNil: [ false ]
]

{ #category : 'evaluating' }
MpRecordingDeactivator >> value [

	unwound := true.
	^ super value
]
