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
# package org.allbinary.media.graphics.geography.map.event

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/layer/geographic/map/MiniMapLayer as MiniMapLayerModule
export MiniMapLayerModule
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/logic/util/event/EventListenerInterface as EventListenerInterfaceModule
export EventListenerInterfaceModule
import org/allbinary/logic/util/event/handler/BasicEventHandler as BasicEventHandlerModule
export BasicEventHandlerModule

type
    GeographicMapCellPositionEventHandler* = ref object of BasicEventHandler
        list*: BasicArrayList

proc newGeographicMapCellPositionEventHandler*(): GeographicMapCellPositionEventHandler
proc initGeographicMapCellPositionEventHandler*(this: GeographicMapCellPositionEventHandler)
proc getInstance*(t: typedesc[GeographicMapCellPositionEventHandler]): GeographicMapCellPositionEventHandler {.discardable.}
method addListener*(this: GeographicMapCellPositionEventHandler, miniMapLayer: MiniMapLayer) {.base.}
method removeAllListeners*(this: GeographicMapCellPositionEventHandler)
method removeListener*(this: GeographicMapCellPositionEventHandler, eventListenerInterface: EventListenerInterface)
method fireEvent*(this: GeographicMapCellPositionEventHandler, eventObject: AllBinaryEventObject)
method fireRemoveEvent*(this: GeographicMapCellPositionEventHandler, eventObject: AllBinaryEventObject) {.base.}
method process*(this: GeographicMapCellPositionEventHandler, eventObject: AllBinaryEventObject, eventListenerInterface: EventListenerInterface)

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/logic/util/event/EventStrings as EventStringsModule
export EventStringsModule
import org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEvent as GeographicMapCellPositionEventModule
export GeographicMapCellPositionEventModule
import org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventListenerInterface as GeographicMapCellPositionEventListenerInterfaceModule
export GeographicMapCellPositionEventListenerInterfaceModule

var GeographicMapCellPositionEventHandler_instanceValue: GeographicMapCellPositionEventHandler
var GeographicMapCellPositionEventHandler_instanceSet = false
var GeographicMapCellPositionEventHandler_instanceFailed = false
proc instance*(t: typedesc[GeographicMapCellPositionEventHandler]): GeographicMapCellPositionEventHandler =
    if not GeographicMapCellPositionEventHandler_instanceSet:
        GeographicMapCellPositionEventHandler_instanceSet = true
        try:
            GeographicMapCellPositionEventHandler_instanceValue = newGeographicMapCellPositionEventHandler()
        except JException:
            GeographicMapCellPositionEventHandler_instanceFailed = true
            raise
    elif GeographicMapCellPositionEventHandler_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GeographicMapCellPositionEventHandler")
    GeographicMapCellPositionEventHandler_instanceValue
proc `instance=`*(t: typedesc[GeographicMapCellPositionEventHandler], value: GeographicMapCellPositionEventHandler) =
    GeographicMapCellPositionEventHandler_instanceSet = true
    GeographicMapCellPositionEventHandler_instanceValue = value


# Java field initializers run after the base initializer
proc initFieldsGeographicMapCellPositionEventHandler(this: GeographicMapCellPositionEventHandler) =
    this.list = newBasicArrayListD()
    discard

proc getInstance*(t: typedesc[GeographicMapCellPositionEventHandler]): GeographicMapCellPositionEventHandler {.discardable.} =
        return GeographicMapCellPositionEventHandler.instance

proc initGeographicMapCellPositionEventHandler*(this: GeographicMapCellPositionEventHandler) =
        initBasicEventHandler(this)
        this.initFieldsGeographicMapCellPositionEventHandler()
        discard

proc newGeographicMapCellPositionEventHandler*(): GeographicMapCellPositionEventHandler =
    result = jnewNamed(GeographicMapCellPositionEventHandler(), "org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventHandler")
    initGeographicMapCellPositionEventHandler(result)

method addListener*(this: GeographicMapCellPositionEventHandler, miniMapLayer: MiniMapLayer) {.base.} =
        if (not this.list.contains(miniMapLayer)):
            this.list.add(miniMapLayer)

method removeAllListeners*(this: GeographicMapCellPositionEventHandler) =
        this.list.clear()
        jSuperStatement(procCall(BasicEventHandler(this).removeAllListeners()))

method removeListener*(this: GeographicMapCellPositionEventHandler, eventListenerInterface: EventListenerInterface) =
        this.list.remove(eventListenerInterface)
        jSuperStatement(procCall(BasicEventHandler(this).removeListener(eventListenerInterface)))

method fireEvent*(this: GeographicMapCellPositionEventHandler, eventObject: AllBinaryEventObject) =
        block:
            var index: int32 = this.list.size()
            while jPreDecrement(index) >= 0:
                try:
                    var miniMapLayer: MiniMapLayer = MiniMapLayer(JObject(this.list.get(index)))
                    miniMapLayer.onGeographicMapCellPositionEvent(GeographicMapCellPositionEvent(JObject(eventObject)))
                except CatchableError as jcaught:
                    let e = jToException(jcaught)
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e)
        jSuperStatement(procCall(BasicEventHandler(this).fireEvent(eventObject)))

method fireRemoveEvent*(this: GeographicMapCellPositionEventHandler, eventObject: AllBinaryEventObject) {.base.} =
        var list: BasicArrayList = this.eventListenerInterfaceList
        block:
            var index: int32 = this.list.size()
            while jPreDecrement(index) >= 0:
                try:
                    var miniMapLayer: MiniMapLayer = MiniMapLayer(JObject(this.list.get(index)))
                    miniMapLayer.onRemoveGeographicMapCellPositionEvent(GeographicMapCellPositionEvent(JObject(eventObject)))
                except CatchableError as jcaught:
                    let e = jToException(jcaught)
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e)
        var eventListenerInterface: EventListenerInterface = nil
        var geographicMapCellPositionEventListenerInterface: GeographicMapCellPositionEventListenerInterface = nil
        let size: int32 = list.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                try:
                    eventListenerInterface = EventListenerInterface(JObject(list.get(index)))
                    geographicMapCellPositionEventListenerInterface = (GeographicMapCellPositionEventListenerInterface(JObject(eventListenerInterface)))
                    geographicMapCellPositionEventListenerInterface.onRemoveGeographicMapCellPositionEvent(GeographicMapCellPositionEvent(JObject(eventObject)))
                except CatchableError as jcaught:
                    let e = jToException(jcaught)
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e)

method process*(this: GeographicMapCellPositionEventHandler, eventObject: AllBinaryEventObject, eventListenerInterface: EventListenerInterface) =
        var geographicMapCellPositionEventListenerInterface: GeographicMapCellPositionEventListenerInterface = (GeographicMapCellPositionEventListenerInterface(JObject(eventListenerInterface)))
        geographicMapCellPositionEventListenerInterface.onGeographicMapCellPositionEvent(GeographicMapCellPositionEvent(JObject(eventObject)))

when defined(jStaticCheck):
    proc jStaticCheckGeographicMapCellPositionEventHandler() {.used.} =
        discard GeographicMapCellPositionEventHandler.getInstance()
        discard GeographicMapCellPositionEventHandler.instance


when defined(jClinits):
    proc jclinitGeographicMapCellPositionEventHandler*() =
        discard GeographicMapCellPositionEventHandler.instance


when declared(newGeographicMapCellPositionEventHandlerHook0):
    newGeographicMapCellPositionEventHandlerHook0 = proc (): BasicEventHandler = newGeographicMapCellPositionEventHandler()

