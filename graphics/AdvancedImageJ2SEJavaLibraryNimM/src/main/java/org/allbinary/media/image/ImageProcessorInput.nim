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
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import java/io/File as FileModule
export FileModule

type
    ImageProcessorInput* = ref object of JObject
        bufferedImageArray*: JArray[BufferedImage]
        files*: JArray[JFile]

proc newImageProcessorInput*(files: JArray[JFile], bufferedImageArray: JArray[BufferedImage]): ImageProcessorInput
proc initImageProcessorInput*(this: ImageProcessorInput, files: JArray[JFile], bufferedImageArray: JArray[BufferedImage])
method getBufferedImageArray*(this: ImageProcessorInput): JArray[BufferedImage] {.base, discardable.}
method getFiles*(this: ImageProcessorInput): JArray[JFile] {.base, discardable.}



# Java field initializers run after the base initializer
proc initFieldsImageProcessorInput(this: ImageProcessorInput) =
    
    
    discard

proc initImageProcessorInput*(this: ImageProcessorInput, files: JArray[JFile], bufferedImageArray: JArray[BufferedImage]) =
        discard
        this.initFieldsImageProcessorInput()
        this.bufferedImageArray = bufferedImageArray
        this.files = files

proc newImageProcessorInput*(files: JArray[JFile], bufferedImageArray: JArray[BufferedImage]): ImageProcessorInput =
    result = jnewNamed(ImageProcessorInput(), "org.allbinary.media.image.ImageProcessorInput")
    initImageProcessorInput(result, files, bufferedImageArray)

method getBufferedImageArray*(this: ImageProcessorInput): JArray[BufferedImage] {.base, discardable.} =
        return this.bufferedImageArray

method getFiles*(this: ImageProcessorInput): JArray[JFile] {.base, discardable.} =
        return this.files

