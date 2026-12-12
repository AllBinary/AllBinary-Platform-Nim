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
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer as CollidableDestroyableDamageableLayerModule
export CollidableDestroyableDamageableLayerModule
import org/allbinary/game/layer/SelectionHudPaintable as SelectionHudPaintableModule
export SelectionHudPaintableModule
import org/allbinary/game/layer/RTSLayerCompositePaintable as RTSLayerCompositePaintableModule
export RTSLayerCompositePaintableModule
import org/allbinary/game/layer/RTSLayer as RTSLayerModule
export RTSLayerModule

type
    UpgradableRTSLayerHudPaintable* = ref object of SelectionHudPaintable
        PERCENT*: string
        rtsLayer*: CollidableDestroyableDamageableLayer
        costY*: int32
        costY1*: int32
        percentCompleteX2*: int32
        rtsLayerCompositePaintableLateInit*: RTSLayerCompositePaintable
        charHeight*: int32
        charWidth*: int32
        percentComplete*: int32
        percentCompleteX*: int32
        percentCompleteArray*: JArray[uint16]
        currentTotalDigits*: int32

proc newUpgradableRTSLayerHudPaintable*(): UpgradableRTSLayerHudPaintable
proc initUpgradableRTSLayerHudPaintable*(this: UpgradableRTSLayerHudPaintable)
proc getInstance*(t: typedesc[UpgradableRTSLayerHudPaintable]): UpgradableRTSLayerHudPaintable {.discardable.}
method updateMeasurement*(this: UpgradableRTSLayerHudPaintable, graphics: Graphics)
method update*(this: UpgradableRTSLayerHudPaintable)
method updateSelectionInfo*(this: UpgradableRTSLayerHudPaintable)
method updateInfo*(this: UpgradableRTSLayerHudPaintable)
method paint*(this: UpgradableRTSLayerHudPaintable, graphics: Graphics)
method setRtsLayer*(this: UpgradableRTSLayerHudPaintable, rtsLayer: RTSLayer) {.base.}
method getRtsLayer*(this: UpgradableRTSLayerHudPaintable): CollidableDestroyableDamageableLayer {.base, discardable.}

import javax/microedition/lcdui/Font as FontModule
export FontModule
import org/allbinary/logic/java/character/CharArrayFactory as CharArrayFactoryModule
export CharArrayFactoryModule
import org/allbinary/graphics/displayable/DisplayInfoSingleton as DisplayInfoSingletonModule
export DisplayInfoSingletonModule
import org/allbinary/graphics/font/MyFontProcessor as MyFontProcessorModule
export MyFontProcessorModule
import org/allbinary/input/motion/button/CommonButtons as CommonButtonsModule
export CommonButtonsModule
import org/allbinary/game/layer/UpgradableWideRTSLayerPaintable as UpgradableWideRTSLayerPaintableModule
export UpgradableWideRTSLayerPaintableModule

var UpgradableRTSLayerHudPaintable_instanceValue: UpgradableRTSLayerHudPaintable
var UpgradableRTSLayerHudPaintable_instanceSet = false
var UpgradableRTSLayerHudPaintable_instanceFailed = false
proc instance*(t: typedesc[UpgradableRTSLayerHudPaintable]): UpgradableRTSLayerHudPaintable =
    if not UpgradableRTSLayerHudPaintable_instanceSet:
        UpgradableRTSLayerHudPaintable_instanceSet = true
        try:
            UpgradableRTSLayerHudPaintable_instanceValue = newUpgradableRTSLayerHudPaintable()
        except JException:
            UpgradableRTSLayerHudPaintable_instanceFailed = true
            raise
    elif UpgradableRTSLayerHudPaintable_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UpgradableRTSLayerHudPaintable")
    UpgradableRTSLayerHudPaintable_instanceValue


# Java field initializers run after the base initializer
proc initFieldsUpgradableRTSLayerHudPaintable(this: UpgradableRTSLayerHudPaintable) =
    this.PERCENT = "%"
    this.rtsLayer = CollidableDestroyableDamageableLayer.getNullInstance()
    this.costY = 0
    this.costY1 = 0
    this.percentCompleteX2 = 0
    
    this.charHeight = 0
    this.charWidth = 0
    this.percentComplete = 0
    this.percentCompleteX = 0
    this.percentCompleteArray = CharArrayFactory.getInstance().getZeroCharArray()
    this.currentTotalDigits = 0
    discard

proc getInstance*(t: typedesc[UpgradableRTSLayerHudPaintable]): UpgradableRTSLayerHudPaintable {.discardable.} =
        return UpgradableRTSLayerHudPaintable.instance

