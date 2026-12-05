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

type
    ImageStrings* = ref object of JObject
        PNG*: string
        PNG_EXTENSION*: string

proc newImageStrings*(): ImageStrings
proc getInstance*(t: typedesc[ImageStrings]): ImageStrings {.discardable.}


var ImageStrings_instanceValue: ImageStrings
var ImageStrings_instanceSet = false
proc instance*(t: typedesc[ImageStrings]): ImageStrings =
    if not ImageStrings_instanceSet:
        ImageStrings_instanceSet = true
        ImageStrings_instanceValue = newImageStrings()
    ImageStrings_instanceValue


# Java field initializers run after the base initializer
proc initFieldsImageStrings(this: ImageStrings) =
    this.PNG = "PNG"
    this.PNG_EXTENSION = ".png"
    discard

proc initImageStrings*(this: ImageStrings) =
    this.initFieldsImageStrings()

proc newImageStrings*(): ImageStrings =
    result = ImageStrings()
    initImageStrings(result)

proc getInstance*(t: typedesc[ImageStrings]): ImageStrings {.discardable.} =
        return ImageStrings.instance

when defined(jStaticCheck):
    proc jStaticCheckImageStrings() {.used.} =
        discard ImageStrings.getInstance()
        discard ImageStrings.instance


