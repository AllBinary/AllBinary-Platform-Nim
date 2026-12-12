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
# package org.allbinary.graphics.j2me.workarea.tools

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Double as DoubleModule
export DoubleModule
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/graphics/j2me/workarea/canvas/CanvasDom as CanvasDomModule
export CanvasDomModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    PointsDomUtil* = ref object of JObject
        LINES*: string
        POINTONE*: string
        POINTTWO*: string
        ROTATEDPOINTONE*: string
        ROTATEDPOINTTWO*: string
        LINE*: string

proc newPointsDomUtil*(): PointsDomUtil
proc getInstance*(t: typedesc[PointsDomUtil]): PointsDomUtil {.discardable.}
method toDom*(this: PointsDomUtil, canvasDom: CanvasDom, pointVector: BasicArrayList): Node {.base, discardable.}
method getPointNode*(this: PointsDomUtil, point: GPoint, pointName: string): Node {.base, discardable.}

import org/allbinary/graphics/PointFactory as PointFactoryModule
export PointFactoryModule
import org/allbinary/graphics/j2me/workarea/WorkAreaJPanel as WorkAreaJPanelModule
export WorkAreaJPanelModule
import org/allbinary/math/PositionStrings as PositionStringsModule
export PositionStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/graphics/j2me/workarea/tools/PointsUtil as PointsUtilModule
export PointsUtilModule

var PointsDomUtil_instanceValue: PointsDomUtil
var PointsDomUtil_instanceSet = false
var PointsDomUtil_instanceFailed = false
proc instance*(t: typedesc[PointsDomUtil]): PointsDomUtil =
    if not PointsDomUtil_instanceSet:
        PointsDomUtil_instanceSet = true
        try:
            PointsDomUtil_instanceValue = newPointsDomUtil()
        except JException:
            PointsDomUtil_instanceFailed = true
            raise
    elif PointsDomUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PointsDomUtil")
    PointsDomUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsPointsDomUtil(this: PointsDomUtil) =
    this.LINES = "lines"
    this.POINTONE = "pointOne"
    this.POINTTWO = "pointTwo"
    this.ROTATEDPOINTONE = "rotatedPointOne"
    this.ROTATEDPOINTTWO = "rotatedPointTwo"
    this.LINE = "line"
    discard

proc initPointsDomUtil*(this: PointsDomUtil) =
    this.initFieldsPointsDomUtil()

proc newPointsDomUtil*(): PointsDomUtil =
    result = jnewNamed(PointsDomUtil(), "org.allbinary.graphics.j2me.workarea.tools.PointsDomUtil")
    initPointsDomUtil(result)

proc getInstance*(t: typedesc[PointsDomUtil]): PointsDomUtil {.discardable.} =
        return PointsDomUtil.instance

method toDom*(this: PointsDomUtil, canvasDom: CanvasDom, pointVector: BasicArrayList): Node {.base, discardable.} =
        var tempPointVector: BasicArrayList = PointsUtil.getInstance().doTransforms(pointVector, canvasDom.getAngle(), PointFactory.getInstance().createXY(canvasDom.getDimension().getWidth(), canvasDom.getDimension().getHeight()))
        var document: Document = WorkAreaJPanel.getDocument()
        var linesNode: Node = Node(JObject(document.createElement(this.LINES)))
        var size2: int32 = tempPointVector.size()
        var size: int32 = pointVector.size()
        var firstPoint: GPoint = nil
        var rotatedFirstPoint: GPoint = nil
        var index: int32 = 0
        if index < size and index < size2:
            rotatedFirstPoint = GPoint(JObject(tempPointVector.get(index)))
            firstPoint = GPoint(JObject(pointVector.get(index)))
            index = index +% 1
        while index < size and index < size2:
            var lineNode: Node = Node(JObject(document.createElement(this.LINE)))
            var rotatedSecondPoint: GPoint = GPoint(JObject(tempPointVector.get(index)))
            var secondPoint: GPoint = GPoint(JObject(pointVector.get(index)))
            var pointOneNode: Node = this.getPointNode(firstPoint, this.POINTONE)
            var pointTwoNode: Node = this.getPointNode(secondPoint, this.POINTTWO)
            var rotatedPointOneNode: Node = this.getPointNode(rotatedFirstPoint, this.ROTATEDPOINTONE)
            var rotatedPointTwoNode: Node = this.getPointNode(rotatedSecondPoint, this.ROTATEDPOINTTWO)
            lineNode.appendChild(pointOneNode)
            lineNode.appendChild(pointTwoNode)
            lineNode.appendChild(rotatedPointOneNode)
            lineNode.appendChild(rotatedPointTwoNode)
            firstPoint = secondPoint
            rotatedFirstPoint = rotatedSecondPoint
            linesNode.appendChild(lineNode)
            index = index +% 1
        return linesNode

method getPointNode*(this: PointsDomUtil, point: GPoint, pointName: string): Node {.base, discardable.} =
        var document: Document = WorkAreaJPanel.getDocument()
        var pointNode: Node = Node(JObject(document.createElement(pointName)))
        var xNode: Node = Node(JObject(document.createElement(PositionStrings.getInstance().X)))
        var xTextNode: Node = Node(JObject(document.createTextNode(jstr(point.getX()))))
        xNode.appendChild(xTextNode)
        var yNode: Node = Node(JObject(document.createElement(PositionStrings.getInstance().Y)))
        var yTextNode: Node = Node(JObject(document.createTextNode(jstr(point.getY()))))
        yNode.appendChild(yTextNode)
        pointNode.appendChild(xNode)
        pointNode.appendChild(yNode)
        return pointNode

when defined(jStaticCheck):
    proc jStaticCheckPointsDomUtil() {.used.} =
        discard PointsDomUtil.getInstance()
        discard PointsDomUtil.instance


when defined(jClinits):
    proc jclinitPointsDomUtil*() =
        discard PointsDomUtil.instance


