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
import java/lang/Double as DoubleModule
export DoubleModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/graphics/j2me/workarea/canvas/CanvasDom as CanvasDomModule
export CanvasDomModule
import org/allbinary/graphics/j2me/workarea/canvas/CanvasJPanel as CanvasJPanelModule
export CanvasJPanelModule
import org/allbinary/graphics/j2me/workarea/canvas/IntegerDimension as IntegerDimensionModule
export IntegerDimensionModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Node as NodeModule
export NodeModule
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
    SelectionTool* = ref object of GraphicItemInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        canvasJPanel*: CanvasJPanel
        active*: bool
        controlIdDown*: bool
        rectColor*: Color
        startPoint*: GPoint
        endPoint*: GPoint

proc newSelectionTool*(canvasJPanel: CanvasJPanel): SelectionTool
proc initSelectionTool*(this: SelectionTool, canvasJPanel: CanvasJPanel)
method setColor*(this: SelectionTool, color: Color)
method getTreeNode*(this: SelectionTool): MutableTreeNode {.discardable.}
method getPointsInterface*(this: SelectionTool): Points {.discardable.}
method setPointsInterface*(this: SelectionTool, points: Points)
method isValid*(this: SelectionTool): bool {.discardable.}
method isActive*(this: SelectionTool): bool {.discardable.}
method deactivate*(this: SelectionTool)
method activate*(this: SelectionTool)
method setFulcrumPoint*(this: SelectionTool, point: GPoint)
method translate*(this: SelectionTool, x: int32, y: int32)
method setRotate*(this: SelectionTool, theta: float64)
method addRotate*(this: SelectionTool, theta: float64)
method setAngle*(this: SelectionTool, angle: float64)
method addAngle*(this: SelectionTool, angle: float64)
method getAngle*(this: SelectionTool): float64 {.discardable.}
method makeSelection*(this: SelectionTool) {.base.}
method getXRect*(this: SelectionTool): int32 {.base, discardable.}
method getYRect*(this: SelectionTool): int32 {.base, discardable.}
method paint*(this: SelectionTool, g: Graphics, canvasAngle: float64, dimension: IntegerDimension, x: int32, y: int32)
method toDom*(this: SelectionTool, canvasDom: CanvasDom): Node {.discardable.}
method removePoint*(this: SelectionTool): GPoint {.discardable.}
method addPoint*(this: SelectionTool, point: GPoint)
method getName*(this: SelectionTool): string {.discardable.}
proc getStaticName*(t: typedesc[SelectionTool]): string {.discardable.}
method mouseClicked*(this: SelectionTool, mouseEvent: MouseEvent, xPixelsPerCell: int32, yPixelsPerCell: int32)
method mouseMoved*(this: SelectionTool, mouseEvent: MouseEvent, xPixelsPerCell: int32, yPixelsPerCell: int32)
method mouseEntered*(this: SelectionTool, mouseEvent: MouseEvent)
method mouseExited*(this: SelectionTool, mouseEvent: MouseEvent)
method mousePressed*(this: SelectionTool, mouseEvent: MouseEvent, xPixelsPerCell: int32, yPixelsPerCell: int32)
method mouseReleased*(this: SelectionTool, mouseEvent: MouseEvent, xPixelsPerCell: int32, yPixelsPerCell: int32)
method mouseDragged*(this: SelectionTool, mouseEvent: MouseEvent, xPixelsPerCell: int32, yPixelsPerCell: int32)
method keyPressed*(this: SelectionTool, keyEvent: KeyEvent)
method keyReleased*(this: SelectionTool, keyEvent: KeyEvent)
method keyTyped*(this: SelectionTool, keyEvent: KeyEvent)
method duplicate*(this: SelectionTool): GraphicItemInterface {.discardable.}

