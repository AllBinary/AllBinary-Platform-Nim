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
# package org.allbinary.game.behavior.topview

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/media/graphics/geography/map/MultiGeographicMapBehavior as MultiGeographicMapBehaviorModule
export MultiGeographicMapBehaviorModule
import org/allbinary/game/physics/acceleration/GravityUtil as GravityUtilModule
export GravityUtilModule
import org/allbinary/game/physics/velocity/VelocityProperties as VelocityPropertiesModule
export VelocityPropertiesModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellType as GeographicMapCellTypeModule
export GeographicMapCellTypeModule
import org/allbinary/game/behavior/topview/GeographicMapTopViewLayerBehavior as GeographicMapTopViewLayerBehaviorModule
export GeographicMapTopViewLayerBehaviorModule

type
    GeographicMapTopViewGameLayerBehavior2* = ref object of GeographicMapTopViewLayerBehavior
        gravityUtil*: GravityUtil
        geographicMapBehavior*: MultiGeographicMapBehavior
        autoStepBlocks*: bool
        offsetY*: int32
        previousGeographicMapCellPosition*: GeographicMapCellPosition

proc newGeographicMapTopViewGameLayerBehavior2*(maxGravityActionIndex: int32, autoStepBlocks: bool, offsetY: int32): GeographicMapTopViewGameLayerBehavior2
proc initGeographicMapTopViewGameLayerBehavior2*(this: GeographicMapTopViewGameLayerBehavior2, maxGravityActionIndex: int32, autoStepBlocks: bool, offsetY: int32)
method gravity*(this: GeographicMapTopViewGameLayerBehavior2, velocityProperties: VelocityProperties, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], geographicMapCellPosition: GeographicMapCellPosition)
method getPositionTopLeft*(this: GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray: JArray[BasicGeographicMap], layer: AllBinaryLayer, x: int32, y: int32): GeographicMapCellPosition {.base, discardable.}
method getPositionTopRight*(this: GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray: JArray[BasicGeographicMap], layer: AllBinaryLayer, x: int32, y: int32): GeographicMapCellPosition {.base, discardable.}
method getPositionBottomLeft*(this: GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray: JArray[BasicGeographicMap], layer: AllBinaryLayer, x: int32, y: int32): GeographicMapCellPosition {.base, discardable.}
method getPositionBottomRight*(this: GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray: JArray[BasicGeographicMap], layer: AllBinaryLayer, x: int32, y: int32): GeographicMapCellPosition {.base, discardable.}
method getLeftPosition*(this: GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray: JArray[BasicGeographicMap], layer: AllBinaryLayer): GeographicMapCellPosition {.base, discardable.}
method getRightPosition*(this: GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray: JArray[BasicGeographicMap], layer: AllBinaryLayer): GeographicMapCellPosition {.base, discardable.}
method getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation*(this: GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], velocityProperties: VelocityProperties, layer: AllBinaryLayer, x: int32, y: int32): GeographicMapCellPosition {.discardable.}
method getGeographicMapCellPositionIfNotSolidBlockOrOffMap*(this: GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], geographicMapCellPosition: GeographicMapCellPosition, velocityProperties: VelocityProperties, layer: AllBinaryLayer): GeographicMapCellPosition {.discardable.}
method moveAndLand*(this: GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], geographicMapCellPosition: GeographicMapCellPosition, velocityProperties: VelocityProperties, layer: AllBinaryLayer, x: int32, y: int32)
method move*(this: GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], velocityProperties: VelocityProperties, layer: AllBinaryLayer, x: int32, y: int32): bool {.discardable.}
method left*(this: GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], velocityProperties: VelocityProperties, layer: AllBinaryLayer)
method right*(this: GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], velocityProperties: VelocityProperties, layer: AllBinaryLayer)

import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory as SimpleGeographicMapCellPositionFactoryModule
export SimpleGeographicMapCellPositionFactoryModule
import org/allbinary/game/behavior/topview/TopViewCharacterInterface as TopViewCharacterInterfaceModule
export TopViewCharacterInterfaceModule


# Java field initializers run after the base initializer
proc initFieldsGeographicMapTopViewGameLayerBehavior2(this: GeographicMapTopViewGameLayerBehavior2) =
    this.gravityUtil = GravityUtil.getInstance()
    this.geographicMapBehavior = newMultiGeographicMapBehavior()
    
    
    this.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    discard

