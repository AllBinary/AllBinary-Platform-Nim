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
# package org.allbinary.input.automation.module.actions.script.condition.processors.output

{.warning[UnusedImport]: off.}
import allbinary_java

type
    ImageActionScriptOutputData* = ref object of JObject

proc newImageActionScriptOutputData*(): ImageActionScriptOutputData
proc initImageActionScriptOutputData*(this: ImageActionScriptOutputData)

var ImageActionScriptOutputData_NAMEValue: string
var ImageActionScriptOutputData_NAMESet = false
var ImageActionScriptOutputData_NAMEFailed = false
proc NAME*(t: typedesc[ImageActionScriptOutputData]): string =
    if not ImageActionScriptOutputData_NAMESet:
        ImageActionScriptOutputData_NAMESet = true
        try:
            ImageActionScriptOutputData_NAMEValue = "IMAGE_ACTION_OUTPUT_NAME"
        except JException:
            ImageActionScriptOutputData_NAMEFailed = true
            raise
    elif ImageActionScriptOutputData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageActionScriptOutputData")
    ImageActionScriptOutputData_NAMEValue
proc `NAME=`*(t: typedesc[ImageActionScriptOutputData], value: string) =
    ImageActionScriptOutputData_NAMESet = true
    ImageActionScriptOutputData_NAMEValue = value

var ImageActionScriptOutputData_SAVEValue: string
var ImageActionScriptOutputData_SAVESet = false
var ImageActionScriptOutputData_SAVEFailed = false
proc SAVE*(t: typedesc[ImageActionScriptOutputData]): string =
    if not ImageActionScriptOutputData_SAVESet:
        ImageActionScriptOutputData_SAVESet = true
        try:
            ImageActionScriptOutputData_SAVEValue = "SAVE_IMAGE_ACTION_OUTPUT_NAME"
        except JException:
            ImageActionScriptOutputData_SAVEFailed = true
            raise
    elif ImageActionScriptOutputData_SAVEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageActionScriptOutputData")
    ImageActionScriptOutputData_SAVEValue
proc `SAVE=`*(t: typedesc[ImageActionScriptOutputData], value: string) =
    ImageActionScriptOutputData_SAVESet = true
    ImageActionScriptOutputData_SAVEValue = value

var ImageActionScriptOutputData_DISPLAYValue: string
var ImageActionScriptOutputData_DISPLAYSet = false
var ImageActionScriptOutputData_DISPLAYFailed = false
proc DISPLAY*(t: typedesc[ImageActionScriptOutputData]): string =
    if not ImageActionScriptOutputData_DISPLAYSet:
        ImageActionScriptOutputData_DISPLAYSet = true
        try:
            ImageActionScriptOutputData_DISPLAYValue = "DISPLAY_IMAGE_ACTION_OUTPUT_NAME"
        except JException:
            ImageActionScriptOutputData_DISPLAYFailed = true
            raise
    elif ImageActionScriptOutputData_DISPLAYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageActionScriptOutputData")
    ImageActionScriptOutputData_DISPLAYValue
proc `DISPLAY=`*(t: typedesc[ImageActionScriptOutputData], value: string) =
    ImageActionScriptOutputData_DISPLAYSet = true
    ImageActionScriptOutputData_DISPLAYValue = value

var ImageActionScriptOutputData_TYPEValue: string
var ImageActionScriptOutputData_TYPESet = false
var ImageActionScriptOutputData_TYPEFailed = false
proc TYPE*(t: typedesc[ImageActionScriptOutputData]): string =
    if not ImageActionScriptOutputData_TYPESet:
        ImageActionScriptOutputData_TYPESet = true
        try:
            ImageActionScriptOutputData_TYPEValue = "TYPE_IMAGE_ACTION_OUTPUT_NAME"
        except JException:
            ImageActionScriptOutputData_TYPEFailed = true
            raise
    elif ImageActionScriptOutputData_TYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageActionScriptOutputData")
    ImageActionScriptOutputData_TYPEValue
proc `TYPE=`*(t: typedesc[ImageActionScriptOutputData], value: string) =
    ImageActionScriptOutputData_TYPESet = true
    ImageActionScriptOutputData_TYPEValue = value

var ImageActionScriptOutputData_TYPESValue: string
var ImageActionScriptOutputData_TYPESSet = false
var ImageActionScriptOutputData_TYPESFailed = false
proc TYPES*(t: typedesc[ImageActionScriptOutputData]): string =
    if not ImageActionScriptOutputData_TYPESSet:
        ImageActionScriptOutputData_TYPESSet = true
        try:
            ImageActionScriptOutputData_TYPESValue = "TYPES_IMAGE_ACTION_OUTPUT_NAME"
        except JException:
            ImageActionScriptOutputData_TYPESFailed = true
            raise
    elif ImageActionScriptOutputData_TYPESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageActionScriptOutputData")
    ImageActionScriptOutputData_TYPESValue
proc `TYPES=`*(t: typedesc[ImageActionScriptOutputData], value: string) =
    ImageActionScriptOutputData_TYPESSet = true
    ImageActionScriptOutputData_TYPESValue = value



proc initImageActionScriptOutputData*(this: ImageActionScriptOutputData) =
        discard
        discard

proc newImageActionScriptOutputData*(): ImageActionScriptOutputData =
    result = jnewNamed(ImageActionScriptOutputData(), "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputData")
    initImageActionScriptOutputData(result)

