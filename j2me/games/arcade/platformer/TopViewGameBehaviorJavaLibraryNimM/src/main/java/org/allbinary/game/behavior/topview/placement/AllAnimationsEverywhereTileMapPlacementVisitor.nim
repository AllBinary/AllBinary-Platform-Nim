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
import org/allbinary/game/behavior/topview/placement/TileMapPlacementVisitor as TileMapPlacementVisitorModule
export TileMapPlacementVisitorModule

type
    AllAnimationsEverywhereTileMapPlacementVisitor* = ref object of TileMapPlacementVisitor

proc newAllAnimationsEverywhereTileMapPlacementVisitor*(): AllAnimationsEverywhereTileMapPlacementVisitor
method visit*(this: AllAnimationsEverywhereTileMapPlacementVisitor, lastMap: TiledMap, mapData: JArray[JArray[int32]])



proc initAllAnimationsEverywhereTileMapPlacementVisitor*(this: AllAnimationsEverywhereTileMapPlacementVisitor) =
    initTileMapPlacementVisitor(this)

proc newAllAnimationsEverywhereTileMapPlacementVisitor*(): AllAnimationsEverywhereTileMapPlacementVisitor =
    result = jnewNamed(AllAnimationsEverywhereTileMapPlacementVisitor(), "org.allbinary.game.behavior.topview.placement.AllAnimationsEverywhereTileMapPlacementVisitor")
    initAllAnimationsEverywhereTileMapPlacementVisitor(result)

method visit*(this: AllAnimationsEverywhereTileMapPlacementVisitor, lastMap: TiledMap, mapData: JArray[JArray[int32]]) =
        let size: int32 = mapData.length
        let size2: int32 = mapData[0].length -% 7
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                block:
                    var index2: int32 = 0
                    while index2 < size2:
                        defer: index2 = index2 +% 7
                        mapData[index][index2] = 1
                        mapData[index][index2 +% 1] = 17
                        mapData[index][index2 +% 2] = 33
                        mapData[index][index2 +% 3] = 49
                        mapData[index][index2 +% 4] = 65
                        mapData[index][index2 +% 5] = 81
                        mapData[index][index2 +% 6] = 97

when declared(newAllAnimationsEverywhereTileMapPlacementVisitorHook0):
    newAllAnimationsEverywhereTileMapPlacementVisitorHook0 = proc (): TileMapPlacementVisitor = newAllAnimationsEverywhereTileMapPlacementVisitor()

