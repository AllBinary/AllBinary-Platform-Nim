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

type
    ShapeType* = ref object of JObject
        name*: string

proc newShapeType*(name: string): ShapeType
proc initShapeType*(this: ShapeType, name: string)
method getName*(this: ShapeType): string {.base, discardable.}



# Java field initializers run after the base initializer
proc initFieldsShapeType(this: ShapeType) =
    
    discard

proc initShapeType*(this: ShapeType, name: string) =
        this.initFieldsShapeType()
        this.name = name

proc newShapeType*(name: string): ShapeType =
    result = jnewNamed(ShapeType(), "org.allbinary.animation.ShapeType")
    initShapeType(result, name)

method getName*(this: ShapeType): string {.base, discardable.} =
        return this.name

