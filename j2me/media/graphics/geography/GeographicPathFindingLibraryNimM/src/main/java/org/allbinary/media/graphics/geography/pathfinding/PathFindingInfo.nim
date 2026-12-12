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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingInfoInterface as PathFindingInfoInterfaceModule
export PathFindingInfoInterfaceModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingNodeCostInfoFactoryBase as PathFindingNodeCostInfoFactoryBaseModule
export PathFindingNodeCostInfoFactoryBaseModule
import org/allbinary/media/graphics/geography/pathfinding/GeographicPathFinderBase as GeographicPathFinderBaseModule
export GeographicPathFinderBaseModule
import org/allbinary/media/graphics/geography/pathfinding/PathFindingNode as PathFindingNodeModule
export PathFindingNodeModule

type
    PathFindingInfo* = ref object of PathFindingInfoInterface
        pathFinder*: GeographicPathFinderBase
        startPathFindingNodeList*: BasicArrayList
        endPathFindingNodeList*: BasicArrayList
        pathFindingNodeCostInfoFactoryInterface*: PathFindingNodeCostInfoFactoryBase

proc newPathFindingInfo*(pathFindingNodeCostInfoFactoryInterface: PathFindingNodeCostInfoFactoryBase, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList): PathFindingInfo
proc initPathFindingInfo*(this: PathFindingInfo, pathFindingNodeCostInfoFactoryInterface: PathFindingNodeCostInfoFactoryBase, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList)
method getStartPathFindingNodeList*(this: PathFindingInfo): BasicArrayList {.discardable.}
method getEndPathFindingNodeList*(this: PathFindingInfo): BasicArrayList {.discardable.}
method getPathFinder*(this: PathFindingInfo): GeographicPathFinderBase {.discardable.}
method addStartPathFindingNode*(this: PathFindingInfo, startPathFindingNode: PathFindingNode) {.base.}
method addEndPathFindingNode*(this: PathFindingInfo, endPathFindingNode: PathFindingNode) {.base.}
method setPathFinder*(this: PathFindingInfo, pathFinder: GeographicPathFinderBase) {.base.}
method getPathFindingNodeCostInfoFactoryInterface*(this: PathFindingInfo): PathFindingNodeCostInfoFactoryBase {.base, discardable.}

import org/allbinary/util/BasicArrayListUtil as BasicArrayListUtilModule
export BasicArrayListUtilModule

var PathFindingInfo_NULL_PATH_FINDING_INFOValue: PathFindingInfo
var PathFindingInfo_NULL_PATH_FINDING_INFOSet = false
var PathFindingInfo_NULL_PATH_FINDING_INFOFailed = false
proc NULL_PATH_FINDING_INFO*(t: typedesc[PathFindingInfo]): PathFindingInfo =
    if not PathFindingInfo_NULL_PATH_FINDING_INFOSet:
        PathFindingInfo_NULL_PATH_FINDING_INFOSet = true
        try:
            PathFindingInfo_NULL_PATH_FINDING_INFOValue = newPathFindingInfo(PathFindingNodeCostInfoFactoryBase.NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE, BasicArrayListUtil.getInstance().getImmutableInstance(), BasicArrayListUtil.getInstance().getImmutableInstance())
        except JException:
            PathFindingInfo_NULL_PATH_FINDING_INFOFailed = true
            raise
    elif PathFindingInfo_NULL_PATH_FINDING_INFOFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PathFindingInfo")
    PathFindingInfo_NULL_PATH_FINDING_INFOValue


# Java field initializers run after the base initializer
proc initFieldsPathFindingInfo(this: PathFindingInfo) =
    this.pathFinder = GeographicPathFinderBase.NULL_GEOGRAPHIC_PATH_FINDER_BASE
    
    
    
    discard

proc initPathFindingInfo*(this: PathFindingInfo, pathFindingNodeCostInfoFactoryInterface: PathFindingNodeCostInfoFactoryBase, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList) =
        this.initFieldsPathFindingInfo()
        this.pathFindingNodeCostInfoFactoryInterface = pathFindingNodeCostInfoFactoryInterface
        this.startPathFindingNodeList = startPathFindingNodeList
        this.endPathFindingNodeList = endPathFindingNodeList

proc newPathFindingInfo*(pathFindingNodeCostInfoFactoryInterface: PathFindingNodeCostInfoFactoryBase, startPathFindingNodeList: BasicArrayList, endPathFindingNodeList: BasicArrayList): PathFindingInfo =
    result = jnewNamed(PathFindingInfo(), "org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo")
    initPathFindingInfo(result, pathFindingNodeCostInfoFactoryInterface, startPathFindingNodeList, endPathFindingNodeList)

method getStartPathFindingNodeList*(this: PathFindingInfo): BasicArrayList {.discardable.} =
        return this.startPathFindingNodeList

method getEndPathFindingNodeList*(this: PathFindingInfo): BasicArrayList {.discardable.} =
        return this.endPathFindingNodeList

method getPathFinder*(this: PathFindingInfo): GeographicPathFinderBase {.discardable.} =
        return this.pathFinder

method addStartPathFindingNode*(this: PathFindingInfo, startPathFindingNode: PathFindingNode) {.base.} =
        this.startPathFindingNodeList.add(startPathFindingNode)

method addEndPathFindingNode*(this: PathFindingInfo, endPathFindingNode: PathFindingNode) {.base.} =
        this.endPathFindingNodeList.add(endPathFindingNode)

method setPathFinder*(this: PathFindingInfo, pathFinder: GeographicPathFinderBase) {.base.} =
        this.pathFinder = pathFinder

method getPathFindingNodeCostInfoFactoryInterface*(this: PathFindingInfo): PathFindingNodeCostInfoFactoryBase {.base, discardable.} =
        return this.pathFindingNodeCostInfoFactoryInterface

when defined(jStaticCheck):
    proc jStaticCheckPathFindingInfo() {.used.} =
        discard PathFindingInfo.NULL_PATH_FINDING_INFO


when defined(jClinits):
    proc jclinitPathFindingInfo*() =
        discard PathFindingInfo.NULL_PATH_FINDING_INFO


