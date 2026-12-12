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
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    PlayerOwnedRTSLayers* = ref object of JObject
        rtsLayerList*: BasicArrayList

proc newPlayerOwnedRTSLayers*(): PlayerOwnedRTSLayers
method toString*(this: PlayerOwnedRTSLayers): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule


# Java field initializers run after the base initializer
proc initFieldsPlayerOwnedRTSLayers(this: PlayerOwnedRTSLayers) =
    this.rtsLayerList = newBasicArrayListD()
    discard

proc initPlayerOwnedRTSLayers*(this: PlayerOwnedRTSLayers) =
    this.initFieldsPlayerOwnedRTSLayers()

proc newPlayerOwnedRTSLayers*(): PlayerOwnedRTSLayers =
    result = jnewNamed(PlayerOwnedRTSLayers(), "org.allbinary.game.layer.PlayerOwnedRTSLayers")
    initPlayerOwnedRTSLayers(result)

method toString*(this: PlayerOwnedRTSLayers): string {.discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("All: ")
        stringBuffer.appendint(this.rtsLayerList.size())
        return stringBuffer.toString()

