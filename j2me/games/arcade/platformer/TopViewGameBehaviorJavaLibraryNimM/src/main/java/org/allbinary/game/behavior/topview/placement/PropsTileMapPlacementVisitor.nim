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
import org/allbinary/game/rand/MyRandomFactory as MyRandomFactoryModule
export MyRandomFactoryModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/mapeditor/core/TiledMap as TiledMapModule
export TiledMapModule
import org/allbinary/game/behavior/topview/placement/TileMapPlacementVisitor as TileMapPlacementVisitorModule
export TileMapPlacementVisitorModule

type
    PropsTileMapPlacementVisitor* = ref object of TileMapPlacementVisitor
        logUtil*: LogUtil
        randomFactory*: MyRandomFactory

proc newPropsTileMapPlacementVisitor*(): PropsTileMapPlacementVisitor
method visit*(this: PropsTileMapPlacementVisitor, lastMap: TiledMap, mapData: JArray[JArray[int32]])
method visit2*(this: PropsTileMapPlacementVisitor, mapArray: JArray[JArray[int32]], mapData: JArray[JArray[int32]], index: int32, index2: int32) {.base.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/mapeditor/core/TileLayer as TileLayerModule
export TileLayerModule


# Java field initializers run after the base initializer
proc initFieldsPropsTileMapPlacementVisitor(this: PropsTileMapPlacementVisitor) =
    this.logUtil = LogUtil.getInstance()
    this.randomFactory = MyRandomFactory.getInstance()
    discard

proc initPropsTileMapPlacementVisitor*(this: PropsTileMapPlacementVisitor) =
    initTileMapPlacementVisitor(this)
    this.initFieldsPropsTileMapPlacementVisitor()

proc newPropsTileMapPlacementVisitor*(): PropsTileMapPlacementVisitor =
    result = jnewNamed(PropsTileMapPlacementVisitor(), "org.allbinary.game.behavior.topview.placement.PropsTileMapPlacementVisitor")
    initPropsTileMapPlacementVisitor(result)

method visit*(this: PropsTileMapPlacementVisitor, lastMap: TiledMap, mapData: JArray[JArray[int32]]) =
        let layerIndex: int32 = 0
        let tileLayer: TileLayer = (TileLayer(JObject(lastMap.getLayer(layerIndex))))
        let mapArray: JArray[JArray[int32]] = tileLayer.getMapArray()
        let size: int32 = mapData.length
        let size2: int32 = mapData[0].length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                block:
                    var index2: int32 = 0
                    while index2 < size2:
                        defer: index2 = index2 +% 1
                        if mapArray[index][index2] == 14:
                            discard
                        else:
                            this.visit2(mapArray, mapData, index, index2)
                        if index mod 7 == 0:
                            if mapArray[index][index2] == 19:
                                let randomInt: int32 = this.randomFactory.getAbsoluteNextIntAllowZero(3)
                                if randomInt == 0:
                                    mapData[index][index2] = 1
                                    discard
                                elif randomInt == 1:
                                    mapData[index][index2] = 81
                                    discard
                                elif randomInt == 2:
                                    mapData[index][index2] = 97
                            elif mapArray[index][index2] == 17:
                                let randomInt: int32 = this.randomFactory.getAbsoluteNextIntAllowZero(3)
                                if randomInt == 0:
                                    mapData[index][index2] = 17
                                    discard
                                elif randomInt == 1:
                                    mapData[index][index2] = 81
                                    discard
                                elif randomInt == 2:
                                    mapData[index][index2] = 97
                        if index2 mod 7 == 0:
                            if mapArray[index][index2] == 34:
                                let randomInt: int32 = this.randomFactory.getAbsoluteNextIntAllowZero(4)
                                if randomInt == 0:
                                    mapData[index][index2] = 33
                                    discard
                                elif randomInt == 1:
                                    mapData[index][index2] = 65
                                    discard
                                elif randomInt == 2:
                                    mapData[index][index2] = 81
                                    discard
                                elif randomInt == 3:
                                    mapData[index][index2] = 97

method visit2*(this: PropsTileMapPlacementVisitor, mapArray: JArray[JArray[int32]], mapData: JArray[JArray[int32]], index: int32, index2: int32) {.base.} =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        var countX: int32 = 0
        var countY: int32 = 0
        var index3: int32 = index -% 1
        block:
            var index4: int32 = index2 -% 1
            while index4 > 0:
                defer: index4 = index4 -% 1
                index3 = index3 -% 1
                if index3 < 0 or index4 < 0:
                    return
                if mapArray[index3][index4] != 14 or mapData[index3][index4] != 0:
                    if countX > 10 and countY > 10:
                        block:
                            var index5: int32 = index3 +% 1
                            while index5 < index -% 1:
                                defer: index5 = index5 +% 1
                                block:
                                    var index6: int32 = index4 +% 1
                                    while index6 < index2 -% 1:
                                        defer: index6 = index6 +% 1
                                        if mapArray[index5][index6] != 14 or mapData[index5][index6] != 0:
                                            return
                        let x: int32 = index -% (countX div 2)
                        let y: int32 = index2 -% (countY div 2)
                        if x >= 0 and y >= 0 and x < mapData.length and y < mapData[0].length:
                            discard
                    return
                countY = countY +% 1
                countX = countX +% 1

when declared(newPropsTileMapPlacementVisitorHook0):
    newPropsTileMapPlacementVisitorHook0 = proc (): TileMapPlacementVisitor = newPropsTileMapPlacementVisitor()

