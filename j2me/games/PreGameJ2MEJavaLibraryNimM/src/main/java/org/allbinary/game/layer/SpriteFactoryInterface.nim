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
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import javax/microedition/lcdui/game/Sprite as SpriteModule
export SpriteModule

type
    SpriteFactoryInterface* = ref object of JObject

proc newSpriteFactoryInterface*(): SpriteFactoryInterface = SpriteFactoryInterface()



method createSprite*(this: SpriteFactoryInterface, image: JQ_javax_microedition_lcdui_ImageModule.Image, frameWidth: int32, frameHeight: int32): Sprite {.base, discardable.} =
        raise newJException("AbstractMethodError", "createSprite")

