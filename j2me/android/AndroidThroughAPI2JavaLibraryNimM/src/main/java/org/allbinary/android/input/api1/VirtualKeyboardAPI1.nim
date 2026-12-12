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
# package org.allbinary.android.input.api1

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/android/input/VirtualKeyboard as VirtualKeyboardModule
export VirtualKeyboardModule
import org/allbinary/input/event/VirtualKeyboardEventListenerInterface as VirtualKeyboardEventListenerInterfaceModule
export VirtualKeyboardEventListenerInterfaceModule
import android/app/Activity as ActivityModule
export ActivityModule
import org/allbinary/input/event/VirtualKeyboardEvent as VirtualKeyboardEventModule
export VirtualKeyboardEventModule
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule

type
    VirtualKeyboardAPI1* = ref object of VirtualKeyboard

converter jAsVirtualKeyboardEventListenerInterface*(value: VirtualKeyboardAPI1): VirtualKeyboardEventListenerInterface = cast[VirtualKeyboardEventListenerInterface](value)
converter jAsEventListenerInterface*(value: VirtualKeyboardAPI1): EventListenerInterface = cast[EventListenerInterface](value)
proc newVirtualKeyboardAPI1*(activity: Activity): VirtualKeyboardAPI1
proc initVirtualKeyboardAPI1*(this: VirtualKeyboardAPI1, activity: Activity)
method onVirtualKeyboardEvent*(this: VirtualKeyboardAPI1, virtualKeyboardEvent: VirtualKeyboardEvent)
method onEvent*(this: VirtualKeyboardAPI1, eventObject: AllBinaryEventObject)

var VirtualKeyboardAPI1_MIN_APIValue: int32
var VirtualKeyboardAPI1_MIN_APISet = false
var VirtualKeyboardAPI1_MIN_APIFailed = false
proc MIN_API*(t: typedesc[VirtualKeyboardAPI1]): int32 =
    if not VirtualKeyboardAPI1_MIN_APISet:
        VirtualKeyboardAPI1_MIN_APISet = true
        try:
            VirtualKeyboardAPI1_MIN_APIValue = 1
        except JException:
            VirtualKeyboardAPI1_MIN_APIFailed = true
            raise
    elif VirtualKeyboardAPI1_MIN_APIFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class VirtualKeyboardAPI1")
    VirtualKeyboardAPI1_MIN_APIValue
proc `MIN_API=`*(t: typedesc[VirtualKeyboardAPI1], value: int32) =
    VirtualKeyboardAPI1_MIN_APISet = true
    VirtualKeyboardAPI1_MIN_APIValue = value

var VirtualKeyboardAPI1_MAX_APIValue: int32
var VirtualKeyboardAPI1_MAX_APISet = false
var VirtualKeyboardAPI1_MAX_APIFailed = false
proc MAX_API*(t: typedesc[VirtualKeyboardAPI1]): int32 =
    if not VirtualKeyboardAPI1_MAX_APISet:
        VirtualKeyboardAPI1_MAX_APISet = true
        try:
            VirtualKeyboardAPI1_MAX_APIValue = 2
        except JException:
            VirtualKeyboardAPI1_MAX_APIFailed = true
            raise
    elif VirtualKeyboardAPI1_MAX_APIFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class VirtualKeyboardAPI1")
    VirtualKeyboardAPI1_MAX_APIValue
proc `MAX_API=`*(t: typedesc[VirtualKeyboardAPI1], value: int32) =
    VirtualKeyboardAPI1_MAX_APISet = true
    VirtualKeyboardAPI1_MAX_APIValue = value



proc initVirtualKeyboardAPI1*(this: VirtualKeyboardAPI1, activity: Activity) =
        initVirtualKeyboard(this)
        discard
        discard

proc newVirtualKeyboardAPI1*(activity: Activity): VirtualKeyboardAPI1 =
    result = jnewNamed(VirtualKeyboardAPI1(), "org.allbinary.android.input.api1.VirtualKeyboardAPI1")
    initVirtualKeyboardAPI1(result, activity)

method onVirtualKeyboardEvent*(this: VirtualKeyboardAPI1, virtualKeyboardEvent: VirtualKeyboardEvent) =
        jSuperStatement(procCall(VirtualKeyboard(this).onVirtualKeyboardEvent(virtualKeyboardEvent)))

method onEvent*(this: VirtualKeyboardAPI1, eventObject: AllBinaryEventObject) =
        jSuperStatement(procCall(VirtualKeyboard(this).onEvent(eventObject)))

when declared(newVirtualKeyboardAPI1Hook1):
    newVirtualKeyboardAPI1Hook1 = proc (activity: Activity): VirtualKeyboard = newVirtualKeyboardAPI1(activity)

