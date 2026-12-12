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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/input/GameInputStrings as GameInputStringsModule
export GameInputStringsModule
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/graphics/j2me/workarea/canvas/CanvasDom as CanvasDomModule
export CanvasDomModule
import org/allbinary/graphics/j2me/workarea/canvas/IntegerDimension as IntegerDimensionModule
export IntegerDimensionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/w3c/dom/NodeList as NodeListModule
export NodeListModule
import java/awt/event/KeyEvent as KeyEventModule
export KeyEventModule
import java/awt/event/MouseEvent as MouseEventModule
export MouseEventModule
import org/allbinary/graphics/j2me/workarea/tools/GraphicItemInterface as GraphicItemInterfaceModule
export GraphicItemInterfaceModule
import org/allbinary/graphics/j2me/workarea/tools/Color as ColorModule
export ColorModule
import org/allbinary/graphics/j2me/workarea/tools/Points as PointsModule
export PointsModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule

type
    LinesGraphicItem* = ref object of GraphicItemInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        gameInputStrings*: GameInputStrings
        treeNode*: DefaultMutableTreeNode
        pointTreeNodeVector*: BasicArrayList
        currentMousePoint*: GPoint
        fulcrumPoint*: GPoint
        active*: bool
        theta*: float64
        color*: Color
        points*: Points

proc newLinesGraphicItem*(): LinesGraphicItem
proc newLinesGraphicItem*(linesNode: Node): LinesGraphicItem
proc initLinesGraphicItem*(this: LinesGraphicItem)
proc initLinesGraphicItem*(this: LinesGraphicItem, linesNode: Node)
method init*(this: LinesGraphicItem) {.base.}
method translate*(this: LinesGraphicItem, x: int32, y: int32)
method setRotate*(this: LinesGraphicItem, theta: float64)
method addRotate*(this: LinesGraphicItem, theta: float64)
method setAngle*(this: LinesGraphicItem, angle: float64)
method addAngle*(this: LinesGraphicItem, angle: float64)
method getTreeNode*(this: LinesGraphicItem): MutableTreeNode {.discardable.}
method getName*(this: LinesGraphicItem): string {.discardable.}
proc getStaticName*(t: typedesc[LinesGraphicItem]): string {.discardable.}
method addPoint*(this: LinesGraphicItem, pointNodes: NodeList)
method addPoint*(this: LinesGraphicItem, point: GPoint)
method removePoint*(this: LinesGraphicItem): GPoint {.discardable.}
method isActive*(this: LinesGraphicItem): bool {.discardable.}
method deactivate*(this: LinesGraphicItem)
method activate*(this: LinesGraphicItem)
method duplicatePoints*(this: LinesGraphicItem, list: BasicArrayList) {.base.}
method duplicate*(this: LinesGraphicItem): GraphicItemInterface {.discardable.}
method getAngle*(this: LinesGraphicItem): float64 {.discardable.}
method setFulcrumPoint*(this: LinesGraphicItem, point: GPoint)
method paint*(this: LinesGraphicItem, g: Graphics, canvasAngle: float64, dimension: IntegerDimension, x: int32, y: int32)
method toDom*(this: LinesGraphicItem, canvasDom: CanvasDom): Node {.discardable.}
method isValid*(this: LinesGraphicItem): bool {.discardable.}
method getPointsInterface*(this: LinesGraphicItem): Points {.discardable.}
method setPointsInterface*(this: LinesGraphicItem, points: Points)
method getColor*(this: LinesGraphicItem): Color {.base, discardable.}
method setColor*(this: LinesGraphicItem, color: Color)
method mouseClicked*(this: LinesGraphicItem, mouseEvent: MouseEvent, x: int32, y: int32)
method mouseEntered*(this: LinesGraphicItem, mouseEvent: MouseEvent)
method mouseExited*(this: LinesGraphicItem, mouseEvent: MouseEvent)
method mousePressed*(this: LinesGraphicItem, mouseEvent: MouseEvent, xPixelsPerCell: int32, yPixelsPerCell: int32)
method mouseReleased*(this: LinesGraphicItem, mouseEvent: MouseEvent, xPixelsPerCell: int32, yPixelsPerCell: int32)
method mouseDragged*(this: LinesGraphicItem, mouseEvent: MouseEvent, xPixelsPerCell: int32, yPixelsPerCell: int32)
method mouseMoved*(this: LinesGraphicItem, mouseEvent: MouseEvent, x: int32, y: int32)
method keyPressed*(this: LinesGraphicItem, keyEvent: KeyEvent)
method keyReleased*(this: LinesGraphicItem, keyEvent: KeyEvent)
method keyTyped*(this: LinesGraphicItem, keyEvent: KeyEvent)

