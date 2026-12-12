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
# package org.allbinary.game.layer.pickup

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/layer/AllBinaryLayerFactoryInterface as AllBinaryLayerFactoryInterfaceModule
export AllBinaryLayerFactoryInterfaceModule

type
    RaceTrackPickupLayerFactory* = ref object of AllBinaryLayerFactoryInterface

proc newRaceTrackPickupLayerFactory*(): RaceTrackPickupLayerFactory
method getInstance*(this: RaceTrackPickupLayerFactory): AllBinaryLayer {.discardable.}

import org/allbinary/game/layer/pickup/RaceTrackPickupLayer as RaceTrackPickupLayerModule
export RaceTrackPickupLayerModule


proc initRaceTrackPickupLayerFactory*(this: RaceTrackPickupLayerFactory) =
    discard

proc newRaceTrackPickupLayerFactory*(): RaceTrackPickupLayerFactory =
    result = jnewNamed(RaceTrackPickupLayerFactory(), "org.allbinary.game.layer.pickup.RaceTrackPickupLayerFactory")
    initRaceTrackPickupLayerFactory(result)

method getInstance*(this: RaceTrackPickupLayerFactory): AllBinaryLayer {.discardable.} =
        return newRaceTrackPickupLayer()

