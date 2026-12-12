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
import org/allbinary/media/image/ImageUnifierCell as ImageUnifierCellModule
export ImageUnifierCellModule

type
    ImageUnifierProperties* = ref object of JObject
        rows*: int32
        columns*: int32
        imageUnifierCell*: ImageUnifierCell

proc newImageUnifierProperties*(): ImageUnifierProperties
proc initImageUnifierProperties*(this: ImageUnifierProperties)
method getWidth*(this: ImageUnifierProperties): int32 {.base, discardable.}
method getHeight*(this: ImageUnifierProperties): int32 {.base, discardable.}
method getRows*(this: ImageUnifierProperties): int32 {.base, discardable.}
method setRows*(this: ImageUnifierProperties, rows: int32) {.base.}
method getColumns*(this: ImageUnifierProperties): int32 {.base, discardable.}
method setColumns*(this: ImageUnifierProperties, columns: int32) {.base.}
method getImageUnifierCell*(this: ImageUnifierProperties): ImageUnifierCell {.base, discardable.}
method setImageUnifierCell*(this: ImageUnifierProperties, imageUnifierCell: ImageUnifierCell) {.base.}



# Java field initializers run after the base initializer
proc initFieldsImageUnifierProperties(this: ImageUnifierProperties) =
    this.rows = 0
    this.columns = 0
    
    discard

proc initImageUnifierProperties*(this: ImageUnifierProperties) =
        this.initFieldsImageUnifierProperties()
        discard

proc newImageUnifierProperties*(): ImageUnifierProperties =
    result = jnewNamed(ImageUnifierProperties(), "org.allbinary.media.image.ImageUnifierProperties")
    initImageUnifierProperties(result)

method getWidth*(this: ImageUnifierProperties): int32 {.base, discardable.} =
        return this.getColumns().intValue() * this.getImageUnifierCell().getWidth().intValue()

method getHeight*(this: ImageUnifierProperties): int32 {.base, discardable.} =
        return this.getRows().intValue() * this.getImageUnifierCell().getHeight().intValue()

method getRows*(this: ImageUnifierProperties): int32 {.base, discardable.} =
        return this.rows

method setRows*(this: ImageUnifierProperties, rows: int32) {.base.} =
        this.rows = rows

method getColumns*(this: ImageUnifierProperties): int32 {.base, discardable.} =
        return this.columns

method setColumns*(this: ImageUnifierProperties, columns: int32) {.base.} =
        this.columns = columns

method getImageUnifierCell*(this: ImageUnifierProperties): ImageUnifierCell {.base, discardable.} =
        return this.imageUnifierCell

method setImageUnifierCell*(this: ImageUnifierProperties, imageUnifierCell: ImageUnifierCell) {.base.} =
        this.imageUnifierCell = imageUnifierCell

