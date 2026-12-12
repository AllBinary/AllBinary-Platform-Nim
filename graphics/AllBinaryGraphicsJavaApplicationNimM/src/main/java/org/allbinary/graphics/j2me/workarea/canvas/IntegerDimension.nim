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
# package org.allbinary.graphics.j2me.workarea.canvas

{.warning[UnusedImport]: off.}
import allbinary_java

type
    IntegerDimension* = ref object of JObject
        width*: int32
        height*: int32

proc newIntegerDimension*(width: int32, height: int32): IntegerDimension
proc initIntegerDimension*(this: IntegerDimension, width: int32, height: int32)
method getWidth*(this: IntegerDimension): int32 {.base, discardable.}
method setWidth*(this: IntegerDimension, width: int32) {.base.}
method getHeight*(this: IntegerDimension): int32 {.base, discardable.}
method setHeight*(this: IntegerDimension, height: int32) {.base.}



# Java field initializers run after the base initializer
proc initFieldsIntegerDimension(this: IntegerDimension) =
    this.width = 0
    this.height = 0
    discard

proc initIntegerDimension*(this: IntegerDimension, width: int32, height: int32) =
        this.initFieldsIntegerDimension()
        this.setWidth(width)
        this.setHeight(height)

proc newIntegerDimension*(width: int32, height: int32): IntegerDimension =
    result = jnewNamed(IntegerDimension(), "org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension")
    initIntegerDimension(result, width, height)

method getWidth*(this: IntegerDimension): int32 {.base, discardable.} =
        return this.width

method setWidth*(this: IntegerDimension, width: int32) {.base.} =
        this.width = width

method getHeight*(this: IntegerDimension): int32 {.base, discardable.} =
        return this.height

method setHeight*(this: IntegerDimension, height: int32) {.base.} =
        this.height = height

