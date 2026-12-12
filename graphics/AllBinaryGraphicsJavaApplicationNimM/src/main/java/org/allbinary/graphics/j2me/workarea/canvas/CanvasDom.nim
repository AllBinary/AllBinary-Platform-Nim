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
# package org.allbinary.graphics.j2me.workarea.canvas

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/Double as DoubleModule
export DoubleModule
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/graphics/GraphicsStrings as GraphicsStringsModule
export GraphicsStringsModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/graphics/j2me/workarea/canvas/IntegerDimension as IntegerDimensionModule
export IntegerDimensionModule
import org/allbinary/graphics/j2me/workarea/canvas/Grid as GridModule
export GridModule
import org/allbinary/graphics/j2me/workarea/canvas/CanvasJPanel as CanvasJPanelModule
export CanvasJPanelModule

type
    CanvasDom* = ref object of JObject
        graphicsStrings*: GraphicsStrings
        graphicItemHashMap*: HashMap
        angle*: float64
        dimension*: IntegerDimension
        grid*: Grid

proc newCanvasDom*(canvasNode: Node): CanvasDom
proc newCanvasDom*(canvasJPanel: CanvasJPanel): CanvasDom
proc initCanvasDom*(this: CanvasDom, canvasNode: Node)
proc initCanvasDom*(this: CanvasDom, canvasJPanel: CanvasJPanel)
method getAngle*(this: CanvasDom): float64 {.base, discardable.}
method getGraphicItemHashMap*(this: CanvasDom): HashMap {.base, discardable.}
method setAngle*(this: CanvasDom, angle: float64) {.base.}
method setWorkArea*(this: CanvasDom, x: int32, y: int32) {.base.}
method setGrid*(this: CanvasDom, gridX: int32, gridY: int32) {.base.}
method getPointNode*(this: CanvasDom, point: GPoint, pointName: string): Node {.base, discardable.}
method toDom*(this: CanvasDom): Node {.base, discardable.}
method getDimension*(this: CanvasDom): IntegerDimension {.base, discardable.}
method setDimension*(this: CanvasDom, dimension: IntegerDimension) {.base.}
method getGrid*(this: CanvasDom): Grid {.base, discardable.}

var CanvasDom_FRAMEValue: string
var CanvasDom_FRAMESet = false
var CanvasDom_FRAMEFailed = false
proc FRAME*(t: typedesc[CanvasDom]): string =
    if not CanvasDom_FRAMESet:
        CanvasDom_FRAMESet = true
        try:
            CanvasDom_FRAMEValue = "frame"
        except JException:
            CanvasDom_FRAMEFailed = true
            raise
    elif CanvasDom_FRAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CanvasDom")
    CanvasDom_FRAMEValue

var CanvasDom_ROTATEValue: string
var CanvasDom_ROTATESet = false
var CanvasDom_ROTATEFailed = false
proc ROTATE*(t: typedesc[CanvasDom]): string =
    if not CanvasDom_ROTATESet:
        CanvasDom_ROTATESet = true
        try:
            CanvasDom_ROTATEValue = "rotate"
        except JException:
            CanvasDom_ROTATEFailed = true
            raise
    elif CanvasDom_ROTATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CanvasDom")
    CanvasDom_ROTATEValue

var CanvasDom_SIZEValue: string
var CanvasDom_SIZESet = false
var CanvasDom_SIZEFailed = false
proc SIZE*(t: typedesc[CanvasDom]): string =
    if not CanvasDom_SIZESet:
        CanvasDom_SIZESet = true
        try:
            CanvasDom_SIZEValue = "size"
        except JException:
            CanvasDom_SIZEFailed = true
            raise
    elif CanvasDom_SIZEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CanvasDom")
    CanvasDom_SIZEValue

var CanvasDom_XValue: string
var CanvasDom_XSet = false
var CanvasDom_XFailed = false
proc X*(t: typedesc[CanvasDom]): string =
    if not CanvasDom_XSet:
        CanvasDom_XSet = true
        try:
            CanvasDom_XValue = "X"
        except JException:
            CanvasDom_XFailed = true
            raise
    elif CanvasDom_XFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CanvasDom")
    CanvasDom_XValue

var CanvasDom_YValue: string
var CanvasDom_YSet = false
var CanvasDom_YFailed = false
proc Y*(t: typedesc[CanvasDom]): string =
    if not CanvasDom_YSet:
        CanvasDom_YSet = true
        try:
            CanvasDom_YValue = "Y"
        except JException:
            CanvasDom_YFailed = true
            raise
    elif CanvasDom_YFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CanvasDom")
    CanvasDom_YValue

