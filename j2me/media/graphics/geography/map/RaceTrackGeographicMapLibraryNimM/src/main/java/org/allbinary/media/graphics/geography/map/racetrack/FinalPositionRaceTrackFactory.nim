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
# package org.allbinary.media.graphics.geography.map.racetrack

{.warning[UnusedImport]: off.}
import allbinary_java

type
    FinalPositionRaceTrackFactory* = ref object of JObject

proc newFinalPositionRaceTrackFactory*(): FinalPositionRaceTrackFactory
proc initFinalPositionRaceTrackFactory*(this: FinalPositionRaceTrackFactory)
proc getInstance*(t: typedesc[FinalPositionRaceTrackFactory]): int32 {.discardable.}
proc reset*(t: typedesc[FinalPositionRaceTrackFactory])

var FinalPositionRaceTrackFactory_FIRST_POSITIONValue: int32
var FinalPositionRaceTrackFactory_FIRST_POSITIONSet = false
proc FIRST_POSITION*(t: typedesc[FinalPositionRaceTrackFactory]): int32 =
    if not FinalPositionRaceTrackFactory_FIRST_POSITIONSet:
        FinalPositionRaceTrackFactory_FIRST_POSITIONSet = true
        FinalPositionRaceTrackFactory_FIRST_POSITIONValue = 1
    FinalPositionRaceTrackFactory_FIRST_POSITIONValue


var FinalPositionRaceTrackFactory_indexValue: int32
var FinalPositionRaceTrackFactory_indexSet = false
proc index*(t: typedesc[FinalPositionRaceTrackFactory]): int32 =
    if not FinalPositionRaceTrackFactory_indexSet:
        FinalPositionRaceTrackFactory_indexSet = true
        FinalPositionRaceTrackFactory_indexValue = FinalPositionRaceTrackFactory.FIRST_POSITION
    FinalPositionRaceTrackFactory_indexValue
proc `index=`*(t: typedesc[FinalPositionRaceTrackFactory], value: int32) =
    FinalPositionRaceTrackFactory_indexSet = true
    FinalPositionRaceTrackFactory_indexValue = value


proc initFinalPositionRaceTrackFactory*(this: FinalPositionRaceTrackFactory) =
        discard
        discard

proc newFinalPositionRaceTrackFactory*(): FinalPositionRaceTrackFactory =
    result = FinalPositionRaceTrackFactory()
    initFinalPositionRaceTrackFactory(result)

proc getInstance*(t: typedesc[FinalPositionRaceTrackFactory]): int32 {.discardable.} =
        return jPostIncrement(FinalPositionRaceTrackFactory.index)

proc reset*(t: typedesc[FinalPositionRaceTrackFactory]) =
        FinalPositionRaceTrackFactory.index = FinalPositionRaceTrackFactory.FIRST_POSITION

when defined(jStaticCheck):
    proc jStaticCheckFinalPositionRaceTrackFactory() {.used.} =
        discard FinalPositionRaceTrackFactory.getInstance()
        FinalPositionRaceTrackFactory.reset()
        discard FinalPositionRaceTrackFactory.index


