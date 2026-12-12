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
# package org.allbinary.game.layer.hud

{.warning[UnusedImport]: off.}
import allbinary_java

type
    LapInfo* = ref object of JObject
        numberOfLaps*: int32
        totalLaps*: int32

proc newLapInfo*(totalLaps: int32): LapInfo
proc initLapInfo*(this: LapInfo, totalLaps: int32)
method add*(this: LapInfo) {.base.}
method getCurrentLap*(this: LapInfo): int32 {.base, discardable.}
method getTotalLaps*(this: LapInfo): int32 {.base, discardable.}
method isDone*(this: LapInfo): bool {.base, discardable.}
method toString*(this: LapInfo): string {.discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule

var LapInfo_NULL_LAP_INFOValue: LapInfo
var LapInfo_NULL_LAP_INFOSet = false
var LapInfo_NULL_LAP_INFOFailed = false
proc NULL_LAP_INFO*(t: typedesc[LapInfo]): LapInfo =
    if not LapInfo_NULL_LAP_INFOSet:
        LapInfo_NULL_LAP_INFOSet = true
        try:
            LapInfo_NULL_LAP_INFOValue = newLapInfo(-1)
        except JException:
            LapInfo_NULL_LAP_INFOFailed = true
            raise
    elif LapInfo_NULL_LAP_INFOFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LapInfo")
    LapInfo_NULL_LAP_INFOValue
proc `NULL_LAP_INFO=`*(t: typedesc[LapInfo], value: LapInfo) =
    LapInfo_NULL_LAP_INFOSet = true
    LapInfo_NULL_LAP_INFOValue = value


# Java field initializers run after the base initializer
proc initFieldsLapInfo(this: LapInfo) =
    
    
    discard

proc initLapInfo*(this: LapInfo, totalLaps: int32) =
        this.initFieldsLapInfo()
        this.totalLaps = totalLaps
        this.numberOfLaps = 1

proc newLapInfo*(totalLaps: int32): LapInfo =
    result = jnewNamed(LapInfo(), "org.allbinary.game.layer.hud.LapInfo")
    initLapInfo(result, totalLaps)

method add*(this: LapInfo) {.base.} =
        this.numberOfLaps = this.numberOfLaps +% 1

method getCurrentLap*(this: LapInfo): int32 {.base, discardable.} =
        return this.numberOfLaps

method getTotalLaps*(this: LapInfo): int32 {.base, discardable.} =
        return this.totalLaps

method isDone*(this: LapInfo): bool {.base, discardable.} =
        if this.numberOfLaps >= this.totalLaps:
            return true
        return false

method toString*(this: LapInfo): string {.discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("isDone: ")
        stringBuffer.appendboolean(this.isDone())
        stringBuffer.append(" CurrentLap: ")
        stringBuffer.appendint(this.getCurrentLap())
        stringBuffer.append(" Total Laps: ")
        stringBuffer.appendint(this.getTotalLaps())
        return stringBuffer.toString()

when defined(jStaticCheck):
    proc jStaticCheckLapInfo() {.used.} =
        discard LapInfo.NULL_LAP_INFO


when defined(jClinits):
    proc jclinitLapInfo*() =
        discard LapInfo.NULL_LAP_INFO


