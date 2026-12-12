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
import org/allbinary/game/layer/RTSLayerCompositePaintable as RTSLayerCompositePaintableModule
export RTSLayerCompositePaintableModule
import org/allbinary/game/layer/UpgradableRTSLayerHudPaintable as UpgradableRTSLayerHudPaintableModule
export UpgradableRTSLayerHudPaintableModule
import org/allbinary/game/layer/RTSLayer as RTSLayerModule
export RTSLayerModule

type
    UpgradableWideRTSLayerPaintable* = ref object of RTSLayerCompositePaintable
        cost*: string

proc newUpgradableWideRTSLayerPaintable*(upgradableRTSLayerHudPaintable: UpgradableRTSLayerHudPaintable): UpgradableWideRTSLayerPaintable
proc initUpgradableWideRTSLayerPaintable*(this: UpgradableWideRTSLayerPaintable, upgradableRTSLayerHudPaintable: UpgradableRTSLayerHudPaintable)
method update*(this: UpgradableWideRTSLayerPaintable, rtsLayer: RTSLayer)
method paint*(this: UpgradableWideRTSLayerPaintable, graphics: Graphics)
method setCost*(this: UpgradableWideRTSLayerPaintable, cost: string) {.base.}
method getCost*(this: UpgradableWideRTSLayerPaintable): string {.base, discardable.}

import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule


# Java field initializers run after the base initializer
proc initFieldsUpgradableWideRTSLayerPaintable(this: UpgradableWideRTSLayerPaintable) =
    this.cost = StringUtil.getInstance().EMPTY_STRING
    discard

proc initUpgradableWideRTSLayerPaintable*(this: UpgradableWideRTSLayerPaintable, upgradableRTSLayerHudPaintable: UpgradableRTSLayerHudPaintable) =
        initRTSLayerCompositePaintable(this, upgradableRTSLayerHudPaintable)
        this.initFieldsUpgradableWideRTSLayerPaintable()

proc newUpgradableWideRTSLayerPaintable*(upgradableRTSLayerHudPaintable: UpgradableRTSLayerHudPaintable): UpgradableWideRTSLayerPaintable =
    result = jnewNamed(UpgradableWideRTSLayerPaintable(), "org.allbinary.game.layer.UpgradableWideRTSLayerPaintable")
    initUpgradableWideRTSLayerPaintable(result, upgradableRTSLayerHudPaintable)

method update*(this: UpgradableWideRTSLayerPaintable, rtsLayer: RTSLayer) =
        jSuperStatement(procCall(RTSLayerCompositePaintable(this).update(rtsLayer)))
        this.setCost(newStringMaker().append(this.getUpgradeCost()).append(CommonSeps.getInstance().SPACE).append(this.getDownGradeCost()).toString())

method paint*(this: UpgradableWideRTSLayerPaintable, graphics: Graphics) =
        graphics.drawString(this.getCost(), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY, 0)

method setCost*(this: UpgradableWideRTSLayerPaintable, cost: string) {.base.} =
        this.cost = cost

method getCost*(this: UpgradableWideRTSLayerPaintable): string {.base, discardable.} =
        return this.cost

when declared(newUpgradableWideRTSLayerPaintableHook1):
    newUpgradableWideRTSLayerPaintableHook1 = proc (upgradableRTSLayerHudPaintable: UpgradableRTSLayerHudPaintable): RTSLayerCompositePaintable = newUpgradableWideRTSLayerPaintable(upgradableRTSLayerHudPaintable)

