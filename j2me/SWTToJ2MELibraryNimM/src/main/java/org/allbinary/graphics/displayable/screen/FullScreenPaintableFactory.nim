#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.screen

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/graphics/paint/Paintable as PaintableModule
export PaintableModule

type
    FullScreenPaintableFactory* = ref object of JObject
        paintable*: Paintable

proc newFullScreenPaintableFactory*(): FullScreenPaintableFactory
proc getInstance*(t: typedesc[FullScreenPaintableFactory]): FullScreenPaintableFactory {.discardable.}

import org/allbinary/game/paint/FullScreenPaintable as FullScreenPaintableModule
export FullScreenPaintableModule

var FullScreenPaintableFactory_instanceValue: FullScreenPaintableFactory
var FullScreenPaintableFactory_instanceSet = false
var FullScreenPaintableFactory_instanceFailed = false
proc instance*(t: typedesc[FullScreenPaintableFactory]): FullScreenPaintableFactory =
    if not FullScreenPaintableFactory_instanceSet:
        FullScreenPaintableFactory_instanceSet = true
        try:
            FullScreenPaintableFactory_instanceValue = newFullScreenPaintableFactory()
        except JException:
            FullScreenPaintableFactory_instanceFailed = true
            raise
    elif FullScreenPaintableFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class FullScreenPaintableFactory")
    FullScreenPaintableFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsFullScreenPaintableFactory(this: FullScreenPaintableFactory) =
    this.paintable = FullScreenPaintable.getInstance()
    discard

proc initFullScreenPaintableFactory*(this: FullScreenPaintableFactory) =
    this.initFieldsFullScreenPaintableFactory()

proc newFullScreenPaintableFactory*(): FullScreenPaintableFactory =
    result = jnewNamed(FullScreenPaintableFactory(), "org.allbinary.graphics.displayable.screen.FullScreenPaintableFactory")
    initFullScreenPaintableFactory(result)

proc getInstance*(t: typedesc[FullScreenPaintableFactory]): FullScreenPaintableFactory {.discardable.} =
        return FullScreenPaintableFactory.instance

when defined(jStaticCheck):
    proc jStaticCheckFullScreenPaintableFactory() {.used.} =
        discard FullScreenPaintableFactory.getInstance()
        discard FullScreenPaintableFactory.instance


when defined(jClinits):
    proc jclinitFullScreenPaintableFactory*() =
        discard FullScreenPaintableFactory.instance


