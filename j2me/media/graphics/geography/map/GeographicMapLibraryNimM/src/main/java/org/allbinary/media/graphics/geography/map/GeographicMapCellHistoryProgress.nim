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
import org/allbinary/media/graphics/geography/map/GeographicMapCellHistoryProgressBase as GeographicMapCellHistoryProgressBaseModule
export GeographicMapCellHistoryProgressBaseModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellHistory as GeographicMapCellHistoryModule
export GeographicMapCellHistoryModule

type
    GeographicMapCellHistoryProgress* = ref object of GeographicMapCellHistoryProgressBase
        totalVisitedArray*: JArray[int32]
        geographicMapCellHistoryArray*: JArray[GeographicMapCellHistory]

proc newGeographicMapCellHistoryProgress*(geographicMapCellHistoryArray: JArray[GeographicMapCellHistory]): GeographicMapCellHistoryProgress
proc initGeographicMapCellHistoryProgress*(this: GeographicMapCellHistoryProgress, geographicMapCellHistoryArray: JArray[GeographicMapCellHistory])
method init*(this: GeographicMapCellHistoryProgress)
method isAnyProgress*(this: GeographicMapCellHistoryProgress): bool {.discardable.}

import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule


# Java field initializers run after the base initializer
proc initFieldsGeographicMapCellHistoryProgress(this: GeographicMapCellHistoryProgress) =
    this.totalVisitedArray = NullUtil.getInstance().NULL_INT_ARRAY
    this.geographicMapCellHistoryArray = GeographicMapCellHistory.NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY
    discard

proc initGeographicMapCellHistoryProgress*(this: GeographicMapCellHistoryProgress, geographicMapCellHistoryArray: JArray[GeographicMapCellHistory]) =
        initGeographicMapCellHistoryProgressBase(this)
        this.initFieldsGeographicMapCellHistoryProgress()
        this.geographicMapCellHistoryArray = geographicMapCellHistoryArray
        this.init()

proc newGeographicMapCellHistoryProgress*(geographicMapCellHistoryArray: JArray[GeographicMapCellHistory]): GeographicMapCellHistoryProgress =
    result = jnewNamed(GeographicMapCellHistoryProgress(), "org.allbinary.media.graphics.geography.map.GeographicMapCellHistoryProgress")
    initGeographicMapCellHistoryProgress(result, geographicMapCellHistoryArray)

method init*(this: GeographicMapCellHistoryProgress) =
        this.totalVisitedArray = newJArray[int32](this.geographicMapCellHistoryArray.length, default(int32))

method isAnyProgress*(this: GeographicMapCellHistoryProgress): bool {.discardable.} =
        var isProgressing: bool = false
        var size: int32 = this.geographicMapCellHistoryArray.length
        var currentTotalVisited: int32 = 0
        var totalVisited: int32 = 0
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                totalVisited = this.geographicMapCellHistoryArray[index].getTotalVisited()
                currentTotalVisited = this.totalVisitedArray[index]
                if currentTotalVisited < totalVisited:
                    isProgressing = true
                    this.totalVisitedArray[index] = totalVisited
        return isProgressing

when declared(newGeographicMapCellHistoryProgressHook1):
    newGeographicMapCellHistoryProgressHook1 = proc (geographicMapCellHistoryArray: JArray[GeographicMapCellHistory]): GeographicMapCellHistoryProgressBase = newGeographicMapCellHistoryProgress(geographicMapCellHistoryArray)

