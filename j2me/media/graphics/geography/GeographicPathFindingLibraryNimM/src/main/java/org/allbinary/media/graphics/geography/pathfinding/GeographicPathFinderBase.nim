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
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/media/graphics/geography/pathfinding/MultipassState as MultipassStateModule
export MultipassStateModule

type
    GeographicPathFinderBase* = ref object of JObject
        commonStrings*: CommonStrings

proc newGeographicPathFinderBase*(): GeographicPathFinderBase
method searchTotalPath*(this: GeographicPathFinderBase, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList, totalPaths: int32): BasicArrayList {.base, discardable.}
method searchTotalPathN*(this: GeographicPathFinderBase, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList, totalPaths: int32, multipassState: MultipassState): BasicArrayList {.base, discardable.}


var GeographicPathFinderBase_NULL_GEOGRAPHIC_PATH_FINDER_BASEValue: GeographicPathFinderBase
var GeographicPathFinderBase_NULL_GEOGRAPHIC_PATH_FINDER_BASESet = false
var GeographicPathFinderBase_NULL_GEOGRAPHIC_PATH_FINDER_BASEFailed = false
proc NULL_GEOGRAPHIC_PATH_FINDER_BASE*(t: typedesc[GeographicPathFinderBase]): GeographicPathFinderBase =
    if not GeographicPathFinderBase_NULL_GEOGRAPHIC_PATH_FINDER_BASESet:
        GeographicPathFinderBase_NULL_GEOGRAPHIC_PATH_FINDER_BASESet = true
        try:
            GeographicPathFinderBase_NULL_GEOGRAPHIC_PATH_FINDER_BASEValue = newGeographicPathFinderBase()
        except JException:
            GeographicPathFinderBase_NULL_GEOGRAPHIC_PATH_FINDER_BASEFailed = true
            raise
    elif GeographicPathFinderBase_NULL_GEOGRAPHIC_PATH_FINDER_BASEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GeographicPathFinderBase")
    GeographicPathFinderBase_NULL_GEOGRAPHIC_PATH_FINDER_BASEValue


# Java field initializers run after the base initializer
proc initFieldsGeographicPathFinderBase(this: GeographicPathFinderBase) =
    this.commonStrings = CommonStrings.getInstance()
    discard

proc initGeographicPathFinderBase*(this: GeographicPathFinderBase) =
    this.initFieldsGeographicPathFinderBase()

proc newGeographicPathFinderBase*(): GeographicPathFinderBase =
    result = jnewNamed(GeographicPathFinderBase(), "org.allbinary.media.graphics.geography.pathfinding.GeographicPathFinderBase")
    initGeographicPathFinderBase(result)

method searchTotalPath*(this: GeographicPathFinderBase, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList, totalPaths: int32): BasicArrayList {.base, discardable.} =
        raise newJException("RuntimeException", "")

method searchTotalPathN*(this: GeographicPathFinderBase, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList, totalPaths: int32, multipassState: MultipassState): BasicArrayList {.base, discardable.} =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckGeographicPathFinderBase() {.used.} =
        discard GeographicPathFinderBase.NULL_GEOGRAPHIC_PATH_FINDER_BASE


when defined(jClinits):
    proc jclinitGeographicPathFinderBase*() =
        discard GeographicPathFinderBase.NULL_GEOGRAPHIC_PATH_FINDER_BASE


