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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/layer/AllBinaryGameLayerManager as AllBinaryGameLayerManagerModule
export AllBinaryGameLayerManagerModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/drop/BaseDropCellPositionGenerator as BaseDropCellPositionGeneratorModule
export BaseDropCellPositionGeneratorModule

type
    AnyRandomDropCellPositionGenerator* = ref object of BaseDropCellPositionGenerator
        list*: BasicArrayList
        geographicMapInterface*: JObject

proc newAnyRandomDropCellPositionGenerator*(): AnyRandomDropCellPositionGenerator
method update*(this: AnyRandomDropCellPositionGenerator, allBinaryGameLayerManager: AllBinaryGameLayerManager, geographicMapInterface: BasicGeographicMap)
method processTick*(this: AnyRandomDropCellPositionGenerator, allBinaryLayerManager: AllBinaryLayerManager)

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/game/rand/MyRandomFactory as MyRandomFactoryModule
export MyRandomFactoryModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory as BasicGeographicMapCellPositionFactoryModule
export BasicGeographicMapCellPositionFactoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule


# Java field initializers run after the base initializer
proc initFieldsAnyRandomDropCellPositionGenerator(this: AnyRandomDropCellPositionGenerator) =
    this.list = newBasicArrayListD()
    this.geographicMapInterface = NullUtil.getInstance().NULL_OBJECT
    discard

proc initAnyRandomDropCellPositionGenerator*(this: AnyRandomDropCellPositionGenerator) =
    initBaseDropCellPositionGenerator(this)
    this.initFieldsAnyRandomDropCellPositionGenerator()

proc newAnyRandomDropCellPositionGenerator*(): AnyRandomDropCellPositionGenerator =
    result = jnewNamed(AnyRandomDropCellPositionGenerator(), "org.allbinary.media.graphics.geography.map.drop.AnyRandomDropCellPositionGenerator")
    initAnyRandomDropCellPositionGenerator(result)

method update*(this: AnyRandomDropCellPositionGenerator, allBinaryGameLayerManager: AllBinaryGameLayerManager, geographicMapInterface: BasicGeographicMap) =
        this.geographicMapInterface = geographicMapInterface
        let basicGeographicMapCellPositionFactory: BasicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        let randomFactory: MyRandomFactory = MyRandomFactory.getInstance()
        let tiledLayer: AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        let total: int32 = tiledLayer.getColumns() *% tiledLayer.getRows()
        var randomColumn: int32 = 0
        var randomRow: int32 = 0
        var geographicMapCellPosition: GeographicMapCellPosition = nil
        block:
            var index: int32 = total
            while jPreDecrement(index) >= 0:
                randomColumn = randomFactory.getAbsoluteNextInt(tiledLayer.getColumns())
                randomRow = randomFactory.getAbsoluteNextInt(tiledLayer.getRows())
                geographicMapCellPosition = basicGeographicMapCellPositionFactory.getAt(randomColumn, randomRow)
                if this.isDropAllowedAt(geographicMapCellPosition):
                    this.list.add(geographicMapCellPosition)

method processTick*(this: AnyRandomDropCellPositionGenerator, allBinaryLayerManager: AllBinaryLayerManager) =
        discard

when declared(newAnyRandomDropCellPositionGeneratorHook0):
    newAnyRandomDropCellPositionGeneratorHook0 = proc (): BaseDropCellPositionGenerator = newAnyRandomDropCellPositionGenerator()

