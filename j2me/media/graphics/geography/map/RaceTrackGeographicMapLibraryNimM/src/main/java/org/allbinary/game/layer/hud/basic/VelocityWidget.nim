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
# package org.allbinary.game.layer.hud.basic

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/game/graphics/hud/BasicHud as BasicHudModule
export BasicHudModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/logic/math/PrimitiveLongUtil as PrimitiveLongUtilModule
export PrimitiveLongUtilModule

type
    VelocityWidget* = ref object of BasicHud
        KILOMETERS_PER_HOUR_STR*: JArray[uint16]
        totalChars*: int32
        velocity*: int32
        maxVelocity*: int32
        string*: JArray[uint16]
        totalDigits*: int32
        powerOfTenVelocity*: int32
        primitiveLongUtil*: PrimitiveLongUtil
        offset*: int32
        offset2*: int32

proc newVelocityWidget*(powerOfTenVelocity: int32, location: int32, direction: int32, basicColor: BasicColor): VelocityWidget
proc initVelocityWidget*(this: VelocityWidget, powerOfTenVelocity: int32, location: int32, direction: int32, basicColor: BasicColor)
method updateMeasurement*(this: VelocityWidget, graphics: Graphics)
method get*(this: VelocityWidget): int32 {.base, discardable.}
method add*(this: VelocityWidget, value: int32) {.base.}
method set*(this: VelocityWidget, value: int32) {.base.}
method reduce*(this: VelocityWidget, value: int32) {.base.}
method paint*(this: VelocityWidget, graphics: Graphics) {.base.}

import javax/microedition/lcdui/Font as FontModule
export FontModule
import org/allbinary/graphics/opengles/OpenGLFeatureUtil as OpenGLFeatureUtilModule
export OpenGLFeatureUtilModule
import org/allbinary/graphics/font/MyFontProcessor as MyFontProcessorModule
export MyFontProcessorModule
import org/allbinary/logic/math/MathUtil as MathUtilModule
export MathUtilModule
import org/allbinary/logic/math/PrimitiveLongSingleton as PrimitiveLongSingletonModule
export PrimitiveLongSingletonModule


# Java field initializers run after the base initializer
proc initFieldsVelocityWidget(this: VelocityWidget) =
    this.KILOMETERS_PER_HOUR_STR = newJArrayFrom[uint16]([uint16(ord(' ')), uint16(ord('k')), uint16(ord('m')), uint16(ord('/')), uint16(ord('h'))])
    this.totalChars = this.KILOMETERS_PER_HOUR_STR.length
    
    
    this.string = PrimitiveLongSingleton.getInstance().ZERO
    this.totalDigits = 1
    
    
    this.offset = 0
    this.offset2 = 0
    discard

proc initVelocityWidget*(this: VelocityWidget, powerOfTenVelocity: int32, location: int32, direction: int32, basicColor: BasicColor) =
        initBasicHud(this, location, direction, 2, basicColor)
        this.initFieldsVelocityWidget()
        this.powerOfTenVelocity = powerOfTenVelocity
        this.maxVelocity = powerOfTenVelocity
        this.velocity = 0
        this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(powerOfTenVelocity)
        this.updateMaxHeight = 14

proc newVelocityWidget*(powerOfTenVelocity: int32, location: int32, direction: int32, basicColor: BasicColor): VelocityWidget =
    result = jnewNamed(VelocityWidget(), "org.allbinary.game.layer.hud.basic.VelocityWidget")
    initVelocityWidget(result, powerOfTenVelocity, location, direction, basicColor)

method updateMeasurement*(this: VelocityWidget, graphics: Graphics) =
        let font: Font = graphics.getFont()
        this.updateMaxWidth = font.getSize() *% (5 +% MathUtil.getInstance().getTotalDigits(this.powerOfTenVelocity) +% 1)
        jSuperStatement(procCall(BasicHud(this).updateMeasurement(graphics)))
        this.offset = MyFontProcessor.defaultStringWidth(font, this.primitiveLongUtil.getMaxDigits()) +% MyFontProcessor.defaultStringWidth(font, 2)
        this.offset2 = this.offset -% MyFontProcessor.defaultStringWidth(font, this.totalDigits) -% MyFontProcessor.defaultStringWidth(font, 2)

method get*(this: VelocityWidget): int32 {.base, discardable.} =
        return this.velocity

method add*(this: VelocityWidget, value: int32) {.base.} =
        this.set(this.velocity +% value)

method set*(this: VelocityWidget, value: int32) {.base.} =
        var lastVelocity: int32 = this.velocity
        this.velocity = value
        if this.velocity > this.maxVelocity:
            this.velocity = 0
        if lastVelocity != this.velocity:
            this.string = this.primitiveLongUtil.getCharArray(this.velocity *% 18)
            if OpenGLFeatureUtil.getInstance().isAnyThreed():
                this.totalDigits = this.primitiveLongUtil.getCurrentTotalDigits() +% 1
                discard
            else:
                this.totalDigits = this.primitiveLongUtil.getCurrentTotalDigits()
            this.myFontProcessor = this.updateMyFontProcessor

method reduce*(this: VelocityWidget, value: int32) {.base.} =
        this.set(this.velocity -% value)

method paint*(this: VelocityWidget, graphics: Graphics) {.base.} =
        jSuperStatement(procCall(BasicHud(this).paintDXY(graphics, this.string, 0, this.totalDigits, this.KILOMETERS_PER_HOUR_STR, 0, this.totalChars, this.offset2, this.offset)))

when declared(newVelocityWidgetHook4):
    newVelocityWidgetHook4 = proc (powerOfTenVelocity: int32, location: int32, direction: int32, basicColor: BasicColor): BasicHud = newVelocityWidget(powerOfTenVelocity, location, direction, basicColor)

