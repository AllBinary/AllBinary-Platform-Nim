#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.android.activity

{.warning[UnusedImport]: off.}
import allbinary_java
import android/app/Activity as ActivityModule
export ActivityModule
import android/view/MotionEvent as MotionEventModule
export MotionEventModule
import android/view/View as ViewModule
export ViewModule
import org/allbinary/android/GenericMotionEventVerifyInterface as GenericMotionEventVerifyInterfaceModule
export GenericMotionEventVerifyInterfaceModule
import org/allbinary/game/configuration/event/GameFeatureEvent as GameFeatureEventModule
export GameFeatureEventModule
import org/allbinary/game/configuration/event/GameFeatureListenerInterface as GameFeatureListenerInterfaceModule
export GameFeatureListenerInterfaceModule
import org/allbinary/game/configuration/event/GameInitializedEvent as GameInitializedEventModule
export GameInitializedEventModule
import org/allbinary/game/configuration/event/GameInitializedListenerInterface as GameInitializedListenerInterfaceModule
export GameInitializedListenerInterfaceModule
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/android/activity/SimpleProgressActivityInterface as SimpleProgressActivityInterfaceModule
export SimpleProgressActivityInterfaceModule
import org/allbinary/android/activity/KeyInputViewCompositeInterface as KeyInputViewCompositeInterfaceModule
export KeyInputViewCompositeInterfaceModule

type
    MidletActivityBase* = ref object of Activity

converter jAsGameFeatureListenerInterface*(value: MidletActivityBase): GameFeatureListenerInterface = cast[GameFeatureListenerInterface](value)
converter jAsEventListenerInterface*(value: MidletActivityBase): EventListenerInterface = cast[EventListenerInterface](value)
converter jAsGameInitializedListenerInterface*(value: MidletActivityBase): GameInitializedListenerInterface = cast[GameInitializedListenerInterface](value)
converter jAsSimpleProgressActivityInterface*(value: MidletActivityBase): SimpleProgressActivityInterface = cast[SimpleProgressActivityInterface](value)
converter jAsKeyInputViewCompositeInterface*(value: MidletActivityBase): KeyInputViewCompositeInterface = cast[KeyInputViewCompositeInterface](value)
converter jAsViewCompositeInterface*(value: MidletActivityBase): ViewCompositeInterface = cast[ViewCompositeInterface](value)
converter jAsGenericMotionEventVerifyInterface*(value: MidletActivityBase): GenericMotionEventVerifyInterface = cast[GenericMotionEventVerifyInterface](value)
proc newMidletActivityBase*(): MidletActivityBase
method onGameFeatureChange*(this: MidletActivityBase, gameFeatureEvent: GameFeatureEvent)
method onEvent*(this: MidletActivityBase, eventObject: AllBinaryEventObject)
method onGameInitialized*(this: MidletActivityBase, gameInitializedEvent: GameInitializedEvent)
method onSetProgress*(this: MidletActivityBase, value: int32, text: string)
method onDismissProgress*(this: MidletActivityBase, animationSequence: JArray[int32])
method onShowProgress*(this: MidletActivityBase, indeterminate: bool, animationSequence: JArray[int32])
method getRootView*(this: MidletActivityBase): View {.discardable.}
method getView*(this: MidletActivityBase): View {.discardable.}
method setKeyInputView*(this: MidletActivityBase, keyInputView: View)
method onGenericMotionEvent*(this: MidletActivityBase, event: MotionEvent): bool {.discardable.}



proc initMidletActivityBase*(this: MidletActivityBase) =
    when declared(initActivity): initActivity(this)

proc newMidletActivityBase*(): MidletActivityBase =
    result = jnewNamed(MidletActivityBase(), "org.allbinary.android.activity.MidletActivityBase")
    initMidletActivityBase(result)

method onGameFeatureChange*(this: MidletActivityBase, gameFeatureEvent: GameFeatureEvent) =
        discard

method onEvent*(this: MidletActivityBase, eventObject: AllBinaryEventObject) =
        discard

method onGameInitialized*(this: MidletActivityBase, gameInitializedEvent: GameInitializedEvent) =
        discard

method onSetProgress*(this: MidletActivityBase, value: int32, text: string) =
        discard

method onDismissProgress*(this: MidletActivityBase, animationSequence: JArray[int32]) =
        discard

method onShowProgress*(this: MidletActivityBase, indeterminate: bool, animationSequence: JArray[int32]) =
        discard

method getRootView*(this: MidletActivityBase): View {.discardable.} =
        raise newJException("RuntimeException", "")

method getView*(this: MidletActivityBase): View {.discardable.} =
        raise newJException("RuntimeException", "")

method setKeyInputView*(this: MidletActivityBase, keyInputView: View) =
        discard

method onGenericMotionEvent*(this: MidletActivityBase, event: MotionEvent): bool {.discardable.} =
        raise newJException("RuntimeException", "")

when declared(newMidletActivityBaseHook0):
    newMidletActivityBaseHook0 = proc (): Activity = newMidletActivityBase()