var LinesGraphicItem_RECTValue: string
var LinesGraphicItem_RECTSet = false
var LinesGraphicItem_RECTFailed = false
proc RECT*(t: typedesc[LinesGraphicItem]): string =
    if not LinesGraphicItem_RECTSet:
        LinesGraphicItem_RECTSet = true
        try:
            LinesGraphicItem_RECTValue = "rect"
        except JException:
            LinesGraphicItem_RECTFailed = true
            raise
    elif LinesGraphicItem_RECTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LinesGraphicItem")
    LinesGraphicItem_RECTValue

var LinesGraphicItem_ARCValue: string
var LinesGraphicItem_ARCSet = false
var LinesGraphicItem_ARCFailed = false
proc ARC*(t: typedesc[LinesGraphicItem]): string =
    if not LinesGraphicItem_ARCSet:
        LinesGraphicItem_ARCSet = true
        try:
            LinesGraphicItem_ARCValue = "arc"
        except JException:
            LinesGraphicItem_ARCFailed = true
            raise
    elif LinesGraphicItem_ARCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LinesGraphicItem")
    LinesGraphicItem_ARCValue

var LinesGraphicItem_STRINGStaticValue: string
var LinesGraphicItem_STRINGStaticSet = false
var LinesGraphicItem_STRINGStaticFailed = false
proc STRINGStatic*(t: typedesc[LinesGraphicItem]): string =
    if not LinesGraphicItem_STRINGStaticSet:
        LinesGraphicItem_STRINGStaticSet = true
        try:
            LinesGraphicItem_STRINGStaticValue = "string"
        except JException:
            LinesGraphicItem_STRINGStaticFailed = true
            raise
    elif LinesGraphicItem_STRINGStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LinesGraphicItem")
    LinesGraphicItem_STRINGStaticValue

var LinesGraphicItem_CHARValue: string
var LinesGraphicItem_CHARSet = false
var LinesGraphicItem_CHARFailed = false
proc CHAR*(t: typedesc[LinesGraphicItem]): string =
    if not LinesGraphicItem_CHARSet:
        LinesGraphicItem_CHARSet = true
        try:
            LinesGraphicItem_CHARValue = "char"
        except JException:
            LinesGraphicItem_CHARFailed = true
            raise
    elif LinesGraphicItem_CHARFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LinesGraphicItem")
    LinesGraphicItem_CHARValue

var LinesGraphicItem_IMAGEValue: string
var LinesGraphicItem_IMAGESet = false
var LinesGraphicItem_IMAGEFailed = false
proc IMAGE*(t: typedesc[LinesGraphicItem]): string =
    if not LinesGraphicItem_IMAGESet:
        LinesGraphicItem_IMAGESet = true
        try:
            LinesGraphicItem_IMAGEValue = "image"
        except JException:
            LinesGraphicItem_IMAGEFailed = true
            raise
    elif LinesGraphicItem_IMAGEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LinesGraphicItem")
    LinesGraphicItem_IMAGEValue

var LinesGraphicItem_itemValue: int32
var LinesGraphicItem_itemSet = false
var LinesGraphicItem_itemFailed = false
proc item*(t: typedesc[LinesGraphicItem]): int32 =
    if not LinesGraphicItem_itemSet:
        LinesGraphicItem_itemSet = true
        try:
            LinesGraphicItem_itemValue = 0
        except JException:
            LinesGraphicItem_itemFailed = true
            raise
    elif LinesGraphicItem_itemFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LinesGraphicItem")
    LinesGraphicItem_itemValue
proc `item=`*(t: typedesc[LinesGraphicItem], value: int32) =
    LinesGraphicItem_itemSet = true
    LinesGraphicItem_itemValue = value

