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
# package org.allbinary.media.graphics.geography.map

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPositionBaseFactory as GeographicMapCellPositionBaseFactoryModule
export GeographicMapCellPositionBaseFactoryModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory as BasicGeographicMapCellPositionFactoryModule
export BasicGeographicMapCellPositionFactoryModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule

type
    GeographicMapCellPositionFactory* = ref object of GeographicMapCellPositionBaseFactory
        logUtil*: LogUtil

proc newGeographicMapCellPositionFactory*(): GeographicMapCellPositionFactory
method getInstance*(this: GeographicMapCellPositionFactory, geographicMapInterface: BasicGeographicMap): BasicGeographicMapCellPositionFactory {.discardable.}
proc getHashtable*(t: typedesc[GeographicMapCellPositionFactory]): ABHashtable {.discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/game/layer/AllBinaryTiledLayer as AllBinaryTiledLayerModule
export AllBinaryTiledLayerModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule

var GeographicMapCellPositionFactory_hashtableValue: ABHashtable
var GeographicMapCellPositionFactory_hashtableSet = false
var GeographicMapCellPositionFactory_hashtableFailed = false
proc hashtable*(t: typedesc[GeographicMapCellPositionFactory]): ABHashtable =
    if not GeographicMapCellPositionFactory_hashtableSet:
        GeographicMapCellPositionFactory_hashtableSet = true
        try:
            GeographicMapCellPositionFactory_hashtableValue = StdUtil.getInstance().createHashtable()
        except JException:
            GeographicMapCellPositionFactory_hashtableFailed = true
            raise
    elif GeographicMapCellPositionFactory_hashtableFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GeographicMapCellPositionFactory")
    GeographicMapCellPositionFactory_hashtableValue


# Java field initializers run after the base initializer
proc initFieldsGeographicMapCellPositionFactory(this: GeographicMapCellPositionFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initGeographicMapCellPositionFactory*(this: GeographicMapCellPositionFactory) =
    initGeographicMapCellPositionBaseFactory(this)
    this.initFieldsGeographicMapCellPositionFactory()

proc newGeographicMapCellPositionFactory*(): GeographicMapCellPositionFactory =
    result = jnewNamed(GeographicMapCellPositionFactory(), "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactory")
    initGeographicMapCellPositionFactory(result)

method getInstance*(this: GeographicMapCellPositionFactory, geographicMapInterface: BasicGeographicMap): BasicGeographicMapCellPositionFactory {.discardable.} =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        let allBinaryTiledLayer: AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        var geographicMapCellPositionFactoryCanBeNull: JObject = GeographicMapCellPositionFactory.hashtable.get(allBinaryTiledLayer.getDataId())
        if (jIsNil(geographicMapCellPositionFactoryCanBeNull)):
            this.logUtil.putF(newStringMaker().append("Creating GeographicMapCellPositionFactory for TileLayer: ").appendint(allBinaryTiledLayer.getDataId().intValue()).toString(), this, commonStrings.GET_INSTANCE)
            geographicMapCellPositionFactoryCanBeNull = newBasicGeographicMapCellPositionFactory(geographicMapInterface)
            GeographicMapCellPositionFactory.hashtable.put(allBinaryTiledLayer.getDataId(), geographicMapCellPositionFactoryCanBeNull)
            return BasicGeographicMapCellPositionFactory(JObject(geographicMapCellPositionFactoryCanBeNull))
        else:
            this.logUtil.putF(newStringMaker().append("Reusing GeographicMapCellPositionFactory for TileLayer: ").appendint(allBinaryTiledLayer.getDataId().intValue()).toString(), this, commonStrings.GET_INSTANCE)
            return BasicGeographicMapCellPositionFactory(JObject(geographicMapCellPositionFactoryCanBeNull))

proc getHashtable*(t: typedesc[GeographicMapCellPositionFactory]): ABHashtable {.discardable.} =
        return GeographicMapCellPositionFactory.hashtable

when defined(jStaticCheck):
    proc jStaticCheckGeographicMapCellPositionFactory() {.used.} =
        discard GeographicMapCellPositionFactory.getHashtable()
        discard GeographicMapCellPositionFactory.hashtable


when defined(jClinits):
    proc jclinitGeographicMapCellPositionFactory*() =
        discard GeographicMapCellPositionFactory.hashtable


when declared(newGeographicMapCellPositionFactoryHook0):
    newGeographicMapCellPositionFactoryHook0 = proc (): GeographicMapCellPositionBaseFactory = newGeographicMapCellPositionFactory()

