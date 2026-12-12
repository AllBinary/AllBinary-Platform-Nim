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
# package org.allbinary.image.gui

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import org/allbinary/image/gui/ImageIcon as ImageIconModule
export ImageIconModule

type
    ImageIconUnique* = ref object of ImageIcon
        id*: int32

proc newImageIconUnique*(bufferedImage: BufferedImage, index: int32): ImageIconUnique
proc initImageIconUnique*(this: ImageIconUnique, bufferedImage: BufferedImage, index: int32)
method getId*(this: ImageIconUnique): int32 {.discardable.}
method setId*(this: ImageIconUnique, id: int32)



# Java field initializers run after the base initializer
proc initFieldsImageIconUnique(this: ImageIconUnique) =
    this.id = 0
    discard

proc initImageIconUnique*(this: ImageIconUnique, bufferedImage: BufferedImage, index: int32) =
        initImageIcon(this, bufferedImage)
        this.initFieldsImageIconUnique()
        this.setId(index)

proc newImageIconUnique*(bufferedImage: BufferedImage, index: int32): ImageIconUnique =
    result = jnewNamed(ImageIconUnique(), "org.allbinary.image.gui.ImageIconUnique")
    initImageIconUnique(result, bufferedImage, index)

method getId*(this: ImageIconUnique): int32 {.discardable.} =
        return this.id

method setId*(this: ImageIconUnique, id: int32) =
        this.id = id

when declared(newImageIconUniqueHook2):
    newImageIconUniqueHook2 = proc (bufferedImage: BufferedImage, index: int32): ImageIcon = newImageIconUnique(bufferedImage, index)

