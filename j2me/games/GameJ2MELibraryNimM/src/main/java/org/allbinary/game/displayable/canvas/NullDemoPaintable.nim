#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/displayable/canvas/DemoPaintableInterface as DemoPaintableInterfaceModule
export DemoPaintableInterfaceModule

type
    NullDemoPaintable* = ref object of DemoPaintableInterface

proc newNullDemoPaintable*(): NullDemoPaintable
method showGamePaintable*(this: NullDemoPaintable)


var NullDemoPaintable_NULL_DEMO_PAINTABLEStaticValue: NullDemoPaintable
var NullDemoPaintable_NULL_DEMO_PAINTABLEStaticSet = false
var NullDemoPaintable_NULL_DEMO_PAINTABLEStaticFailed = false
proc NULL_DEMO_PAINTABLEStatic*(t: typedesc[NullDemoPaintable]): NullDemoPaintable =
    if not NullDemoPaintable_NULL_DEMO_PAINTABLEStaticSet:
        NullDemoPaintable_NULL_DEMO_PAINTABLEStaticSet = true
        try:
            NullDemoPaintable_NULL_DEMO_PAINTABLEStaticValue = newNullDemoPaintable()
        except JException:
            NullDemoPaintable_NULL_DEMO_PAINTABLEStaticFailed = true
            raise
    elif NullDemoPaintable_NULL_DEMO_PAINTABLEStaticFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class NullDemoPaintable")
    NullDemoPaintable_NULL_DEMO_PAINTABLEStaticValue


proc initNullDemoPaintable*(this: NullDemoPaintable) =
    discard

proc newNullDemoPaintable*(): NullDemoPaintable =
    result = jnewNamed(NullDemoPaintable(), "org.allbinary.game.displayable.canvas.NullDemoPaintable")
    initNullDemoPaintable(result)

method showGamePaintable*(this: NullDemoPaintable) =
        discard

when defined(jStaticCheck):
    proc jStaticCheckNullDemoPaintable() {.used.} =
        discard NullDemoPaintable.NULL_DEMO_PAINTABLEStatic


when defined(jClinits):
    proc jclinitNullDemoPaintable*() =
        discard NullDemoPaintable.NULL_DEMO_PAINTABLEStatic