var SelectionTool_NAMEValue: string
var SelectionTool_NAMESet = false
var SelectionTool_NAMEFailed = false
proc NAME*(t: typedesc[SelectionTool]): string =
    if not SelectionTool_NAMESet:
        SelectionTool_NAMESet = true
        try:
            SelectionTool_NAMEValue = "Selection Tool"
        except JException:
            SelectionTool_NAMEFailed = true
            raise
    elif SelectionTool_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SelectionTool")
    SelectionTool_NAMEValue

import org/allbinary/graphics/PointFactory as PointFactoryModule
export PointFactoryModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/math/RectangleCollisionPointUtil as RectangleCollisionPointUtilModule
export RectangleCollisionPointUtilModule
import org/allbinary/graphics/j2me/workarea/tools/LinesGraphicItem as LinesGraphicItemModule
export LinesGraphicItemModule
import org/allbinary/graphics/j2me/workarea/tools/MouseStrings as MouseStringsModule
export MouseStringsModule


# Java field initializers run after the base initializer
proc initFieldsSelectionTool(this: SelectionTool) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    this.active = true
    this.controlIdDown = false
    this.rectColor = newColor(BasicColorFactory.getInstance().RED.intValue())
    this.startPoint = PointFactory.getInstance().ZERO_ZERO
    this.endPoint = this.startPoint
    discard

proc initSelectionTool*(this: SelectionTool, canvasJPanel: CanvasJPanel) =
        this.initFieldsSelectionTool()
        this.canvasJPanel = canvasJPanel

proc newSelectionTool*(canvasJPanel: CanvasJPanel): SelectionTool =
    result = jnewNamed(SelectionTool(), "org.allbinary.graphics.j2me.workarea.tools.SelectionTool")
    initSelectionTool(result, canvasJPanel)

method setColor*(this: SelectionTool, color: Color) =
        discard

method getTreeNode*(this: SelectionTool): MutableTreeNode {.discardable.} =
        return nil

method getPointsInterface*(this: SelectionTool): Points {.discardable.} =
        return nil

method setPointsInterface*(this: SelectionTool, points: Points) =
        discard

method isValid*(this: SelectionTool): bool {.discardable.} =
        return true

method isActive*(this: SelectionTool): bool {.discardable.} =
        return this.active

method deactivate*(this: SelectionTool) =
        discard

method activate*(this: SelectionTool) =
        discard

method setFulcrumPoint*(this: SelectionTool, point: GPoint) =
        discard

method translate*(this: SelectionTool, x: int32, y: int32) =
        discard

method setRotate*(this: SelectionTool, theta: float64) =
        discard

method addRotate*(this: SelectionTool, theta: float64) =
        discard

method setAngle*(this: SelectionTool, angle: float64) =
        discard

method addAngle*(this: SelectionTool, angle: float64) =
        discard

method getAngle*(this: SelectionTool): float64 {.discardable.} =
        return 0.0

method makeSelection*(this: SelectionTool) {.base.} =
        var xRect: int32 = this.getXRect()
        var xRect2: int32 = abs(this.endPoint.getX() -% this.startPoint.getX()) +% xRect
        var yRect: int32 = this.getYRect()
        var yRect2: int32 = abs(this.endPoint.getY() -% this.startPoint.getY()) +% yRect
        var hashMap: HashMap = this.canvasJPanel.getGraphicItemHashMap()
        let graphicItemArray: JArray[JObject] = hashMap.keySet().toArray()
        let size: int32 = graphicItemArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                var item: GraphicItemInterface = GraphicItemInterface(JObject(hashMap.get(graphicItemArray[index])))
                if item.getName() == LinesGraphicItem.getStaticName():
                    if RectangleCollisionPointUtil.allPointsInsideCell(xRect, yRect, xRect2, yRect2, item.getPointsInterface().getPoints(), this.canvasJPanel.getXPixelsPerWorkAreaPixel(), this.canvasJPanel.getYPixelsPerWorkAreaPixel()):
                        item.setColor(Color.YELLOW)
                        item.activate()
                        discard
                    elif (not this.controlIdDown):
                        item.setColor(Color.WHITE)
                        item.deactivate()

