#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot  
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/GameInfo as GameInfoModule
export GameInfoModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule
import org/allbinary/media/graphics/geography/map/GeographicMapCompositeInterface as GeographicMapCompositeInterfaceModule
export GeographicMapCompositeInterfaceModule
import org/allbinary/game/layer/AllBinaryGameLayerManager as AllBinaryGameLayerManagerModule
export AllBinaryGameLayerManagerModule

type
    FakeLayerManager* = ref object of AllBinaryGameLayerManager
        geographicMapInterfaceArray*: JArray[BasicGeographicMap]
        cachedGeographicMapCellTypes*: JArray[GeographicMapCellType]

converter jAsGeographicMapCompositeInterface*(value: FakeLayerManager): GeographicMapCompositeInterface = cast[GeographicMapCompositeInterface](value)
proc newFakeLayerManager*(gameInfo: GameInfo): FakeLayerManager
proc initFakeLayerManager*(this: FakeLayerManager, gameInfo: GameInfo)
method getGeographicMapInterface*(this: FakeLayerManager): JArray[BasicGeographicMap] {.discardable.}
method setGeographicMapInterface*(this: FakeLayerManager, geographicMapInterfaceArray: JArray[BasicGeographicMap])
method geographicMapCellTypeArray*(this: FakeLayerManager): JArray[GeographicMapCellType] {.discardable.}

import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule


# Java field initializers run after the base initializer
proc initFieldsFakeLayerManager(this: FakeLayerManager) =
    this.geographicMapInterfaceArray = BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY
    this.cachedGeographicMapCellTypes = GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY
    discard

proc initFakeLayerManager*(this: FakeLayerManager, gameInfo: GameInfo) =
        initAllBinaryGameLayerManager(this, BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE, gameInfo)
        this.initFieldsFakeLayerManager()

proc newFakeLayerManager*(gameInfo: GameInfo): FakeLayerManager =
    result = jnewNamed(FakeLayerManager(), "org.allbinary.game.layer.FakeLayerManager")
    initFakeLayerManager(result, gameInfo)

method getGeographicMapInterface*(this: FakeLayerManager): JArray[BasicGeographicMap] {.discardable.} =
        return this.geographicMapInterfaceArray

method setGeographicMapInterface*(this: FakeLayerManager, geographicMapInterfaceArray: JArray[BasicGeographicMap]) =
        this.geographicMapInterfaceArray = geographicMapInterfaceArray
        this.cachedGeographicMapCellTypes = newJArray[GeographicMapCellType](this.geographicMapInterfaceArray.length, default(GeographicMapCellType))

method geographicMapCellTypeArray*(this: FakeLayerManager): JArray[GeographicMapCellType] {.discardable.} =
        return this.cachedGeographicMapCellTypes

when declared(newFakeLayerManagerHook1):
    newFakeLayerManagerHook1 = proc (gameInfo: GameInfo): AllBinaryGameLayerManager = newFakeLayerManager(gameInfo)

