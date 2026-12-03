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
# package org.allbinary.media.graphics.geography.map

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/layer/Layer as LayerModule
export LayerModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory as BasicGeographicMapCellPositionFactoryModule
export BasicGeographicMapCellPositionFactoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface as GeographicMapCellPositionFactoryInterfaceModule
export GeographicMapCellPositionFactoryInterfaceModule

type
    GeographicMapInterface* = ref object of JObject

proc newGeographicMapInterface*(): GeographicMapInterface = GeographicMapInterface()



method getId*(this: GeographicMapInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getId")

method getName*(this: GeographicMapInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getName")

method reset*(this: GeographicMapInterface) {.base.} =
        raise newJException("AbstractMethodError", "reset")

method getAllBinaryTiledLayer*(this: GeographicMapInterface): AllBinaryTiledLayer {.base, discardable.} =
        raise newJException("AbstractMethodError", "getAllBinaryTiledLayer")

method getCellPositionsAt*(this: GeographicMapInterface, layer: Layer, currentCellPositionArray: JArray[JArray[GeographicMapCellPosition]], cellPositionArray: JArray[JArray[GeographicMapCellPosition]]): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCellPositionsAt")

method getCellPositionAtXY*(this: GeographicMapInterface, x: int32, y: int32): GeographicMapCellPosition {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCellPositionAtXY")

method getCellPositionAtXYNoThrow*(this: GeographicMapInterface, x: int32, y: int32): GeographicMapCellPosition {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCellPositionAtXYNoThrow")

method getCellTypeFromMapCellTypeInt*(this: GeographicMapInterface, cellTypeId: int32): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCellTypeFromMapCellTypeInt")

method getCellTypeAtXY*(this: GeographicMapInterface, x: int32, y: int32): GeographicMapCellType {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCellTypeAtXY")

method getCellTypeAt*(this: GeographicMapInterface, geographicMapCellPosition: GeographicMapCellPosition): GeographicMapCellType {.base, discardable.} =
        raise newJException("AbstractMethodError", "getCellTypeAt")

method getGeographicMapCellPositionFactory*(this: GeographicMapInterface): BasicGeographicMapCellPositionFactory {.base, discardable.} =
        raise newJException("AbstractMethodError", "getGeographicMapCellPositionFactory")

method getGeographicMapCellPositionFactoryInterface*(this: GeographicMapInterface): GeographicMapCellPositionFactoryInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getGeographicMapCellPositionFactoryInterface")

method getForegroundBasicColor*(this: GeographicMapInterface): BasicColor {.base, discardable.} =
        raise newJException("AbstractMethodError", "getForegroundBasicColor")

method getBackgroundBasicColor*(this: GeographicMapInterface): BasicColor {.base, discardable.} =
        raise newJException("AbstractMethodError", "getBackgroundBasicColor")