proc initUpgradableRTSLayerHudPaintable*(this: UpgradableRTSLayerHudPaintable) =
        initSelectionHudPaintable(this)
        this.initFieldsUpgradableRTSLayerHudPaintable()
        discard

proc newUpgradableRTSLayerHudPaintable*(): UpgradableRTSLayerHudPaintable =
    result = jnewNamed(UpgradableRTSLayerHudPaintable(), "org.allbinary.game.layer.UpgradableRTSLayerHudPaintable")
    initUpgradableRTSLayerHudPaintable(result)

method updateMeasurement*(this: UpgradableRTSLayerHudPaintable, graphics: Graphics) =
        jSuperStatement(procCall(SelectionHudPaintable(this).updateMeasurement(graphics)))
        let font: Font = graphics.getFont()
        this.charHeight = font.getHeight()
        this.charWidth = MyFontProcessor.defaultCharWidth(font)

method update*(this: UpgradableRTSLayerHudPaintable) =
        jSuperStatement(procCall(SelectionHudPaintable(this).update()))
        let commonButtons: CommonButtons = CommonButtons.getInstance()
        this.costY = (this.y +% commonButtons.STANDARD_BUTTON_SIZE)
        this.costY1 = (this.y +% commonButtons.STANDARD_BUTTON_SIZE -% this.charHeight)
        this.percentCompleteX2 = this.imageX +% commonButtons.STANDARD_BUTTON_SIZE -% this.charWidth
        let displayInfoSingleton: DisplayInfoSingleton = DisplayInfoSingleton.getInstance()
        if displayInfoSingleton.getLastWidth() > 320:
            this.rtsLayerCompositePaintableLateInit = newUpgradableWideRTSLayerPaintable(this)
            discard
        else:
            this.rtsLayerCompositePaintableLateInit = newRTSLayerCompositePaintable(this)

method updateSelectionInfo*(this: UpgradableRTSLayerHudPaintable) =
        let rtsLayer: RTSLayer = RTSLayer(JObject(this.getRtsLayer()))
        this.rtsLayerCompositePaintableLateInit.update(rtsLayer)
        this.setAnimationInterface(rtsLayer.getVerticleBuildAnimationInterface())
        this.setName(rtsLayer.getName())

method updateInfo*(this: UpgradableRTSLayerHudPaintable) =
        let rtsLayer: RTSLayer = RTSLayer(JObject(this.getRtsLayer()))
        this.percentComplete = rtsLayer.getPercentComplete()
        if this.percentComplete < 10:
            this.percentCompleteX = 32
            discard
        elif this.percentComplete < 100:
            this.percentCompleteX = 24
            discard
        else:
            this.percentCompleteX = 16
        this.percentCompleteArray = this.getPrimitiveLongUtil().getCharArray(this.percentComplete)
        this.currentTotalDigits = this.getPrimitiveLongUtil().getCurrentTotalDigits()

method paint*(this: UpgradableRTSLayerHudPaintable, graphics: Graphics) =
        jSuperStatement(procCall(SelectionHudPaintable(this).paint(graphics)))
        this.rtsLayerCompositePaintableLateInit.paint(graphics)
        graphics.drawChars(this.percentCompleteArray, 0, this.currentTotalDigits, this.imageX +% this.percentCompleteX, this.costY, 0)
        graphics.drawString(this.PERCENT, this.percentCompleteX2, this.costY, 0)
        this.getAnimationInterface().paintXY(graphics, this.imageX, this.y)

method setRtsLayer*(this: UpgradableRTSLayerHudPaintable, rtsLayer: RTSLayer) {.base.} =
        this.rtsLayer = rtsLayer

method getRtsLayer*(this: UpgradableRTSLayerHudPaintable): CollidableDestroyableDamageableLayer {.base, discardable.} =
        return this.rtsLayer

when defined(jStaticCheck):
    proc jStaticCheckUpgradableRTSLayerHudPaintable() {.used.} =
        discard UpgradableRTSLayerHudPaintable.getInstance()
        discard UpgradableRTSLayerHudPaintable.instance


when defined(jClinits):
    proc jclinitUpgradableRTSLayerHudPaintable*() =
        discard UpgradableRTSLayerHudPaintable.instance


when declared(newUpgradableRTSLayerHudPaintableHook0):
    newUpgradableRTSLayerHudPaintableHook0 = proc (): SelectionHudPaintable = newUpgradableRTSLayerHudPaintable()

