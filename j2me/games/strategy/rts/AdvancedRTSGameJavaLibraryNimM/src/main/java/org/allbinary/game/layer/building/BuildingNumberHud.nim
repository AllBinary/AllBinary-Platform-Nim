#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.building

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/game/ag/layer/hud/basic/NumberStringHud as NumberStringHudModule
export NumberStringHudModule
import org/allbinary/game/graphics/hud/BasicHudFactory as BasicHudFactoryModule
export BasicHudFactoryModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule

type
    BuildingNumberHud* = ref object of NumberStringHud
        baseTextX*: int32
        baseY*: int32
        row*: int32
        prefixLength*: int32
        positionBeforeMeasurement*: bool

proc newBuildingNumberHud*(label: string, maximum: int32, basicHudFactory: BasicHudFactory, basicColor: BasicColor, baseTextX: int32, baseY: int32, row: int32, prefixLength: int32, positionBeforeMeasurement: bool): BuildingNumberHud
proc initBuildingNumberHud*(this: BuildingNumberHud, label: string, maximum: int32, basicHudFactory: BasicHudFactory, basicColor: BasicColor, baseTextX: int32, baseY: int32, row: int32, prefixLength: int32, positionBeforeMeasurement: bool)
method updateMeasurement*(this: BuildingNumberHud, graphics: Graphics)

import javax/microedition/lcdui/Font as FontModule
export FontModule


# Java field initializers run after the base initializer
proc initFieldsBuildingNumberHud(this: BuildingNumberHud) =
    
    
    
    
    
    discard

proc initBuildingNumberHud*(this: BuildingNumberHud, label: string, maximum: int32, basicHudFactory: BasicHudFactory, basicColor: BasicColor, baseTextX: int32, baseY: int32, row: int32, prefixLength: int32, positionBeforeMeasurement: bool) =
        initNumberStringHud(this, label, maximum, basicHudFactory.ABSOLUTE, basicHudFactory.HORIZONTAL, 0, basicColor)
        this.initFieldsBuildingNumberHud()
        this.baseTextX = baseTextX
        this.baseY = baseY
        this.row = row
        this.prefixLength = prefixLength
        this.positionBeforeMeasurement = positionBeforeMeasurement

proc newBuildingNumberHud*(label: string, maximum: int32, basicHudFactory: BasicHudFactory, basicColor: BasicColor, baseTextX: int32, baseY: int32, row: int32, prefixLength: int32, positionBeforeMeasurement: bool): BuildingNumberHud =
    result = jnewNamed(BuildingNumberHud(), "org.allbinary.game.layer.building.BuildingNumberHud")
    initBuildingNumberHud(result, label, maximum, basicHudFactory, basicColor, baseTextX, baseY, row, prefixLength, positionBeforeMeasurement)

method updateMeasurement*(this: BuildingNumberHud, graphics: Graphics) =
        if (not this.positionBeforeMeasurement):
            jSuperStatement(procCall(NumberStringHud(this).updateMeasurement(graphics)))
        let font: Font = graphics.getFont()
        this.updateMaxWidth = this.baseTextX +% this.prefixLength *% font.getHeight()
        this.updateMaxHeight = this.baseY +% this.row *% font.getHeight()
        if this.positionBeforeMeasurement:
            jSuperStatement(procCall(NumberStringHud(this).updateMeasurement(graphics)))

when declared(newBuildingNumberHudHook9):
    newBuildingNumberHudHook9 = proc (label: string, maximum: int32, basicHudFactory: BasicHudFactory, basicColor: BasicColor, baseTextX: int32, baseY: int32, row: int32, prefixLength: int32, positionBeforeMeasurement: bool): NumberStringHud = newBuildingNumberHud(label, maximum, basicHudFactory, basicColor, baseTextX, baseY, row, prefixLength, positionBeforeMeasurement)

