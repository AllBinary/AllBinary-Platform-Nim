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
import android/app/Activity as ActivityModule
export ActivityModule
import org/allbinary/android/input/VirtualKeyboard as VirtualKeyboardModule
export VirtualKeyboardModule

type
    VirtualKeyboardFactory* = ref object of JObject

proc newVirtualKeyboardFactory*(): VirtualKeyboardFactory
proc init*(t: typedesc[VirtualKeyboardFactory], activity: Activity)
proc getInstance*(t: typedesc[VirtualKeyboardFactory]): VirtualKeyboard {.discardable.}

import org/allbinary/android/AndroidInfoFactory as AndroidInfoFactoryModule
export AndroidInfoFactoryModule
import org/allbinary/android/input/api1/VirtualKeyboardAPI1 as VirtualKeyboardAPI1Module
export VirtualKeyboardAPI1Module
import org/allbinary/android/input/api3/VirtualKeyboardAPI3 as VirtualKeyboardAPI3Module
export VirtualKeyboardAPI3Module

var VirtualKeyboardFactory_virtualKeyboardValue: VirtualKeyboard
var VirtualKeyboardFactory_virtualKeyboardSet = false
var VirtualKeyboardFactory_virtualKeyboardFailed = false
proc virtualKeyboard*(t: typedesc[VirtualKeyboardFactory]): VirtualKeyboard =
    if not VirtualKeyboardFactory_virtualKeyboardSet:
        VirtualKeyboardFactory_virtualKeyboardSet = true
        try:
            VirtualKeyboardFactory_virtualKeyboardValue = VirtualKeyboard.NULL_VIRTUAL_KEYBOARD
        except JException:
            VirtualKeyboardFactory_virtualKeyboardFailed = true
            raise
    elif VirtualKeyboardFactory_virtualKeyboardFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class VirtualKeyboardFactory")
    VirtualKeyboardFactory_virtualKeyboardValue
proc `virtualKeyboard=`*(t: typedesc[VirtualKeyboardFactory], value: VirtualKeyboard) =
    VirtualKeyboardFactory_virtualKeyboardSet = true
    VirtualKeyboardFactory_virtualKeyboardValue = value


proc initVirtualKeyboardFactory*(this: VirtualKeyboardFactory) =
    discard

proc newVirtualKeyboardFactory*(): VirtualKeyboardFactory =
    result = jnewNamed(VirtualKeyboardFactory(), "org.allbinary.android.input.VirtualKeyboardFactory")
    initVirtualKeyboardFactory(result)

proc init*(t: typedesc[VirtualKeyboardFactory], activity: Activity) =
        var SDK_VERSION: int32 = AndroidInfoFactory.getInstance().getVersion()
        if SDK_VERSION <= 2:
            VirtualKeyboardFactory.virtualKeyboard = newVirtualKeyboardAPI1(activity)
            discard
        else:
            VirtualKeyboardFactory.virtualKeyboard = newVirtualKeyboardAPI3(activity)

proc getInstance*(t: typedesc[VirtualKeyboardFactory]): VirtualKeyboard {.discardable.} =
        return VirtualKeyboardFactory.virtualKeyboard

when defined(jStaticCheck):
    proc jStaticCheckVirtualKeyboardFactory() {.used.} =
        VirtualKeyboardFactory.init(default(Activity))
        discard VirtualKeyboardFactory.getInstance()
        discard VirtualKeyboardFactory.virtualKeyboard


when defined(jClinits):
    proc jclinitVirtualKeyboardFactory*() =
        discard VirtualKeyboardFactory.virtualKeyboard


