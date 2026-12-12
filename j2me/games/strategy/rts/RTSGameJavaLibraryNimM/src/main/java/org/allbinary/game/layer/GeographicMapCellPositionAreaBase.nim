#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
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
import org/allbinary/media/graphics/geography/map/BasicGeographicMap as BasicGeographicMapModule
export BasicGeographicMapModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/layer/GeographicMapCellPositionAreaInterface as GeographicMapCellPositionAreaInterfaceModule
export GeographicMapCellPositionAreaInterfaceModule

type
    GeographicMapCellPositionAreaBase* = ref object of GeographicMapCellPositionAreaInterface

proc newGeographicMapCellPositionAreaBase*(): GeographicMapCellPositionAreaBase
method getNextSurroundingGeographicMapCellPosition*(this: GeographicMapCellPositionAreaBase): GeographicMapCellPosition {.discardable.}
method getOccupyingGeographicMapCellPositionList*(this: GeographicMapCellPositionAreaBase): BasicArrayList {.discardable.}
method getSurroundingGeographicMapCellPositionList*(this: GeographicMapCellPositionAreaBase): BasicArrayList {.discardable.}
method update*(this: GeographicMapCellPositionAreaBase, geographicMapInterface: BasicGeographicMap)


var GeographicMapCellPositionAreaBase_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASEValue: GeographicMapCellPositionAreaBase
var GeographicMapCellPositionAreaBase_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASESet = false
var GeographicMapCellPositionAreaBase_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASEFailed = false
proc NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE*(t: typedesc[GeographicMapCellPositionAreaBase]): GeographicMapCellPositionAreaBase =
    if not GeographicMapCellPositionAreaBase_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASESet:
        GeographicMapCellPositionAreaBase_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASESet = true
        try:
            GeographicMapCellPositionAreaBase_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASEValue = newGeographicMapCellPositionAreaBase()
        except JException:
            GeographicMapCellPositionAreaBase_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASEFailed = true
            raise
    elif GeographicMapCellPositionAreaBase_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GeographicMapCellPositionAreaBase")
    GeographicMapCellPositionAreaBase_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASEValue


proc initGeographicMapCellPositionAreaBase*(this: GeographicMapCellPositionAreaBase) =
    discard

proc newGeographicMapCellPositionAreaBase*(): GeographicMapCellPositionAreaBase =
    result = jnewNamed(GeographicMapCellPositionAreaBase(), "org.allbinary.game.layer.GeographicMapCellPositionAreaBase")
    initGeographicMapCellPositionAreaBase(result)

method getNextSurroundingGeographicMapCellPosition*(this: GeographicMapCellPositionAreaBase): GeographicMapCellPosition {.discardable.} =
        raise newJException("RuntimeException", "")

method getOccupyingGeographicMapCellPositionList*(this: GeographicMapCellPositionAreaBase): BasicArrayList {.discardable.} =
        raise newJException("RuntimeException", "")

method getSurroundingGeographicMapCellPositionList*(this: GeographicMapCellPositionAreaBase): BasicArrayList {.discardable.} =
        raise newJException("RuntimeException", "")

method update*(this: GeographicMapCellPositionAreaBase, geographicMapInterface: BasicGeographicMap) =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckGeographicMapCellPositionAreaBase() {.used.} =
        discard GeographicMapCellPositionAreaBase.NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE


when defined(jClinits):
    proc jclinitGeographicMapCellPositionAreaBase*() =
        discard GeographicMapCellPositionAreaBase.NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE


