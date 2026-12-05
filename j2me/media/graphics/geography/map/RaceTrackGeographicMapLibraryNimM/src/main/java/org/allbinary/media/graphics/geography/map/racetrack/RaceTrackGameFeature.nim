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
import org/allbinary/game/configuration/feature/GameFeature as GameFeatureModule
export GameFeatureModule

type
    RaceTrackGameFeature* = ref object of GameFeature

proc newRaceTrackGameFeature*(name: string): RaceTrackGameFeature
proc initRaceTrackGameFeature*(this: RaceTrackGameFeature, name: string)


var RaceTrackGameFeature_MINI_MAPValue: GameFeature
var RaceTrackGameFeature_MINI_MAPSet = false
proc MINI_MAP*(t: typedesc[RaceTrackGameFeature]): GameFeature =
    if not RaceTrackGameFeature_MINI_MAPSet:
        RaceTrackGameFeature_MINI_MAPSet = true
        RaceTrackGameFeature_MINI_MAPValue = newRaceTrackGameFeature("Mini Map")
    RaceTrackGameFeature_MINI_MAPValue

var RaceTrackGameFeature_AUTO_FINISH_AIValue: GameFeature
var RaceTrackGameFeature_AUTO_FINISH_AISet = false
proc AUTO_FINISH_AI*(t: typedesc[RaceTrackGameFeature]): GameFeature =
    if not RaceTrackGameFeature_AUTO_FINISH_AISet:
        RaceTrackGameFeature_AUTO_FINISH_AISet = true
        RaceTrackGameFeature_AUTO_FINISH_AIValue = newRaceTrackGameFeature("Auto Finish AI")
    RaceTrackGameFeature_AUTO_FINISH_AIValue


proc initRaceTrackGameFeature*(this: RaceTrackGameFeature, name: string) =
        initGameFeature(this, name)

proc newRaceTrackGameFeature*(name: string): RaceTrackGameFeature =
    result = RaceTrackGameFeature()
    initRaceTrackGameFeature(result, name)

when defined(jStaticCheck):
    proc jStaticCheckRaceTrackGameFeature() {.used.} =
        discard RaceTrackGameFeature.MINI_MAP
        discard RaceTrackGameFeature.AUTO_FINISH_AI


when declared(newRaceTrackGameFeatureHook1):
    newRaceTrackGameFeatureHook1 = proc (name: string): GameFeature = newRaceTrackGameFeature(name)

