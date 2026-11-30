"
I am a method proxy for testing whose trap declares one more temp than the inherited ones, before its wasMeta flag.
"
Class {
	#name : 'MpMethodProxyWithExtraTemp',
	#superclass : 'MpMethodProxy',
	#category : 'MethodProxies-Tests',
	#package : 'MethodProxies-Tests'
}

{ #category : 'traps' }
MpMethodProxyWithExtraTemp class >> trapBeforeAfter [
	"The inherited trap, with one more temp before the wasMeta flag"

	<trap>
	<debuggerCompleteToSender>
	<primitive: 198>
	| deactivator complete result process extra wasMeta |
	ENABLED ifFalse: [ ^ self trapBeforeAfter ].
	process := Processor activeProcess.
	process isMeta ifTrue: [ ^ self trapBeforeAfter ].

	wasMeta := false.
	deactivator := #slowdeactivator.

	process shiftLevelUp.
	wasMeta := true.
	#handler beforeExecutionWithReceiver: self.
	process shiftLevelDown.
	wasMeta := false.

	result := self trapBeforeAfter.

	process shiftLevelUp.
	wasMeta := true.
	result := #handler afterExecutionWithReceiver: self returnValue: result.
	process shiftLevelDown.
	wasMeta := false.

	complete := true.
	^ result
]
