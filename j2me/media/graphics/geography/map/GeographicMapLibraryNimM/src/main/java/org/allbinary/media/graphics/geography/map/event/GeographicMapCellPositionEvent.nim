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
import org/allbinary/graphics/CellPosition as CellPositionModule
export CellPositionModule
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule

type
    GeographicMapCellPositionEvent* = ref object of AllBinaryEventObject
        geographicMapCellPosition*: CellPosition

proc newGeographicMapCellPositionEvent*(anyType: JObject, geographicMapCellPosition: CellPosition): GeographicMapCellPositionEvent
proc initGeographicMapCellPositionEvent*(this: GeographicMapCellPositionEvent, anyType: JObject, geographicMapCellPosition: CellPosition)
method init*(this: GeographicMapCellPositionEvent, anyType: JObject) {.base.}
method setGeographicMapCellPosition*(this: GeographicMapCellPositionEvent, geographicMapCellPosition: GeographicMapCellPosition) {.base.}
method getGeographicMapCellPosition*(this: GeographicMapCellPositionEvent): GeographicMapCellPosition {.base, discardable.}
method toString*(this: GeographicMapCellPositionEvent): string {.discardable.}

import org/allbinary/graphics/CellPositionFactory as CellPositionFactoryModule
export CellPositionFactoryModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule


# Java field initializers run after the base initializer
proc initFieldsGeographicMapCellPositionEvent(this: GeographicMapCellPositionEvent) =
    this.geographicMapCellPosition = CellPositionFactory.getInstance().NONE
    discard

proc initGeographicMapCellPositionEvent*(this: GeographicMapCellPositionEvent, anyType: JObject, geographicMapCellPosition: CellPosition) =
        initAllBinaryEventObject(this, anyType)
        this.initFieldsGeographicMapCellPositionEvent()
        this.geographicMapCellPosition = geographicMapCellPosition

proc newGeographicMapCellPositionEvent*(anyType: JObject, geographicMapCellPosition: CellPosition): GeographicMapCellPositionEvent =
    result = jnewNamed(GeographicMapCellPositionEvent(), "org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEvent")
    initGeographicMapCellPositionEvent(result, anyType, geographicMapCellPosition)

method init*(this: GeographicMapCellPositionEvent, anyType: JObject) {.base.} =
        this.setSource(anyType)

method setGeographicMapCellPosition*(this: GeographicMapCellPositionEvent, geographicMapCellPosition: GeographicMapCellPosition) {.base.} =
        this.geographicMapCellPosition = geographicMapCellPosition

method getGeographicMapCellPosition*(this: GeographicMapCellPositionEvent): GeographicMapCellPosition {.base, discardable.} =
        return GeographicMapCellPosition(JObject(this.geographicMapCellPosition))

method toString*(this: GeographicMapCellPositionEvent): string {.discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("CellPositionEvent: ")
        stringBuffer.append("\nGeographicMapCellPosition: ")
        stringBuffer.append(StringUtil.getInstance().toString(this.getGeographicMapCellPosition()))
        return stringBuffer.toString()

when declared(newGeographicMapCellPositionEventHook2):
    newGeographicMapCellPositionEventHook2 = proc (anyType: JObject, geographicMapCellPosition: CellPosition): AllBinaryEventObject = newGeographicMapCellPositionEvent(anyType, geographicMapCellPosition)

