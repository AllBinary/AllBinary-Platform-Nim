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
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java

type
    SWTUtil* = ref object of JObject

proc newSWTUtil*(): SWTUtil

var SWTUtil_isSWTValue: bool
var SWTUtil_isSWTSet = false
var SWTUtil_isSWTFailed = false
proc isSWT*(t: typedesc[SWTUtil]): bool =
    if not SWTUtil_isSWTSet:
        SWTUtil_isSWTSet = true
        try:
            SWTUtil_isSWTValue = false
        except JException:
            SWTUtil_isSWTFailed = true
            raise
    elif SWTUtil_isSWTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SWTUtil")
    SWTUtil_isSWTValue
proc `isSWT=`*(t: typedesc[SWTUtil], value: bool) =
    SWTUtil_isSWTSet = true
    SWTUtil_isSWTValue = value

var SWTUtil_SWTValue: string
var SWTUtil_SWTSet = false
var SWTUtil_SWTFailed = false
proc SWT*(t: typedesc[SWTUtil]): string =
    if not SWTUtil_SWTSet:
        SWTUtil_SWTSet = true
        try:
            SWTUtil_SWTValue = "SWT"
        except JException:
            SWTUtil_SWTFailed = true
            raise
    elif SWTUtil_SWTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SWTUtil")
    SWTUtil_SWTValue
proc `SWT=`*(t: typedesc[SWTUtil], value: string) =
    SWTUtil_SWTSet = true
    SWTUtil_SWTValue = value



proc initSWTUtil*(this: SWTUtil) =
    discard

proc newSWTUtil*(): SWTUtil =
    result = jnewNamed(SWTUtil(), "org.allbinary.game.layer.SWTUtil")
    initSWTUtil(result)

