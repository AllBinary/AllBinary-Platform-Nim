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
# package org.allbinary.game.part

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/part/PartInterface as PartInterfaceModule
export PartInterfaceModule

type
    PartInterfaceUtil* = ref object of JObject

proc newPartInterfaceUtil*(): PartInterfaceUtil
proc getZeroArray*(t: typedesc[PartInterfaceUtil]): JArray[PartInterface] {.discardable.}


var PartInterfaceUtil_SINGLETONValue: JArray[PartInterface]
var PartInterfaceUtil_SINGLETONSet = false
var PartInterfaceUtil_SINGLETONFailed = false
proc SINGLETON*(t: typedesc[PartInterfaceUtil]): JArray[PartInterface] =
    if not PartInterfaceUtil_SINGLETONSet:
        PartInterfaceUtil_SINGLETONSet = true
        try:
            PartInterfaceUtil_SINGLETONValue = newJArray[PartInterface](0, default(PartInterface))
        except JException:
            PartInterfaceUtil_SINGLETONFailed = true
            raise
    elif PartInterfaceUtil_SINGLETONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PartInterfaceUtil")
    PartInterfaceUtil_SINGLETONValue


proc initPartInterfaceUtil*(this: PartInterfaceUtil) =
    discard

proc newPartInterfaceUtil*(): PartInterfaceUtil =
    result = jnewNamed(PartInterfaceUtil(), "org.allbinary.game.part.PartInterfaceUtil")
    initPartInterfaceUtil(result)

proc getZeroArray*(t: typedesc[PartInterfaceUtil]): JArray[PartInterface] {.discardable.} =
        return PartInterfaceUtil.SINGLETON

when defined(jStaticCheck):
    proc jStaticCheckPartInterfaceUtil() {.used.} =
        discard PartInterfaceUtil.getZeroArray()
        discard PartInterfaceUtil.SINGLETON


when defined(jClinits):
    proc jclinitPartInterfaceUtil*() =
        discard PartInterfaceUtil.SINGLETON


