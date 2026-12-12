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
# package org.allbinary.game.displayable.canvas

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Canvas as CanvasModule
export CanvasModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/graphics/paint/ProcessPaintable as ProcessPaintableModule
export ProcessPaintableModule
import org/allbinary/util/CircularIndexUtil as CircularIndexUtilModule
export CircularIndexUtilModule
import org/allbinary/game/displayable/canvas/AllBinaryGameCanvas as AllBinaryGameCanvasModule
export AllBinaryGameCanvasModule

type
    BufferedGameCanvasPaintHelper* = ref object of ProcessPaintable
        gameCanvas*: Canvas
        offScreenImage*: JArray[JQ_javax_microedition_lcdui_ImageModule.Image]
        previousImage*: JQ_javax_microedition_lcdui_ImageModule.Image
        circularIndexUtil*: CircularIndexUtil
        drawCircularIndexUtil*: CircularIndexUtil
        anchor*: int32

proc newBufferedGameCanvasPaintHelper*(gameCanvas: AllBinaryGameCanvas): BufferedGameCanvasPaintHelper
proc initBufferedGameCanvasPaintHelper*(this: BufferedGameCanvasPaintHelper, gameCanvas: AllBinaryGameCanvas)
method process*(this: BufferedGameCanvasPaintHelper)
method paint*(this: BufferedGameCanvasPaintHelper, graphics: Graphics)

var BufferedGameCanvasPaintHelper_MAX_IMAGESValue: int32
var BufferedGameCanvasPaintHelper_MAX_IMAGESSet = false
var BufferedGameCanvasPaintHelper_MAX_IMAGESFailed = false
proc MAX_IMAGESPrivate*(t: typedesc[BufferedGameCanvasPaintHelper]): int32 =
    if not BufferedGameCanvasPaintHelper_MAX_IMAGESSet:
        BufferedGameCanvasPaintHelper_MAX_IMAGESSet = true
        try:
            BufferedGameCanvasPaintHelper_MAX_IMAGESValue = 4
        except JException:
            BufferedGameCanvasPaintHelper_MAX_IMAGESFailed = true
            raise
    elif BufferedGameCanvasPaintHelper_MAX_IMAGESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BufferedGameCanvasPaintHelper")
    BufferedGameCanvasPaintHelper_MAX_IMAGESValue

import javax/microedition/lcdui/NullCanvas as NullCanvasModule
export NullCanvasModule
import javax/microedition/lcdui/NullImage as NullImageModule
export NullImageModule
import org/allbinary/graphics/Anchor as AnchorModule
export AnchorModule
import org/allbinary/graphics/displayable/MyCanvas as MyCanvasModule
export MyCanvasModule


# Java field initializers run after the base initializer
proc initFieldsBufferedGameCanvasPaintHelper(this: BufferedGameCanvasPaintHelper) =
    this.gameCanvas = NullCanvas.NULL_CANVASStatic
    this.offScreenImage = newJArray[JQ_javax_microedition_lcdui_ImageModule.Image](BufferedGameCanvasPaintHelper.MAX_IMAGESPrivate, default(JQ_javax_microedition_lcdui_ImageModule.Image))
    this.previousImage = NullImage.NULL_IMAGEStatic
    this.circularIndexUtil = CircularIndexUtil.createInstance(BufferedGameCanvasPaintHelper.MAX_IMAGESPrivate)
    this.drawCircularIndexUtil = CircularIndexUtil.createInstanceAt(BufferedGameCanvasPaintHelper.MAX_IMAGESPrivate -% 1, BufferedGameCanvasPaintHelper.MAX_IMAGESPrivate)
    this.anchor = Anchor.TOP_LEFT
    discard

proc initBufferedGameCanvasPaintHelper*(this: BufferedGameCanvasPaintHelper, gameCanvas: AllBinaryGameCanvas) =
        initProcessPaintable(this)
        this.initFieldsBufferedGameCanvasPaintHelper()
        raise newJException("Exception", "No Longer Used")

proc newBufferedGameCanvasPaintHelper*(gameCanvas: AllBinaryGameCanvas): BufferedGameCanvasPaintHelper =
    result = jnewNamed(BufferedGameCanvasPaintHelper(), "org.allbinary.game.displayable.canvas.BufferedGameCanvasPaintHelper")
    initBufferedGameCanvasPaintHelper(result, gameCanvas)

method process*(this: BufferedGameCanvasPaintHelper) =
        let myCanvas: MyCanvas = (MyCanvas(JObject(this.gameCanvas)))
        myCanvas.draw(this.offScreenImage[this.circularIndexUtil.getIndex()].getGraphics())
        this.circularIndexUtil.next()
        this.drawCircularIndexUtil.next()

method paint*(this: BufferedGameCanvasPaintHelper, graphics: Graphics) =
        this.previousImage = this.offScreenImage[this.drawCircularIndexUtil.getIndex()]
        graphics.drawImage(this.previousImage, 0, 0, this.anchor)

when declared(newBufferedGameCanvasPaintHelperHook1):
    newBufferedGameCanvasPaintHelperHook1 = proc (gameCanvas: AllBinaryGameCanvas): ProcessPaintable = newBufferedGameCanvasPaintHelper(gameCanvas)

