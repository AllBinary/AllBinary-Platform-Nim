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
# package org.allbinary.android.input

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/event/VirtualKeyboardEvent as VirtualKeyboardEventModule
export VirtualKeyboardEventModule
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule

type
    VirtualKeyboard* = ref object of JObject

proc newVirtualKeyboard*(): VirtualKeyboard
method onEvent*(this: VirtualKeyboard, eventObject: AllBinaryEventObject) {.base.}
method onVirtualKeyboardEvent*(this: VirtualKeyboard, virtualKeyboardEvent: VirtualKeyboardEvent) {.base.}
method forceHide*(this: VirtualKeyboard) {.base.}
method hide*(this: VirtualKeyboard) {.base.}

import org/allbinary/logic/communication/log/ForcedLogUtil as ForcedLogUtilModule
export ForcedLogUtilModule
import org/allbinary/logic/util/event/EventStrings as EventStringsModule
export EventStringsModule

var VirtualKeyboard_NULL_VIRTUAL_KEYBOARDValue: VirtualKeyboard
var VirtualKeyboard_NULL_VIRTUAL_KEYBOARDSet = false
var VirtualKeyboard_NULL_VIRTUAL_KEYBOARDFailed = false
proc NULL_VIRTUAL_KEYBOARD*(t: typedesc[VirtualKeyboard]): VirtualKeyboard =
    if not VirtualKeyboard_NULL_VIRTUAL_KEYBOARDSet:
        VirtualKeyboard_NULL_VIRTUAL_KEYBOARDSet = true
        try:
            VirtualKeyboard_NULL_VIRTUAL_KEYBOARDValue = newVirtualKeyboard()
        except JException:
            VirtualKeyboard_NULL_VIRTUAL_KEYBOARDFailed = true
            raise
    elif VirtualKeyboard_NULL_VIRTUAL_KEYBOARDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class VirtualKeyboard")
    VirtualKeyboard_NULL_VIRTUAL_KEYBOARDValue


proc initVirtualKeyboard*(this: VirtualKeyboard) =
    discard

proc newVirtualKeyboard*(): VirtualKeyboard =
    result = jnewNamed(VirtualKeyboard(), "org.allbinary.android.input.VirtualKeyboard")
    initVirtualKeyboard(result)

method onEvent*(this: VirtualKeyboard, eventObject: AllBinaryEventObject) {.base.} =
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this)

method onVirtualKeyboardEvent*(this: VirtualKeyboard, virtualKeyboardEvent: VirtualKeyboardEvent) {.base.} =
        discard

method forceHide*(this: VirtualKeyboard) {.base.} =
        discard

method hide*(this: VirtualKeyboard) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckVirtualKeyboard() {.used.} =
        discard VirtualKeyboard.NULL_VIRTUAL_KEYBOARD


when defined(jClinits):
    proc jclinitVirtualKeyboard*() =
        discard VirtualKeyboard.NULL_VIRTUAL_KEYBOARD