proc initGeographicMapTopViewGameLayerBehavior2*(this: GeographicMapTopViewGameLayerBehavior2, maxGravityActionIndex: int32, autoStepBlocks: bool, offsetY: int32) =
        initGeographicMapTopViewLayerBehavior(this, maxGravityActionIndex)
        this.initFieldsGeographicMapTopViewGameLayerBehavior2()
        this.autoStepBlocks = autoStepBlocks
        this.offsetY = offsetY

proc newGeographicMapTopViewGameLayerBehavior2*(maxGravityActionIndex: int32, autoStepBlocks: bool, offsetY: int32): GeographicMapTopViewGameLayerBehavior2 =
    result = jnewNamed(GeographicMapTopViewGameLayerBehavior2(), "org.allbinary.game.behavior.topview.GeographicMapTopViewGameLayerBehavior2")
    initGeographicMapTopViewGameLayerBehavior2(result, maxGravityActionIndex, autoStepBlocks, offsetY)

method gravity*(this: GeographicMapTopViewGameLayerBehavior2, velocityProperties: VelocityProperties, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], geographicMapCellPosition: GeographicMapCellPosition) =
        if (not jSame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)):
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition)
            let hasSolidBlock: bool = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            if (not hasSolidBlock):
                this.gravityUtil.process(velocityProperties, this.gravityUtil.GAME_GRAVITY_VELOCITY)
                velocityProperties.limitXYToForwardAndReverseMaxVelocity()
                this.gravity()
                discard
            else:
                discard

method getPositionTopLeft*(this: GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray: JArray[BasicGeographicMap], layer: AllBinaryLayer, x: int32, y: int32): GeographicMapCellPosition {.base, discardable.} =
        let xCellPosition: int32 = layer.getXP() +% -x
        let yCellPosition: int32 = layer.getYP() +% -y
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)

method getPositionTopRight*(this: GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray: JArray[BasicGeographicMap], layer: AllBinaryLayer, x: int32, y: int32): GeographicMapCellPosition {.base, discardable.} =
        let xCellPosition: int32 = layer.getXP() +% -x +% layer.getWidth()
        let yCellPosition: int32 = layer.getYP() +% -y
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)

method getPositionBottomLeft*(this: GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray: JArray[BasicGeographicMap], layer: AllBinaryLayer, x: int32, y: int32): GeographicMapCellPosition {.base, discardable.} =
        let xCellPosition: int32 = layer.getXP() +% -x
        let yCellPosition: int32 = layer.getYP() +% -y +% layer.getHeight()
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)

method getPositionBottomRight*(this: GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray: JArray[BasicGeographicMap], layer: AllBinaryLayer, x: int32, y: int32): GeographicMapCellPosition {.base, discardable.} =
        let xCellPosition: int32 = layer.getXP() +% -x +% layer.getWidth()
        let yCellPosition: int32 = layer.getYP() +% -y +% layer.getHeight()
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)

method getLeftPosition*(this: GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray: JArray[BasicGeographicMap], layer: AllBinaryLayer): GeographicMapCellPosition {.base, discardable.} =
        let xCellPosition: int32 = layer.getXP()
        let yCellPosition: int32 = layer.getYP() +% layer.getHeight()
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)

method getRightPosition*(this: GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray: JArray[BasicGeographicMap], layer: AllBinaryLayer): GeographicMapCellPosition {.base, discardable.} =
        let xCellPosition: int32 = layer.getXP() +% layer.getWidth()
        let yCellPosition: int32 = layer.getYP() +% layer.getHeight()
        return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)

method getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation*(this: GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], velocityProperties: VelocityProperties, layer: AllBinaryLayer, x: int32, y: int32): GeographicMapCellPosition {.discardable.} =
        var geographicMapCellPosition: GeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        let topLeftGeographicMapCellPosition: GeographicMapCellPosition = this.getPositionTopLeft(geographicMapInterfaceArray, layer, x, y)
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, topLeftGeographicMapCellPosition, velocityProperties, layer)
        if (jSame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)):
            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        let topRightGeographicMapCellPosition: GeographicMapCellPosition = this.getPositionTopRight(geographicMapInterfaceArray, layer, x, y)
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, topRightGeographicMapCellPosition, velocityProperties, layer)
        if (jSame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)):
            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        let bottomLeftGeographicMapCellPosition: GeographicMapCellPosition = this.getPositionBottomLeft(geographicMapInterfaceArray, layer, x, y)
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, bottomLeftGeographicMapCellPosition, velocityProperties, layer)
        if (jSame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)):
            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        let bottomRightGeographicMapCellPosition: GeographicMapCellPosition = this.getPositionBottomRight(geographicMapInterfaceArray, layer, x, y)
        geographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, bottomRightGeographicMapCellPosition, velocityProperties, layer)
        if (jSame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)):
            discard
        else:
            discard
        return geographicMapCellPosition

