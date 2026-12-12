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
# package org.allbinary.game.midlet

{.warning[UnusedImport]: off.}
import allbinary_java

type
    LicenseLevelUtil* = ref object of JObject

proc newLicenseLevelUtil*(): LicenseLevelUtil
proc getInstance*(t: typedesc[LicenseLevelUtil]): LicenseLevelUtil {.discardable.}
method getMaxLevel*(this: LicenseLevelUtil, maxLevel: int32, demoLevel: int32): int32 {.base, discardable.}


var LicenseLevelUtil_instanceValue: LicenseLevelUtil
var LicenseLevelUtil_instanceSet = false
var LicenseLevelUtil_instanceFailed = false
proc instance*(t: typedesc[LicenseLevelUtil]): LicenseLevelUtil =
    if not LicenseLevelUtil_instanceSet:
        LicenseLevelUtil_instanceSet = true
        try:
            LicenseLevelUtil_instanceValue = newLicenseLevelUtil()
        except JException:
            LicenseLevelUtil_instanceFailed = true
            raise
    elif LicenseLevelUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LicenseLevelUtil")
    LicenseLevelUtil_instanceValue


proc initLicenseLevelUtil*(this: LicenseLevelUtil) =
    discard

proc newLicenseLevelUtil*(): LicenseLevelUtil =
    result = jnewNamed(LicenseLevelUtil(), "org.allbinary.game.midlet.LicenseLevelUtil")
    initLicenseLevelUtil(result)

proc getInstance*(t: typedesc[LicenseLevelUtil]): LicenseLevelUtil {.discardable.} =
        return LicenseLevelUtil.instance

method getMaxLevel*(this: LicenseLevelUtil, maxLevel: int32, demoLevel: int32): int32 {.base, discardable.} =
        return demoLevel

when defined(jStaticCheck):
    proc jStaticCheckLicenseLevelUtil() {.used.} =
        discard LicenseLevelUtil.getInstance()
        discard LicenseLevelUtil.instance


when defined(jClinits):
    proc jclinitLicenseLevelUtil*() =
        discard LicenseLevelUtil.instance


