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
# package org.allbinary.media.graphics.geography.map.racetrack

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory as GeographicMapCellPositionBaseFactoryModule
export GeographicMapCellPositionBaseFactoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactoryInterface as GeographicMapCellPositionFactoryInterfaceModule
export GeographicMapCellPositionFactoryInterfaceModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory as GeographicMapCellTypeFactoryModule
export GeographicMapCellTypeFactoryModule
import org/allbinary/media/graphics/geography/map/racetrack/BaseRaceTrackGeographicMap as BaseRaceTrackGeographicMapModule
export BaseRaceTrackGeographicMapModule
import org/allbinary/media/graphics/geography/map/racetrack/CustomMapGeneratorBase as CustomMapGeneratorBaseModule
export CustomMapGeneratorBaseModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackInfo as RaceTrackInfoModule
export RaceTrackInfoModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackData as RaceTrackDataModule
export RaceTrackDataModule
import org/allbinary/media/graphics/geography/map/racetrack/AllBinaryTiledLayerFactoryInterface as AllBinaryTiledLayerFactoryInterfaceModule
export AllBinaryTiledLayerFactoryInterfaceModule
import org/allbinary/media/graphics/geography/map/racetrack/CustomMapGeneratorBaseFactory as CustomMapGeneratorBaseFactoryModule
export CustomMapGeneratorBaseFactoryModule

type
    RaceTrackGeographicMap* = ref object of BaseRaceTrackGeographicMap
        customMapGenerator*: CustomMapGeneratorBase

proc newRaceTrackGeographicMap*(raceTrackInfo: RaceTrackInfo, raceTrackData: RaceTrackData, tiledLayerFactoryInterface: AllBinaryTiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface: GeographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory: GeographicMapCellPositionBaseFactory, geographicMapCellTypeFactory: GeographicMapCellTypeFactory, customMapGeneratorBaseFactory: CustomMapGeneratorBaseFactory): RaceTrackGeographicMap
proc initRaceTrackGeographicMap*(this: RaceTrackGeographicMap, raceTrackInfo: RaceTrackInfo, raceTrackData: RaceTrackData, tiledLayerFactoryInterface: AllBinaryTiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface: GeographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory: GeographicMapCellPositionBaseFactory, geographicMapCellTypeFactory: GeographicMapCellTypeFactory, customMapGeneratorBaseFactory: CustomMapGeneratorBaseFactory)
method getCustomMapGenerator*(this: RaceTrackGeographicMap): CustomMapGeneratorBase {.base, discardable.}
method isValid*(this: RaceTrackGeographicMap, geographicMapCellPosition: GeographicMapCellPosition): bool {.base, discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/media/graphics/geography/map/racetrack/BasicGeographicMapFactory as BasicGeographicMapFactoryModule
export BasicGeographicMapFactoryModule


# Java field initializers run after the base initializer
proc initFieldsRaceTrackGeographicMap(this: RaceTrackGeographicMap) =
    
    discard

proc initRaceTrackGeographicMap*(this: RaceTrackGeographicMap, raceTrackInfo: RaceTrackInfo, raceTrackData: RaceTrackData, tiledLayerFactoryInterface: AllBinaryTiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface: GeographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory: GeographicMapCellPositionBaseFactory, geographicMapCellTypeFactory: GeographicMapCellTypeFactory, customMapGeneratorBaseFactory: CustomMapGeneratorBaseFactory) =
        initBaseRaceTrackGeographicMap(this, raceTrackInfo, raceTrackData, tiledLayerFactoryInterface.getInstance(raceTrackInfo, raceTrackData), newBasicGeographicMapFactory().getInstance(raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellTypeFactory), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)
        this.initFieldsRaceTrackGeographicMap()
        this.customMapGenerator = customMapGeneratorBaseFactory.create(this)

proc newRaceTrackGeographicMap*(raceTrackInfo: RaceTrackInfo, raceTrackData: RaceTrackData, tiledLayerFactoryInterface: AllBinaryTiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface: GeographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory: GeographicMapCellPositionBaseFactory, geographicMapCellTypeFactory: GeographicMapCellTypeFactory, customMapGeneratorBaseFactory: CustomMapGeneratorBaseFactory): RaceTrackGeographicMap =
    result = jnewNamed(RaceTrackGeographicMap(), "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap")
    initRaceTrackGeographicMap(result, raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory, customMapGeneratorBaseFactory)

method getCustomMapGenerator*(this: RaceTrackGeographicMap): CustomMapGeneratorBase {.base, discardable.} =
        return this.customMapGenerator

method isValid*(this: RaceTrackGeographicMap, geographicMapCellPosition: GeographicMapCellPosition): bool {.base, discardable.} =
        let customMapArray: JArray[JArray[int32]] = this.customMapGenerator.getCustomMapArray()
        if geographicMapCellPosition.getColumn() >= customMapArray[0].length:
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Column: ")
            stringBuffer.appendint(geographicMapCellPosition.getColumn())
            stringBuffer.append(" not in: ")
            stringBuffer.appendint(customMapArray[0].length)
            this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID)
            if geographicMapCellPosition.getColumn() == customMapArray[0].length:
                return true
            else:
                return false
        elif geographicMapCellPosition.getRow() > customMapArray.length:
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Row: ")
            stringBuffer.appendint(geographicMapCellPosition.getRow())
            stringBuffer.append(" not in: ")
            stringBuffer.appendint(customMapArray.length)
            this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID)
            if geographicMapCellPosition.getRow() == customMapArray.length:
                return true
            else:
                return false
        return true

when declared(newRaceTrackGeographicMapHook7):
    newRaceTrackGeographicMapHook7 = proc (raceTrackInfo: RaceTrackInfo, raceTrackData: RaceTrackData, tiledLayerFactoryInterface: AllBinaryTiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface: GeographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory: GeographicMapCellPositionBaseFactory, geographicMapCellTypeFactory: GeographicMapCellTypeFactory, customMapGeneratorBaseFactory: CustomMapGeneratorBaseFactory): BaseRaceTrackGeographicMap = newRaceTrackGeographicMap(raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory, customMapGeneratorBaseFactory)

