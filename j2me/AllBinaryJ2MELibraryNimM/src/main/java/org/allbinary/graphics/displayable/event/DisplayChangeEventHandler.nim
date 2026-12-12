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
# package org.allbinary.graphics.displayable.event

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/logic/util/event/EventListenerInterface as EventListenerInterfaceModule
export EventListenerInterfaceModule
import org/allbinary/logic/util/event/handler/BasicEventHandler as BasicEventHandlerModule
export BasicEventHandlerModule

type
    DisplayChangeEventHandler* = ref object of BasicEventHandler

proc newDisplayChangeEventHandler*(): DisplayChangeEventHandler
proc initDisplayChangeEventHandler*(this: DisplayChangeEventHandler)
proc getInstance*(t: typedesc[DisplayChangeEventHandler]): DisplayChangeEventHandler {.discardable.}
method process*(this: DisplayChangeEventHandler, eventObject: AllBinaryEventObject, eventListenerInterface: EventListenerInterface)

import org/allbinary/graphics/displayable/event/DisplayChangeEventListener as DisplayChangeEventListenerModule
export DisplayChangeEventListenerModule
import org/allbinary/graphics/displayable/event/DisplayChangeEvent as DisplayChangeEventModule
export DisplayChangeEventModule

var DisplayChangeEventHandler_SINGLETONValue: DisplayChangeEventHandler
var DisplayChangeEventHandler_SINGLETONSet = false
var DisplayChangeEventHandler_SINGLETONFailed = false
proc SINGLETON*(t: typedesc[DisplayChangeEventHandler]): DisplayChangeEventHandler =
    if not DisplayChangeEventHandler_SINGLETONSet:
        DisplayChangeEventHandler_SINGLETONSet = true
        try:
            DisplayChangeEventHandler_SINGLETONValue = newDisplayChangeEventHandler()
        except JException:
            DisplayChangeEventHandler_SINGLETONFailed = true
            raise
    elif DisplayChangeEventHandler_SINGLETONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class DisplayChangeEventHandler")
    DisplayChangeEventHandler_SINGLETONValue


proc getInstance*(t: typedesc[DisplayChangeEventHandler]): DisplayChangeEventHandler {.discardable.} =
        return DisplayChangeEventHandler.SINGLETON

proc initDisplayChangeEventHandler*(this: DisplayChangeEventHandler) =
        initBasicEventHandler(this)
        discard
        discard

proc newDisplayChangeEventHandler*(): DisplayChangeEventHandler =
    result = jnewNamed(DisplayChangeEventHandler(), "org.allbinary.graphics.displayable.event.DisplayChangeEventHandler")
    initDisplayChangeEventHandler(result)

method process*(this: DisplayChangeEventHandler, eventObject: AllBinaryEventObject, eventListenerInterface: EventListenerInterface) =
        let displayChangeEventListener: DisplayChangeEventListener = (DisplayChangeEventListener(JObject(eventListenerInterface)))
        displayChangeEventListener.onDisplayChangeEvent(DisplayChangeEvent(JObject(eventObject)))

when defined(jStaticCheck):
    proc jStaticCheckDisplayChangeEventHandler() {.used.} =
        discard DisplayChangeEventHandler.getInstance()
        discard DisplayChangeEventHandler.SINGLETON


when defined(jClinits):
    proc jclinitDisplayChangeEventHandler*() =
        discard DisplayChangeEventHandler.SINGLETON


when declared(newDisplayChangeEventHandlerHook0):
    newDisplayChangeEventHandlerHook0 = proc (): BasicEventHandler = newDisplayChangeEventHandler()

