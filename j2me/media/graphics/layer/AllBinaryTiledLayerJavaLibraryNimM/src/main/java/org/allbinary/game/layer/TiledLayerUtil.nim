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
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule

type
    TiledLayerUtil* = ref object of JObject

proc newTiledLayerUtil*(): TiledLayerUtil
proc getInstance*(t: typedesc[TiledLayerUtil]): TiledLayerUtil {.discardable.}
method keepOnBorderdMapX*(this: TiledLayerUtil, terrainTiledLayer: AllBinaryTiledLayer, x: int32, width: int32, mapBorderBufferWidth: int32): int32 {.base, discardable.}
method keepOnBorderdMapY*(this: TiledLayerUtil, terrainTiledLayer: AllBinaryTiledLayer, y: int32, height: int32, mapBorderBufferHeight: int32): int32 {.base, discardable.}
method keepOnMapX*(this: TiledLayerUtil, terrainTiledLayer: AllBinaryTiledLayer, x: int32, width: int32): int32 {.base, discardable.}
method keepOnMapY*(this: TiledLayerUtil, terrainTiledLayer: AllBinaryTiledLayer, y: int32, height: int32): int32 {.base, discardable.}


var TiledLayerUtil_instanceValue: TiledLayerUtil
var TiledLayerUtil_instanceSet = false
var TiledLayerUtil_instanceFailed = false
proc instance*(t: typedesc[TiledLayerUtil]): TiledLayerUtil =
    if not TiledLayerUtil_instanceSet:
        TiledLayerUtil_instanceSet = true
        try:
            TiledLayerUtil_instanceValue = newTiledLayerUtil()
        except JException:
            TiledLayerUtil_instanceFailed = true
            raise
    elif TiledLayerUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TiledLayerUtil")
    TiledLayerUtil_instanceValue


proc initTiledLayerUtil*(this: TiledLayerUtil) =
    discard

proc newTiledLayerUtil*(): TiledLayerUtil =
    result = jnewNamed(TiledLayerUtil(), "org.allbinary.game.layer.TiledLayerUtil")
    initTiledLayerUtil(result)

proc getInstance*(t: typedesc[TiledLayerUtil]): TiledLayerUtil {.discardable.} =
        return TiledLayerUtil.instance

method keepOnBorderdMapX*(this: TiledLayerUtil, terrainTiledLayer: AllBinaryTiledLayer, x: int32, width: int32, mapBorderBufferWidth: int32): int32 {.base, discardable.} =
        var newX: int32 = x
        var maxRight: int32 = terrainTiledLayer.getWidth() -% width -% mapBorderBufferWidth
        if x +% width > maxRight:
            newX = maxRight
        if x < mapBorderBufferWidth:
            newX = mapBorderBufferWidth
        return newX

method keepOnBorderdMapY*(this: TiledLayerUtil, terrainTiledLayer: AllBinaryTiledLayer, y: int32, height: int32, mapBorderBufferHeight: int32): int32 {.base, discardable.} =
        var newY: int32 = y
        var maxBottom: int32 = terrainTiledLayer.getHeight() -% height -% mapBorderBufferHeight
        if y +% height > maxBottom:
            newY = maxBottom
        if y < mapBorderBufferHeight:
            newY = mapBorderBufferHeight
        return newY

method keepOnMapX*(this: TiledLayerUtil, terrainTiledLayer: AllBinaryTiledLayer, x: int32, width: int32): int32 {.base, discardable.} =
        var newX: int32 = x
        var maxRight: int32 = terrainTiledLayer.getWidth() -% width
        if x >= maxRight:
            newX = maxRight
        if x < 0:
            newX = 0
        return newX

method keepOnMapY*(this: TiledLayerUtil, terrainTiledLayer: AllBinaryTiledLayer, y: int32, height: int32): int32 {.base, discardable.} =
        var newY: int32 = y
        var maxBottom: int32 = terrainTiledLayer.getHeight() -% height
        if y >= maxBottom:
            newY = maxBottom
        if y < 0:
            newY = 0
        return newY

when defined(jStaticCheck):
    proc jStaticCheckTiledLayerUtil() {.used.} =
        discard TiledLayerUtil.getInstance()
        discard TiledLayerUtil.instance


when defined(jClinits):
    proc jclinitTiledLayerUtil*() =
        discard TiledLayerUtil.instance


