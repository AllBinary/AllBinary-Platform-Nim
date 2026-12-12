#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/ag/layer/hud/basic/NumberStringHud as NumberStringHudModule
export NumberStringHudModule
import org/allbinary/game/layer/capital/Capital as CapitalModule
export CapitalModule

type
    HudCapital* = ref object of Capital
        capitalGraphic*: NumberStringHud

proc newHudCapital*(moneyGraphic: NumberStringHud): HudCapital
proc initHudCapital*(this: HudCapital, moneyGraphic: NumberStringHud)
method removeMoney*(this: HudCapital, points: int32)
method getTotalMoney*(this: HudCapital): int32 {.discardable.}
method addMoney*(this: HudCapital, points: int32)



# Java field initializers run after the base initializer
proc initFieldsHudCapital(this: HudCapital) =
    
    discard

proc initHudCapital*(this: HudCapital, moneyGraphic: NumberStringHud) =
        initCapital(this)
        this.initFieldsHudCapital()
        this.capitalGraphic = moneyGraphic

proc newHudCapital*(moneyGraphic: NumberStringHud): HudCapital =
    result = jnewNamed(HudCapital(), "org.allbinary.game.layer.capital.HudCapital")
    initHudCapital(result, moneyGraphic)

method removeMoney*(this: HudCapital, points: int32) =
        jSuperStatement(procCall(Capital(this).removeMoney(points)))
        this.capitalGraphic.reduce(points)

method getTotalMoney*(this: HudCapital): int32 {.discardable.} =
        return this.capitalGraphic.get()

method addMoney*(this: HudCapital, points: int32) =
        jSuperStatement(procCall(Capital(this).addMoney(points)))
        this.capitalGraphic.add(points)

when declared(newHudCapitalHook1):
    newHudCapitalHook1 = proc (moneyGraphic: NumberStringHud): Capital = newHudCapital(moneyGraphic)