var LinesGraphicItem_NAMEValue: string
var LinesGraphicItem_NAMESet = false
var LinesGraphicItem_NAMEFailed = false
proc NAME*(t: typedesc[LinesGraphicItem]): string =
    if not LinesGraphicItem_NAMESet:
        LinesGraphicItem_NAMESet = true
        try:
            LinesGraphicItem_NAMEValue = "Line Tool"
        except JException:
            LinesGraphicItem_NAMEFailed = true
            raise
    elif LinesGraphicItem_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LinesGraphicItem")
    LinesGraphicItem_NAMEValue

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/dom/DomHelper as DomHelperModule
export DomHelperModule
import org/allbinary/graphics/PointFactory as PointFactoryModule
export PointFactoryModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/graphics/j2me/StatusFactory as StatusFactoryModule
export StatusFactoryModule
import org/allbinary/graphics/pipeline/BasicGraphicsPipeline as BasicGraphicsPipelineModule
export BasicGraphicsPipelineModule
import org/allbinary/math/PositionStrings as PositionStringsModule
export PositionStringsModule
import org/allbinary/graphics/j2me/workarea/tools/PointsDomUtil as PointsDomUtilModule
export PointsDomUtilModule
import org/allbinary/graphics/j2me/workarea/tools/Graphics2D as Graphics2DModule
export Graphics2DModule
import org/allbinary/graphics/j2me/workarea/tools/BasicStroke as BasicStrokeModule
export BasicStrokeModule
import org/allbinary/graphics/j2me/workarea/tools/PointsUtil as PointsUtilModule
export PointsUtilModule


# Java field initializers run after the base initializer
proc initFieldsLinesGraphicItem(this: LinesGraphicItem) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.gameInputStrings = GameInputStrings.getInstance()
    
    
    
    
    this.active = false
    this.theta = 0.0
    this.color = newColor(BasicColorFactory.getInstance().WHITE.intValue())
    
    discard

proc initLinesGraphicItem*(this: LinesGraphicItem) =
        this.initFieldsLinesGraphicItem()
        this.points = newPoints()
        try:
            this.init()
            this.active = true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)

proc newLinesGraphicItem*(): LinesGraphicItem =
    result = jnewNamed(LinesGraphicItem(), "org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem")
    initLinesGraphicItem(result)

proc initLinesGraphicItem*(this: LinesGraphicItem, linesNode: Node) =
        this.initFieldsLinesGraphicItem()
        this.points = newPoints()
        this.init()
        this.active = false
        var lineNodes: BasicArrayList = DomHelper.getInstance().getWithoutTextNodes(linesNode.getChildNodes())
        var numberOfLines: int32 = lineNodes.size()
        block:
            var index: int32 = 0
            while index < numberOfLines:
                defer: index = index +% 1
                var lineNode: Node = Node(JObject(lineNodes.get(index)))
                var pointNodes: BasicArrayList = DomHelper.getInstance().getWithoutTextNodes(lineNode.getChildNodes())
                var pointOneNode: Node = DomHelper.getInstance().searchNodeList(PointsDomUtil.getInstance().POINTONE, pointNodes)
                this.addPoint(pointOneNode.getChildNodes())
                if index == numberOfLines -% 1:
                    var pointTwoNode: Node = DomHelper.getInstance().searchNodeList(PointsDomUtil.getInstance().POINTTWO, pointNodes)
                    this.addPoint(pointTwoNode.getChildNodes())
        if numberOfLines == 0:
            raise newJException("Exception", "Lines node does not contain a line")

proc newLinesGraphicItem*(linesNode: Node): LinesGraphicItem =
    result = jnewNamed(LinesGraphicItem(), "org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem")
    initLinesGraphicItem(result, linesNode)

method init*(this: LinesGraphicItem) {.base.} =
        this.treeNode = newDefaultMutableTreeNode(jstr(PointsDomUtil.getInstance().LINES) & jstr(LinesGraphicItem.item))
        LinesGraphicItem.item = LinesGraphicItem.item +% 1
        this.points.init()
        this.pointTreeNodeVector = newBasicArrayListD()
        this.fulcrumPoint = PointFactory.getInstance().createXY(0, 0)

method translate*(this: LinesGraphicItem, x: int32, y: int32) =
        StatusFactory.getInstance().setStatus(jstr("Translating: ") & jstr(this.points.getPoints()))
        var basicGraphicsPipeline: BasicGraphicsPipeline = newBasicGraphicsPipeline(this.points.getPoints())
        basicGraphicsPipeline.translate(x, y)
        this.points = newPoints()
        this.points.addPoints(basicGraphicsPipeline.getMatrix())

method setRotate*(this: LinesGraphicItem, theta: float64) =
        var theta = theta
        while theta > 2 *% Math.PI:
            theta = theta - (2 *% Math.PI)
        while theta < 0.0:
            theta = theta + (2 *% Math.PI)
        this.theta = theta

method addRotate*(this: LinesGraphicItem, theta: float64) =
        this.setRotate(this.theta + theta)

method setAngle*(this: LinesGraphicItem, angle: float64) =
        this.setRotate(jtoRadians(angle))

