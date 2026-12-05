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
import org/allbinary/media/image/ImageProcessorInput as ImageProcessorInputModule
export ImageProcessorInputModule

type
    ImageProcessorInputCompositeInterface* = ref object of JObject

proc newImageProcessorInputCompositeInterface*(): ImageProcessorInputCompositeInterface = ImageProcessorInputCompositeInterface()



method getImageProcessorInput*(this: ImageProcessorInputCompositeInterface): ImageProcessorInput {.base, discardable.} =
        raise newJException("AbstractMethodError", "getImageProcessorInput")

method setImageProcessorInput*(this: ImageProcessorInputCompositeInterface, imageProcessorInput: ImageProcessorInput) {.base.} =
        raise newJException("AbstractMethodError", "setImageProcessorInput")

