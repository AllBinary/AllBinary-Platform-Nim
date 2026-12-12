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
import org/allbinary/media/graphics/geography/map/BasicGeographicMapCellPositionFactory as BasicGeographicMapCellPositionFactoryModule
export BasicGeographicMapCellPositionFactoryModule
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule

type
    CachingGeographicMapCellPositionFactory* = ref object of BasicGeographicMapCellPositionFactory

proc newCachingGeographicMapCellPositionFactory*(geographicMapInterface: BasicGeographicMap): CachingGeographicMapCellPositionFactory
proc initCachingGeographicMapCellPositionFactory*(this: CachingGeographicMapCellPositionFactory, geographicMapInterface: BasicGeographicMap)
method createInstance*(this: CachingGeographicMapCellPositionFactory, i_column: int32, i_row: int32, width: int32, height: int32): GeographicMapCellPosition {.discardable.}

import org/allbinary/graphics/CellPosition as CellPositionModule
export CellPositionModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPositionFactory as GeographicMapCellPositionFactoryModule
export GeographicMapCellPositionFactoryModule


proc initCachingGeographicMapCellPositionFactory*(this: CachingGeographicMapCellPositionFactory, geographicMapInterface: BasicGeographicMap) =
        initBasicGeographicMapCellPositionFactory(this, geographicMapInterface)

proc newCachingGeographicMapCellPositionFactory*(geographicMapInterface: BasicGeographicMap): CachingGeographicMapCellPositionFactory =
    result = jnewNamed(CachingGeographicMapCellPositionFactory(), "org.allbinary.media.graphics.geography.map.CachingGeographicMapCellPositionFactory")
    initCachingGeographicMapCellPositionFactory(result, geographicMapInterface)

method createInstance*(this: CachingGeographicMapCellPositionFactory, i_column: int32, i_row: int32, width: int32, height: int32): GeographicMapCellPosition {.discardable.} =
        let hashtable: ABHashtable = GeographicMapCellPositionFactory.getHashtable()
        let cellPositionKey: string = CellPosition.toStringColRow(i_column, i_row)
        var cellPositionCanBeNull: JObject = JObject(JObject(hashtable.get(cellPositionKey)))
        if (jIsNil(cellPositionCanBeNull)):
            cellPositionCanBeNull = this.geographicMapCellPositionFactoryInterface.getInstance(this.geographicMapInterface, i_column, i_row, this.getColumns(), this.getRows(), width, height)
            this.geographicMapCellPositionArray[i_row][i_column] = GeographicMapCellPosition(JObject(cellPositionCanBeNull))
            hashtable.put(cellPositionKey, cellPositionCanBeNull)
        return GeographicMapCellPosition(JObject(cellPositionCanBeNull))

when declared(newCachingGeographicMapCellPositionFactoryHook1):
    newCachingGeographicMapCellPositionFactoryHook1 = proc (geographicMapInterface: BasicGeographicMap): BasicGeographicMapCellPositionFactory = newCachingGeographicMapCellPositionFactory(geographicMapInterface)

