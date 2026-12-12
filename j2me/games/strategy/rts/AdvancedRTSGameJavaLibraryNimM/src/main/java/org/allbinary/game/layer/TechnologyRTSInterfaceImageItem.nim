#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/graphics/form/item/ABCustomImageItem as ABCustomImageItemModule
export ABCustomImageItemModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/graphics/font/MyFontProcessor as MyFontProcessorModule
export MyFontProcessorModule
import org/allbinary/graphics/font/UpdateMyFontInterface as UpdateMyFontInterfaceModule
export UpdateMyFontInterfaceModule
import org/allbinary/logic/math/PrimitiveLongUtil as PrimitiveLongUtilModule
export PrimitiveLongUtilModule
import org/allbinary/game/layer/RTSInterface as RTSInterfaceModule
export RTSInterfaceModule

type
    TechnologyRTSInterfaceImageItem* = ref object of ABCustomImageItem
        rtsInterface*: RTSInterface
        primitiveLongUtil*: PrimitiveLongUtil
        LEVEL*: string
        COST*: string
        DOLLAR*: string
        myFontProcessorOfTechnologyRTSInterfaceImageItem*: MyFontProcessor
        costString*: JArray[uint16]
        costLength*: int32
        levelString*: JArray[uint16]
        levelLength*: int32
        adjustedCostLabelY*: int32
        adjustedCostX*: int32
        adjustedCostY*: int32
        adjustedLevelX*: int32
        adjustedLevelY*: int32

converter jAsUpdateMyFontInterface*(value: TechnologyRTSInterfaceImageItem): UpdateMyFontInterface = cast[UpdateMyFontInterface](value)
proc newTechnologyRTSInterfaceImageItem*(label: string, img: JQ_javax_microedition_lcdui_ImageModule.Image, layout: int32, altText: string, basicColor: BasicColor, rtsInterface: RTSInterface): TechnologyRTSInterfaceImageItem
proc initTechnologyRTSInterfaceImageItem*(this: TechnologyRTSInterfaceImageItem, label: string, img: JQ_javax_microedition_lcdui_ImageModule.Image, layout: int32, altText: string, basicColor: BasicColor, rtsInterface: RTSInterface)
method updateMeasurement*(this: TechnologyRTSInterfaceImageItem, graphics: Graphics)
method getRtsInterface*(this: TechnologyRTSInterfaceImageItem): RTSInterface {.base, discardable.}
method update*(this: TechnologyRTSInterfaceImageItem) {.base.}
method paintXY*(this: TechnologyRTSInterfaceImageItem, graphics: Graphics, x: int32, y: int32)

import javax/microedition/lcdui/Font as FontModule
export FontModule
import javax/microedition/lcdui/NullImage as NullImageModule
export NullImageModule
import org/allbinary/logic/java/character/CharArrayFactory as CharArrayFactoryModule
export CharArrayFactoryModule
import org/allbinary/graphics/font/UpdateMyFontProcessor as UpdateMyFontProcessorModule
export UpdateMyFontProcessorModule


# Java field initializers run after the base initializer
proc initFieldsTechnologyRTSInterfaceImageItem(this: TechnologyRTSInterfaceImageItem) =
    
    this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(10000)
    this.LEVEL = "Level"
    this.COST = "Cost"
    this.DOLLAR = "$"
    this.myFontProcessorOfTechnologyRTSInterfaceImageItem = newUpdateMyFontProcessor(this)
    this.costString = CharArrayFactory.getInstance().getZeroCharArray()
    this.costLength = 0
    this.levelString = CharArrayFactory.getInstance().getZeroCharArray()
    this.levelLength = 0
    this.adjustedCostLabelY = 0
    this.adjustedCostX = 0
    this.adjustedCostY = 0
    this.adjustedLevelX = 0
    this.adjustedLevelY = 0
    discard

proc initTechnologyRTSInterfaceImageItem*(this: TechnologyRTSInterfaceImageItem, label: string, img: JQ_javax_microedition_lcdui_ImageModule.Image, layout: int32, altText: string, basicColor: BasicColor, rtsInterface: RTSInterface) =
        initABCustomImageItem(this, label, img, layout, altText, basicColor, 0)
        this.initFieldsTechnologyRTSInterfaceImageItem()
        this.rtsInterface = rtsInterface
        this.update()

proc newTechnologyRTSInterfaceImageItem*(label: string, img: JQ_javax_microedition_lcdui_ImageModule.Image, layout: int32, altText: string, basicColor: BasicColor, rtsInterface: RTSInterface): TechnologyRTSInterfaceImageItem =
    result = jnewNamed(TechnologyRTSInterfaceImageItem(), "org.allbinary.game.layer.TechnologyRTSInterfaceImageItem")
    initTechnologyRTSInterfaceImageItem(result, label, img, layout, altText, basicColor, rtsInterface)

method updateMeasurement*(this: TechnologyRTSInterfaceImageItem, graphics: Graphics) =
        let font: Font = graphics.getFont()
        let fontHeight: int32 = font.getHeight()
        var imageHeight: int32 = 0
        let image: JQ_javax_microedition_lcdui_ImageModule.Image = this.getImage()
        if (not jSame(image, NullImage.NULL_IMAGEStatic)):
            imageHeight = image.getHeight()
        this.adjustedCostLabelY = -this.yOffset +% imageHeight -% (3 *% fontHeight)
        this.adjustedCostY = -this.yOffset +% imageHeight -% (2 *% fontHeight)
        this.adjustedCostX = 2 +% (jLength(this.DOLLAR) *% (fontHeight -% 1))
        this.adjustedLevelY = -this.yOffset +% imageHeight -% fontHeight
        this.adjustedLevelX = 2 +% (jLength(this.LEVEL) *% (fontHeight -% 1))
        this.myFontProcessorOfTechnologyRTSInterfaceImageItem = MyFontProcessor.getInstance()

method getRtsInterface*(this: TechnologyRTSInterfaceImageItem): RTSInterface {.base, discardable.} =
        return this.rtsInterface

method update*(this: TechnologyRTSInterfaceImageItem) {.base.} =
        this.costString = this.primitiveLongUtil.getCharArray(this.getRtsInterface().getUpgradeCost())
        this.levelString = this.primitiveLongUtil.getCharArray(this.getRtsInterface().getLevel())

method paintXY*(this: TechnologyRTSInterfaceImageItem, graphics: Graphics, x: int32, y: int32) =
        this.myFontProcessorOfTechnologyRTSInterfaceImageItem.process(graphics)
        jSuperStatement(procCall(ABCustomImageItem(this).paintXY(graphics, x, y)))
        var xa: int32 = x +% 2
        graphics.drawString(this.COST, xa, y +% this.adjustedCostLabelY, 0)
        graphics.drawString(this.DOLLAR, xa, y +% this.adjustedCostY, 0)
        graphics.drawChars(this.costString, 0, this.costLength, x +% this.adjustedCostX, y +% this.adjustedCostY, 0)
        graphics.drawString(this.LEVEL, xa, y +% this.adjustedLevelY, 0)
        graphics.drawChars(this.levelString, 0, this.levelLength, x +% this.adjustedLevelX, y +% this.adjustedLevelY, 0)

when declared(newTechnologyRTSInterfaceImageItemHook6):
    newTechnologyRTSInterfaceImageItemHook6 = proc (label: string, img: JQ_javax_microedition_lcdui_ImageModule.Image, layout: int32, altText: string, basicColor: BasicColor, rtsInterface: RTSInterface): ABCustomImageItem = newTechnologyRTSInterfaceImageItem(label, img, layout, altText, basicColor, rtsInterface)

