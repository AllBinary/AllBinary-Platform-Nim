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
import org/allbinary/animation/Animation as AnimationModule
export AnimationModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/graphics/font/MyFontProcessor as MyFontProcessorModule
export MyFontProcessorModule
import org/allbinary/graphics/font/UpdateMyFontInterface as UpdateMyFontInterfaceModule
export UpdateMyFontInterfaceModule
import org/allbinary/graphics/paint/InitUpdatePaintable as InitUpdatePaintableModule
export InitUpdatePaintableModule
import org/allbinary/logic/math/PrimitiveLongUtil as PrimitiveLongUtilModule
export PrimitiveLongUtilModule

type
    SelectionHudPaintable* = ref object of InitUpdatePaintable
        y*: int32
        primitiveLongUtil*: PrimitiveLongUtil
        updateMyFontProcessor*: MyFontProcessor
        myFontProcessor*: MyFontProcessor
        x*: int32
        textX*: int32
        imageX*: int32
        basicColor*: BasicColor
        color*: int32
        width*: int32
        height*: int32
        name*: string
        animationInterface*: Animation
        backgroundColor*: int32

converter jAsUpdateMyFontInterface*(value: SelectionHudPaintable): UpdateMyFontInterface = cast[UpdateMyFontInterface](value)
proc newSelectionHudPaintable*(): SelectionHudPaintable
proc initSelectionHudPaintable*(this: SelectionHudPaintable)
method updateMeasurement*(this: SelectionHudPaintable, graphics: Graphics)
method update*(this: SelectionHudPaintable)
method updateSelectionInfo*(this: SelectionHudPaintable) {.base.}
method updateInfo*(this: SelectionHudPaintable) {.base.}
method getPrimitiveLongUtil*(this: SelectionHudPaintable): PrimitiveLongUtil {.base, discardable.}
method setAnimationInterface*(this: SelectionHudPaintable, animationInterface: Animation) {.base.}
method getAnimationInterface*(this: SelectionHudPaintable): Animation {.base, discardable.}
method setName*(this: SelectionHudPaintable, name: string) {.base.}
method getName*(this: SelectionHudPaintable): string {.base, discardable.}
method setBasicColorP*(this: SelectionHudPaintable, basicColor: BasicColor)
method getBasicColorP*(this: SelectionHudPaintable): BasicColor {.base, discardable.}
method setColor*(this: SelectionHudPaintable, color: int32) {.base.}
method getColor*(this: SelectionHudPaintable): int32 {.base, discardable.}
method getWidth*(this: SelectionHudPaintable): int32 {.base, discardable.}
method setHeight*(this: SelectionHudPaintable, height: int32) {.base.}
method getHeight*(this: SelectionHudPaintable): int32 {.base, discardable.}
method getX*(this: SelectionHudPaintable): int32 {.base, discardable.}
method paint*(this: SelectionHudPaintable, graphics: Graphics)

import javax/microedition/lcdui/Font as FontModule
export FontModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/animation/NullAnimationFactory as NullAnimationFactoryModule
export NullAnimationFactoryModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/graphics/displayable/DisplayInfoSingleton as DisplayInfoSingletonModule
export DisplayInfoSingletonModule
import org/allbinary/graphics/font/UpdateMyFontProcessor as UpdateMyFontProcessorModule
export UpdateMyFontProcessorModule
import org/allbinary/input/motion/button/CommonButtons as CommonButtonsModule
export CommonButtonsModule
import org/allbinary/input/motion/button/TouchButtonLocationHelper as TouchButtonLocationHelperModule
export TouchButtonLocationHelperModule


# Java field initializers run after the base initializer
proc initFieldsSelectionHudPaintable(this: SelectionHudPaintable) =
    this.y = CommonButtons.getInstance().STANDARD_BUTTON_SIZE +% 17
    
    this.updateMyFontProcessor = newUpdateMyFontProcessor(this)
    this.myFontProcessor = this.updateMyFontProcessor
    this.x = 0
    this.textX = 0
    this.imageX = 0
    this.basicColor = BasicColorFactory.getInstance().BLACK
    this.color = 0
    this.width = 0
    this.height = 0
    this.name = StringUtil.getInstance().EMPTY_STRING
    this.animationInterface = NullAnimationFactory.getFactoryInstance().getInstance(0)
    this.backgroundColor = BasicColorFactory.getInstance().GREY.intValue()
    discard

