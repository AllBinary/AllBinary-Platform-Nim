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
import java/lang/Integer as IntegerModule
export IntegerModule
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/game/graphics/hud/BasicHud as BasicHudModule
export BasicHudModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule

#super.paint(graphics, positionString, currentPostString, offset2, offset);
type
    PositionWidget* = ref object of BasicHud
        position*: int32
        positionString*: string

proc newPositionWidget*(position: int32, location: int32, direction: int32, basicColor: BasicColor): PositionWidget
proc initPositionWidget*(this: PositionWidget, position: int32, location: int32, direction: int32, basicColor: BasicColor)
method get*(this: PositionWidget): int32 {.base, discardable.}
method set*(this: PositionWidget, position: int32) {.base.}
method paint*(this: PositionWidget, graphics: Graphics) {.base.}
proc toString*(t: typedesc[PositionWidget], position: int32): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule


# Java field initializers run after the base initializer
proc initFieldsPositionWidget(this: PositionWidget) =
    this.position = 0
    this.positionString = StringUtil.getInstance().EMPTY_STRING
    discard

proc initPositionWidget*(this: PositionWidget, position: int32, location: int32, direction: int32, basicColor: BasicColor) =
        initBasicHud(this, location, direction, 2, basicColor)
        this.initFieldsPositionWidget()
        this.updateMaxHeight = 10
        this.updateMaxWidth = 40

proc newPositionWidget*(position: int32, location: int32, direction: int32, basicColor: BasicColor): PositionWidget =
    result = jnewNamed(PositionWidget(), "org.allbinary.game.layer.hud.basic.PositionWidget")
    initPositionWidget(result, position, location, direction, basicColor)

method get*(this: PositionWidget): int32 {.base, discardable.} =
        return this.position

method set*(this: PositionWidget, position: int32) {.base.} =
        this.position = position
        this.positionString = PositionWidget.toString(this.get())

method paint*(this: PositionWidget, graphics: Graphics) {.base.} =
        jSuperStatement(procCall(BasicHud(this).paintString(graphics, this.positionString)))

proc toString*(t: typedesc[PositionWidget], position: int32): string {.discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(jstr(position))
        if position == 1:
            stringBuffer.append("st")
            discard
        elif position == 2:
            stringBuffer.append("nd")
            discard
        elif position == 3:
            stringBuffer.append("rd")
            discard
        else:
            stringBuffer.append("th")
        return stringBuffer.toString()

when defined(jStaticCheck):
    proc jStaticCheckPositionWidget() {.used.} =
        discard PositionWidget.toString(default(int32))


when declared(newPositionWidgetHook4):
    newPositionWidgetHook4 = proc (position: int32, location: int32, direction: int32, basicColor: BasicColor): BasicHud = newPositionWidget(position, location, direction, basicColor)