method addAngle*(this: LinesGraphicItem, angle: float64) =
        this.setRotate(this.theta + jtoRadians(angle))

method getTreeNode*(this: LinesGraphicItem): MutableTreeNode {.discardable.} =
        return MutableTreeNode(JObject(this.treeNode))

method getName*(this: LinesGraphicItem): string {.discardable.} =
        return LinesGraphicItem.NAME

proc getStaticName*(t: typedesc[LinesGraphicItem]): string {.discardable.} =
        return LinesGraphicItem.NAME

method addPoint*(this: LinesGraphicItem, pointNodes: NodeList) =
        var list: BasicArrayList = DomHelper.getInstance().getWithoutTextNodes(pointNodes)
        var xNode: Node = DomHelper.getInstance().searchNodeList(PositionStrings.getInstance().X, list)
        var xTextNode: Node = xNode.getFirstChild()
        var xInteger: int32 = xTextNode.getNodeValue()
        var yNode: Node = DomHelper.getInstance().searchNodeList(PositionStrings.getInstance().Y, list)
        var yTextNode: Node = yNode.getFirstChild()
        var yInteger: int32 = yTextNode.getNodeValue()
        var point: GPoint = PointFactory.getInstance().createXY(xInteger.intValue(), yInteger.intValue())
        this.addPoint(point)

method addPoint*(this: LinesGraphicItem, point: GPoint) =
        this.points.getPoints().add(point)
        this.logUtil.putF(point.toString(), this, "addPoint")
        this.pointTreeNodeVector.add(newDefaultMutableTreeNode(point.toString()))
        this.treeNode.add(DefaultMutableTreeNode(JObject(this.pointTreeNodeVector.get(this.pointTreeNodeVector.size() -% 1))))

method removePoint*(this: LinesGraphicItem): GPoint {.discardable.} =
        var point: GPoint = nil
        if this.points.getSize() > 0:
            var lastPoint: int32 = this.points.getSize() -% 1
            point = GPoint(JObject(this.points.getPoints().removeAt(lastPoint)))
            var index: int32 = this.pointTreeNodeVector.size() -% 1
            if index > 0:
                this.treeNode.remove(DefaultMutableTreeNode(JObject(this.pointTreeNodeVector.get(index))))
                this.pointTreeNodeVector.remove(index)
        return point

method isActive*(this: LinesGraphicItem): bool {.discardable.} =
        return this.active

method deactivate*(this: LinesGraphicItem) =
        this.active = false

method activate*(this: LinesGraphicItem) =
        this.active = true

method duplicatePoints*(this: LinesGraphicItem, list: BasicArrayList) {.base.} =
        var size: int32 = list.size()
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var point: GPoint = GPoint(JObject(list.get(index)))
                if (not jIsNil(point)):
                    this.points.getPoints().add(PointFactory.getInstance().createXY(point.getX(), point.getY()))
                    this.pointTreeNodeVector.add(newDefaultMutableTreeNode(point.toString()))
                    this.treeNode.add(DefaultMutableTreeNode(JObject(this.pointTreeNodeVector.get(this.pointTreeNodeVector.size() -% 1))))

method duplicate*(this: LinesGraphicItem): GraphicItemInterface {.discardable.} =
        var linesGraphicItem: LinesGraphicItem = newLinesGraphicItem()
        linesGraphicItem.duplicatePoints(this.points.getPoints())
        linesGraphicItem.deactivate()
        return linesGraphicItem

method getAngle*(this: LinesGraphicItem): float64 {.discardable.} =
        return jtoDegrees(this.theta)

method setFulcrumPoint*(this: LinesGraphicItem, point: GPoint) =
        this.fulcrumPoint = point

method paint*(this: LinesGraphicItem, g: Graphics, canvasAngle: float64, dimension: IntegerDimension, x: int32, y: int32) =
        try:
            var graphics: Graphics2D = Graphics2D(JObject(g))
            graphics.setColor(this.getColor())
            graphics.setStroke(newBasicStroke(x))
            if this.isActive() and (not jIsNil(this.currentMousePoint)):
                this.points.getPoints().add(this.currentMousePoint)
            var tempPointVector: BasicArrayList = PointsUtil.getInstance().doTransforms(this.points.getPoints(), canvasAngle, PointFactory.getInstance().createXY(dimension.getWidth(), dimension.getHeight()))
            if this.isActive() and (not jIsNil(this.currentMousePoint)):
                this.currentMousePoint = GPoint(JObject(this.points.getPoints().removeAt(this.points.getSize() -% 1)))
            var size: int32 = tempPointVector.size()
            var firstPoint: GPoint = nil
            if size > 0:
                firstPoint = GPoint(JObject(tempPointVector.get(0)))
            block:
                var index: int32 = 1
                while index < size:
                    defer: index = index +% 1
                    var secondPoint: GPoint = GPoint(JObject(tempPointVector.get(index)))
                    graphics.drawLine((firstPoint.getX() *% x) -% (x div 4), (firstPoint.getY() *% y) -% (y div 4), (secondPoint.getX() *% x) -% (x div 4), (secondPoint.getY() *% y) -% (y div 4))
                    firstPoint = secondPoint
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseMoved", e)

