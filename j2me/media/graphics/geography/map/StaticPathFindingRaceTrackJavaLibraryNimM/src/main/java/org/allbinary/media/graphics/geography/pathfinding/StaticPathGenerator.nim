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
# package org.allbinary.media.graphics.geography.pathfinding

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory as BasicGeographicMapCellPositionFactoryModule
export BasicGeographicMapCellPositionFactoryModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellHistory as GeographicMapCellHistoryModule
export GeographicMapCellHistoryModule
import org/allbinary/util/BasicArrayListUtil as BasicArrayListUtilModule
export BasicArrayListUtilModule
import org/allbinary/media/graphics/geography/pathfinding/PathGeneratorInterface as PathGeneratorInterfaceModule
export PathGeneratorInterfaceModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingInfo as PathFindingInfoModule
export PathFindingInfoModule

type
    StaticPathGenerator* = ref object of PathGeneratorInterface
        logUtil*: LogUtil
        basicArrayListUtil*: BasicArrayListUtil

proc newStaticPathGenerator*(): StaticPathGenerator
proc initStaticPathGenerator*(this: StaticPathGenerator)
method init*(this: StaticPathGenerator, geographicMapInterface: JObject, totalPaths: int32) {.base.}
method getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList*(this: StaticPathGenerator, geographicMapCellPositionFactory: BasicGeographicMapCellPositionFactory, pathList: BasicArrayList): BasicArrayList {.base, discardable.}
method createList*(this: StaticPathGenerator, geographicMapInterface: BasicGeographicMap, geographicMapCellHistory: GeographicMapCellHistory, pathFindingInfo: PathFindingInfo, totalPaths: int32): BasicArrayList {.discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/graphics/CellPosition as CellPositionModule
export CellPositionModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/math/SmallIntegerSingletonFactory as SmallIntegerSingletonFactoryModule
export SmallIntegerSingletonFactoryModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/map/PathData as PathDataModule
export PathDataModule
import org/allbinary/media/graphics/geography/pathfinding/PathCacheFactory as PathCacheFactoryModule
export PathCacheFactoryModule


# Java field initializers run after the base initializer
proc initFieldsStaticPathGenerator(this: StaticPathGenerator) =
    this.logUtil = LogUtil.getInstance()
    this.basicArrayListUtil = BasicArrayListUtil.getInstance()
    discard

proc initStaticPathGenerator*(this: StaticPathGenerator) =
        this.initFieldsStaticPathGenerator()
        PreLogUtil.put("Using Static Path Finding", this, CommonStrings.getInstance().CONSTRUCTOR)

proc newStaticPathGenerator*(): StaticPathGenerator =
    result = jnewNamed(StaticPathGenerator(), "org.allbinary.media.graphics.geography.pathfinding.StaticPathGenerator")
    initStaticPathGenerator(result)

method init*(this: StaticPathGenerator, geographicMapInterface: JObject, totalPaths: int32) {.base.} =
        discard

method getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList*(this: StaticPathGenerator, geographicMapCellPositionFactory: BasicGeographicMapCellPositionFactory, pathList: BasicArrayList): BasicArrayList {.base, discardable.} =
        let list: BasicArrayList = newBasicArrayListD()
        let size: int32 = pathList.size()
        var basicGeographicMapCellPosition: CellPosition = nil
        var geographicMapCellPosition: GeographicMapCellPosition = nil
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                basicGeographicMapCellPosition = CellPosition(JObject(pathList.get(index)))
                geographicMapCellPosition = geographicMapCellPositionFactory.getAt(basicGeographicMapCellPosition.getColumn(), basicGeographicMapCellPosition.getRow())
                list.add(geographicMapCellPosition)
        return list

method createList*(this: StaticPathGenerator, geographicMapInterface: BasicGeographicMap, geographicMapCellHistory: GeographicMapCellHistory, pathFindingInfo: PathFindingInfo, totalPaths: int32): BasicArrayList {.discardable.} =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        try:
            let pathCacheFactory: PathCacheFactory = PathCacheFactory.getInstance()
            let mapIdInteger: int32 = jUnboxInteger(geographicMapInterface.getAllBinaryTiledLayer().getDataId())
            var list: BasicArrayList = pathCacheFactory.getOrCreate(mapIdInteger)
            if (jSame(list, this.basicArrayListUtil.getImmutableInstance())):
                list = newBasicArrayListD()
                let smallIntegerSingletonFactory: SmallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance()
                let geographicMapCellPositionFactory: BasicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
                let id: int32 = PathData.getInstance().OFFSET +% mapIdInteger.intValue()
                let basicList: BasicArrayList = pathCacheFactory.getOrCreate(smallIntegerSingletonFactory.getAt(id))
                let size: int32 = basicList.size()
                var pathList: BasicArrayList = nil
                block:
                    var index: int32 = 0
                    while index < size:
                        defer: index = index +% 1
                        pathList = this.getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList(geographicMapCellPositionFactory, BasicArrayList(JObject(basicList.get(index))))
                        list.add(pathList)
                pathCacheFactory.add(mapIdInteger, list)
                pathCacheFactory.remove(smallIntegerSingletonFactory.getAt(id))
            this.logUtil.putF(newStringMaker().append("Using Cached Path(s): ").append(StringUtil.getInstance().toString(list)).toString(), this, commonStrings.GET_INSTANCE)
            return list
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return newBasicArrayListD()

