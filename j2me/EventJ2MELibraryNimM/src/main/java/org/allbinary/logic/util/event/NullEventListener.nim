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
# package org.allbinary.logic.util.event

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/util/event/EventListenerInterface as EventListenerInterfaceModule
export EventListenerInterfaceModule
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule

type
    NullEventListener* = ref object of EventListenerInterface

proc newNullEventListener*(): NullEventListener
method onEvent*(this: NullEventListener, eventObject: AllBinaryEventObject)


var NullEventListener_NULL_EVENT_LISTENERStaticValue: NullEventListener
var NullEventListener_NULL_EVENT_LISTENERStaticSet = false
var NullEventListener_NULL_EVENT_LISTENERStaticFailed = false
proc NULL_EVENT_LISTENERStatic*(t: typedesc[NullEventListener]): NullEventListener =
    if not NullEventListener_NULL_EVENT_LISTENERStaticSet:
        NullEventListener_NULL_EVENT_LISTENERStaticSet = true
        try:
            NullEventListener_NULL_EVENT_LISTENERStaticValue = newNullEventListener()
        except JException:
            NullEventListener_NULL_EVENT_LISTENERStaticFailed = true
            raise
    elif NullEventListener_NULL_EVENT_LISTENERStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullEventListener")
    NullEventListener_NULL_EVENT_LISTENERStaticValue


proc initNullEventListener*(this: NullEventListener) =
    discard

proc newNullEventListener*(): NullEventListener =
    result = jnewNamed(NullEventListener(), "org.allbinary.logic.util.event.NullEventListener")
    initNullEventListener(result)

method onEvent*(this: NullEventListener, eventObject: AllBinaryEventObject) =
        discard

when defined(jStaticCheck):
    proc jStaticCheckNullEventListener() {.used.} =
        discard NullEventListener.NULL_EVENT_LISTENERStatic


when defined(jClinits):
    proc jclinitNullEventListener*() =
        discard NullEventListener.NULL_EVENT_LISTENERStatic