method toDom*(this: LinesGraphicItem, canvasDom: CanvasDom): Node {.discardable.} =
        return PointsDomUtil.getInstance().toDom(canvasDom, this.points.getPoints())

method isValid*(this: LinesGraphicItem): bool {.discardable.} =
        return this.points.isValid()

method getPointsInterface*(this: LinesGraphicItem): Points {.discardable.} =
        return this.points

method setPointsInterface*(this: LinesGraphicItem, points: Points) =
        this.points = points

method getColor*(this: LinesGraphicItem): Color {.base, discardable.} =
        return this.color

method setColor*(this: LinesGraphicItem, color: Color) =
        this.color = color

method mouseClicked*(this: LinesGraphicItem, mouseEvent: MouseEvent, x: int32, y: int32) =
        try:
            var mousePoint: GPoint = PointFactory.getInstance().createXY(mouseEvent.getPoint().x, mouseEvent.getPoint().y)
            if (mouseEvent.getModifiers() and mouseEvent.BUTTON1_MASK) == mouseEvent.BUTTON1_MASK:
                var point: GPoint = PointFactory.getInstance().createXY(mousePoint.getX() div x, mousePoint.getY() div y)
                StatusFactory.getInstance().setStatus(jstr("Line Point Added: ") & jstr(point.toString()))
                this.addPoint(point)
                discard
            elif (mouseEvent.getModifiers() and mouseEvent.BUTTON3_MASK) == mouseEvent.BUTTON3_MASK:
                StatusFactory.getInstance().setStatus("Line Point Removed")
                this.removePoint()
            this.currentMousePoint = mousePoint
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseMoved", e)

method mouseEntered*(this: LinesGraphicItem, mouseEvent: MouseEvent) =
        discard

method mouseExited*(this: LinesGraphicItem, mouseEvent: MouseEvent) =
        discard

method mousePressed*(this: LinesGraphicItem, mouseEvent: MouseEvent, xPixelsPerCell: int32, yPixelsPerCell: int32) =
        discard

method mouseReleased*(this: LinesGraphicItem, mouseEvent: MouseEvent, xPixelsPerCell: int32, yPixelsPerCell: int32) =
        discard

method mouseDragged*(this: LinesGraphicItem, mouseEvent: MouseEvent, xPixelsPerCell: int32, yPixelsPerCell: int32) =
        discard

method mouseMoved*(this: LinesGraphicItem, mouseEvent: MouseEvent, x: int32, y: int32) =
        try:
            var mousePoint: GPoint = PointFactory.getInstance().createXY(mouseEvent.getPoint().x, mouseEvent.getPoint().y)
            var point: GPoint = PointFactory.getInstance().createXY(mousePoint.getX() div x, mousePoint.getY() div y)
            this.currentMousePoint = point
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "mouseMoved", e)

method keyPressed*(this: LinesGraphicItem, keyEvent: KeyEvent) =
        try:
            var keyCode: int32 = keyEvent.getKeyCode()
            if keyCode == keyEvent.VK_ESCAPE:
                StatusFactory.getInstance().setStatus("Deactivated")
                this.deactivate()
                discard
            elif keyCode == keyEvent.VK_UP:
                this.translate(0, -1)
                discard
            elif keyCode == keyEvent.VK_DOWN:
                this.translate(0, 1)
                discard
            elif keyCode == keyEvent.VK_LEFT:
                this.translate(-1, 0)
                discard
            elif keyCode == keyEvent.VK_RIGHT:
                this.translate(1, 0)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.KEY_PRESSED, e)

method keyReleased*(this: LinesGraphicItem, keyEvent: KeyEvent) =
        discard

method keyTyped*(this: LinesGraphicItem, keyEvent: KeyEvent) =
        discard

when defined(jStaticCheck):
    proc jStaticCheckLinesGraphicItem() {.used.} =
        discard LinesGraphicItem.getStaticName()


