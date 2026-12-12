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
import java/lang/Runnable as RunnableModule
export RunnableModule
import android/view/View as ViewModule
export ViewModule
import org/allbinary/android/activity/KeyInputViewCompositeInterface as KeyInputViewCompositeInterfaceModule
export KeyInputViewCompositeInterfaceModule

type
    NullKeyInputViewComposite* = ref object of KeyInputViewCompositeInterface

proc newNullKeyInputViewComposite*(): NullKeyInputViewComposite
method setKeyInputView*(this: NullKeyInputViewComposite, keyInputView: View)
method getRootView*(this: NullKeyInputViewComposite): View {.discardable.}
method getView*(this: NullKeyInputViewComposite): View {.discardable.}
method runOnUiThread*(this: NullKeyInputViewComposite, action: Runnable)


var NullKeyInputViewComposite_NULL_KEY_INPUT_VIEW_COMPOSITEStaticValue: NullKeyInputViewComposite
var NullKeyInputViewComposite_NULL_KEY_INPUT_VIEW_COMPOSITEStaticSet = false
var NullKeyInputViewComposite_NULL_KEY_INPUT_VIEW_COMPOSITEStaticFailed = false
proc NULL_KEY_INPUT_VIEW_COMPOSITEStatic*(t: typedesc[NullKeyInputViewComposite]): NullKeyInputViewComposite =
    if not NullKeyInputViewComposite_NULL_KEY_INPUT_VIEW_COMPOSITEStaticSet:
        NullKeyInputViewComposite_NULL_KEY_INPUT_VIEW_COMPOSITEStaticSet = true
        try:
            NullKeyInputViewComposite_NULL_KEY_INPUT_VIEW_COMPOSITEStaticValue = newNullKeyInputViewComposite()
        except JException:
            NullKeyInputViewComposite_NULL_KEY_INPUT_VIEW_COMPOSITEStaticFailed = true
            raise
    elif NullKeyInputViewComposite_NULL_KEY_INPUT_VIEW_COMPOSITEStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullKeyInputViewComposite")
    NullKeyInputViewComposite_NULL_KEY_INPUT_VIEW_COMPOSITEStaticValue


proc initNullKeyInputViewComposite*(this: NullKeyInputViewComposite) =
    discard

proc newNullKeyInputViewComposite*(): NullKeyInputViewComposite =
    result = jnewNamed(NullKeyInputViewComposite(), "org.allbinary.android.activity.NullKeyInputViewComposite")
    initNullKeyInputViewComposite(result)

method setKeyInputView*(this: NullKeyInputViewComposite, keyInputView: View) =
        discard

method getRootView*(this: NullKeyInputViewComposite): View {.discardable.} =
        raise newJException("RuntimeException", "")

method getView*(this: NullKeyInputViewComposite): View {.discardable.} =
        raise newJException("RuntimeException", "")

method runOnUiThread*(this: NullKeyInputViewComposite, action: Runnable) =
        discard

when defined(jStaticCheck):
    proc jStaticCheckNullKeyInputViewComposite() {.used.} =
        discard NullKeyInputViewComposite.NULL_KEY_INPUT_VIEW_COMPOSITEStatic


when defined(jClinits):
    proc jclinitNullKeyInputViewComposite*() =
        discard NullKeyInputViewComposite.NULL_KEY_INPUT_VIEW_COMPOSITEStatic


