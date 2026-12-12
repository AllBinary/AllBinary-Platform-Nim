#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.item

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/animation/Animation as AnimationModule
export AnimationModule
import org/allbinary/graphics/font/MyFontProcessor as MyFontProcessorModule
export MyFontProcessorModule
import org/allbinary/graphics/font/UpdateMyFontInterface as UpdateMyFontInterfaceModule
export UpdateMyFontInterfaceModule

type
    RTSLayerTextAnimation* = ref object of Animation
        image*: JQ_javax_microedition_lcdui_ImageModule.Image
        text*: string
        myFontProcessor*: MyFontProcessor
        fontHeight*: int32

converter jAsUpdateMyFontInterface*(value: RTSLayerTextAnimation): UpdateMyFontInterface = cast[UpdateMyFontInterface](value)
proc newRTSLayerTextAnimation*(text: string, image: JQ_javax_microedition_lcdui_ImageModule.Image): RTSLayerTextAnimation
proc initRTSLayerTextAnimation*(this: RTSLayerTextAnimation, text: string, image: JQ_javax_microedition_lcdui_ImageModule.Image)
method updateMeasurement*(this: RTSLayerTextAnimation, graphics: Graphics)
method paintXY*(this: RTSLayerTextAnimation, graphics: Graphics, x: int32, y: int32)

import javax/microedition/lcdui/Font as FontModule
export FontModule
import org/allbinary/graphics/font/UpdateMyFontProcessor as UpdateMyFontProcessorModule
export UpdateMyFontProcessorModule


# Java field initializers run after the base initializer
proc initFieldsRTSLayerTextAnimation(this: RTSLayerTextAnimation) =
    
    
    this.myFontProcessor = newUpdateMyFontProcessor(this)
    this.fontHeight = 0
    discard

proc initRTSLayerTextAnimation*(this: RTSLayerTextAnimation, text: string, image: JQ_javax_microedition_lcdui_ImageModule.Image) =
        initAnimation(this)
        this.initFieldsRTSLayerTextAnimation()
        this.text = text
        this.image = image

proc newRTSLayerTextAnimation*(text: string, image: JQ_javax_microedition_lcdui_ImageModule.Image): RTSLayerTextAnimation =
    result = jnewNamed(RTSLayerTextAnimation(), "org.allbinary.game.layer.item.RTSLayerTextAnimation")
    initRTSLayerTextAnimation(result, text, image)

method updateMeasurement*(this: RTSLayerTextAnimation, graphics: Graphics) =
        let font: Font = graphics.getFont()
        this.fontHeight = font.getHeight()
        this.myFontProcessor = MyFontProcessor.getInstance()

method paintXY*(this: RTSLayerTextAnimation, graphics: Graphics, x: int32, y: int32) =
        this.myFontProcessor.process(graphics)
        jSuperStatement(procCall(Animation(this).paintXY(graphics, x, y)))
        let adjustedCostY: int32 = this.image.getHeight() -% this.fontHeight
        graphics.drawString(this.text, x, y +% adjustedCostY, 0)

when declared(newRTSLayerTextAnimationHook2):
    newRTSLayerTextAnimationHook2 = proc (text: string, image: JQ_javax_microedition_lcdui_ImageModule.Image): Animation = newRTSLayerTextAnimation(text, image)

