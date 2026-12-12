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
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/drop/DropCellPositionGeneratorInterface as DropCellPositionGeneratorInterfaceModule
export DropCellPositionGeneratorInterfaceModule

type
    BaseDropCellPositionGenerator* = ref object of DropCellPositionGeneratorInterface

proc newBaseDropCellPositionGenerator*(): BaseDropCellPositionGenerator
method getName*(this: BaseDropCellPositionGenerator): string {.discardable.}
method update*(this: BaseDropCellPositionGenerator, allBinaryGameLayerManager: AllBinaryGameLayerManager, geographicMapInterface: BasicGeographicMap)
method isDropAllowedAt*(this: BaseDropCellPositionGenerator, geographicMapCellPosition: GeographicMapCellPosition): bool {.discardable.}
method processTick*(this: BaseDropCellPositionGenerator, allBinaryLayerManager: AllBinaryLayerManager)



proc initBaseDropCellPositionGenerator*(this: BaseDropCellPositionGenerator) =
    discard

proc newBaseDropCellPositionGenerator*(): BaseDropCellPositionGenerator =
    result = jnewNamed(BaseDropCellPositionGenerator(), "org.allbinary.media.graphics.geography.map.drop.BaseDropCellPositionGenerator")
    initBaseDropCellPositionGenerator(result)

method getName*(this: BaseDropCellPositionGenerator): string {.discardable.} =
        return jClassName(this)

method update*(this: BaseDropCellPositionGenerator, allBinaryGameLayerManager: AllBinaryGameLayerManager, geographicMapInterface: BasicGeographicMap) =
        discard

method isDropAllowedAt*(this: BaseDropCellPositionGenerator, geographicMapCellPosition: GeographicMapCellPosition): bool {.discardable.} =
        return true

method processTick*(this: BaseDropCellPositionGenerator, allBinaryLayerManager: AllBinaryLayerManager) =
        discard

