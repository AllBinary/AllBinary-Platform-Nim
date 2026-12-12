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
# package org.allbinary.game.paint

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/graphics/displayable/DisplayInfoSingleton as DisplayInfoSingletonModule
export DisplayInfoSingletonModule
import org/allbinary/graphics/font/MyFontProcessor as MyFontProcessorModule
export MyFontProcessorModule
import org/allbinary/graphics/font/UpdateMyFontInterface as UpdateMyFontInterfaceModule
export UpdateMyFontInterfaceModule
import org/allbinary/graphics/paint/Paintable as PaintableModule
export PaintableModule

#SwtToJ2ME
type
    FullScreenPaintable* = ref object of Paintable
        displayInfo*: DisplayInfoSingleton
        myFontProcessor*: MyFontProcessor
        FULLSCREEN_TEXT*: string
        anchor*: int32
        Y*: int32
        beginWidth*: int32

converter jAsUpdateMyFontInterface*(value: FullScreenPaintable): UpdateMyFontInterface = cast[UpdateMyFontInterface](value)
proc newFullScreenPaintable*(): FullScreenPaintable
proc initFullScreenPaintable*(this: FullScreenPaintable)
proc getInstance*(t: typedesc[FullScreenPaintable]): FullScreenPaintable {.discardable.}
method updateMeasurement*(this: FullScreenPaintable, graphics: Graphics)
method paint*(this: FullScreenPaintable, graphics: Graphics)

import javax/microedition/lcdui/Font as JQ_javax_microedition_lcdui_FontModule
export JQ_javax_microedition_lcdui_FontModule
import org/allbinary/graphics/Anchor as AnchorModule
export AnchorModule
import org/allbinary/graphics/font/UpdateMyFontProcessor as UpdateMyFontProcessorModule
export UpdateMyFontProcessorModule


# Java field initializers run after the base initializer
proc initFieldsFullScreenPaintable(this: FullScreenPaintable) =
    this.displayInfo = DisplayInfoSingleton.getInstance()
    this.myFontProcessor = newUpdateMyFontProcessor(this)
    this.FULLSCREEN_TEXT = "F11 - Toggle Fullscreen"
    this.anchor = Anchor.TOP_LEFT
    this.Y = 0
    this.beginWidth = 0
    discard

proc getInstance*(t: typedesc[FullScreenPaintable]): FullScreenPaintable {.discardable.} =
        return newFullScreenPaintable()

proc initFullScreenPaintable*(this: FullScreenPaintable) =
        initPaintable(this)
        this.initFieldsFullScreenPaintable()
        discard

proc newFullScreenPaintable*(): FullScreenPaintable =
    result = jnewNamed(FullScreenPaintable(), "org.allbinary.game.paint.FullScreenPaintable")
    initFullScreenPaintable(result)

method updateMeasurement*(this: FullScreenPaintable, graphics: Graphics) =
        let font: JQ_javax_microedition_lcdui_FontModule.Font = graphics.getFont()
        this.Y = 4 *% font.getHeight()
        this.beginWidth = (ashr(font.stringWidth(this.FULLSCREEN_TEXT), 1))
        this.myFontProcessor = MyFontProcessor.getInstance()

method paint*(this: FullScreenPaintable, graphics: Graphics) =
        this.myFontProcessor.process(graphics)
        let halfWidth: int32 = this.displayInfo.getLastHalfWidth()
        let height: int32 = this.displayInfo.getLastHeight()
        graphics.drawString(this.FULLSCREEN_TEXT, halfWidth -% this.beginWidth, height -% this.Y, this.anchor)

when defined(jStaticCheck):
    proc jStaticCheckFullScreenPaintable() {.used.} =
        discard FullScreenPaintable.getInstance()


when declared(newFullScreenPaintableHook0):
    newFullScreenPaintableHook0 = proc (): Paintable = newFullScreenPaintable()