method getGeographicMapCellPositionIfNotSolidBlockOrOffMap*(this: GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], geographicMapCellPosition: GeographicMapCellPosition, velocityProperties: VelocityProperties, layer: AllBinaryLayer): GeographicMapCellPosition {.discardable.} =
        if (not jSame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)):
            let possibleStepGeographicMapCellPosition: GeographicMapCellPosition = geographicMapCellPosition
            let tiledLayer: AllBinaryTiledLayer = geographicMapInterfaceArray[0].getAllBinaryTiledLayer()
            if possibleStepGeographicMapCellPosition.getColumn() > 0 and possibleStepGeographicMapCellPosition.getRow() > 0 and possibleStepGeographicMapCellPosition.getColumn() < tiledLayer.getColumns() and possibleStepGeographicMapCellPosition.getRow() < tiledLayer.getRows():
                this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
                let hasSolidBlock: bool = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
                let hasOffMap: bool = this.isOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray)
                if hasSolidBlock or hasOffMap:
                    this.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
                    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
                else:
                    this.previousGeographicMapCellPosition = possibleStepGeographicMapCellPosition
                    return possibleStepGeographicMapCellPosition
        else:
            discard
        this.previousGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
        return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION

method moveAndLand*(this: GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], geographicMapCellPosition: GeographicMapCellPosition, velocityProperties: VelocityProperties, layer: AllBinaryLayer, x: int32, y: int32) =
        if (not jSame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)):
            let topViewCharacterInterface: TopViewCharacterInterface = (TopViewCharacterInterface(JObject(layer)))
            topViewCharacterInterface.terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y)
            discard
        else:
            discard

method move*(this: GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], velocityProperties: VelocityProperties, layer: AllBinaryLayer, x: int32, y: int32): bool {.discardable.} =
        let geographicMapCellPosition: GeographicMapCellPosition = this.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
        this.moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y)
        if (jSame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)):
            return false
        else:
            return true

method left*(this: GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], velocityProperties: VelocityProperties, layer: AllBinaryLayer) =
        let geographicMapCellPosition: GeographicMapCellPosition = this.getLeftPosition(geographicMapInterfaceArray, layer)
        if (not jSame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)):
            let possibleStepGeographicMapCellPosition: GeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() -% 1)
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            let hasSolidBlock: bool = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            if hasSolidBlock:
                if this.autoStepBlocks:
                    let topViewCharacterInterface: TopViewCharacterInterface = (TopViewCharacterInterface(JObject(layer)))
                    topViewCharacterInterface.leftp()
                    discard
                else:
                    velocityProperties.getVelocityXBasicDecimalP().setint(0)
            else:
                let topViewCharacterInterface: TopViewCharacterInterface = (TopViewCharacterInterface(JObject(layer)))
                topViewCharacterInterface.leftp()

method right*(this: GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray: JArray[BasicGeographicMap], geographicMapCellTypeArray: JArray[GeographicMapCellType], velocityProperties: VelocityProperties, layer: AllBinaryLayer) =
        let geographicMapCellPosition: GeographicMapCellPosition = this.getRightPosition(geographicMapInterfaceArray, layer)
        if (not jSame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)):
            let possibleStepGeographicMapCellPosition: GeographicMapCellPosition = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow() -% 1)
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            let hasSolidBlock: bool = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            if hasSolidBlock:
                if this.autoStepBlocks:
                    let topViewCharacterInterface: TopViewCharacterInterface = (TopViewCharacterInterface(JObject(layer)))
                    topViewCharacterInterface.rightp()
                    discard
                else:
                    velocityProperties.getVelocityXBasicDecimalP().setint(0)
            else:
                let topViewCharacterInterface: TopViewCharacterInterface = (TopViewCharacterInterface(JObject(layer)))
                topViewCharacterInterface.rightp()

when declared(newGeographicMapTopViewGameLayerBehavior2Hook3):
    newGeographicMapTopViewGameLayerBehavior2Hook3 = proc (maxGravityActionIndex: int32, autoStepBlocks: bool, offsetY: int32): GeographicMapTopViewLayerBehavior = newGeographicMapTopViewGameLayerBehavior2(maxGravityActionIndex, autoStepBlocks, offsetY)

