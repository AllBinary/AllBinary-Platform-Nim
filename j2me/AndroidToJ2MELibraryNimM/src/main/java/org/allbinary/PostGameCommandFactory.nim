#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/graphics/displayable/MyCanvas as MyCanvasModule
export MyCanvasModule

type
    PostGameCommandFactory* = ref object of JObject

proc newPostGameCommandFactory*(): PostGameCommandFactory
proc getInstance*(t: typedesc[PostGameCommandFactory]): PostGameCommandFactory {.discardable.}
method addCommands*(this: PostGameCommandFactory, canvas: MyCanvas) {.base.}

import org/allbinary/game/commands/GameCommandsFactory as GameCommandsFactoryModule
export GameCommandsFactoryModule
import org/allbinary/game/configuration/feature/MultiPlayerGameFeatureFactory as MultiPlayerGameFeatureFactoryModule
export MultiPlayerGameFeatureFactoryModule
import org/allbinary/logic/system/os/GenericOperatingSystem as GenericOperatingSystemModule
export GenericOperatingSystemModule
import org/allbinary/logic/system/os/OperatingSystemFactory as OperatingSystemFactoryModule
export OperatingSystemFactoryModule

var PostGameCommandFactory_instanceValue: PostGameCommandFactory
var PostGameCommandFactory_instanceSet = false
var PostGameCommandFactory_instanceFailed = false
proc instance*(t: typedesc[PostGameCommandFactory]): PostGameCommandFactory =
    if not PostGameCommandFactory_instanceSet:
        PostGameCommandFactory_instanceSet = true
        try:
            PostGameCommandFactory_instanceValue = newPostGameCommandFactory()
        except JException:
            PostGameCommandFactory_instanceFailed = true
            raise
    elif PostGameCommandFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PostGameCommandFactory")
    PostGameCommandFactory_instanceValue


proc initPostGameCommandFactory*(this: PostGameCommandFactory) =
    discard

proc newPostGameCommandFactory*(): PostGameCommandFactory =
    result = jnewNamed(PostGameCommandFactory(), "org.allbinary.PostGameCommandFactory")
    initPostGameCommandFactory(result)

proc getInstance*(t: typedesc[PostGameCommandFactory]): PostGameCommandFactory {.discardable.} =
        return PostGameCommandFactory.instance

method addCommands*(this: PostGameCommandFactory, canvas: MyCanvas) {.base.} =
        let operatingSystemInterface: GenericOperatingSystem = OperatingSystemFactory.getInstance().getOperatingSystemInstance()
        let gameCommandsFactory: GameCommandsFactory = GameCommandsFactory.getInstance()
        if (not operatingSystemInterface.isOverScan()):
            canvas.addCommand(gameCommandsFactory.TOGGLE_KEYBOARD)
        MultiPlayerGameFeatureFactory.getInstance().addCommands(canvas)

when defined(jStaticCheck):
    proc jStaticCheckPostGameCommandFactory() {.used.} =
        discard PostGameCommandFactory.getInstance()
        discard PostGameCommandFactory.instance


when defined(jClinits):
    proc jclinitPostGameCommandFactory*() =
        discard PostGameCommandFactory.instance


