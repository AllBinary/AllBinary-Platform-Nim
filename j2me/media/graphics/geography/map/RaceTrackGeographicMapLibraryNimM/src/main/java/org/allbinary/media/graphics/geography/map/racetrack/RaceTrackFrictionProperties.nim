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
    RaceTrackFrictionProperties* = ref object of JObject
        ROAD_FRICTION_NOMINATOR*: int32
        GROUND_FRICTION_NOMINATOR*: int32

proc newRaceTrackFrictionProperties*(roadFriction: int32, groundFriction: int32): RaceTrackFrictionProperties
proc initRaceTrackFrictionProperties*(this: RaceTrackFrictionProperties, roadFriction: int32, groundFriction: int32)
method getRoadFrictionNominator*(this: RaceTrackFrictionProperties): int32 {.base, discardable.}
method getGroundFrictionNominator*(this: RaceTrackFrictionProperties): int32 {.base, discardable.}

import org/allbinary/game/physics/friction/FrictionData as FrictionDataModule
export FrictionDataModule


# Java field initializers run after the base initializer
proc initFieldsRaceTrackFrictionProperties(this: RaceTrackFrictionProperties) =
    
    
    discard

proc initRaceTrackFrictionProperties*(this: RaceTrackFrictionProperties, roadFriction: int32, groundFriction: int32) =
        this.initFieldsRaceTrackFrictionProperties()
        this.ROAD_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() -% roadFriction
        this.GROUND_FRICTION_NOMINATOR = FrictionData.getFrictionDenominator() -% groundFriction

proc newRaceTrackFrictionProperties*(roadFriction: int32, groundFriction: int32): RaceTrackFrictionProperties =
    result = jnewNamed(RaceTrackFrictionProperties(), "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties")
    initRaceTrackFrictionProperties(result, roadFriction, groundFriction)

method getRoadFrictionNominator*(this: RaceTrackFrictionProperties): int32 {.base, discardable.} =
        return this.ROAD_FRICTION_NOMINATOR

method getGroundFrictionNominator*(this: RaceTrackFrictionProperties): int32 {.base, discardable.} =
        return this.GROUND_FRICTION_NOMINATOR

