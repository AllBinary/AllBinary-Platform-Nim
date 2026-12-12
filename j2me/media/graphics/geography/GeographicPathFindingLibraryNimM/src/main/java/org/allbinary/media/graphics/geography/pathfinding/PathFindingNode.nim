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
import org/allbinary/media/graphics/geography/map/GeographicMapCellPosition as GeographicMapCellPositionModule
export GeographicMapCellPositionModule

type
    PathFindingNode* = ref object of JObject
        parent*: JObject
        geographicMapCellPosition*: GeographicMapCellPosition

proc newPathFindingNode*(parent: JObject, geographicMapCellPosition: GeographicMapCellPosition): PathFindingNode
proc initPathFindingNode*(this: PathFindingNode, parent: JObject, geographicMapCellPosition: GeographicMapCellPosition)
method getParentP*(this: PathFindingNode): PathFindingNode {.base, discardable.}
method setGeographicMapCellPositionP*(this: PathFindingNode, geographicMapCellPosition: GeographicMapCellPosition) {.base.}
method toString*(this: PathFindingNode): string {.discardable.}

import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory as SimpleGeographicMapCellPositionFactoryModule
export SimpleGeographicMapCellPositionFactoryModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule


# Java field initializers run after the base initializer
proc initFieldsPathFindingNode(this: PathFindingNode) =
    this.parent = NullUtil.getInstance().NULL_OBJECT
    this.geographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    discard

proc initPathFindingNode*(this: PathFindingNode, parent: JObject, geographicMapCellPosition: GeographicMapCellPosition) =
        this.initFieldsPathFindingNode()
        this.parent = parent
        this.setGeographicMapCellPositionP(geographicMapCellPosition)
        if (jSame(this.geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)):
            raise newJException("Exception", "No GeographicMapCellPosition")

proc newPathFindingNode*(parent: JObject, geographicMapCellPosition: GeographicMapCellPosition): PathFindingNode =
    result = jnewNamed(PathFindingNode(), "org.allbinary.media.graphics.geography.pathfinding.PathFindingNode")
    initPathFindingNode(result, parent, geographicMapCellPosition)

method getParentP*(this: PathFindingNode): PathFindingNode {.base, discardable.} =
        return PathFindingNode(JObject(this.parent))

method setGeographicMapCellPositionP*(this: PathFindingNode, geographicMapCellPosition: GeographicMapCellPosition) {.base.} =
        this.geographicMapCellPosition = geographicMapCellPosition

method toString*(this: PathFindingNode): string {.discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(jClassName(this))
        stringBuffer.append(CommonLabels.getInstance().COLON_SEP)
        stringBuffer.append(" Path: ")
        stringBuffer.append(this.geographicMapCellPosition.toString())
        var pathFindingNode: PathFindingNode = this.getParentP()
        while (not jIsNil(pathFindingNode)):
            stringBuffer.append(pathFindingNode.geographicMapCellPosition.toString())
            stringBuffer.append(CommonSeps.getInstance().SPACE)
            pathFindingNode = pathFindingNode.getParentP()
        return stringBuffer.toString()