method getXRect*(this: SelectionTool): int32 {.base, discardable.} =
        var xDiff: int32 = this.endPoint.getX() -% this.startPoint.getX()
        var xRect: int32 = this.startPoint.getX()
        if xDiff < 0:
            xRect = this.endPoint.getX()
        return xRect

method getYRect*(this: SelectionTool): int32 {.base, discardable.} =
        var yDiff: int32 = this.endPoint.getY() -% this.startPoint.getY()
        var yRect: int32 = this.startPoint.getY()
        if yDiff < 0:
            yRect = this.endPoint.getY()
        return yRect

method paint*(this: SelectionTool, g: Graphics, canvasAngle: float64, dimension: IntegerDimension, x: int32, y: int32) =
        g.setColor(this.rectColor)
        var xRect: int32 = this.getXRect()
        var width: int32 = abs(this.endPoint.getX() -% this.startPoint.getX())
        var yRect: int32 = this.getYRect()
        var height: int32 = abs(this.endPoint.getY() -% this.startPoint.getY())
        g.drawRect(xRect, yRect, width, height)

method toDom*(this: SelectionTool, canvasDom: CanvasDom): Node {.discardable.} =
        return nil

method removePoint*(this: SelectionTool): GPoint {.discardable.} =
        return nil

method addPoint*(this: SelectionTool, point: GPoint) =
        discard

method getName*(this: SelectionTool): string {.discardable.} =
        return SelectionTool.NAME

proc getStaticName*(t: typedesc[SelectionTool]): string {.discardable.} =
        return SelectionTool.NAME

method mouseClicked*(this: SelectionTool, mouseEvent: MouseEvent, xPixelsPerCell: int32, yPixelsPerCell: int32) =
        discard

method mouseMoved*(this: SelectionTool, mouseEvent: MouseEvent, xPixelsPerCell: int32, yPixelsPerCell: int32) =
        discard

method mouseEntered*(this: SelectionTool, mouseEvent: MouseEvent) =
        discard

method mouseExited*(this: SelectionTool, mouseEvent: MouseEvent) =
        discard

method mousePressed*(this: SelectionTool, mouseEvent: MouseEvent, xPixelsPerCell: int32, yPixelsPerCell: int32) =
        this.logUtil.putF(this.commonStrings.START, this, MouseStrings.getInstance().MOUSE_PRESSED)
        this.startPoint = PointFactory.getInstance().createXY(mouseEvent.getX(), mouseEvent.getY())
        this.endPoint = this.startPoint

method mouseReleased*(this: SelectionTool, mouseEvent: MouseEvent, xPixelsPerCell: int32, yPixelsPerCell: int32) =
        this.logUtil.putF(this.commonStrings.START, this, MouseStrings.getInstance().MOUSE_RELEASED)
        this.endPoint = PointFactory.getInstance().createXY(mouseEvent.getX(), mouseEvent.getY())
        this.active = false
        this.makeSelection()

method mouseDragged*(this: SelectionTool, mouseEvent: MouseEvent, xPixelsPerCell: int32, yPixelsPerCell: int32) =
        this.endPoint = PointFactory.getInstance().createXY(mouseEvent.getX(), mouseEvent.getY())

method keyPressed*(this: SelectionTool, keyEvent: KeyEvent) =
        if keyEvent.getKeyCode() == keyEvent.VK_CONTROL:
            this.controlIdDown = true

method keyReleased*(this: SelectionTool, keyEvent: KeyEvent) =
        if keyEvent.getKeyCode() == keyEvent.VK_CONTROL:
            this.controlIdDown = false

method keyTyped*(this: SelectionTool, keyEvent: KeyEvent) =
        discard

method duplicate*(this: SelectionTool): GraphicItemInterface {.discardable.} =
        return nil

when defined(jStaticCheck):
    proc jStaticCheckSelectionTool() {.used.} =
        discard SelectionTool.getStaticName()


