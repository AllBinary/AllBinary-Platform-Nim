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
# package org.allbinary.input.automation

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/System as SystemModule
export SystemModule

type
    ImageOutputData* = ref object of JObject

proc newImageOutputData*(): ImageOutputData
proc initImageOutputData*(this: ImageOutputData)

import org/allbinary/logic/io/file/FilePathData as FilePathDataModule
export FilePathDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule

var ImageOutputData_SAVE_PATHValue: string
var ImageOutputData_SAVE_PATHSet = false
var ImageOutputData_SAVE_PATHFailed = false
proc SAVE_PATH*(t: typedesc[ImageOutputData]): string =
    if not ImageOutputData_SAVE_PATHSet:
        ImageOutputData_SAVE_PATHSet = true
        try:
            ImageOutputData_SAVE_PATHValue = newStringMaker().append(System.getProperty("user.dir")).appendchar(FilePathData.getInstance().SEPARATORCHAR).append("saves").appendchar(FilePathData.getInstance().SEPARATORCHAR).toString()
        except JException:
            ImageOutputData_SAVE_PATHFailed = true
            raise
    elif ImageOutputData_SAVE_PATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageOutputData")
    ImageOutputData_SAVE_PATHValue


proc initImageOutputData*(this: ImageOutputData) =
        discard
        discard

proc newImageOutputData*(): ImageOutputData =
    result = jnewNamed(ImageOutputData(), "org.allbinary.input.automation.ImageOutputData")
    initImageOutputData(result)

when defined(jStaticCheck):
    proc jStaticCheckImageOutputData() {.used.} =
        discard ImageOutputData.SAVE_PATH


when defined(jClinits):
    proc jclinitImageOutputData*() =
        discard ImageOutputData.SAVE_PATH


