#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.input

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/RTSLayer as RTSLayerModule
export RTSLayerModule
import org/allbinary/graphics/form/ScrollSelectionForm as ScrollSelectionFormModule
export ScrollSelectionFormModule
import org/allbinary/game/input/RTSLayerFormFactoryInterface as RTSLayerFormFactoryInterfaceModule
export RTSLayerFormFactoryInterfaceModule

type
    RTSLayerFormFactory* = ref object of RTSLayerFormFactoryInterface

proc newRTSLayerFormFactory*(): RTSLayerFormFactory
method getInstance*(this: RTSLayerFormFactory, rtsLayer: RTSLayer): ScrollSelectionForm {.discardable.}



proc initRTSLayerFormFactory*(this: RTSLayerFormFactory) =
    discard

proc newRTSLayerFormFactory*(): RTSLayerFormFactory =
    result = jnewNamed(RTSLayerFormFactory(), "org.allbinary.game.input.RTSLayerFormFactory")
    initRTSLayerFormFactory(result)

method getInstance*(this: RTSLayerFormFactory, rtsLayer: RTSLayer): ScrollSelectionForm {.discardable.} =
        raise newJException("RuntimeException", "")

