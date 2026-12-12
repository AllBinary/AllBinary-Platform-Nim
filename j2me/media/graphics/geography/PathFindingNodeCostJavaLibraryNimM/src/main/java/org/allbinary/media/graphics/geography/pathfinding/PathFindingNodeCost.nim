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
# package org.allbinary.media.graphics.geography.pathfinding

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingNode as PathFindingNodeModule
export PathFindingNodeModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfo as PathFindingNodeCostInfoModule
export PathFindingNodeCostInfoModule

type
    PathFindingNodeCost* = ref object of PathFindingNode
        commonSeps*: CommonSeps
        pathFindingNodeCostInfoP*: PathFindingNodeCostInfo

proc newPathFindingNodeCost*(parent: JObject, geographicMapCellPosition: GeographicMapCellPosition, pathFindingNodeCostInfo: PathFindingNodeCostInfo): PathFindingNodeCost
proc initPathFindingNodeCost*(this: PathFindingNodeCost, parent: JObject, geographicMapCellPosition: GeographicMapCellPosition, pathFindingNodeCostInfo: PathFindingNodeCostInfo)
method getPathFindingNodeCostInfo*(this: PathFindingNodeCost): PathFindingNodeCostInfo {.base, discardable.}
method setPathFindingNodeCostInfo*(this: PathFindingNodeCost, pathFindingNodeCostInfo: PathFindingNodeCostInfo) {.base.}
method compareTo*(this: PathFindingNodeCost, pathFindingNodeCost: PathFindingNodeCost): int32 {.discardable.}
method toString*(this: PathFindingNodeCost): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule

var PathFindingNodeCost_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYValue: JArray[JArray[PathFindingNodeCost]]
var PathFindingNodeCost_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYSet = false
var PathFindingNodeCost_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYFailed = false
proc NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY*(t: typedesc[PathFindingNodeCost]): JArray[JArray[PathFindingNodeCost]] =
    if not PathFindingNodeCost_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYSet:
        PathFindingNodeCost_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYSet = true
        try:
            PathFindingNodeCost_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYValue = newJArrayOf[JArray[PathFindingNodeCost]](0, proc (): JArray[PathFindingNodeCost] = newJArray[PathFindingNodeCost](0, default(PathFindingNodeCost)))
        except JException:
            PathFindingNodeCost_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYFailed = true
            raise
    elif PathFindingNodeCost_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PathFindingNodeCost")
    PathFindingNodeCost_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYValue


# Java field initializers run after the base initializer
proc initFieldsPathFindingNodeCost(this: PathFindingNodeCost) =
    this.commonSeps = CommonSeps.getInstance()
    
    discard

proc initPathFindingNodeCost*(this: PathFindingNodeCost, parent: JObject, geographicMapCellPosition: GeographicMapCellPosition, pathFindingNodeCostInfo: PathFindingNodeCostInfo) =
        initPathFindingNode(this, parent, geographicMapCellPosition)
        this.initFieldsPathFindingNodeCost()
        this.pathFindingNodeCostInfoP = pathFindingNodeCostInfo
        if (jIsNil(this.geographicMapCellPosition)):
            raise newJException("Exception", "No GeographicMapCellPosition")
        if (jIsNil(this.getPathFindingNodeCostInfo())):
            raise newJException("Exception", "No PathFindingNodeCostInfo")

proc newPathFindingNodeCost*(parent: JObject, geographicMapCellPosition: GeographicMapCellPosition, pathFindingNodeCostInfo: PathFindingNodeCostInfo): PathFindingNodeCost =
    result = jnewNamed(PathFindingNodeCost(), "org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCost")
    initPathFindingNodeCost(result, parent, geographicMapCellPosition, pathFindingNodeCostInfo)

method getPathFindingNodeCostInfo*(this: PathFindingNodeCost): PathFindingNodeCostInfo {.base, discardable.} =
        return this.pathFindingNodeCostInfoP

method setPathFindingNodeCostInfo*(this: PathFindingNodeCost, pathFindingNodeCostInfo: PathFindingNodeCostInfo) {.base.} =
        this.pathFindingNodeCostInfoP = pathFindingNodeCostInfo

method compareTo*(this: PathFindingNodeCost, pathFindingNodeCost: PathFindingNodeCost): int32 {.discardable.} =
        return this.pathFindingNodeCostInfoP.compareTo(pathFindingNodeCost.pathFindingNodeCostInfoP)

method toString*(this: PathFindingNodeCost): string {.discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(jClassName(this))
        stringBuffer.append(CommonLabels.getInstance().COLON_SEP)
        stringBuffer.append(this.getPathFindingNodeCostInfo().toString())
        stringBuffer.append(" Path: ")
        stringBuffer.append(this.geographicMapCellPosition.toString())
        var pathFindingNode: PathFindingNode = PathFindingNode(JObject(this.parent))
        while (not jIsNil(pathFindingNode)):
            stringBuffer.append(pathFindingNode.geographicMapCellPosition.toString())
            stringBuffer.append(this.commonSeps.SPACE)
            pathFindingNode = PathFindingNode(JObject(pathFindingNode.parent))
        return stringBuffer.toString()

when defined(jStaticCheck):
    proc jStaticCheckPathFindingNodeCost() {.used.} =
        discard PathFindingNodeCost.NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY


when defined(jClinits):
    proc jclinitPathFindingNodeCost*() =
        discard PathFindingNodeCost.NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY


when declared(newPathFindingNodeCostHook3):
    newPathFindingNodeCostHook3 = proc (parent: JObject, geographicMapCellPosition: GeographicMapCellPosition, pathFindingNodeCostInfo: PathFindingNodeCostInfo): PathFindingNode = newPathFindingNodeCost(parent, geographicMapCellPosition, pathFindingNodeCostInfo)

