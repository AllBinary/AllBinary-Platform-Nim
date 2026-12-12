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
import org/allbinary/game/layer/building/BuildingLayer as BuildingLayerModule
export BuildingLayerModule

type
    BuildingPropertiesFactory* = ref object of JObject
        damageFloatersPaintableInterface*: Paintable

proc newBuildingPropertiesFactory*(): BuildingPropertiesFactory
proc getInstance*(t: typedesc[BuildingPropertiesFactory]): BuildingPropertiesFactory {.discardable.}
method getEfficiencyPerLevel*(this: BuildingPropertiesFactory, buildingLayer: BuildingLayer): int32 {.base, discardable.}
method getDamageFloaters*(this: BuildingPropertiesFactory, buildingLayer: BuildingLayer): DamageFloaters {.base, discardable.}
method getHealthBar*(this: BuildingPropertiesFactory, buildingLayer: BuildingLayer): Paintable {.base, discardable.}
method getHashtable*(this: BuildingPropertiesFactory): ABHashtable {.base, discardable.}
method getTrackingEvent*(this: BuildingPropertiesFactory, buildingLayer: BuildingLayer): TrackingEvent {.base, discardable.}

import org/allbinary/game/combat/damage/PtsDamageFloaters as PtsDamageFloatersModule
export PtsDamageFloatersModule
import org/allbinary/game/configuration/feature/Features as FeaturesModule
export FeaturesModule
import org/allbinary/game/configuration/feature/GameFeatureFactory as GameFeatureFactoryModule
export GameFeatureFactoryModule
import org/allbinary/game/graphics/hud/BasicHudFactory as BasicHudFactoryModule
export BasicHudFactoryModule
import org/allbinary/game/health/HealthBar as HealthBarModule
export HealthBarModule
import org/allbinary/game/health/HealthBarTwodAnimation as HealthBarTwodAnimationModule
export HealthBarTwodAnimationModule
import org/allbinary/graphics/paint/NullPaintable as NullPaintableModule
export NullPaintableModule
import org/allbinary/layer/AllBinaryLayer as AllBinaryLayerModule
export AllBinaryLayerModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule

var BuildingPropertiesFactory_instanceValue: BuildingPropertiesFactory
var BuildingPropertiesFactory_instanceSet = false
var BuildingPropertiesFactory_instanceFailed = false
proc instance*(t: typedesc[BuildingPropertiesFactory]): BuildingPropertiesFactory =
    if not BuildingPropertiesFactory_instanceSet:
        BuildingPropertiesFactory_instanceSet = true
        try:
            BuildingPropertiesFactory_instanceValue = newBuildingPropertiesFactory()
        except JException:
            BuildingPropertiesFactory_instanceFailed = true
            raise
    elif BuildingPropertiesFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BuildingPropertiesFactory")
    BuildingPropertiesFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsBuildingPropertiesFactory(this: BuildingPropertiesFactory) =
    this.damageFloatersPaintableInterface = NullPaintable.getInstance()
    discard

proc initBuildingPropertiesFactory*(this: BuildingPropertiesFactory) =
    this.initFieldsBuildingPropertiesFactory()

proc newBuildingPropertiesFactory*(): BuildingPropertiesFactory =
    result = jnewNamed(BuildingPropertiesFactory(), "org.allbinary.game.layer.building.BuildingPropertiesFactory")
    initBuildingPropertiesFactory(result)

proc getInstance*(t: typedesc[BuildingPropertiesFactory]): BuildingPropertiesFactory {.discardable.} =
        return BuildingPropertiesFactory.instance

method getEfficiencyPerLevel*(this: BuildingPropertiesFactory, buildingLayer: BuildingLayer): int32 {.base, discardable.} =
        return 10000 div buildingLayer.getMaxLevel() +% 10000 mod buildingLayer.getMaxLevel()

method getDamageFloaters*(this: BuildingPropertiesFactory, buildingLayer: BuildingLayer): DamageFloaters {.base, discardable.} =
        var damageFloaters: DamageFloaters = DamageFloaters.getInstance()
        if Features.getInstance().isFeature(GameFeatureFactory.getInstance().DAMAGE_FLOATERS):
            damageFloaters = newPtsDamageFloaters(buildingLayer)
            this.damageFloatersPaintableInterface = damageFloaters
            discard
        else:
            damageFloaters = newDamageFloaters()
        return damageFloaters

method getHealthBar*(this: BuildingPropertiesFactory, buildingLayer: BuildingLayer): Paintable {.base, discardable.} =
        var healthBar: Paintable = NullPaintable.getInstance()
        if Features.getInstance().isFeature(GameFeatureFactory.getInstance().HEALTH_BARS):
            healthBar = newHealthBar(buildingLayer, buildingLayer.getHealthInterface(), newHealthBarTwodAnimation(AllBinaryLayer(JObject(buildingLayer)), BasicHudFactory.getInstance().BOTTOMLEFT), -1)
        return healthBar

method getHashtable*(this: BuildingPropertiesFactory): ABHashtable {.base, discardable.} =
        return StdUtil.getInstance().createHashtable()

method getTrackingEvent*(this: BuildingPropertiesFactory, buildingLayer: BuildingLayer): TrackingEvent {.base, discardable.} =
        return newTrackingEvent(buildingLayer)

when defined(jStaticCheck):
    proc jStaticCheckBuildingPropertiesFactory() {.used.} =
        discard BuildingPropertiesFactory.getInstance()
        discard BuildingPropertiesFactory.instance


when defined(jClinits):
    proc jclinitBuildingPropertiesFactory*() =
        discard BuildingPropertiesFactory.instance


