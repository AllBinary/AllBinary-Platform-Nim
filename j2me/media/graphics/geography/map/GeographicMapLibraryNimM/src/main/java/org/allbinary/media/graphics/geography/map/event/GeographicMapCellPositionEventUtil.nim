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
import org/allbinary/media/graphics/geography/map/GeographicMapCellPositionTracking as GeographicMapCellPositionTrackingModule
export GeographicMapCellPositionTrackingModule
import org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEvent as GeographicMapCellPositionEventModule
export GeographicMapCellPositionEventModule
import org/allbinary/media/graphics/geography/map/event/GeographicMapCellPositionEventHandler as GeographicMapCellPositionEventHandlerModule
export GeographicMapCellPositionEventHandlerModule

type
    GeographicMapCellPositionEventUtil* = ref object of JObject
        geographicMapCellPositionEvent*: GeographicMapCellPositionEvent
        geographicMapCellPositionEventHandler*: GeographicMapCellPositionEventHandler

proc newGeographicMapCellPositionEventUtil*(anyType: JObject): GeographicMapCellPositionEventUtil
proc initGeographicMapCellPositionEventUtil*(this: GeographicMapCellPositionEventUtil, anyType: JObject)
method update*(this: GeographicMapCellPositionEventUtil, geographicMapCellPositionTracking: GeographicMapCellPositionTracking) {.base.}
method remove*(this: GeographicMapCellPositionEventUtil, geographicMapCellPositionTracking: GeographicMapCellPositionTracking) {.base.}

import org/allbinary/graphics/CellPositionFactory as CellPositionFactoryModule
export CellPositionFactoryModule


# Java field initializers run after the base initializer
proc initFieldsGeographicMapCellPositionEventUtil(this: GeographicMapCellPositionEventUtil) =
    
    this.geographicMapCellPositionEventHandler = GeographicMapCellPositionEventHandler.getInstance()
    discard

proc initGeographicMapCellPositionEventUtil*(this: GeographicMapCellPositionEventUtil, anyType: JObject) =
        this.initFieldsGeographicMapCellPositionEventUtil()
        this.geographicMapCellPositionEvent = newGeographicMapCellPositionEvent(anyType, CellPositionFactory.getInstance().NONE)

proc newGeographicMapCellPositionEventUtil*(anyType: JObject): GeographicMapCellPositionEventUtil =
    result = jnewNamed(GeographicMapCellPositionEventUtil(), "org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventUtil")
    initGeographicMapCellPositionEventUtil(result, anyType)

method update*(this: GeographicMapCellPositionEventUtil, geographicMapCellPositionTracking: GeographicMapCellPositionTracking) {.base.} =
        this.geographicMapCellPositionEvent.setGeographicMapCellPosition(geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition())
        this.geographicMapCellPositionEventHandler.fireEvent(this.geographicMapCellPositionEvent)

method remove*(this: GeographicMapCellPositionEventUtil, geographicMapCellPositionTracking: GeographicMapCellPositionTracking) {.base.} =
        this.geographicMapCellPositionEvent.setGeographicMapCellPosition(geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition())
        this.geographicMapCellPositionEventHandler.fireRemoveEvent(this.geographicMapCellPositionEvent)

