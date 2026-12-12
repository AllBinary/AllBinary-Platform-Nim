#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot  
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital.event

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/logic/util/event/EventListenerInterface as EventListenerInterfaceModule
export EventListenerInterfaceModule
import org/allbinary/logic/util/event/handler/BasicEventHandler as BasicEventHandlerModule
export BasicEventHandlerModule

type
    CapitalEventHandler* = ref object of BasicEventHandler

proc newCapitalEventHandler*(): CapitalEventHandler
proc initCapitalEventHandler*(this: CapitalEventHandler)
method process*(this: CapitalEventHandler, eventObject: AllBinaryEventObject, eventListenerInterface: EventListenerInterface)

import org/allbinary/game/layer/capital/event/CapitalEventListenerInterface as CapitalEventListenerInterfaceModule
export CapitalEventListenerInterfaceModule
import org/allbinary/game/layer/capital/event/CapitalEvent as CapitalEventModule
export CapitalEventModule


proc initCapitalEventHandler*(this: CapitalEventHandler) =
        initBasicEventHandler(this)
        discard
        discard

proc newCapitalEventHandler*(): CapitalEventHandler =
    result = jnewNamed(CapitalEventHandler(), "org.allbinary.game.layer.capital.event.CapitalEventHandler")
    initCapitalEventHandler(result)

method process*(this: CapitalEventHandler, eventObject: AllBinaryEventObject, eventListenerInterface: EventListenerInterface) =
        let capitalEventListenerInterface: CapitalEventListenerInterface = (CapitalEventListenerInterface(JObject(eventListenerInterface)))
        capitalEventListenerInterface.onCapitalChangeEvent(CapitalEvent(JObject(eventObject)))

when declared(newCapitalEventHandlerHook0):
    newCapitalEventHandlerHook0 = proc (): BasicEventHandler = newCapitalEventHandler()

