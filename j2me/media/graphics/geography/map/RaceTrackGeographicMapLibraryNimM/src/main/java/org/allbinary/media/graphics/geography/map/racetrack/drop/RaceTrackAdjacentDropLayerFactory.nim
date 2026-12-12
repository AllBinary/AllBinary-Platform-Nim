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
# package org.allbinary.media.graphics.geography.map.racetrack.drop

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListUtil as BasicArrayListUtilModule
export BasicArrayListUtilModule
import org/allbinary/layer/LayerInterfaceFactoryInterface as LayerInterfaceFactoryInterfaceModule
export LayerInterfaceFactoryInterfaceModule

type
    RaceTrackAdjacentDropLayerFactory* = ref object of JObject
        list*: BasicArrayList
        basicArrayListUtil*: BasicArrayListUtil

proc newRaceTrackAdjacentDropLayerFactory*(): RaceTrackAdjacentDropLayerFactory
proc initRaceTrackAdjacentDropLayerFactory*(this: RaceTrackAdjacentDropLayerFactory)
method clear*(this: RaceTrackAdjacentDropLayerFactory) {.base.}
proc getInstance*(t: typedesc[RaceTrackAdjacentDropLayerFactory]): RaceTrackAdjacentDropLayerFactory {.discardable.}
method getSize*(this: RaceTrackAdjacentDropLayerFactory): int32 {.base, discardable.}
method getRandomInstance*(this: RaceTrackAdjacentDropLayerFactory): LayerInterfaceFactoryInterface {.base, discardable.}
method add*(this: RaceTrackAdjacentDropLayerFactory, layerInterfaceFactoryInterface: LayerInterfaceFactoryInterface) {.base.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule

var RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYValue: RaceTrackAdjacentDropLayerFactory
var RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYSet = false
var RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYFailed = false
proc DROP_LAYER_FACTORY*(t: typedesc[RaceTrackAdjacentDropLayerFactory]): RaceTrackAdjacentDropLayerFactory =
    if not RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYSet:
        RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYSet = true
        try:
            RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYValue = newRaceTrackAdjacentDropLayerFactory()
        except JException:
            RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYFailed = true
            raise
    elif RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RaceTrackAdjacentDropLayerFactory")
    RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYValue
proc `DROP_LAYER_FACTORY=`*(t: typedesc[RaceTrackAdjacentDropLayerFactory], value: RaceTrackAdjacentDropLayerFactory) =
    RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYSet = true
    RaceTrackAdjacentDropLayerFactory_DROP_LAYER_FACTORYValue = value


# Java field initializers run after the base initializer
proc initFieldsRaceTrackAdjacentDropLayerFactory(this: RaceTrackAdjacentDropLayerFactory) =
    this.list = newBasicArrayListD()
    this.basicArrayListUtil = BasicArrayListUtil.getInstance()
    discard

proc initRaceTrackAdjacentDropLayerFactory*(this: RaceTrackAdjacentDropLayerFactory) =
        this.initFieldsRaceTrackAdjacentDropLayerFactory()
        discard

proc newRaceTrackAdjacentDropLayerFactory*(): RaceTrackAdjacentDropLayerFactory =
    result = jnewNamed(RaceTrackAdjacentDropLayerFactory(), "org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackAdjacentDropLayerFactory")
    initRaceTrackAdjacentDropLayerFactory(result)

method clear*(this: RaceTrackAdjacentDropLayerFactory) {.base.} =
        this.list.clear()

proc getInstance*(t: typedesc[RaceTrackAdjacentDropLayerFactory]): RaceTrackAdjacentDropLayerFactory {.discardable.} =
        return RaceTrackAdjacentDropLayerFactory.DROP_LAYER_FACTORY

method getSize*(this: RaceTrackAdjacentDropLayerFactory): int32 {.base, discardable.} =
        return this.list.size()

method getRandomInstance*(this: RaceTrackAdjacentDropLayerFactory): LayerInterfaceFactoryInterface {.base, discardable.} =
        return LayerInterfaceFactoryInterface(JObject(this.basicArrayListUtil.getRandom(this.list)))

method add*(this: RaceTrackAdjacentDropLayerFactory, layerInterfaceFactoryInterface: LayerInterfaceFactoryInterface) {.base.} =
        this.list.add(layerInterfaceFactoryInterface)

when defined(jStaticCheck):
    proc jStaticCheckRaceTrackAdjacentDropLayerFactory() {.used.} =
        discard RaceTrackAdjacentDropLayerFactory.getInstance()
        discard RaceTrackAdjacentDropLayerFactory.DROP_LAYER_FACTORY


when defined(jClinits):
    proc jclinitRaceTrackAdjacentDropLayerFactory*() =
        discard RaceTrackAdjacentDropLayerFactory.DROP_LAYER_FACTORY