proc initSelectionHudPaintable*(this: SelectionHudPaintable) =
        initInitUpdatePaintable(this)
        this.initFieldsSelectionHudPaintable()
        this.update()
        this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(10000)

proc newSelectionHudPaintable*(): SelectionHudPaintable =
    result = jnewNamed(SelectionHudPaintable(), "org.allbinary.game.layer.SelectionHudPaintable")
    initSelectionHudPaintable(result)

method updateMeasurement*(this: SelectionHudPaintable, graphics: Graphics) =
        let commonButtons: CommonButtons = CommonButtons.getInstance()
        let font: Font = graphics.getFont()
        this.setHeight(commonButtons.STANDARD_BUTTON_SIZE +% font.getHeight())
        this.myFontProcessor = MyFontProcessor.getInstance()

method update*(this: SelectionHudPaintable) =
        let commonButtons: CommonButtons = CommonButtons.getInstance()
        let touchButtonLocationHelper: TouchButtonLocationHelper = newTouchButtonLocationHelper()
        let displayInfoSingleton: DisplayInfoSingleton = DisplayInfoSingleton.getInstance()
        this.x = commonButtons.STANDARD_BUTTON_SIZE +% touchButtonLocationHelper.getColumnsRemainderHalf()
        this.textX = this.getX() +% 4
        this.width = displayInfoSingleton.getLastWidth() -% this.getX() *% 2
        this.imageX = this.getWidth() +% touchButtonLocationHelper.getColumnsRemainderHalf() -% 10
        this.myFontProcessor = this.updateMyFontProcessor

method updateSelectionInfo*(this: SelectionHudPaintable) {.base.} =
        discard

method updateInfo*(this: SelectionHudPaintable) {.base.} =
        discard

method getPrimitiveLongUtil*(this: SelectionHudPaintable): PrimitiveLongUtil {.base, discardable.} =
        return this.primitiveLongUtil

method setAnimationInterface*(this: SelectionHudPaintable, animationInterface: Animation) {.base.} =
        this.animationInterface = animationInterface

method getAnimationInterface*(this: SelectionHudPaintable): Animation {.base, discardable.} =
        return this.animationInterface

method setName*(this: SelectionHudPaintable, name: string) {.base.} =
        this.name = name

method getName*(this: SelectionHudPaintable): string {.base, discardable.} =
        return this.name

method setBasicColorP*(this: SelectionHudPaintable, basicColor: BasicColor) =
        this.basicColor = basicColor
        this.setColor(basicColor.intValue())

method getBasicColorP*(this: SelectionHudPaintable): BasicColor {.base, discardable.} =
        return this.basicColor

method setColor*(this: SelectionHudPaintable, color: int32) {.base.} =
        this.color = color

method getColor*(this: SelectionHudPaintable): int32 {.base, discardable.} =
        return this.color

method getWidth*(this: SelectionHudPaintable): int32 {.base, discardable.} =
        return this.width

method setHeight*(this: SelectionHudPaintable, height: int32) {.base.} =
        this.height = height

method getHeight*(this: SelectionHudPaintable): int32 {.base, discardable.} =
        return this.height

method getX*(this: SelectionHudPaintable): int32 {.base, discardable.} =
        return this.x

method paint*(this: SelectionHudPaintable, graphics: Graphics) =
        this.myFontProcessor.process(graphics)
        graphics.setColor(this.backgroundColor)
        graphics.drawRect(this.getX(), this.y, this.getWidth(), this.getHeight())
        graphics.setColor(this.getColor())
        graphics.drawString(this.getName(), this.textX, this.y, 0)

when declared(newSelectionHudPaintableHook0):
    newSelectionHudPaintableHook0 = proc (): InitUpdatePaintable = newSelectionHudPaintable()

