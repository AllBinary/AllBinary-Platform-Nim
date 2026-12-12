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
import org/allbinary/graphics/paint/Paintable as PaintableModule
export PaintableModule
import org/allbinary/game/layer/UpgradableRTSLayerHudPaintable as UpgradableRTSLayerHudPaintableModule
export UpgradableRTSLayerHudPaintableModule
import org/allbinary/game/layer/RTSLayer as RTSLayerModule
export RTSLayerModule

type
    RTSLayerCompositePaintable* = ref object of Paintable
        upgradeCost*: string
        downGradeCost*: string
        UPGRADE*: string
        DOWNGRADE*: string
        upgradableRTSLayerHudPaintable*: UpgradableRTSLayerHudPaintable

proc newRTSLayerCompositePaintable*(upgradableRTSLayerHudPaintable: UpgradableRTSLayerHudPaintable): RTSLayerCompositePaintable
proc initRTSLayerCompositePaintable*(this: RTSLayerCompositePaintable, upgradableRTSLayerHudPaintable: UpgradableRTSLayerHudPaintable)
method update*(this: RTSLayerCompositePaintable, rtsLayer: RTSLayer) {.base.}
method paint*(this: RTSLayerCompositePaintable, graphics: Graphics)
method setUpgradeCost*(this: RTSLayerCompositePaintable, upgradeCost: string) {.base.}
method getUpgradeCost*(this: RTSLayerCompositePaintable): string {.base, discardable.}
method setDownGradeCost*(this: RTSLayerCompositePaintable, downGradeCost: string) {.base.}
method getDownGradeCost*(this: RTSLayerCompositePaintable): string {.base, discardable.}

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule


# Java field initializers run after the base initializer
proc initFieldsRTSLayerCompositePaintable(this: RTSLayerCompositePaintable) =
    this.upgradeCost = StringUtil.getInstance().EMPTY_STRING
    this.downGradeCost = StringUtil.getInstance().EMPTY_STRING
    this.UPGRADE = "Up: $"
    this.DOWNGRADE = "Down: $-"
    
    discard

proc initRTSLayerCompositePaintable*(this: RTSLayerCompositePaintable, upgradableRTSLayerHudPaintable: UpgradableRTSLayerHudPaintable) =
        initPaintable(this)
        this.initFieldsRTSLayerCompositePaintable()
        this.upgradableRTSLayerHudPaintable = upgradableRTSLayerHudPaintable

proc newRTSLayerCompositePaintable*(upgradableRTSLayerHudPaintable: UpgradableRTSLayerHudPaintable): RTSLayerCompositePaintable =
    result = jnewNamed(RTSLayerCompositePaintable(), "org.allbinary.game.layer.RTSLayerCompositePaintable")
    initRTSLayerCompositePaintable(result, upgradableRTSLayerHudPaintable)

method update*(this: RTSLayerCompositePaintable, rtsLayer: RTSLayer) {.base.} =
        if rtsLayer.isUpgradeable():
            this.setUpgradeCost(newStringMaker().append(this.UPGRADE).appendint(int32(rtsLayer.getUpgradeCost())).toString())
            discard
        else:
            this.setUpgradeCost(StringUtil.getInstance().EMPTY_STRING)
        if rtsLayer.isDowngradeable():
            this.setDownGradeCost(newStringMaker().append(this.DOWNGRADE).appendint(rtsLayer.getDowngradeCost()).toString())
            discard
        else:
            this.setDownGradeCost(StringUtil.getInstance().EMPTY_STRING)

method paint*(this: RTSLayerCompositePaintable, graphics: Graphics) =
        graphics.drawString(this.getDownGradeCost(), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY1, 0)
        graphics.drawString(this.getUpgradeCost(), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY, 0)

method setUpgradeCost*(this: RTSLayerCompositePaintable, upgradeCost: string) {.base.} =
        this.upgradeCost = upgradeCost

method getUpgradeCost*(this: RTSLayerCompositePaintable): string {.base, discardable.} =
        return this.upgradeCost

method setDownGradeCost*(this: RTSLayerCompositePaintable, downGradeCost: string) {.base.} =
        this.downGradeCost = downGradeCost

method getDownGradeCost*(this: RTSLayerCompositePaintable): string {.base, discardable.} =
        return this.downGradeCost

when declared(newRTSLayerCompositePaintableHook1):
    newRTSLayerCompositePaintableHook1 = proc (upgradableRTSLayerHudPaintable: UpgradableRTSLayerHudPaintable): Paintable = newRTSLayerCompositePaintable(upgradableRTSLayerHudPaintable)

