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
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/LayerPlacementInterfaceBasicArrayListFactoryInterface as LayerPlacementInterfaceBasicArrayListFactoryInterfaceModule
export LayerPlacementInterfaceBasicArrayListFactoryInterfaceModule

type
    GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory* = ref object of JObject

proc newGameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory*(): GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory = GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory()



method getInstance*(this: GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory, level: int32): LayerPlacementInterfaceBasicArrayListFactoryInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInstance")

method size*(this: GameLayerPlacementInterfaceBasicArrayListFactoryInterfaceFactory): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "size")

