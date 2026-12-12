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
# package org.allbinary.media.image

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule

type
    ImageUnifierCell* = ref object of JObject
        width*: int32
        height*: int32

proc newImageUnifierCell*(width: int32, height: int32): ImageUnifierCell
proc initImageUnifierCell*(this: ImageUnifierCell, width: int32, height: int32)
method getWidth*(this: ImageUnifierCell): int32 {.base, discardable.}
method setWidth*(this: ImageUnifierCell, width: int32) {.base.}
method getHeight*(this: ImageUnifierCell): int32 {.base, discardable.}
method setHeight*(this: ImageUnifierCell, height: int32) {.base.}



# Java field initializers run after the base initializer
proc initFieldsImageUnifierCell(this: ImageUnifierCell) =
    this.width = 0
    this.height = 0
    discard

proc initImageUnifierCell*(this: ImageUnifierCell, width: int32, height: int32) =
        this.initFieldsImageUnifierCell()
        this.setWidth(width)
        this.setHeight(height)

proc newImageUnifierCell*(width: int32, height: int32): ImageUnifierCell =
    result = jnewNamed(ImageUnifierCell(), "org.allbinary.media.image.ImageUnifierCell")
    initImageUnifierCell(result, width, height)

method getWidth*(this: ImageUnifierCell): int32 {.base, discardable.} =
        return this.width

method setWidth*(this: ImageUnifierCell, width: int32) {.base.} =
        this.width = width

method getHeight*(this: ImageUnifierCell): int32 {.base, discardable.} =
        return this.height

method setHeight*(this: ImageUnifierCell, height: int32) {.base.} =
        this.height = height

