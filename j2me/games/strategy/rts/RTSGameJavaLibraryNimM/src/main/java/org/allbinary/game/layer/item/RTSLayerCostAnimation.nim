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
import org/allbinary/game/layer/CostLayerInterfaceFactoryInterface as CostLayerInterfaceFactoryInterfaceModule
export CostLayerInterfaceFactoryInterfaceModule
import org/allbinary/game/rts/technology/event/TechEventListenerInterface as TechEventListenerInterfaceModule
export TechEventListenerInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/animation/Animation as AnimationModule
export AnimationModule
import org/allbinary/graphics/font/MyFontProcessor as MyFontProcessorModule
export MyFontProcessorModule
import org/allbinary/graphics/font/UpdateMyFontInterface as UpdateMyFontInterfaceModule
export UpdateMyFontInterfaceModule
import org/allbinary/logic/util/event/AllBinaryEventObject as AllBinaryEventObjectModule
export AllBinaryEventObjectModule
import org/allbinary/logic/math/PrimitiveLongUtil as PrimitiveLongUtilModule
export PrimitiveLongUtilModule

type
    RTSLayerCostAnimation* = ref object of Animation
        logUtil*: LogUtil
        primitiveLongUtil*: PrimitiveLongUtil
        DOLLAR*: string
        image*: JQ_javax_microedition_lcdui_ImageModule.Image
        layerInterfaceFactoryInterface*: CostLayerInterfaceFactoryInterface
        myFontProcessor*: MyFontProcessor
        costString*: JArray[uint16]
        len*: int32
        adjustedCostX*: int32
        fontHeight*: int32

converter jAsTechEventListenerInterface*(value: RTSLayerCostAnimation): TechEventListenerInterface = cast[TechEventListenerInterface](value)
converter jAsEventListenerInterface*(value: RTSLayerCostAnimation): EventListenerInterface = cast[EventListenerInterface](value)
converter jAsUpdateMyFontInterface*(value: RTSLayerCostAnimation): UpdateMyFontInterface = cast[UpdateMyFontInterface](value)
proc newRTSLayerCostAnimation*(image: JQ_javax_microedition_lcdui_ImageModule.Image, layerInterfaceFactoryInterface: CostLayerInterfaceFactoryInterface): RTSLayerCostAnimation
proc initRTSLayerCostAnimation*(this: RTSLayerCostAnimation, image: JQ_javax_microedition_lcdui_ImageModule.Image, layerInterfaceFactoryInterface: CostLayerInterfaceFactoryInterface)
method updateMeasurement*(this: RTSLayerCostAnimation, graphics: Graphics)
method onEvent*(this: RTSLayerCostAnimation, event: AllBinaryEventObject)
method onTechEvent*(this: RTSLayerCostAnimation, event: AllBinaryEventObject)
method update*(this: RTSLayerCostAnimation) {.base.}
method paintXY*(this: RTSLayerCostAnimation, graphics: Graphics, x: int32, y: int32)

import javax/microedition/lcdui/Font as FontModule
export FontModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/ForcedLogUtil as ForcedLogUtilModule
export ForcedLogUtilModule
import org/allbinary/graphics/font/UpdateMyFontProcessor as UpdateMyFontProcessorModule
export UpdateMyFontProcessorModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/logic/util/event/EventStrings as EventStringsModule
export EventStringsModule


# Java field initializers run after the base initializer
proc initFieldsRTSLayerCostAnimation(this: RTSLayerCostAnimation) =
    this.logUtil = LogUtil.getInstance()
    this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(10000)
    this.DOLLAR = "$"
    
    
    this.myFontProcessor = newUpdateMyFontProcessor(this)
    this.costString = NullUtil.getInstance().NULL_CHAR_ARRAY
    this.len = 0
    this.adjustedCostX = 0
    this.fontHeight = 0
    discard

proc initRTSLayerCostAnimation*(this: RTSLayerCostAnimation, image: JQ_javax_microedition_lcdui_ImageModule.Image, layerInterfaceFactoryInterface: CostLayerInterfaceFactoryInterface) =
        initAnimation(this)
        this.initFieldsRTSLayerCostAnimation()
        this.image = image
        this.layerInterfaceFactoryInterface = layerInterfaceFactoryInterface
        this.update()

proc newRTSLayerCostAnimation*(image: JQ_javax_microedition_lcdui_ImageModule.Image, layerInterfaceFactoryInterface: CostLayerInterfaceFactoryInterface): RTSLayerCostAnimation =
    result = jnewNamed(RTSLayerCostAnimation(), "org.allbinary.game.layer.item.RTSLayerCostAnimation")
    initRTSLayerCostAnimation(result, image, layerInterfaceFactoryInterface)

method updateMeasurement*(this: RTSLayerCostAnimation, graphics: Graphics) =
        let font: Font = graphics.getFont()
        this.fontHeight = font.getHeight()
        this.adjustedCostX = font.stringWidth(this.DOLLAR)
        this.myFontProcessor = MyFontProcessor.getInstance()

method onEvent*(this: RTSLayerCostAnimation, event: AllBinaryEventObject) =
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this)

method onTechEvent*(this: RTSLayerCostAnimation, event: AllBinaryEventObject) =
        try:
            this.update()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, "onTechEvent", e)

method update*(this: RTSLayerCostAnimation) {.base.} =
        this.len = 0
        this.costString = this.primitiveLongUtil.getCharArray(this.layerInterfaceFactoryInterface.getCost())
        this.len = this.primitiveLongUtil.getCurrentTotalDigits()

method paintXY*(this: RTSLayerCostAnimation, graphics: Graphics, x: int32, y: int32) =
        this.myFontProcessor.process(graphics)
        jSuperStatement(procCall(Animation(this).paintXY(graphics, x, y)))
        let adjustedCostY: int32 = this.image.getHeight() -% this.fontHeight
        var xa: int32 = x +% 2
        graphics.drawString(this.DOLLAR, xa, y +% adjustedCostY, 0)
        graphics.drawChars(this.costString, 0, this.len, x +% this.adjustedCostX, y +% adjustedCostY, 0)

when declared(newRTSLayerCostAnimationHook2):
    newRTSLayerCostAnimationHook2 = proc (image: JQ_javax_microedition_lcdui_ImageModule.Image, layerInterfaceFactoryInterface: CostLayerInterfaceFactoryInterface): Animation = newRTSLayerCostAnimation(image, layerInterfaceFactoryInterface)

