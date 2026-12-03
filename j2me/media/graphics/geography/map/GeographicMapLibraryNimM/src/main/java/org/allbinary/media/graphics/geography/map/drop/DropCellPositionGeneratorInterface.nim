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
# package org.allbinary.media.graphics.geography.map.drop

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/AllBinaryGameLayerManager as AllBinaryGameLayerManagerModule
export AllBinaryGameLayerManagerModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule

type
    DropCellPositionGeneratorInterface* = ref object of JObject

proc newDropCellPositionGeneratorInterface*(): DropCellPositionGeneratorInterface = DropCellPositionGeneratorInterface()



method getName*(this: DropCellPositionGeneratorInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getName")

method update*(this: DropCellPositionGeneratorInterface, allBinaryGameLayerManager: AllBinaryGameLayerManager, geographicMapInterface: BasicGeographicMap) {.base.} =
        raise newJException("AbstractMethodError", "update")

method processTick*(this: DropCellPositionGeneratorInterface, allBinaryLayerManager: AllBinaryLayerManager) {.base.} =
        raise newJException("AbstractMethodError", "processTick")

method isDropAllowedAt*(this: DropCellPositionGeneratorInterface, geographicMapCellPosition: GeographicMapCellPosition): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isDropAllowedAt")

