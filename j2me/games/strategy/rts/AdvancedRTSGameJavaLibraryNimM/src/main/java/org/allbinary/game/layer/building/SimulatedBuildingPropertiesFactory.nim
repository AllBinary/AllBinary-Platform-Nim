#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.building

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/combat/damage/DamageFloaters as DamageFloatersModule
export DamageFloatersModule
import org/allbinary/game/tracking/TrackingEvent as TrackingEventModule
export TrackingEventModule
import org/allbinary/graphics/paint/Paintable as PaintableModule
export PaintableModule
import org/allbinary/util/ABHashtable as ABHashtableModule
export ABHashtableModule
import org/allbinary/game/layer/building/BuildingPropertiesFactory as BuildingPropertiesFactoryModule
export BuildingPropertiesFactoryModule
import org/allbinary/game/layer/building/BuildingLayer as BuildingLayerModule
export BuildingLayerModule

type
    SimulatedBuildingPropertiesFactory* = ref object of BuildingPropertiesFactory

proc newSimulatedBuildingPropertiesFactory*(): SimulatedBuildingPropertiesFactory
proc getInstance*(t: typedesc[SimulatedBuildingPropertiesFactory]): SimulatedBuildingPropertiesFactory {.discardable.}
method getEfficiencyPerLevel*(this: SimulatedBuildingPropertiesFactory, buildingLayer: BuildingLayer): int32 {.discardable.}
method getDamageFloaters*(this: SimulatedBuildingPropertiesFactory, buildingLayer: BuildingLayer): DamageFloaters {.discardable.}
method getHealthBar*(this: SimulatedBuildingPropertiesFactory, buildingLayer: BuildingLayer): Paintable {.discardable.}
method getHashtable*(this: SimulatedBuildingPropertiesFactory): ABHashtable {.discardable.}
method getTrackingEvent*(this: SimulatedBuildingPropertiesFactory, buildingLayer: BuildingLayer): TrackingEvent {.discardable.}

import org/allbinary/game/tracking/TrackingEventHandler as TrackingEventHandlerModule
export TrackingEventHandlerModule
import org/allbinary/graphics/paint/NullPaintable as NullPaintableModule
export NullPaintableModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule

var SimulatedBuildingPropertiesFactory_instanceCValue: SimulatedBuildingPropertiesFactory
var SimulatedBuildingPropertiesFactory_instanceCSet = false
var SimulatedBuildingPropertiesFactory_instanceCFailed = false
proc instanceC*(t: typedesc[SimulatedBuildingPropertiesFactory]): SimulatedBuildingPropertiesFactory =
    if not SimulatedBuildingPropertiesFactory_instanceCSet:
        SimulatedBuildingPropertiesFactory_instanceCSet = true
        try:
            SimulatedBuildingPropertiesFactory_instanceCValue = newSimulatedBuildingPropertiesFactory()
        except JException:
            SimulatedBuildingPropertiesFactory_instanceCFailed = true
            raise
    elif SimulatedBuildingPropertiesFactory_instanceCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SimulatedBuildingPropertiesFactory")
    SimulatedBuildingPropertiesFactory_instanceCValue


proc initSimulatedBuildingPropertiesFactory*(this: SimulatedBuildingPropertiesFactory) =
    initBuildingPropertiesFactory(this)

proc newSimulatedBuildingPropertiesFactory*(): SimulatedBuildingPropertiesFactory =
    result = jnewNamed(SimulatedBuildingPropertiesFactory(), "org.allbinary.game.layer.building.SimulatedBuildingPropertiesFactory")
    initSimulatedBuildingPropertiesFactory(result)

proc getInstance*(t: typedesc[SimulatedBuildingPropertiesFactory]): SimulatedBuildingPropertiesFactory {.discardable.} =
        return SimulatedBuildingPropertiesFactory.instanceC

method getEfficiencyPerLevel*(this: SimulatedBuildingPropertiesFactory, buildingLayer: BuildingLayer): int32 {.discardable.} =
        return 0

method getDamageFloaters*(this: SimulatedBuildingPropertiesFactory, buildingLayer: BuildingLayer): DamageFloaters {.discardable.} =
        let damageFloaters: DamageFloaters = DamageFloaters.getInstance()
        this.damageFloatersPaintableInterface = damageFloaters
        return damageFloaters

method getHealthBar*(this: SimulatedBuildingPropertiesFactory, buildingLayer: BuildingLayer): Paintable {.discardable.} =
        return NullPaintable.getInstance()

method getHashtable*(this: SimulatedBuildingPropertiesFactory): ABHashtable {.discardable.} =
        return StdUtil.getInstance().NULL_TABLE

method getTrackingEvent*(this: SimulatedBuildingPropertiesFactory, buildingLayer: BuildingLayer): TrackingEvent {.discardable.} =
        return newTrackingEvent(TrackingEventHandler.getInstance())

when defined(jStaticCheck):
    proc jStaticCheckSimulatedBuildingPropertiesFactory() {.used.} =
        discard SimulatedBuildingPropertiesFactory.getInstance()
        discard SimulatedBuildingPropertiesFactory.instanceC


when defined(jClinits):
    proc jclinitSimulatedBuildingPropertiesFactory*() =
        discard SimulatedBuildingPropertiesFactory.instanceC


when declared(newSimulatedBuildingPropertiesFactoryHook0):
    newSimulatedBuildingPropertiesFactoryHook0 = proc (): BuildingPropertiesFactory = newSimulatedBuildingPropertiesFactory()

