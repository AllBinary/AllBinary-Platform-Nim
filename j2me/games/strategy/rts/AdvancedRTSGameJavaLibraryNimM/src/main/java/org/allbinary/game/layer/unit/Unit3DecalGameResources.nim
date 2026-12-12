#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/resources/BasicGameResources as BasicGameResourcesModule
export BasicGameResourcesModule

type
    Unit3DecalGameResources* = ref object of BasicGameResources

proc newUnit3DecalGameResources*(): Unit3DecalGameResources
proc initUnit3DecalGameResources*(this: Unit3DecalGameResources)
proc getInstance*(t: typedesc[Unit3DecalGameResources]): BasicGameResources {.discardable.}
method append*(this: Unit3DecalGameResources, ROOT: string, sizeString: string)
method getString*(this: Unit3DecalGameResources): string {.discardable.}

import org/allbinary/game/layer/resources/GameGraphicsResourceUtil as GameGraphicsResourceUtilModule
export GameGraphicsResourceUtilModule
import org/allbinary/AndroidUtil as AndroidUtilModule
export AndroidUtilModule
import org/allbinary/game/configuration/feature/GraphicsFeatureFactory as GraphicsFeatureFactoryModule
export GraphicsFeatureFactoryModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule

var Unit3DecalGameResources_instanceValue: JObject
var Unit3DecalGameResources_instanceSet = false
var Unit3DecalGameResources_instanceFailed = false
proc instance*(t: typedesc[Unit3DecalGameResources]): JObject =
    if not Unit3DecalGameResources_instanceSet:
        Unit3DecalGameResources_instanceSet = true
        try:
            Unit3DecalGameResources_instanceValue = NullUtil.getInstance().NULL_OBJECT
        except JException:
            Unit3DecalGameResources_instanceFailed = true
            raise
    elif Unit3DecalGameResources_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Unit3DecalGameResources")
    Unit3DecalGameResources_instanceValue
proc `instance=`*(t: typedesc[Unit3DecalGameResources], value: JObject) =
    Unit3DecalGameResources_instanceSet = true
    Unit3DecalGameResources_instanceValue = value


proc getInstance*(t: typedesc[Unit3DecalGameResources]): BasicGameResources {.discardable.} =
        if Unit3DecalGameResources.instance == NullUtil.getInstance().NULL_OBJECT:
            Unit3DecalGameResources.instance = newUnit3DecalGameResources()
        return Unit3DecalGameResources(JObject(Unit3DecalGameResources.instance))

proc initUnit3DecalGameResources*(this: Unit3DecalGameResources) =
        initBasicGameResources(this)
        let ROOT: string = "/unit_decal"
        let SMALL: string = "_40_by_40.png"
        let MEDIUM: string = SMALL
        let SIZE_FOUR: string = SMALL
        let SIZE_FIVE: string = SMALL
        let SIZE_SIX: string = SMALL
        let SIZE: JArray[string] = newJArrayFrom[string]([SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX])
        jSuperStatement(procCall(BasicGameResources(this).init(ROOT, SIZE)))

proc newUnit3DecalGameResources*(): Unit3DecalGameResources =
    result = jnewNamed(Unit3DecalGameResources(), "org.allbinary.game.layer.unit.Unit3DecalGameResources")
    initUnit3DecalGameResources(result)

method append*(this: Unit3DecalGameResources, ROOT: string, sizeString: string) =
        jSuperStatement(procCall(BasicGameResources(this).append(ROOT, sizeString)))

method getString*(this: Unit3DecalGameResources): string {.discardable.} =
        if AndroidUtil.isAndroid():
            return GameGraphicsResourceUtil.getInstance().getStringForFeature(GraphicsFeatureFactory.getInstance().SPRITE_QUARTER_ROTATION_GRAPHICS)
        else:
            return procCall(BasicGameResources(this).getString())

when defined(jStaticCheck):
    proc jStaticCheckUnit3DecalGameResources() {.used.} =
        discard Unit3DecalGameResources.getInstance()
        discard Unit3DecalGameResources.instance


when defined(jClinits):
    proc jclinitUnit3DecalGameResources*() =
        discard Unit3DecalGameResources.instance


when declared(newUnit3DecalGameResourcesHook0):
    newUnit3DecalGameResourcesHook0 = proc (): BasicGameResources = newUnit3DecalGameResources()

