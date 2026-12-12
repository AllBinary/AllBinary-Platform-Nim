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
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/media/graphics/geography/map/racetrack/RaceTrackFrictionProperties as RaceTrackFrictionPropertiesModule
export RaceTrackFrictionPropertiesModule

type
    RaceTrackInfo* = ref object of JObject
        id*: int32
        name*: string
        raceTrackFrictionProperties*: RaceTrackFrictionProperties
        foregroundBasicColor*: BasicColor
        backgroundBasicColor*: BasicColor
        qualifyTime*: int32
        worstContinuePosition*: int32
        totalLaps*: int32

proc newRaceTrackInfo*(id: int32, name: string, raceTrackFrictionProperties: RaceTrackFrictionProperties, foregroundBasicColor: BasicColor, backgroundBasicColor: BasicColor, qualifyTime: int32, worstContinuePosition: int32, totalLaps: int32): RaceTrackInfo
proc initRaceTrackInfo*(this: RaceTrackInfo, id: int32, name: string, raceTrackFrictionProperties: RaceTrackFrictionProperties, foregroundBasicColor: BasicColor, backgroundBasicColor: BasicColor, qualifyTime: int32, worstContinuePosition: int32, totalLaps: int32)
method getId*(this: RaceTrackInfo): int32 {.base, discardable.}
method setId*(this: RaceTrackInfo, id: int32) {.base.}
method getName*(this: RaceTrackInfo): string {.base, discardable.}
method setName*(this: RaceTrackInfo, name: string) {.base.}
method getQualifyTime*(this: RaceTrackInfo): int32 {.base, discardable.}
method setQualifyTime*(this: RaceTrackInfo, qualifyTime: int32) {.base.}
method getWorstContinuePosition*(this: RaceTrackInfo): int32 {.base, discardable.}
method setWorstContinuePosition*(this: RaceTrackInfo, worstContinuePosition: int32) {.base.}
method getTotalLaps*(this: RaceTrackInfo): int32 {.base, discardable.}
method setTotalLaps*(this: RaceTrackInfo, totalLaps: int32) {.base.}
method getForegroundBasicColor*(this: RaceTrackInfo): BasicColor {.base, discardable.}
method setForegroundBasicColor*(this: RaceTrackInfo, foregroundBasicColor: BasicColor) {.base.}
method getBackgroundBasicColor*(this: RaceTrackInfo): BasicColor {.base, discardable.}
method setBackgroundBasicColor*(this: RaceTrackInfo, backgroundBasicColor: BasicColor) {.base.}
method getRaceTrackFrictionProperties*(this: RaceTrackInfo): RaceTrackFrictionProperties {.base, discardable.}
method setRaceTrackFrictionProperties*(this: RaceTrackInfo, raceTrackFrictionProperties: RaceTrackFrictionProperties) {.base.}



# Java field initializers run after the base initializer
proc initFieldsRaceTrackInfo(this: RaceTrackInfo) =
    
    
    
    
    
    
    
    
    discard

proc initRaceTrackInfo*(this: RaceTrackInfo, id: int32, name: string, raceTrackFrictionProperties: RaceTrackFrictionProperties, foregroundBasicColor: BasicColor, backgroundBasicColor: BasicColor, qualifyTime: int32, worstContinuePosition: int32, totalLaps: int32) =
        this.initFieldsRaceTrackInfo()
        this.id = id
        this.name = name
        this.raceTrackFrictionProperties = raceTrackFrictionProperties
        this.backgroundBasicColor = backgroundBasicColor
        this.foregroundBasicColor = foregroundBasicColor
        this.qualifyTime = qualifyTime
        this.worstContinuePosition = worstContinuePosition
        this.totalLaps = totalLaps

proc newRaceTrackInfo*(id: int32, name: string, raceTrackFrictionProperties: RaceTrackFrictionProperties, foregroundBasicColor: BasicColor, backgroundBasicColor: BasicColor, qualifyTime: int32, worstContinuePosition: int32, totalLaps: int32): RaceTrackInfo =
    result = jnewNamed(RaceTrackInfo(), "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo")
    initRaceTrackInfo(result, id, name, raceTrackFrictionProperties, foregroundBasicColor, backgroundBasicColor, qualifyTime, worstContinuePosition, totalLaps)

method getId*(this: RaceTrackInfo): int32 {.base, discardable.} =
        return this.id

method setId*(this: RaceTrackInfo, id: int32) {.base.} =
        this.id = id

method getName*(this: RaceTrackInfo): string {.base, discardable.} =
        return this.name

method setName*(this: RaceTrackInfo, name: string) {.base.} =
        this.name = name

method getQualifyTime*(this: RaceTrackInfo): int32 {.base, discardable.} =
        return this.qualifyTime

method setQualifyTime*(this: RaceTrackInfo, qualifyTime: int32) {.base.} =
        this.qualifyTime = qualifyTime

method getWorstContinuePosition*(this: RaceTrackInfo): int32 {.base, discardable.} =
        return this.worstContinuePosition

method setWorstContinuePosition*(this: RaceTrackInfo, worstContinuePosition: int32) {.base.} =
        this.worstContinuePosition = worstContinuePosition

method getTotalLaps*(this: RaceTrackInfo): int32 {.base, discardable.} =
        return this.totalLaps

method setTotalLaps*(this: RaceTrackInfo, totalLaps: int32) {.base.} =
        this.totalLaps = totalLaps

method getForegroundBasicColor*(this: RaceTrackInfo): BasicColor {.base, discardable.} =
        return this.foregroundBasicColor

method setForegroundBasicColor*(this: RaceTrackInfo, foregroundBasicColor: BasicColor) {.base.} =
        this.foregroundBasicColor = foregroundBasicColor

method getBackgroundBasicColor*(this: RaceTrackInfo): BasicColor {.base, discardable.} =
        return this.backgroundBasicColor

method setBackgroundBasicColor*(this: RaceTrackInfo, backgroundBasicColor: BasicColor) {.base.} =
        this.backgroundBasicColor = backgroundBasicColor

method getRaceTrackFrictionProperties*(this: RaceTrackInfo): RaceTrackFrictionProperties {.base, discardable.} =
        return this.raceTrackFrictionProperties

method setRaceTrackFrictionProperties*(this: RaceTrackInfo, raceTrackFrictionProperties: RaceTrackFrictionProperties) {.base.} =
        this.raceTrackFrictionProperties = raceTrackFrictionProperties

