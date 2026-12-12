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
import org/allbinary/game/layer/hud/LapInfo as LapInfoModule
export LapInfoModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule

type
    LapWidget* = ref object of BasicHud
        LAP_STR*: string
        OF_STR*: string
        string*: string

proc newLapWidget*(location: int32, direction: int32, basicColor: BasicColor): LapWidget
proc initLapWidget*(this: LapWidget, location: int32, direction: int32, basicColor: BasicColor)
method update*(this: LapWidget, lapInfo: LapInfo) {.base.}
method paint*(this: LapWidget, graphics: Graphics) {.base.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule


# Java field initializers run after the base initializer
proc initFieldsLapWidget(this: LapWidget) =
    this.LAP_STR = "Lap "
    this.OF_STR = " of "
    this.string = StringUtil.getInstance().EMPTY_STRING
    discard

proc initLapWidget*(this: LapWidget, location: int32, direction: int32, basicColor: BasicColor) =
        initBasicHud(this, location, direction, 2, basicColor)
        this.initFieldsLapWidget()
        this.updateMaxHeight = 15
        this.updateMaxWidth = 40

proc newLapWidget*(location: int32, direction: int32, basicColor: BasicColor): LapWidget =
    result = jnewNamed(LapWidget(), "org.allbinary.game.layer.hud.basic.LapWidget")
    initLapWidget(result, location, direction, basicColor)

method update*(this: LapWidget, lapInfo: LapInfo) {.base.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.delete(0, stringBuffer.length())
        stringBuffer.append(this.LAP_STR)
        stringBuffer.appendint(lapInfo.getCurrentLap())
        stringBuffer.append(this.OF_STR)
        stringBuffer.appendint(lapInfo.getTotalLaps())
        this.string = stringBuffer.toString()

method paint*(this: LapWidget, graphics: Graphics) {.base.} =
        jSuperStatement(procCall(BasicHud(this).paintString(graphics, this.string)))

when declared(newLapWidgetHook3):
    newLapWidgetHook3 = proc (location: int32, direction: int32, basicColor: BasicColor): BasicHud = newLapWidget(location, direction, basicColor)

