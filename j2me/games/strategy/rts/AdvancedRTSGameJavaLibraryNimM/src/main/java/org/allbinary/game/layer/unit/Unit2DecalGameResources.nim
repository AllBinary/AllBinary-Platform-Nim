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
    Unit2DecalGameResources* = ref object of BasicGameResources

proc newUnit2DecalGameResources*(): Unit2DecalGameResources
proc initUnit2DecalGameResources*(this: Unit2DecalGameResources)
proc getInstance*(t: typedesc[Unit2DecalGameResources]): BasicGameResources {.discardable.}
method append*(this: Unit2DecalGameResources, ROOT: string, sizeString: string)
method getString*(this: Unit2DecalGameResources): string {.discardable.}

import org/allbinary/game/layer/resources/GameGraphicsResourceUtil as GameGraphicsResourceUtilModule
export GameGraphicsResourceUtilModule
import org/allbinary/AndroidUtil as AndroidUtilModule
export AndroidUtilModule
import org/allbinary/game/configuration/feature/GraphicsFeatureFactory as GraphicsFeatureFactoryModule
export GraphicsFeatureFactoryModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule

var Unit2DecalGameResources_instanceValue: JObject
var Unit2DecalGameResources_instanceSet = false
var Unit2DecalGameResources_instanceFailed = false
proc instance*(t: typedesc[Unit2DecalGameResources]): JObject =
    if not Unit2DecalGameResources_instanceSet:
        Unit2DecalGameResources_instanceSet = true
        try:
            Unit2DecalGameResources_instanceValue = NullUtil.getInstance().NULL_OBJECT
        except JException:
            Unit2DecalGameResources_instanceFailed = true
            raise
    elif Unit2DecalGameResources_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Unit2DecalGameResources")
    Unit2DecalGameResources_instanceValue
proc `instance=`*(t: typedesc[Unit2DecalGameResources], value: JObject) =
    Unit2DecalGameResources_instanceSet = true
    Unit2DecalGameResources_instanceValue = value


proc getInstance*(t: typedesc[Unit2DecalGameResources]): BasicGameResources {.discardable.} =
        if Unit2DecalGameResources.instance == NullUtil.getInstance().NULL_OBJECT:
            Unit2DecalGameResources.instance = newUnit2DecalGameResources()
        return Unit2DecalGameResources(JObject(Unit2DecalGameResources.instance))

proc initUnit2DecalGameResources*(this: Unit2DecalGameResources) =
        initBasicGameResources(this)
        let ROOT: string = "/unit_decal"
        let SMALL: string = "_30_by_30.png"
        let MEDIUM: string = SMALL
        let SIZE_FOUR: string = SMALL
        let SIZE_FIVE: string = SMALL
        let SIZE_SIX: string = SMALL
        let SIZE: JArray[string] = newJArrayFrom[string]([SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX])
        jSuperStatement(procCall(BasicGameResources(this).init(ROOT, SIZE)))

proc newUnit2DecalGameResources*(): Unit2DecalGameResources =
    result = jnewNamed(Unit2DecalGameResources(), "org.allbinary.game.layer.unit.Unit2DecalGameResources")
    initUnit2DecalGameResources(result)

method append*(this: Unit2DecalGameResources, ROOT: string, sizeString: string) =
        jSuperStatement(procCall(BasicGameResources(this).append(ROOT, sizeString)))

method getString*(this: Unit2DecalGameResources): string {.discardable.} =
        if AndroidUtil.isAndroid():
            return GameGraphicsResourceUtil.getInstance().getStringForFeature(GraphicsFeatureFactory.getInstance().SPRITE_QUARTER_ROTATION_GRAPHICS)
        else:
            return procCall(BasicGameResources(this).getString())

when defined(jStaticCheck):
    proc jStaticCheckUnit2DecalGameResources() {.used.} =
        discard Unit2DecalGameResources.getInstance()
        discard Unit2DecalGameResources.instance


when defined(jClinits):
    proc jclinitUnit2DecalGameResources*() =
        discard Unit2DecalGameResources.instance


when declared(newUnit2DecalGameResourcesHook0):
    newUnit2DecalGameResourcesHook0 = proc (): BasicGameResources = newUnit2DecalGameResources()

