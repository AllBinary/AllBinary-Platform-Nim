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
import org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoData as PathFindingNodeCostInfoDataModule
export PathFindingNodeCostInfoDataModule

type
    PathFindingNodeCostInfo* = ref object of Comparable
        pathFindingNodeCostInfoData*: PathFindingNodeCostInfoData
        costFromStartP*: int64
        costToEndP*: int64
        totalCostP*: int64

proc newPathFindingNodeCostInfo*(costFromStart: int64, costToGoal: int64): PathFindingNodeCostInfo
proc initPathFindingNodeCostInfo*(this: PathFindingNodeCostInfo, costFromStart: int64, costToGoal: int64)
method setCostToEnd*(this: PathFindingNodeCostInfo, costToEnd: int64) {.base.}
method setTotalCost*(this: PathFindingNodeCostInfo, totalCost: int64) {.base.}
method setCalculatedTotalCost*(this: PathFindingNodeCostInfo) {.base.}
method setCostFromStart*(this: PathFindingNodeCostInfo, cost: int64) {.base.}
method addCostFromStart*(this: PathFindingNodeCostInfo, cost: int64) {.base.}
method compareTo*(this: PathFindingNodeCostInfo, pathFindingNodeCostInfo: PathFindingNodeCostInfo): int32 {.discardable.}
method toString*(this: PathFindingNodeCostInfo): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule


# Java field initializers run after the base initializer
proc initFieldsPathFindingNodeCostInfo(this: PathFindingNodeCostInfo) =
    this.pathFindingNodeCostInfoData = PathFindingNodeCostInfoData.getInstance()
    
    
    this.totalCostP = 0
    discard

proc initPathFindingNodeCostInfo*(this: PathFindingNodeCostInfo, costFromStart: int64, costToGoal: int64) =
        this.initFieldsPathFindingNodeCostInfo()
        this.costFromStartP = costFromStart
        this.costToEndP = costToGoal
        this.setCalculatedTotalCost()

proc newPathFindingNodeCostInfo*(costFromStart: int64, costToGoal: int64): PathFindingNodeCostInfo =
    result = PathFindingNodeCostInfo()
    initPathFindingNodeCostInfo(result, costFromStart, costToGoal)

method setCostToEnd*(this: PathFindingNodeCostInfo, costToEnd: int64) {.base.} =
        this.costToEndP = costToEnd

method setTotalCost*(this: PathFindingNodeCostInfo, totalCost: int64) {.base.} =
        this.totalCostP = totalCost

method setCalculatedTotalCost*(this: PathFindingNodeCostInfo) {.base.} =
        this.totalCostP = this.costFromStartP +% this.costToEndP
        if this.totalCostP > int64(this.pathFindingNodeCostInfoData.MAX_NODE_COST):
            raise newJException("Exception", "Max Cost Exceeded")

method setCostFromStart*(this: PathFindingNodeCostInfo, cost: int64) {.base.} =
        this.costFromStartP = cost

method addCostFromStart*(this: PathFindingNodeCostInfo, cost: int64) {.base.} =
        this.costFromStartP = this.costFromStartP +% cost

method compareTo*(this: PathFindingNodeCostInfo, pathFindingNodeCostInfo: PathFindingNodeCostInfo): int32 {.discardable.} =
        if this.totalCostP < pathFindingNodeCostInfo.totalCostP:
            return -1
        elif this.totalCostP > pathFindingNodeCostInfo.totalCostP:
            return 1
        return 0

method toString*(this: PathFindingNodeCostInfo): string {.discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(jClassName(this))
        stringBuffer.append(CommonLabels.getInstance().COLON_SEP)
        stringBuffer.append("CostFromStart: ")
        stringBuffer.appendlong(this.costFromStartP)
        stringBuffer.append(" CostToEnd: ")
        stringBuffer.appendlong(this.costToEndP)
        stringBuffer.append(" TotalCost: ")
        stringBuffer.appendlong(this.totalCostP)
        return stringBuffer.toString()

