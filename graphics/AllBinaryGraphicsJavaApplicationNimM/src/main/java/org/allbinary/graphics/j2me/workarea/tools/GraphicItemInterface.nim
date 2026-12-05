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
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/graphics/j2me/workarea/canvas/CanvasDom as CanvasDomModule
export CanvasDomModule
import org/allbinary/graphics/j2me/workarea/canvas/IntegerDimension as IntegerDimensionModule
export IntegerDimensionModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import java/awt/event/KeyEvent as KeyEventModule
export KeyEventModule
import java/awt/event/MouseEvent as MouseEventModule
export MouseEventModule
import org/allbinary/graphics/j2me/workarea/tools/Color as ColorModule
export ColorModule
import org/allbinary/graphics/j2me/workarea/tools/Points as PointsModule
export PointsModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule

type
    GraphicItemInterface* = ref object of JObject

proc newGraphicItemInterface*(): GraphicItemInterface = GraphicItemInterface()



method getName*(this: GraphicItemInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getName")

method setColor*(this: GraphicItemInterface, color: Color) {.base.} =
        raise newJException("AbstractMethodError", "setColor")

method getTreeNode*(this: GraphicItemInterface): MutableTreeNode {.base, discardable.} =
        raise newJException("AbstractMethodError", "getTreeNode")

method getPointsInterface*(this: GraphicItemInterface): Points {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPointsInterface")

method setPointsInterface*(this: GraphicItemInterface, points: Points) {.base.} =
        raise newJException("AbstractMethodError", "setPointsInterface")

method isValid*(this: GraphicItemInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isValid")

method isActive*(this: GraphicItemInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isActive")

method deactivate*(this: GraphicItemInterface) {.base.} =
        raise newJException("AbstractMethodError", "deactivate")

method activate*(this: GraphicItemInterface) {.base.} =
        raise newJException("AbstractMethodError", "activate")

method setFulcrumPoint*(this: GraphicItemInterface, point: GPoint) {.base.} =
        raise newJException("AbstractMethodError", "setFulcrumPoint")

method translate*(this: GraphicItemInterface, x: int32, y: int32) {.base.} =
        raise newJException("AbstractMethodError", "translate")

method setRotate*(this: GraphicItemInterface, theta: float64) {.base.} =
        raise newJException("AbstractMethodError", "setRotate")

method addRotate*(this: GraphicItemInterface, theta: float64) {.base.} =
        raise newJException("AbstractMethodError", "addRotate")

method setAngle*(this: GraphicItemInterface, angle: float64) {.base.} =
        raise newJException("AbstractMethodError", "setAngle")

method addAngle*(this: GraphicItemInterface, angle: float64) {.base.} =
        raise newJException("AbstractMethodError", "addAngle")

method getAngle*(this: GraphicItemInterface): float64 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getAngle")

method paint*(this: GraphicItemInterface, g: Graphics, canvasAngle: float64, dimension: IntegerDimension, x: int32, y: int32) {.base.} =
        raise newJException("AbstractMethodError", "paint")

method toDom*(this: GraphicItemInterface, canvasDom: CanvasDom): Node {.base, discardable.} =
        raise newJException("AbstractMethodError", "toDom")

method removePoint*(this: GraphicItemInterface): GPoint {.base, discardable.} =
        raise newJException("AbstractMethodError", "removePoint")

method addPoint*(this: GraphicItemInterface, point: GPoint) {.base.} =
        raise newJException("AbstractMethodError", "addPoint")

method mouseClicked*(this: GraphicItemInterface, mouseEvent: MouseEvent, xPixelsPerCell: int32, yPixelsPerCell: int32) {.base.} =
        raise newJException("AbstractMethodError", "mouseClicked")

method mouseEntered*(this: GraphicItemInterface, mouseEvent: MouseEvent) {.base.} =
        raise newJException("AbstractMethodError", "mouseEntered")

method mouseExited*(this: GraphicItemInterface, mouseEvent: MouseEvent) {.base.} =
        raise newJException("AbstractMethodError", "mouseExited")

method mousePressed*(this: GraphicItemInterface, mouseEvent: MouseEvent, xPixelsPerCell: int32, yPixelsPerCell: int32) {.base.} =
        raise newJException("AbstractMethodError", "mousePressed")

method mouseReleased*(this: GraphicItemInterface, mouseEvent: MouseEvent, xPixelsPerCell: int32, yPixelsPerCell: int32) {.base.} =
        raise newJException("AbstractMethodError", "mouseReleased")

method mouseDragged*(this: GraphicItemInterface, mouseEvent: MouseEvent, xPixelsPerCell: int32, yPixelsPerCell: int32) {.base.} =
        raise newJException("AbstractMethodError", "mouseDragged")

method mouseMoved*(this: GraphicItemInterface, mouseEvent: MouseEvent, xPixelsPerCell: int32, yPixelsPerCell: int32) {.base.} =
        raise newJException("AbstractMethodError", "mouseMoved")

method keyPressed*(this: GraphicItemInterface, keyEvent: KeyEvent) {.base.} =
        raise newJException("AbstractMethodError", "keyPressed")

method keyReleased*(this: GraphicItemInterface, keyEvent: KeyEvent) {.base.} =
        raise newJException("AbstractMethodError", "keyReleased")

method keyTyped*(this: GraphicItemInterface, keyEvent: KeyEvent) {.base.} =
        raise newJException("AbstractMethodError", "keyTyped")

method duplicate*(this: GraphicItemInterface): GraphicItemInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "duplicate")

