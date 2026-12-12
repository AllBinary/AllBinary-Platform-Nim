#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview.placement

{.warning[UnusedImport]: off.}
import allbinary_java
import org/mapeditor/core/TiledMap as TiledMapModule
export TiledMapModule

type
    TileMapPlacementVisitor* = ref object of JObject

proc newTileMapPlacementVisitor*(): TileMapPlacementVisitor
method visit*(this: TileMapPlacementVisitor, lastMap: TiledMap, mapData: JArray[JArray[int32]]) {.base.}



proc initTileMapPlacementVisitor*(this: TileMapPlacementVisitor) =
    discard

proc newTileMapPlacementVisitor*(): TileMapPlacementVisitor =
    result = jnewNamed(TileMapPlacementVisitor(), "org.allbinary.game.behavior.topview.placement.TileMapPlacementVisitor")
    initTileMapPlacementVisitor(result)

method visit*(this: TileMapPlacementVisitor, lastMap: TiledMap, mapData: JArray[JArray[int32]]) {.base.} =
        discard