var CanvasDom_ZOOMValue: string
var CanvasDom_ZOOMSet = false
var CanvasDom_ZOOMFailed = false
proc ZOOM*(t: typedesc[CanvasDom]): string =
    if not CanvasDom_ZOOMSet:
        CanvasDom_ZOOMSet = true
        try:
            CanvasDom_ZOOMValue = "zoom"
        except JException:
            CanvasDom_ZOOMFailed = true
            raise
    elif CanvasDom_ZOOMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CanvasDom")
    CanvasDom_ZOOMValue

var CanvasDom_GRIDValue: string
var CanvasDom_GRIDSet = false
var CanvasDom_GRIDFailed = false
proc GRID*(t: typedesc[CanvasDom]): string =
    if not CanvasDom_GRIDSet:
        CanvasDom_GRIDSet = true
        try:
            CanvasDom_GRIDValue = "grid"
        except JException:
            CanvasDom_GRIDFailed = true
            raise
    elif CanvasDom_GRIDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CanvasDom")
    CanvasDom_GRIDValue

var CanvasDom_ENABLEDValue: string
var CanvasDom_ENABLEDSet = false
var CanvasDom_ENABLEDFailed = false
proc ENABLED*(t: typedesc[CanvasDom]): string =
    if not CanvasDom_ENABLEDSet:
        CanvasDom_ENABLEDSet = true
        try:
            CanvasDom_ENABLEDValue = "enabled"
        except JException:
            CanvasDom_ENABLEDFailed = true
            raise
    elif CanvasDom_ENABLEDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CanvasDom")
    CanvasDom_ENABLEDValue

var CanvasDom_POSSIBLEValue: string
var CanvasDom_POSSIBLESet = false
var CanvasDom_POSSIBLEFailed = false
proc POSSIBLE*(t: typedesc[CanvasDom]): string =
    if not CanvasDom_POSSIBLESet:
        CanvasDom_POSSIBLESet = true
        try:
            CanvasDom_POSSIBLEValue = "possible"
        except JException:
            CanvasDom_POSSIBLEFailed = true
            raise
    elif CanvasDom_POSSIBLEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CanvasDom")
    CanvasDom_POSSIBLEValue

var CanvasDom_GRAPHICITEMSValue: string
var CanvasDom_GRAPHICITEMSSet = false
var CanvasDom_GRAPHICITEMSFailed = false
proc GRAPHICITEMS*(t: typedesc[CanvasDom]): string =
    if not CanvasDom_GRAPHICITEMSSet:
        CanvasDom_GRAPHICITEMSSet = true
        try:
            CanvasDom_GRAPHICITEMSValue = "graphicItems"
        except JException:
            CanvasDom_GRAPHICITEMSFailed = true
            raise
    elif CanvasDom_GRAPHICITEMSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CanvasDom")
    CanvasDom_GRAPHICITEMSValue

var CanvasDom_REAL_SIZEValue: string
var CanvasDom_REAL_SIZESet = false
var CanvasDom_REAL_SIZEFailed = false
proc REAL_SIZE*(t: typedesc[CanvasDom]): string =
    if not CanvasDom_REAL_SIZESet:
        CanvasDom_REAL_SIZESet = true
        try:
            CanvasDom_REAL_SIZEValue = "realSize"
        except JException:
            CanvasDom_REAL_SIZEFailed = true
            raise
    elif CanvasDom_REAL_SIZEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CanvasDom")
    CanvasDom_REAL_SIZEValue

import org/allbinary/animation/vector/VectorCenterGenerator as VectorCenterGeneratorModule
export VectorCenterGeneratorModule
import org/allbinary/dom/DomHelper as DomHelperModule
export DomHelperModule
import org/allbinary/graphics/PointFactory as PointFactoryModule
export PointFactoryModule
import org/allbinary/graphics/j2me/workarea/WorkAreaJPanel as WorkAreaJPanelModule
export WorkAreaJPanelModule
import org/allbinary/graphics/j2me/workarea/tools/GraphicItemFactory as GraphicItemFactoryModule
export GraphicItemFactoryModule
import org/allbinary/graphics/j2me/workarea/tools/GraphicItemInterface as GraphicItemInterfaceModule
export GraphicItemInterfaceModule
import org/allbinary/graphics/j2me/workarea/tools/LinesGraphicItem as LinesGraphicItemModule
export LinesGraphicItemModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule


# Java field initializers run after the base initializer
proc initFieldsCanvasDom(this: CanvasDom) =
    this.graphicsStrings = GraphicsStrings.getInstance()
    
    
    
    
    discard

