"
I am a deactivator handler. When an exception or a non local return occurs, I will be executed just like an ensure:
I am executed in the same way that an ensure does
"
Class {
	#name : 'MpDeactivator',
	#superclass : 'Object',
	#instVars : [
		'handler'
	],
	#classVars : [
		'CompleteTempVariableIndex',
		'WasMetaTempVariableIndex'
	],
	#category : 'MethodProxies',
	#package : 'MethodProxies'
}

{ #category : 'class initialization' }
MpDeactivator class >> initialize [

	| prototypeTraps tempIndexes |
	prototypeTraps := MpMethodProxy class methods select: [ :e |
		                  e hasPragmaNamed: #prototypeTrap ].

	"Consider only the last temp, and verify that they all agree"
	tempIndexes := prototypeTraps collect: [ :e | e numTemps ] as: Set.
	self assert: tempIndexes size = 1.

	WasMetaTempVariableIndex := tempIndexes anyOne.
	CompleteTempVariableIndex := 2 "always the second temp"
]

{ #category : 'as yet unclassified' }
MpDeactivator class >> withHandler: aMpHandler [

	^ self new
		  handler: aMpHandler;
		  yourself
]

{ #category : 'accessing' }
MpDeactivator >> asContextWithSender: aContext [
	"Inner private support method for evaluation.  Do not use unless you know what you're doing."

	| method |
	"Run the receiver's own #value, which a subclass may override"
	method := self class lookupSelector: #value.
	^(Context newForMethod: method)
		setSender: aContext
		receiver: self
		method: method
		closure: nil
		startpc: method initialPC;
		privRefresh
]

{ #category : 'accessing' }
MpDeactivator >> handler: aMpHandler [

	handler := aMpHandler
]

{ #category : 'testing' }
MpDeactivator >> isBlock [

	^ true
]

{ #category : 'evaluating' }
MpDeactivator >> value [
	
	"Execution handler for the slow path. An exception or a non local return happened during proxy execution"
	| wasMeta trapContext |
	"Jump to the meta level (to avoid meta-recursions) to observe if the handler was in a meta level, marked by the wasMeta flag.
			During the meta-jump call the handler to tell there was an unwind."
	thisProcess shiftLevelUp.
	trapContext := thisContext.
	[ trapContext := trapContext findNextUnwindContextUpTo: nil.
	  trapContext method hasPragmaNamed: #trap ] whileFalse.

	wasMeta := trapContext tempAt: trapContext method numArgs + WasMetaTempVariableIndex.
	handler aboutToReturnWithReceiver: trapContext receiver arguments: trapContext arguments.

	thisProcess shiftLevelDown.
	
	"If the handler was in a meta-state (i.e., the exception or non-local return happened in the handler),
	shift it back to the base level before returning.
	Otherwise, we were already in the base level and we need to do nothing!"
	wasMeta ifTrue: [ thisProcess shiftLevelDown ].

	"Mark execution as complete to avoid double execution of the handler."
	trapContext tempAt: trapContext method numArgs + CompleteTempVariableIndex put: true
]
