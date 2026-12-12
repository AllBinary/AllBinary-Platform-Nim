#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/resources/BasicGameResources as BasicGameResourcesModule
export BasicGameResourcesModule

type
    GeologicalGameResources* = ref object of BasicGameResources

proc newGeologicalGameResources*(): GeologicalGameResources
proc initGeologicalGameResources*(this: GeologicalGameResources)
proc getInstance*(t: typedesc[GeologicalGameResources]): BasicGameResources {.discardable.}
method append*(this: GeologicalGameResources, ROOT: string, sizeString: string)
method getString*(this: GeologicalGameResources): string {.discardable.}

import org/allbinary/game/layer/resources/GameGraphicsResourceUtil as GameGraphicsResourceUtilModule
export GameGraphicsResourceUtilModule
import org/allbinary/AndroidUtil as AndroidUtilModule
export AndroidUtilModule
import org/allbinary/game/configuration/feature/GraphicsFeatureFactory as GraphicsFeatureFactoryModule
export GraphicsFeatureFactoryModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule

var GeologicalGameResources_instanceValue: JObject
var GeologicalGameResources_instanceSet = false
var GeologicalGameResources_instanceFailed = false
proc instance*(t: typedesc[GeologicalGameResources]): JObject =
    if not GeologicalGameResources_instanceSet:
        GeologicalGameResources_instanceSet = true
        try:
            GeologicalGameResources_instanceValue = NullUtil.getInstance().NULL_OBJECT
        except JException:
            GeologicalGameResources_instanceFailed = true
            raise
    elif GeologicalGameResources_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GeologicalGameResources")
    GeologicalGameResources_instanceValue
proc `instance=`*(t: typedesc[GeologicalGameResources], value: JObject) =
    GeologicalGameResources_instanceSet = true
    GeologicalGameResources_instanceValue = value


proc getInstance*(t: typedesc[GeologicalGameResources]): BasicGameResources {.discardable.} =
        if GeologicalGameResources.instance == NullUtil.getInstance().NULL_OBJECT:
            GeologicalGameResources.instance = newGeologicalGameResources()
        return GeologicalGameResources(JObject(GeologicalGameResources.instance))

proc initGeologicalGameResources*(this: GeologicalGameResources) =
        initBasicGameResources(this)
        let ROOT: string = "/resource"
        let SMALL: string = "_20_by_20.png"
        let MEDIUM: string = SMALL
        let SIZE_FOUR: string = SMALL
        let SIZE_FIVE: string = SMALL
        let SIZE_SIX: string = SMALL
        let SIZE: JArray[string] = newJArrayFrom[string]([SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX])
        jSuperStatement(procCall(BasicGameResources(this).init(ROOT, SIZE)))

proc newGeologicalGameResources*(): GeologicalGameResources =
    result = jnewNamed(GeologicalGameResources(), "org.allbinary.game.layer.geological.resources.GeologicalGameResources")
    initGeologicalGameResources(result)

method append*(this: GeologicalGameResources, ROOT: string, sizeString: string) =
        jSuperStatement(procCall(BasicGameResources(this).append(ROOT, sizeString)))

method getString*(this: GeologicalGameResources): string {.discardable.} =
        if AndroidUtil.isAndroid():
            return GameGraphicsResourceUtil.getInstance().getStringForFeature(GraphicsFeatureFactory.getInstance().SPRITE_QUARTER_ROTATION_GRAPHICS)
        else:
            return procCall(BasicGameResources(this).getString())

when defined(jStaticCheck):
    proc jStaticCheckGeologicalGameResources() {.used.} =
        discard GeologicalGameResources.getInstance()
        discard GeologicalGameResources.instance


when defined(jClinits):
    proc jclinitGeologicalGameResources*() =
        discard GeologicalGameResources.instance


when declared(newGeologicalGameResourcesHook0):
    newGeologicalGameResourcesHook0 = proc (): BasicGameResources = newGeologicalGameResources()