proc initCanvasDom*(this: CanvasDom, canvasNode: Node) =
        this.initFieldsCanvasDom()
        this.grid = newGrid()
        this.grid.grid = PointFactory.getInstance().createXY(0, 0)
        this.dimension = newIntegerDimension(0, 0)
        var name: string = canvasNode.getNodeName()
        if jCompareTo(name, CanvasDom.FRAME) == 0:
            this.graphicItemHashMap = StdUtil.getInstance().createHashMap()
            var angleNode: Node = DomHelper.getInstance().searchNodeList(CanvasDom.ROTATE, canvasNode.getChildNodes())
            var angleTextNode: Node = angleNode.getFirstChild()
            var angle: float64 = angleTextNode.getNodeValue().doubleValue()
            this.setAngle(angle)
            var sizeNode: Node = DomHelper.getInstance().searchNodeList(CanvasDom.SIZE, canvasNode.getChildNodes())
            var xNode: Node = DomHelper.getInstance().searchNodeList(CanvasDom.X, sizeNode.getChildNodes())
            var xTextNode: Node = xNode.getFirstChild()
            var x: int32 = xTextNode.getNodeValue().intValue()
            var yNode: Node = DomHelper.getInstance().searchNodeList(CanvasDom.Y, sizeNode.getChildNodes())
            var yTextNode: Node = yNode.getFirstChild()
            var y: int32 = yTextNode.getNodeValue().intValue()
            this.setWorkArea(x, y)
            var zoomNode: Node = DomHelper.getInstance().searchNodeList(CanvasDom.ZOOM, canvasNode.getChildNodes())
            var zoomTextNode: Node = zoomNode.getFirstChild()
            this.grid.setZoom(zoomTextNode.getNodeValue().intValue())
            var gridNode: Node = DomHelper.getInstance().searchNodeList(CanvasDom.GRID, canvasNode.getChildNodes())
            var gridSizeNode: Node = DomHelper.getInstance().searchNodeList(CanvasDom.SIZE, gridNode.getChildNodes())
            var gridXNode: Node = DomHelper.getInstance().searchNodeList(CanvasDom.X, gridSizeNode.getChildNodes())
            var gridXTextNode: Node = gridXNode.getFirstChild()
            var gridX: int32 = gridXTextNode.getNodeValue().intValue()
            var gridYNode: Node = DomHelper.getInstance().searchNodeList(CanvasDom.Y, gridSizeNode.getChildNodes())
            var gridYTextNode: Node = gridYNode.getFirstChild()
            var gridY: int32 = gridYTextNode.getNodeValue().intValue()
            this.setGrid(gridX, gridY)
            var enableNode: Node = DomHelper.getInstance().searchNodeList(CanvasDom.ENABLED, gridNode.getChildNodes())
            var enableTextNode: Node = enableNode.getFirstChild()
            this.grid.showGrid(enableTextNode.getNodeValue().booleanValue())
            var possibleNode: Node = DomHelper.getInstance().searchNodeList(CanvasDom.POSSIBLE, gridNode.getChildNodes())
            var possibleTextNode: Node = possibleNode.getFirstChild()
            this.grid.isGridPossible = possibleTextNode.getNodeValue().booleanValue()
            var graphicItemNodeList: BasicArrayList = DomHelper.getInstance().getChildrenWithoutTextNodes(CanvasDom.GRAPHICITEMS, canvasNode.getChildNodes())
            if (not jIsNil(graphicItemNodeList)):
                this.graphicItemHashMap = GraphicItemFactory.getInstance().getInstance(graphicItemNodeList)
        else:
            raise newJException("Exception", jstr("Frame Element Not Found but Found: ") & jstr(name))

proc newCanvasDom*(canvasNode: Node): CanvasDom =
    result = jnewNamed(CanvasDom(), "org.allbinary.graphics.j2me.workarea.canvas.CanvasDom")
    initCanvasDom(result, canvasNode)

proc initCanvasDom*(this: CanvasDom, canvasJPanel: CanvasJPanel) =
        this.initFieldsCanvasDom()
        this.angle = canvasJPanel.getAngle()
        this.graphicItemHashMap = canvasJPanel.getGraphicItemHashMap()
        this.dimension = canvasJPanel.getCanvasDimension()
        this.grid = newGrid(canvasJPanel.getGrid())
        this.angle = canvasJPanel.getAngle()

proc newCanvasDom*(canvasJPanel: CanvasJPanel): CanvasDom =
    result = jnewNamed(CanvasDom(), "org.allbinary.graphics.j2me.workarea.canvas.CanvasDom")
    initCanvasDom(result, canvasJPanel)

method getAngle*(this: CanvasDom): float64 {.base, discardable.} =
        return this.angle

method getGraphicItemHashMap*(this: CanvasDom): HashMap {.base, discardable.} =
        return this.graphicItemHashMap

method setAngle*(this: CanvasDom, angle: float64) {.base.} =
        this.angle = angle

method setWorkArea*(this: CanvasDom, x: int32, y: int32) {.base.} =
        this.setDimension(newIntegerDimension(x, y))

