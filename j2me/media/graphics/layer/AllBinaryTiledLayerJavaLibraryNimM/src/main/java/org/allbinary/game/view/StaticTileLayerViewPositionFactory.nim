#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.view

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/view/ViewPositionBase as ViewPositionBaseModule
export ViewPositionBaseModule
import org/allbinary/view/ViewPositionFactoryInterface as ViewPositionFactoryInterfaceModule
export ViewPositionFactoryInterfaceModule

type
    StaticTileLayerViewPositionFactory* = ref object of ViewPositionFactoryInterface

proc newStaticTileLayerViewPositionFactory*(): StaticTileLayerViewPositionFactory
method getInstance*(this: StaticTileLayerViewPositionFactory): ViewPositionBase {.discardable.}

import org/allbinary/game/view/StaticTileLayerIntoPositionViewPosition as StaticTileLayerIntoPositionViewPositionModule
export StaticTileLayerIntoPositionViewPositionModule


proc initStaticTileLayerViewPositionFactory*(this: StaticTileLayerViewPositionFactory) =
    discard

proc newStaticTileLayerViewPositionFactory*(): StaticTileLayerViewPositionFactory =
    result = jnewNamed(StaticTileLayerViewPositionFactory(), "org.allbinary.game.view.StaticTileLayerViewPositionFactory")
    initStaticTileLayerViewPositionFactory(result)

method getInstance*(this: StaticTileLayerViewPositionFactory): ViewPositionBase {.discardable.} =
        return newStaticTileLayerIntoPositionViewPosition()

