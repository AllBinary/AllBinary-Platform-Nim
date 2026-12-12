#[
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
]#
# Generated Code Do Not Modify
# package org.allbinary.android.input.api3

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/lang/Runnable as RunnableModule
export RunnableModule
import android/app/Activity as ActivityModule
export ActivityModule
import org/allbinary/android/input/VirtualKeyboard as VirtualKeyboardModule
export VirtualKeyboardModule
import org/allbinary/input/event/VirtualKeyboardEvent as VirtualKeyboardEventModule
export VirtualKeyboardEventModule
import org/allbinary/input/event/VirtualKeyboardEventListenerInterface as VirtualKeyboardEventListenerInterfaceModule
export VirtualKeyboardEventListenerInterfaceModule
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule

type
    VirtualKeyboardAPI3* = ref object of VirtualKeyboard
        virtualKeyboard*: bool
        activity*: Activity
        showVirtualKeyboardRunnable*: Runnable
        hideVirtualKeyboardRunnable*: Runnable

converter jAsVirtualKeyboardEventListenerInterface*(value: VirtualKeyboardAPI3): VirtualKeyboardEventListenerInterface = cast[VirtualKeyboardEventListenerInterface](value)
converter jAsEventListenerInterface*(value: VirtualKeyboardAPI3): EventListenerInterface = cast[EventListenerInterface](value)
proc newVirtualKeyboardAPI3*(activity: Activity): VirtualKeyboardAPI3
proc initVirtualKeyboardAPI3*(this: VirtualKeyboardAPI3, activity: Activity)
method onEvent*(this: VirtualKeyboardAPI3, eventObject: AllBinaryEventObject)
method onVirtualKeyboardEvent*(this: VirtualKeyboardAPI3, virtualKeyboardEvent: VirtualKeyboardEvent)
method forceHide*(this: VirtualKeyboardAPI3)
method hide*(this: VirtualKeyboardAPI3)
method showVirtualKeyboard*(this: VirtualKeyboardAPI3) {.base.}
method hideVirtualKeyboard*(this: VirtualKeyboardAPI3) {.base.}

var VirtualKeyboardAPI3_MIN_APIValue: int32
var VirtualKeyboardAPI3_MIN_APISet = false
var VirtualKeyboardAPI3_MIN_APIFailed = false
proc MIN_API*(t: typedesc[VirtualKeyboardAPI3]): int32 =
    if not VirtualKeyboardAPI3_MIN_APISet:
        VirtualKeyboardAPI3_MIN_APISet = true
        try:
            VirtualKeyboardAPI3_MIN_APIValue = 3
        except JException:
            VirtualKeyboardAPI3_MIN_APIFailed = true
            raise
    elif VirtualKeyboardAPI3_MIN_APIFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class VirtualKeyboardAPI3")
    VirtualKeyboardAPI3_MIN_APIValue
proc `MIN_API=`*(t: typedesc[VirtualKeyboardAPI3], value: int32) =
    VirtualKeyboardAPI3_MIN_APISet = true
    VirtualKeyboardAPI3_MIN_APIValue = value

import org/allbinary/input/event/VirtualKeyboardEventHandler as VirtualKeyboardEventHandlerModule
export VirtualKeyboardEventHandlerModule
import org/allbinary/logic/communication/log/ForcedLogUtil as ForcedLogUtilModule
export ForcedLogUtilModule
import org/allbinary/logic/util/event/EventStrings as EventStringsModule
export EventStringsModule
import org/allbinary/android/input/api3/ShowVirtualKeyboardRunnable as ShowVirtualKeyboardRunnableModule
export ShowVirtualKeyboardRunnableModule
import org/allbinary/android/input/api3/HideVirtualKeyboardRunnable as HideVirtualKeyboardRunnableModule
export HideVirtualKeyboardRunnableModule

var VirtualKeyboardAPI3_MAX_APIValue: int32
var VirtualKeyboardAPI3_MAX_APISet = false
var VirtualKeyboardAPI3_MAX_APIFailed = false
proc MAX_API*(t: typedesc[VirtualKeyboardAPI3]): int32 =
    if not VirtualKeyboardAPI3_MAX_APISet:
        VirtualKeyboardAPI3_MAX_APISet = true
        try:
            VirtualKeyboardAPI3_MAX_APIValue = Integer.MAX_VALUE
        except JException:
            VirtualKeyboardAPI3_MAX_APIFailed = true
            raise
    elif VirtualKeyboardAPI3_MAX_APIFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class VirtualKeyboardAPI3")
    VirtualKeyboardAPI3_MAX_APIValue
proc `MAX_API=`*(t: typedesc[VirtualKeyboardAPI3], value: int32) =
    VirtualKeyboardAPI3_MAX_APISet = true
    VirtualKeyboardAPI3_MAX_APIValue = value


# Java field initializers run after the base initializer
proc initFieldsVirtualKeyboardAPI3(this: VirtualKeyboardAPI3) =
    this.virtualKeyboard = false
    
    
    
    discard

proc initVirtualKeyboardAPI3*(this: VirtualKeyboardAPI3, activity: Activity) =
        initVirtualKeyboard(this)
        this.initFieldsVirtualKeyboardAPI3()
        this.activity = activity
        this.showVirtualKeyboardRunnable = newShowVirtualKeyboardRunnable(this.activity)
        this.hideVirtualKeyboardRunnable = newHideVirtualKeyboardRunnable(this.activity)
        let virtualKeyboardEventHandler: VirtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance()
        virtualKeyboardEventHandler.removeAllListeners()
        virtualKeyboardEventHandler.addListenerInterface(this)

proc newVirtualKeyboardAPI3*(activity: Activity): VirtualKeyboardAPI3 =
    result = jnewNamed(VirtualKeyboardAPI3(), "org.allbinary.android.input.api3.VirtualKeyboardAPI3")
    initVirtualKeyboardAPI3(result, activity)

method onEvent*(this: VirtualKeyboardAPI3, eventObject: AllBinaryEventObject) =
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this)

method onVirtualKeyboardEvent*(this: VirtualKeyboardAPI3, virtualKeyboardEvent: VirtualKeyboardEvent) =
        let isShow: bool = jUnboxBoolean(virtualKeyboardEvent.getSource())
        if isShow.booleanValue():
            this.showVirtualKeyboard()
            discard
        else:
            this.hideVirtualKeyboard()

method forceHide*(this: VirtualKeyboardAPI3) =
        this.hideVirtualKeyboard()

method hide*(this: VirtualKeyboardAPI3) =
        if this.virtualKeyboard:
            this.forceHide()

method showVirtualKeyboard*(this: VirtualKeyboardAPI3) {.base.} =
        this.activity.runOnUiThread(this.showVirtualKeyboardRunnable)
        this.virtualKeyboard = true

method hideVirtualKeyboard*(this: VirtualKeyboardAPI3) {.base.} =
        this.activity.runOnUiThread(this.hideVirtualKeyboardRunnable)
        this.virtualKeyboard = false

when defined(jStaticCheck):
    proc jStaticCheckVirtualKeyboardAPI3() {.used.} =
        discard VirtualKeyboardAPI3.MAX_API


when defined(jClinits):
    proc jclinitVirtualKeyboardAPI3*() =
        discard VirtualKeyboardAPI3.MAX_API


when declared(newVirtualKeyboardAPI3Hook1):
    newVirtualKeyboardAPI3Hook1 = proc (activity: Activity): VirtualKeyboard = newVirtualKeyboardAPI3(activity)

