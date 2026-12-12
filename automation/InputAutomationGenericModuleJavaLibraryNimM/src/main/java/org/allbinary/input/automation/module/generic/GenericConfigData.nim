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
# package org.allbinary.input.automation.module.generic

{.warning[UnusedImport]: off.}
import allbinary_java

type
    GenericConfigData* = ref object of JObject

proc newGenericConfigData*(): GenericConfigData
proc initGenericConfigData*(this: GenericConfigData)

var GenericConfigData_RELATIVE_PATHValue: string
var GenericConfigData_RELATIVE_PATHSet = false
var GenericConfigData_RELATIVE_PATHFailed = false
proc RELATIVE_PATH*(t: typedesc[GenericConfigData]): string =
    if not GenericConfigData_RELATIVE_PATHSet:
        GenericConfigData_RELATIVE_PATHSet = true
        try:
            GenericConfigData_RELATIVE_PATHValue = "./"
        except JException:
            GenericConfigData_RELATIVE_PATHFailed = true
            raise
    elif GenericConfigData_RELATIVE_PATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GenericConfigData")
    GenericConfigData_RELATIVE_PATHValue
proc `RELATIVE_PATH=`*(t: typedesc[GenericConfigData], value: string) =
    GenericConfigData_RELATIVE_PATHSet = true
    GenericConfigData_RELATIVE_PATHValue = value

var GenericConfigData_CONFIG_PATHValue: string
var GenericConfigData_CONFIG_PATHSet = false
var GenericConfigData_CONFIG_PATHFailed = false
proc CONFIG_PATH*(t: typedesc[GenericConfigData]): string =
    if not GenericConfigData_CONFIG_PATHSet:
        GenericConfigData_CONFIG_PATHSet = true
        try:
            GenericConfigData_CONFIG_PATHValue = "modules/configs/"
        except JException:
            GenericConfigData_CONFIG_PATHFailed = true
            raise
    elif GenericConfigData_CONFIG_PATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GenericConfigData")
    GenericConfigData_CONFIG_PATHValue
proc `CONFIG_PATH=`*(t: typedesc[GenericConfigData], value: string) =
    GenericConfigData_CONFIG_PATHSet = true
    GenericConfigData_CONFIG_PATHValue = value

var GenericConfigData_FREE_MMO_GAME_MODULE_RELATIVE_PATHValue: string
var GenericConfigData_FREE_MMO_GAME_MODULE_RELATIVE_PATHSet = false
var GenericConfigData_FREE_MMO_GAME_MODULE_RELATIVE_PATHFailed = false
proc FREE_MMO_GAME_MODULE_RELATIVE_PATH*(t: typedesc[GenericConfigData]): string =
    if not GenericConfigData_FREE_MMO_GAME_MODULE_RELATIVE_PATHSet:
        GenericConfigData_FREE_MMO_GAME_MODULE_RELATIVE_PATHSet = true
        try:
            GenericConfigData_FREE_MMO_GAME_MODULE_RELATIVE_PATHValue = "free/"
        except JException:
            GenericConfigData_FREE_MMO_GAME_MODULE_RELATIVE_PATHFailed = true
            raise
    elif GenericConfigData_FREE_MMO_GAME_MODULE_RELATIVE_PATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GenericConfigData")
    GenericConfigData_FREE_MMO_GAME_MODULE_RELATIVE_PATHValue
proc `FREE_MMO_GAME_MODULE_RELATIVE_PATH=`*(t: typedesc[GenericConfigData], value: string) =
    GenericConfigData_FREE_MMO_GAME_MODULE_RELATIVE_PATHSet = true
    GenericConfigData_FREE_MMO_GAME_MODULE_RELATIVE_PATHValue = value


var GenericConfigData_MODULE_RELATIVE_PATHValue: string
var GenericConfigData_MODULE_RELATIVE_PATHSet = false
var GenericConfigData_MODULE_RELATIVE_PATHFailed = false
proc MODULE_RELATIVE_PATH*(t: typedesc[GenericConfigData]): string =
    if not GenericConfigData_MODULE_RELATIVE_PATHSet:
        GenericConfigData_MODULE_RELATIVE_PATHSet = true
        try:
            GenericConfigData_MODULE_RELATIVE_PATHValue = jstr(jstr(GenericConfigData.RELATIVE_PATH) & jstr(GenericConfigData.CONFIG_PATH)) & jstr("allbinary/input/automation/module/")
        except JException:
            GenericConfigData_MODULE_RELATIVE_PATHFailed = true
            raise
    elif GenericConfigData_MODULE_RELATIVE_PATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GenericConfigData")
    GenericConfigData_MODULE_RELATIVE_PATHValue
