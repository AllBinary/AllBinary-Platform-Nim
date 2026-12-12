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
    Unit1DecalGameResources* = ref object of BasicGameResources

proc newUnit1DecalGameResources*(): Unit1DecalGameResources
proc initUnit1DecalGameResources*(this: Unit1DecalGameResources)
proc getInstance*(t: typedesc[Unit1DecalGameResources]): BasicGameResources {.discardable.}
method append*(this: Unit1DecalGameResources, ROOT: string, sizeString: string)
method getString*(this: Unit1DecalGameResources): string {.discardable.}

import org/allbinary/game/layer/resources/GameGraphicsResourceUtil as GameGraphicsResourceUtilModule
export GameGraphicsResourceUtilModule
import org/allbinary/AndroidUtil as AndroidUtilModule
export AndroidUtilModule
import org/allbinary/game/configuration/feature/GraphicsFeatureFactory as GraphicsFeatureFactoryModule
export GraphicsFeatureFactoryModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule

var Unit1DecalGameResources_instanceValue: JObject
var Unit1DecalGameResources_instanceSet = false
var Unit1DecalGameResources_instanceFailed = false
proc instance*(t: typedesc[Unit1DecalGameResources]): JObject =
    if not Unit1DecalGameResources_instanceSet:
        Unit1DecalGameResources_instanceSet = true
        try:
            Unit1DecalGameResources_instanceValue = NullUtil.getInstance().NULL_OBJECT
        except JException:
            Unit1DecalGameResources_instanceFailed = true
            raise
    elif Unit1DecalGameResources_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Unit1DecalGameResources")
    Unit1DecalGameResources_instanceValue
proc `instance=`*(t: typedesc[Unit1DecalGameResources], value: JObject) =
    Unit1DecalGameResources_instanceSet = true
    Unit1DecalGameResources_instanceValue = value


proc getInstance*(t: typedesc[Unit1DecalGameResources]): BasicGameResources {.discardable.} =
        if Unit1DecalGameResources.instance == NullUtil.getInstance().NULL_OBJECT:
            Unit1DecalGameResources.instance = newUnit1DecalGameResources()
        return Unit1DecalGameResources(JObject(Unit1DecalGameResources.instance))

proc initUnit1DecalGameResources*(this: Unit1DecalGameResources) =
        initBasicGameResources(this)
        let ROOT: string = "/unit_decal"
        let SMALL: string = "_20_by_20.png"
        let MEDIUM: string = SMALL
        let SIZE_FOUR: string = SMALL
        let SIZE_FIVE: string = SMALL
        let SIZE_SIX: string = SMALL
        let SIZE: JArray[string] = newJArrayFrom[string]([SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX])
        jSuperStatement(procCall(BasicGameResources(this).init(ROOT, SIZE)))

proc newUnit1DecalGameResources*(): Unit1DecalGameResources =
    result = jnewNamed(Unit1DecalGameResources(), "org.allbinary.game.layer.unit.Unit1DecalGameResources")
    initUnit1DecalGameResources(result)

method append*(this: Unit1DecalGameResources, ROOT: string, sizeString: string) =
        jSuperStatement(procCall(BasicGameResources(this).append(ROOT, sizeString)))

method getString*(this: Unit1DecalGameResources): string {.discardable.} =
        if AndroidUtil.isAndroid():
            return GameGraphicsResourceUtil.getInstance().getStringForFeature(GraphicsFeatureFactory.getInstance().SPRITE_QUARTER_ROTATION_GRAPHICS)
        else:
            return procCall(BasicGameResources(this).getString())

when defined(jStaticCheck):
    proc jStaticCheckUnit1DecalGameResources() {.used.} =
        discard Unit1DecalGameResources.getInstance()
        discard Unit1DecalGameResources.instance


when defined(jClinits):
    proc jclinitUnit1DecalGameResources*() =
        discard Unit1DecalGameResources.instance


when declared(newUnit1DecalGameResourcesHook0):
    newUnit1DecalGameResourcesHook0 = proc (): BasicGameResources = newUnit1DecalGameResources()

