#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2026 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.animation

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/animation/ShapeType as ShapeTypeModule
export ShapeTypeModule

type
    ShapeTypeFactory* = ref object of JObject
        KEY_LINE*: string
        KEY_CIRCLE*: string
        KEY_RECTANGLE*: string
        KEY_RECT*: string
        LINE*: ShapeType
        CIRCLE*: ShapeType
        RECTANGLE*: ShapeType

proc newShapeTypeFactory*(): ShapeTypeFactory
proc initShapeTypeFactory*(this: ShapeTypeFactory)
proc getInstance*(t: typedesc[ShapeTypeFactory]): ShapeTypeFactory {.discardable.}


var ShapeTypeFactory_instanceValue: ShapeTypeFactory
var ShapeTypeFactory_instanceSet = false
var ShapeTypeFactory_instanceFailed = false
proc instance*(t: typedesc[ShapeTypeFactory]): ShapeTypeFactory =
    if not ShapeTypeFactory_instanceSet:
        ShapeTypeFactory_instanceSet = true
        try:
            ShapeTypeFactory_instanceValue = newShapeTypeFactory()
        except JException:
            ShapeTypeFactory_instanceFailed = true
            raise
    elif ShapeTypeFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ShapeTypeFactory")
    ShapeTypeFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsShapeTypeFactory(this: ShapeTypeFactory) =
    this.KEY_LINE = "line"
    this.KEY_CIRCLE = "circle"
    this.KEY_RECTANGLE = "rectangle"
    this.KEY_RECT = "rect"
    
    
    
    discard

proc getInstance*(t: typedesc[ShapeTypeFactory]): ShapeTypeFactory {.discardable.} =
        return ShapeTypeFactory.instance

proc initShapeTypeFactory*(this: ShapeTypeFactory) =
        this.initFieldsShapeTypeFactory()
        this.LINE = newShapeType(this.KEY_LINE)
        this.CIRCLE = newShapeType(this.KEY_CIRCLE)
        this.RECTANGLE = newShapeType(this.KEY_RECTANGLE)

proc newShapeTypeFactory*(): ShapeTypeFactory =
    result = jnewNamed(ShapeTypeFactory(), "org.allbinary.animation.ShapeTypeFactory")
    initShapeTypeFactory(result)

when defined(jStaticCheck):
    proc jStaticCheckShapeTypeFactory() {.used.} =
        discard ShapeTypeFactory.getInstance()
        discard ShapeTypeFactory.instance


when defined(jClinits):
    proc jclinitShapeTypeFactory*() =
        discard ShapeTypeFactory.instance