proc `MODULE_RELATIVE_PATH=`*(t: typedesc[GenericConfigData], value: string) =
    GenericConfigData_MODULE_RELATIVE_PATHSet = true
    GenericConfigData_MODULE_RELATIVE_PATHValue = value

var GenericConfigData_GAME_MODULE_RELATIVE_PATHValue: string
var GenericConfigData_GAME_MODULE_RELATIVE_PATHSet = false
var GenericConfigData_GAME_MODULE_RELATIVE_PATHFailed = false
proc GAME_MODULE_RELATIVE_PATH*(t: typedesc[GenericConfigData]): string =
    if not GenericConfigData_GAME_MODULE_RELATIVE_PATHSet:
        GenericConfigData_GAME_MODULE_RELATIVE_PATHSet = true
        try:
            GenericConfigData_GAME_MODULE_RELATIVE_PATHValue = jstr(GenericConfigData.MODULE_RELATIVE_PATH) & jstr("game/")
        except JException:
            GenericConfigData_GAME_MODULE_RELATIVE_PATHFailed = true
            raise
    elif GenericConfigData_GAME_MODULE_RELATIVE_PATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GenericConfigData")
    GenericConfigData_GAME_MODULE_RELATIVE_PATHValue
proc `GAME_MODULE_RELATIVE_PATH=`*(t: typedesc[GenericConfigData], value: string) =
    GenericConfigData_GAME_MODULE_RELATIVE_PATHSet = true
    GenericConfigData_GAME_MODULE_RELATIVE_PATHValue = value

var GenericConfigData_MMO_GAME_MODULE_RELATIVE_PATHValue: string
var GenericConfigData_MMO_GAME_MODULE_RELATIVE_PATHSet = false
var GenericConfigData_MMO_GAME_MODULE_RELATIVE_PATHFailed = false
proc MMO_GAME_MODULE_RELATIVE_PATH*(t: typedesc[GenericConfigData]): string =
    if not GenericConfigData_MMO_GAME_MODULE_RELATIVE_PATHSet:
        GenericConfigData_MMO_GAME_MODULE_RELATIVE_PATHSet = true
        try:
            GenericConfigData_MMO_GAME_MODULE_RELATIVE_PATHValue = jstr(GenericConfigData.GAME_MODULE_RELATIVE_PATH) & jstr("mmog/")
        except JException:
            GenericConfigData_MMO_GAME_MODULE_RELATIVE_PATHFailed = true
            raise
    elif GenericConfigData_MMO_GAME_MODULE_RELATIVE_PATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GenericConfigData")
    GenericConfigData_MMO_GAME_MODULE_RELATIVE_PATHValue
proc `MMO_GAME_MODULE_RELATIVE_PATH=`*(t: typedesc[GenericConfigData], value: string) =
    GenericConfigData_MMO_GAME_MODULE_RELATIVE_PATHSet = true
    GenericConfigData_MMO_GAME_MODULE_RELATIVE_PATHValue = value


proc initGenericConfigData*(this: GenericConfigData) =
        discard
        discard

proc newGenericConfigData*(): GenericConfigData =
    result = jnewNamed(GenericConfigData(), "org.allbinary.input.automation.module.generic.GenericConfigData")
    initGenericConfigData(result)

when defined(jStaticCheck):
    proc jStaticCheckGenericConfigData() {.used.} =
        discard GenericConfigData.MODULE_RELATIVE_PATH
        discard GenericConfigData.GAME_MODULE_RELATIVE_PATH
        discard GenericConfigData.MMO_GAME_MODULE_RELATIVE_PATH


when defined(jClinits):
    proc jclinitGenericConfigData*() =
        discard GenericConfigData.MODULE_RELATIVE_PATH
        discard GenericConfigData.GAME_MODULE_RELATIVE_PATH
        discard GenericConfigData.MMO_GAME_MODULE_RELATIVE_PATH


