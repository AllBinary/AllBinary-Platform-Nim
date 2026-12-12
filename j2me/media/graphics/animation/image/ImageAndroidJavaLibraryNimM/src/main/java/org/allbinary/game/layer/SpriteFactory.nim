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
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import javax/microedition/lcdui/game/Sprite as SpriteModule
export SpriteModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/game/layer/SpriteFactoryInterface as SpriteFactoryInterfaceModule
export SpriteFactoryInterfaceModule

type
    SpriteFactory* = ref object of SpriteFactoryInterface
        logUtil*: LogUtil

proc newSpriteFactory*(): SpriteFactory
proc getInstance*(t: typedesc[SpriteFactory]): SpriteFactory {.discardable.}
method createSprite*(this: SpriteFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image, frameWidth: int32, frameHeight: int32): Sprite {.discardable.}


var SpriteFactory_instanceValue: SpriteFactory
var SpriteFactory_instanceSet = false
var SpriteFactory_instanceFailed = false
proc instance*(t: typedesc[SpriteFactory]): SpriteFactory =
    if not SpriteFactory_instanceSet:
        SpriteFactory_instanceSet = true
        try:
            SpriteFactory_instanceValue = newSpriteFactory()
        except JException:
            SpriteFactory_instanceFailed = true
            raise
    elif SpriteFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class SpriteFactory")
    SpriteFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsSpriteFactory(this: SpriteFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initSpriteFactory*(this: SpriteFactory) =
    this.initFieldsSpriteFactory()

proc newSpriteFactory*(): SpriteFactory =
    result = jnewNamed(SpriteFactory(), "org.allbinary.game.layer.SpriteFactory")
    initSpriteFactory(result)

proc getInstance*(t: typedesc[SpriteFactory]): SpriteFactory {.discardable.} =
        return SpriteFactory.instance

method createSprite*(this: SpriteFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image, frameWidth: int32, frameHeight: int32): Sprite {.discardable.} =
        return newSprite(image, frameWidth, frameHeight, image.getWidth() div frameWidth, image.getHeight() div frameHeight)

when defined(jStaticCheck):
    proc jStaticCheckSpriteFactory() {.used.} =
        discard SpriteFactory.getInstance()
        discard SpriteFactory.instance


when defined(jClinits):
    proc jclinitSpriteFactory*() =
        discard SpriteFactory.instance


