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
import org/allbinary/graphics/font/UpdateMyFontInterface as UpdateMyFontInterfaceModule
export UpdateMyFontInterfaceModule
import org/allbinary/game/layer/SelectionHudPaintable as SelectionHudPaintableModule
export SelectionHudPaintableModule
import org/allbinary/game/layer/RTSLayer as RTSLayerModule
export RTSLayerModule

type
    RTSLayerHudPaintable* = ref object of SelectionHudPaintable
        weaponProperties*: JArray[string]
        rtsLayer*: CollidableDestroyableDamageableLayer
        costY*: int32
        costY1*: int32
        fontHeight*: int32

converter jAsUpdateMyFontInterface*(value: RTSLayerHudPaintable): UpdateMyFontInterface = cast[UpdateMyFontInterface](value)
proc newRTSLayerHudPaintable*(): RTSLayerHudPaintable
proc initRTSLayerHudPaintable*(this: RTSLayerHudPaintable)
proc getInstance*(t: typedesc[RTSLayerHudPaintable]): RTSLayerHudPaintable {.discardable.}
method updateMeasurement*(this: RTSLayerHudPaintable, graphics: Graphics)
method updateSelectionInfo*(this: RTSLayerHudPaintable)
method paint*(this: RTSLayerHudPaintable, graphics: Graphics)
method setRtsLayer*(this: RTSLayerHudPaintable, rtsLayer: RTSLayer) {.base.}
method getRtsLayer*(this: RTSLayerHudPaintable): CollidableDestroyableDamageableLayer {.base, discardable.}

import javax/microedition/lcdui/Font as FontModule
export FontModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/AndroidUtil as AndroidUtilModule
export AndroidUtilModule
import org/allbinary/game/part/weapon/BasicWeaponPart as BasicWeaponPartModule
export BasicWeaponPartModule

var RTSLayerHudPaintable_instanceValue: RTSLayerHudPaintable
var RTSLayerHudPaintable_instanceSet = false
var RTSLayerHudPaintable_instanceFailed = false
proc instance*(t: typedesc[RTSLayerHudPaintable]): RTSLayerHudPaintable =
    if not RTSLayerHudPaintable_instanceSet:
        RTSLayerHudPaintable_instanceSet = true
        try:
            RTSLayerHudPaintable_instanceValue = newRTSLayerHudPaintable()
        except JException:
            RTSLayerHudPaintable_instanceFailed = true
            raise
    elif RTSLayerHudPaintable_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RTSLayerHudPaintable")
    RTSLayerHudPaintable_instanceValue


# Java field initializers run after the base initializer
proc initFieldsRTSLayerHudPaintable(this: RTSLayerHudPaintable) =
    this.weaponProperties = StringUtil.getInstance().getArrayInstance()
    this.rtsLayer = CollidableDestroyableDamageableLayer.getNullInstance()
    this.costY = 0
    this.costY1 = 0
    this.fontHeight = 0
    discard

proc getInstance*(t: typedesc[RTSLayerHudPaintable]): RTSLayerHudPaintable {.discardable.} =
        return RTSLayerHudPaintable.instance

proc initRTSLayerHudPaintable*(this: RTSLayerHudPaintable) =
        initSelectionHudPaintable(this)
        this.initFieldsRTSLayerHudPaintable()
        discard

proc newRTSLayerHudPaintable*(): RTSLayerHudPaintable =
    result = jnewNamed(RTSLayerHudPaintable(), "org.allbinary.game.layer.RTSLayerHudPaintable")
    initRTSLayerHudPaintable(result)

method updateMeasurement*(this: RTSLayerHudPaintable, graphics: Graphics) =
        jSuperStatement(procCall(SelectionHudPaintable(this).updateMeasurement(graphics)))
        let font: Font = graphics.getFont()
        this.fontHeight = font.getHeight()
        this.costY1 = (this.y +% ((this.weaponProperties.length +% 1) *% this.fontHeight))
        if (not AndroidUtil.isAndroid()):
            this.costY = this.costY1
            discard
        else:
            this.costY = (this.y +% ((this.weaponProperties.length +% 2) *% this.fontHeight))

method updateSelectionInfo*(this: RTSLayerHudPaintable) =
        this.setName(this.getRtsLayer().getName())
        let partInterface: BasicWeaponPart = BasicWeaponPart(JObject(this.getRtsLayer().getPartInterfaceArray()[0]))
        this.weaponProperties = partInterface.getWeaponProperties().toStringArray()
        this.myFontProcessor = this.updateMyFontProcessor

method paint*(this: RTSLayerHudPaintable, graphics: Graphics) =
        jSuperStatement(procCall(SelectionHudPaintable(this).paint(graphics)))
        let size: int32 = this.weaponProperties.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                graphics.drawString(this.weaponProperties[index], this.textX, this.y +% ((index +% 1) *% this.fontHeight), 0)

method setRtsLayer*(this: RTSLayerHudPaintable, rtsLayer: RTSLayer) {.base.} =
        this.rtsLayer = rtsLayer

method getRtsLayer*(this: RTSLayerHudPaintable): CollidableDestroyableDamageableLayer {.base, discardable.} =
        return this.rtsLayer

when defined(jStaticCheck):
    proc jStaticCheckRTSLayerHudPaintable() {.used.} =
        discard RTSLayerHudPaintable.getInstance()
        discard RTSLayerHudPaintable.instance


when defined(jClinits):
    proc jclinitRTSLayerHudPaintable*() =
        discard RTSLayerHudPaintable.instance


when declared(newRTSLayerHudPaintableHook0):
    newRTSLayerHudPaintableHook0 = proc (): SelectionHudPaintable = newRTSLayerHudPaintable()

