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
# package org.allbinary.media.image

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import org/allbinary/media/image/ImageProcessorInputCompositeInterface as ImageProcessorInputCompositeInterfaceModule
export ImageProcessorInputCompositeInterfaceModule

type
    ImageProcessedVisitor* = ref object of ImageProcessorInputCompositeInterface

proc newImageProcessedVisitor*(): ImageProcessedVisitor = ImageProcessedVisitor()



method visit*(this: ImageProcessedVisitor, generatedBufferedImage: BufferedImage, nameEnding: string, index: int32) {.base.} =
        raise newJException("AbstractMethodError", "visit")