method setGrid*(this: CanvasDom, gridX: int32, gridY: int32) {.base.} =
        this.grid.grid = PointFactory.getInstance().createXY(gridX, gridY)

method getPointNode*(this: CanvasDom, point: GPoint, pointName: string): Node {.base, discardable.} =
        var document: Document = WorkAreaJPanel.getDocument()
        var pointNode: Node = Node(JObject(document.createElement(pointName)))
        var xNode: Node = Node(JObject(document.createElement(CanvasDom.X)))
        var xTextNode: Node = Node(JObject(document.createTextNode(jstr(point.getX()))))
        xNode.appendChild(xTextNode)
        var yNode: Node = Node(JObject(document.createElement(CanvasDom.Y)))
        var yTextNode: Node = Node(JObject(document.createTextNode(jstr(point.getY()))))
        yNode.appendChild(yTextNode)
        pointNode.appendChild(xNode)
        pointNode.appendChild(yNode)
        return pointNode

method toDom*(this: CanvasDom): Node {.base, discardable.} =
        var document: Document = WorkAreaJPanel.getDocument()
        var frameNode: Node = Node(JObject(document.createElement(CanvasDom.FRAME)))
        var angleNode: Node = Node(JObject(document.createElement(CanvasDom.ROTATE)))
        var angleTextNode: Node = Node(JObject(document.createTextNode(this.getAngle().toString())))
        angleNode.appendChild(angleTextNode)
        var sizeNode: Node = Node(JObject(this.getPointNode(PointFactory.getInstance().createXY(this.getDimension().getWidth(), this.getDimension().getHeight()), CanvasDom.SIZE)))
        var zoomNode: Node = Node(JObject(document.createElement(CanvasDom.ZOOM)))
        var zoomTextNode: Node = Node(JObject(document.createTextNode(this.getGrid().getZoom().toString())))
        zoomNode.appendChild(zoomTextNode)
        var gridNode: Node = Node(JObject(document.createElement(CanvasDom.GRID)))
        var gridSizeNode: Node = Node(JObject(this.getPointNode(this.getGrid().grid, CanvasDom.SIZE)))
        gridNode.appendChild(gridSizeNode)
        var enableNode: Node = Node(JObject(document.createElement(CanvasDom.ENABLED)))
        var enableTextNode: Node = Node(JObject(document.createTextNode(this.getGrid().isGridOn().toString())))
        enableNode.appendChild(enableTextNode)
        gridNode.appendChild(enableNode)
        var possibleNode: Node = Node(JObject(document.createElement(CanvasDom.POSSIBLE)))
        var possibleTextNode: Node = Node(JObject(document.createTextNode(this.getGrid().isGridPossible().toString())))
        possibleNode.appendChild(possibleTextNode)
        gridNode.appendChild(possibleNode)
        var realSizeNode: Node = Node(JObject(document.createElement(CanvasDom.REAL_SIZE)))
        var vectorCenterGenerator: VectorCenterGenerator = newVectorCenterGenerator()
        vectorCenterGenerator.calculate(this.getGraphicItemHashMap())
        var widthNode: Node = Node(JObject(document.createElement(this.graphicsStrings.WIDTH)))
        var widthTextNode: Node = Node(JObject(document.createTextNode(jstr(vectorCenterGenerator.getWidth()))))
        widthNode.appendChild(widthTextNode)
        realSizeNode.appendChild(widthNode)
        var heightNode: Node = Node(JObject(document.createElement(this.graphicsStrings.HEIGHT)))
        var heightTextNode: Node = Node(JObject(document.createTextNode(jstr(vectorCenterGenerator.getHeight()))))
        heightNode.appendChild(heightTextNode)
        realSizeNode.appendChild(heightNode)
        frameNode.appendChild(angleNode)
        frameNode.appendChild(sizeNode)
        frameNode.appendChild(zoomNode)
        frameNode.appendChild(gridNode)
        frameNode.appendChild(realSizeNode)
        var graphicItemNode: Node = Node(JObject(document.createElement(CanvasDom.GRAPHICITEMS)))
        let graphicItemArray: JArray[JObject] = this.getGraphicItemHashMap().keySet().toArray()
        let size: int32 = graphicItemArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var item: GraphicItemInterface = GraphicItemInterface(JObject(this.graphicItemHashMap.get(graphicItemArray[index])))
                if item.getName() == LinesGraphicItem.getStaticName():
                    if item.isValid():
                        graphicItemNode.appendChild(item.toDom(this))
        frameNode.appendChild(graphicItemNode)
        return frameNode

method getDimension*(this: CanvasDom): IntegerDimension {.base, discardable.} =
        return this.dimension

method setDimension*(this: CanvasDom, dimension: IntegerDimension) {.base.} =
        this.dimension = dimension

method getGrid*(this: CanvasDom): Grid {.base, discardable.} =
        return this.grid

