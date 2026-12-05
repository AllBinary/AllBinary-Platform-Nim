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
# package org.allbinary.logic.util.event.handler

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/logic/util/event/EventListenerInterface as EventListenerInterfaceModule
export EventListenerInterfaceModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    BasicEventHandlerInterface* = ref object of JObject

proc newBasicEventHandlerInterface*(): BasicEventHandlerInterface = BasicEventHandlerInterface()



method addListenerInterface*(this: BasicEventHandlerInterface, eventListenerInterface: EventListenerInterface) {.base.} =
        raise newJException("AbstractMethodError", "addListenerInterface")

method addListeners*(this: BasicEventHandlerInterface, basicArrayList: BasicArrayList) {.base.} =
        raise newJException("AbstractMethodError", "addListeners")

method fireEvent*(this: BasicEventHandlerInterface, eventObject: AllBinaryEventObject) {.base.} =
        raise newJException("AbstractMethodError", "fireEvent")

method removeAllListeners*(this: BasicEventHandlerInterface) {.base.} =
        raise newJException("AbstractMethodError", "removeAllListeners")

method removeListener*(this: BasicEventHandlerInterface, eventListenerInterface: EventListenerInterface) {.base.} =
        raise newJException("AbstractMethodError", "removeListener")

