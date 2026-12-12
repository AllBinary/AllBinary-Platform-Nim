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
# package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

{.warning[UnusedImport]: off.}
import allbinary_java

type
    LogoData* = ref object of JObject
        NAME*: string
        IMAGEPATH*: string
        IMAGEFILENAME*: string
        IMAGE*: string

proc newLogoData*(): LogoData
proc initLogoData*(this: LogoData)
proc getInstance*(t: typedesc[LogoData]): LogoData {.discardable.}


var LogoData_instanceValue: LogoData
var LogoData_instanceSet = false
var LogoData_instanceFailed = false
proc instance*(t: typedesc[LogoData]): LogoData =
    if not LogoData_instanceSet:
        LogoData_instanceSet = true
        try:
            LogoData_instanceValue = newLogoData()
        except JException:
            LogoData_instanceFailed = true
            raise
    elif LogoData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LogoData")
    LogoData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsLogoData(this: LogoData) =
    this.NAME = "LOGO_NAME"
    this.IMAGEPATH = "LOGO_IMAGE_PATH"
    this.IMAGEFILENAME = "LOGO_IMAGE_FILE_NAME"
    this.IMAGE = "LOGO_IMAGE"
    discard

proc getInstance*(t: typedesc[LogoData]): LogoData {.discardable.} =
        return LogoData.instance

proc initLogoData*(this: LogoData) =
        this.initFieldsLogoData()
        discard

proc newLogoData*(): LogoData =
    result = jnewNamed(LogoData(), "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData")
    initLogoData(result)

when defined(jStaticCheck):
    proc jStaticCheckLogoData() {.used.} =
        discard LogoData.getInstance()
        discard LogoData.instance


when defined(jClinits):
    proc jclinitLogoData*() =
        discard LogoData.instance


