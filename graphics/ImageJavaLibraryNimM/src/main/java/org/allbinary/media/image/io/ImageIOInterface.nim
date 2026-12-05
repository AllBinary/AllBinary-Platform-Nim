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
# package org.allbinary.media.image.io

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule

type
    ImageIOInterface* = ref object of JObject

proc newImageIOInterface*(): ImageIOInterface = ImageIOInterface()



method save*(this: ImageIOInterface, frame: int64) {.base.} =
        raise newJException("AbstractMethodError", "save")

