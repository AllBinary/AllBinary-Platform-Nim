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
# package org.allbinary.graphics

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/graphics/ResizableListenerInterface as ResizableListenerInterfaceModule
export ResizableListenerInterfaceModule

type
    ResizableListenerHandler* = ref object of JObject

proc newResizableListenerHandler*(): ResizableListenerHandler
proc getInstance*(t: typedesc[ResizableListenerHandler]): ResizableListenerHandler {.discardable.}
method setListener*(this: ResizableListenerHandler, resizableListenerInterface: ResizableListenerInterface) {.base.}
method fire*(this: ResizableListenerHandler, isFullScreen: bool) {.base.}
method fireEvent*(this: ResizableListenerHandler, value: bool) {.base.}


var ResizableListenerHandler_instanceValue: ResizableListenerHandler
var ResizableListenerHandler_instanceSet = false
var ResizableListenerHandler_instanceFailed = false
proc instance*(t: typedesc[ResizableListenerHandler]): ResizableListenerHandler =
    if not ResizableListenerHandler_instanceSet:
        ResizableListenerHandler_instanceSet = true
        try:
            ResizableListenerHandler_instanceValue = newResizableListenerHandler()
        except JException:
            ResizableListenerHandler_instanceFailed = true
            raise
    elif ResizableListenerHandler_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ResizableListenerHandler")
    ResizableListenerHandler_instanceValue


proc initResizableListenerHandler*(this: ResizableListenerHandler) =
    discard

proc newResizableListenerHandler*(): ResizableListenerHandler =
    result = jnewNamed(ResizableListenerHandler(), "org.allbinary.graphics.ResizableListenerHandler")
    initResizableListenerHandler(result)

proc getInstance*(t: typedesc[ResizableListenerHandler]): ResizableListenerHandler {.discardable.} =
        return ResizableListenerHandler.instance

method setListener*(this: ResizableListenerHandler, resizableListenerInterface: ResizableListenerInterface) {.base.} =
        discard

method fire*(this: ResizableListenerHandler, isFullScreen: bool) {.base.} =
        discard

method fireEvent*(this: ResizableListenerHandler, value: bool) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckResizableListenerHandler() {.used.} =
        discard ResizableListenerHandler.getInstance()
        discard ResizableListenerHandler.instance


when defined(jClinits):
    proc jclinitResizableListenerHandler*() =
        discard ResizableListenerHandler.instance


