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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/game/layer/SelectionHudPaintable as SelectionHudPaintableModule
export SelectionHudPaintableModule

type
    MultiSelectPaintable* = ref object of SelectionHudPaintable
        rootNameList*: BasicArrayList
        totalCharArray*: JArray[uint16]
        rootNamesString*: string
        TOTAL*: string
        backgroundColorOfMultiSelectPaintable*: int32
        totalWidth*: int32
        textLine2Y*: int32

proc newMultiSelectPaintable*(): MultiSelectPaintable
proc initMultiSelectPaintable*(this: MultiSelectPaintable)
method updateMeasurement*(this: MultiSelectPaintable, graphics: Graphics)
method update*(this: MultiSelectPaintable, list: BasicArrayList) {.base.}
method clear*(this: MultiSelectPaintable) {.base.}
method paint*(this: MultiSelectPaintable, graphics: Graphics)

import javax/microedition/lcdui/Font as FontModule
export FontModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/graphics/color/BasicColorFactory as BasicColorFactoryModule
export BasicColorFactoryModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/game/layer/RTSLayer as RTSLayerModule
export RTSLayerModule


# Java field initializers run after the base initializer
proc initFieldsMultiSelectPaintable(this: MultiSelectPaintable) =
    this.rootNameList = newBasicArrayListD()
    this.totalCharArray = NullUtil.getInstance().NULL_CHAR_ARRAY
    this.rootNamesString = StringUtil.getInstance().EMPTY_STRING
    this.TOTAL = "Total Selected: "
    this.backgroundColorOfMultiSelectPaintable = BasicColorFactory.getInstance().GREY.intValue()
    this.totalWidth = 0
    this.textLine2Y = 0
    discard

proc initMultiSelectPaintable*(this: MultiSelectPaintable) =
        initSelectionHudPaintable(this)
        this.initFieldsMultiSelectPaintable()
        discard

proc newMultiSelectPaintable*(): MultiSelectPaintable =
    result = jnewNamed(MultiSelectPaintable(), "org.allbinary.game.layer.MultiSelectPaintable")
    initMultiSelectPaintable(result)

method updateMeasurement*(this: MultiSelectPaintable, graphics: Graphics) =
        jSuperStatement(procCall(SelectionHudPaintable(this).updateMeasurement(graphics)))
        let font: Font = graphics.getFont()
        this.totalWidth = font.stringWidth(this.TOTAL)
        this.textLine2Y = (this.y +% font.getHeight())

method update*(this: MultiSelectPaintable, list: BasicArrayList) {.base.} =
        this.clear()
        var size: int32 = list.size()
        this.totalCharArray = this.getPrimitiveLongUtil().getCharArray(size)
        block:
            var index: int32 = list.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                var rtsLayer: RTSLayer = RTSLayer(JObject(list.get(index)))
                if (not this.rootNameList.contains(rtsLayer.getRootName())):
                    this.rootNameList.add(rtsLayer.getRootName())
        let COMMA_SEP: string = CommonSeps.getInstance().COMMA_SEP
        let stringBuffer: StringMaker = newStringMaker()
        block:
            var index: int32 = this.rootNameList.size() -% 1
            while index >= 0:
                defer: index = index -% 1
                var rootName: string = jCastString(this.rootNameList.get(index))
                stringBuffer.append(rootName)
                if index != 0:
                    stringBuffer.append(COMMA_SEP)
        this.rootNamesString = stringBuffer.toString()

method clear*(this: MultiSelectPaintable) {.base.} =
        this.rootNameList.clear()

method paint*(this: MultiSelectPaintable, graphics: Graphics) =
        graphics.setColor(this.backgroundColorOfMultiSelectPaintable)
        graphics.drawRect(this.getX(), this.y, this.getWidth(), this.getHeight())
        graphics.setColor(this.getColor())
        graphics.drawString(this.TOTAL, this.textX, this.y, 0)
        graphics.drawChars(this.totalCharArray, 0, this.getPrimitiveLongUtil().getCurrentTotalDigits(), this.textX +% this.totalWidth, this.y, 0)
        graphics.drawString(this.rootNamesString, this.textX, this.textLine2Y, 0)

when declared(newMultiSelectPaintableHook0):
    newMultiSelectPaintableHook0 = proc (): SelectionHudPaintable = newMultiSelectPaintable()

