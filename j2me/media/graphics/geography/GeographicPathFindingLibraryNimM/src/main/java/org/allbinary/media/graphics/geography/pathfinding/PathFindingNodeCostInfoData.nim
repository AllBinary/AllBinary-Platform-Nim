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

type
    PathFindingNodeCostInfoData* = ref object of JObject
        MAX_TOTAL_COST*: int32
        MAX_NODE_COST*: int32

proc newPathFindingNodeCostInfoData*(): PathFindingNodeCostInfoData
proc initPathFindingNodeCostInfoData*(this: PathFindingNodeCostInfoData)
proc getInstance*(t: typedesc[PathFindingNodeCostInfoData]): PathFindingNodeCostInfoData {.discardable.}


var PathFindingNodeCostInfoData_instanceValue: PathFindingNodeCostInfoData
var PathFindingNodeCostInfoData_instanceSet = false
var PathFindingNodeCostInfoData_instanceFailed = false
proc instance*(t: typedesc[PathFindingNodeCostInfoData]): PathFindingNodeCostInfoData =
    if not PathFindingNodeCostInfoData_instanceSet:
        PathFindingNodeCostInfoData_instanceSet = true
        try:
            PathFindingNodeCostInfoData_instanceValue = newPathFindingNodeCostInfoData()
        except JException:
            PathFindingNodeCostInfoData_instanceFailed = true
            raise
    elif PathFindingNodeCostInfoData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PathFindingNodeCostInfoData")
    PathFindingNodeCostInfoData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsPathFindingNodeCostInfoData(this: PathFindingNodeCostInfoData) =
    this.MAX_TOTAL_COST = Integer.MAX_VALUE
    this.MAX_NODE_COST = Integer.MAX_VALUE div 10000
    discard

proc getInstance*(t: typedesc[PathFindingNodeCostInfoData]): PathFindingNodeCostInfoData {.discardable.} =
        return PathFindingNodeCostInfoData.instance

proc initPathFindingNodeCostInfoData*(this: PathFindingNodeCostInfoData) =
        this.initFieldsPathFindingNodeCostInfoData()
        discard

proc newPathFindingNodeCostInfoData*(): PathFindingNodeCostInfoData =
    result = jnewNamed(PathFindingNodeCostInfoData(), "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoData")
    initPathFindingNodeCostInfoData(result)

when defined(jStaticCheck):
    proc jStaticCheckPathFindingNodeCostInfoData() {.used.} =
        discard PathFindingNodeCostInfoData.getInstance()
        discard PathFindingNodeCostInfoData.instance


when defined(jClinits):
    proc jclinitPathFindingNodeCostInfoData*() =
        discard PathFindingNodeCostInfoData.instance


