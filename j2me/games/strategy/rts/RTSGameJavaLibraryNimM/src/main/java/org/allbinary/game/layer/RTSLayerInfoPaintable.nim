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
import org/allbinary/graphics/paint/InitUpdatePaintable as InitUpdatePaintableModule
export InitUpdatePaintableModule
import org/allbinary/game/layer/SelectionHudPaintable as SelectionHudPaintableModule
export SelectionHudPaintableModule

type
    RTSLayerInfoPaintable* = ref object of InitUpdatePaintable
        initUpdatePaintable*: InitUpdatePaintable

proc newRTSLayerInfoPaintable*(): RTSLayerInfoPaintable
proc initRTSLayerInfoPaintable*(this: RTSLayerInfoPaintable)
method update*(this: RTSLayerInfoPaintable)
method paint*(this: RTSLayerInfoPaintable, graphics: Graphics)
method updateRTSLayerInfoInit*(this: RTSLayerInfoPaintable, hudPaintable: InitUpdatePaintable) {.base.}
method updateRTSLayerInfoSelection*(this: RTSLayerInfoPaintable, hudPaintable: SelectionHudPaintable) {.base.}

import org/allbinary/graphics/paint/NullInitUpdatePaintable as NullInitUpdatePaintableModule
export NullInitUpdatePaintableModule


# Java field initializers run after the base initializer
proc initFieldsRTSLayerInfoPaintable(this: RTSLayerInfoPaintable) =
    this.initUpdatePaintable = NullInitUpdatePaintable.getInstance()
    discard

proc initRTSLayerInfoPaintable*(this: RTSLayerInfoPaintable) =
        initInitUpdatePaintable(this)
        this.initFieldsRTSLayerInfoPaintable()
        discard

proc newRTSLayerInfoPaintable*(): RTSLayerInfoPaintable =
    result = jnewNamed(RTSLayerInfoPaintable(), "org.allbinary.game.layer.RTSLayerInfoPaintable")
    initRTSLayerInfoPaintable(result)

method update*(this: RTSLayerInfoPaintable) =
        this.initUpdatePaintable.update()

method paint*(this: RTSLayerInfoPaintable, graphics: Graphics) =
        this.initUpdatePaintable.paint(graphics)

method updateRTSLayerInfoInit*(this: RTSLayerInfoPaintable, hudPaintable: InitUpdatePaintable) {.base.} =
        this.initUpdatePaintable = hudPaintable

method updateRTSLayerInfoSelection*(this: RTSLayerInfoPaintable, hudPaintable: SelectionHudPaintable) {.base.} =
        hudPaintable.updateSelectionInfo()
        this.initUpdatePaintable = hudPaintable

when declared(newRTSLayerInfoPaintableHook0):
    newRTSLayerInfoPaintableHook0 = proc (): InitUpdatePaintable = newRTSLayerInfoPaintable()

