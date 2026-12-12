#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/AllBinaryGameLayer as AllBinaryGameLayerModule
export AllBinaryGameLayerModule
import org/allbinary/logic/util/event/EventListenerInterface as EventListenerInterfaceModule
export EventListenerInterfaceModule
import org/allbinary/logic/util/event/handler/BasicEventHandler as BasicEventHandlerModule
export BasicEventHandlerModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    GeographicMapEventHandler* = ref object of BasicEventHandler
        list*: BasicArrayList

proc newGeographicMapEventHandler*(): GeographicMapEventHandler
proc initGeographicMapEventHandler*(this: GeographicMapEventHandler)
proc getInstance*(t: typedesc[GeographicMapEventHandler]): GeographicMapEventHandler {.discardable.}
method addListener*(this: GeographicMapEventHandler, gameLayer: AllBinaryGameLayer) {.base.}
method removeAllListeners*(this: GeographicMapEventHandler)
method removeListener*(this: GeographicMapEventHandler, eventListenerInterface: EventListenerInterface)
method fireEvent*(this: GeographicMapEventHandler) {.base.}

import org/allbinary/logic/util/event/EventStrings as EventStringsModule
export EventStringsModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule

var GeographicMapEventHandler_instanceValue: GeographicMapEventHandler
var GeographicMapEventHandler_instanceSet = false
var GeographicMapEventHandler_instanceFailed = false
proc instance*(t: typedesc[GeographicMapEventHandler]): GeographicMapEventHandler =
    if not GeographicMapEventHandler_instanceSet:
        GeographicMapEventHandler_instanceSet = true
        try:
            GeographicMapEventHandler_instanceValue = newGeographicMapEventHandler()
        except JException:
            GeographicMapEventHandler_instanceFailed = true
            raise
    elif GeographicMapEventHandler_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GeographicMapEventHandler")
    GeographicMapEventHandler_instanceValue
proc `instance=`*(t: typedesc[GeographicMapEventHandler], value: GeographicMapEventHandler) =
    GeographicMapEventHandler_instanceSet = true
    GeographicMapEventHandler_instanceValue = value


# Java field initializers run after the base initializer
proc initFieldsGeographicMapEventHandler(this: GeographicMapEventHandler) =
    this.list = newBasicArrayListD()
    discard

proc getInstance*(t: typedesc[GeographicMapEventHandler]): GeographicMapEventHandler {.discardable.} =
        return GeographicMapEventHandler.instance

proc initGeographicMapEventHandler*(this: GeographicMapEventHandler) =
        initBasicEventHandler(this)
        this.initFieldsGeographicMapEventHandler()
        discard

proc newGeographicMapEventHandler*(): GeographicMapEventHandler =
    result = jnewNamed(GeographicMapEventHandler(), "org.allbinary.media.graphics.geography.map.GeographicMapEventHandler")
    initGeographicMapEventHandler(result)

method addListener*(this: GeographicMapEventHandler, gameLayer: AllBinaryGameLayer) {.base.} =
        if (not this.list.contains(gameLayer)):
            this.list.add(gameLayer)

method removeAllListeners*(this: GeographicMapEventHandler) =
        this.list.clear()
        jSuperStatement(procCall(BasicEventHandler(this).removeAllListeners()))

method removeListener*(this: GeographicMapEventHandler, eventListenerInterface: EventListenerInterface) =
        this.list.remove(eventListenerInterface)
        jSuperStatement(procCall(BasicEventHandler(this).removeListener(eventListenerInterface)))

method fireEvent*(this: GeographicMapEventHandler) {.base.} =
        block:
            var index: int32 = this.list.size()
            while jPreDecrement(index) >= 0:
                try:
                    var gameLayer: AllBinaryGameLayer = AllBinaryGameLayer(JObject(this.list.get(index)))
                    gameLayer.move()
                except CatchableError as jcaught:
                    let e = jToException(jcaught)
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e)

when defined(jStaticCheck):
    proc jStaticCheckGeographicMapEventHandler() {.used.} =
        discard GeographicMapEventHandler.getInstance()
        discard GeographicMapEventHandler.instance


when defined(jClinits):
    proc jclinitGeographicMapEventHandler*() =
        discard GeographicMapEventHandler.instance


when declared(newGeographicMapEventHandlerHook0):
    newGeographicMapEventHandlerHook0 = proc (): BasicEventHandler = newGeographicMapEventHandler()

