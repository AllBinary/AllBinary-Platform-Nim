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
# package org.allbinary.game.layer.hud.basic

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/animation/AnimationInterface as AnimationInterfaceModule
export AnimationInterfaceModule
import org/allbinary/game/health/HealthInterface as HealthInterfaceModule
export HealthInterfaceModule
import org/allbinary/game/layer/hud/basic/HealthGraphic as HealthGraphicModule
export HealthGraphicModule

type
    ImageHealthGraphic* = ref object of HealthGraphic
        image*: JArray[JQ_javax_microedition_lcdui_ImageModule.Image]

proc newImageHealthGraphic*(animationInterface: AnimationInterface, healthInterface: HealthInterface, location: int32, direction: int32): ImageHealthGraphic
proc initImageHealthGraphic*(this: ImageHealthGraphic, animationInterface: AnimationInterface, healthInterface: HealthInterface, location: int32, direction: int32)
method paint*(this: ImageHealthGraphic, graphics: Graphics)

import org/allbinary/graphics/Anchor as AnchorModule
export AnchorModule
import org/allbinary/image/ImageCacheFactory as ImageCacheFactoryModule
export ImageCacheFactoryModule


# Java field initializers run after the base initializer
proc initFieldsImageHealthGraphic(this: ImageHealthGraphic) =
    
    discard

proc initImageHealthGraphic*(this: ImageHealthGraphic, animationInterface: AnimationInterface, healthInterface: HealthInterface, location: int32, direction: int32) =
        initHealthGraphic(this, animationInterface, healthInterface, location, direction)
        this.initFieldsImageHealthGraphic()
        this.image = newJArray[JQ_javax_microedition_lcdui_ImageModule.Image](this.healthInterface.getMaxHealth(), default(JQ_javax_microedition_lcdui_ImageModule.Image))
        var imageCacheFactory: ImageCacheFactory = ImageCacheFactory.getInstance()
        block:
            var numOfHealth: int32 = 0
            while numOfHealth <= this.max:
                defer: numOfHealth = numOfHealth +% 1
                this.image[numOfHealth] = imageCacheFactory.get(this, numOfHealth +% 1 * 10, 10)
        block:
            var numOfHealth: int32 = 0
            while numOfHealth <= this.max:
                defer: numOfHealth = numOfHealth +% 1
                block:
                    var index: int32 = 0
                    while index < numOfHealth:
                        defer: index = index +% 1
                        this.animationInterface.paint(this.image[numOfHealth].getGraphics(), numOfHealth *% 10, 0)

proc newImageHealthGraphic*(animationInterface: AnimationInterface, healthInterface: HealthInterface, location: int32, direction: int32): ImageHealthGraphic =
    result = jnewNamed(ImageHealthGraphic(), "org.allbinary.game.layer.hud.basic.ImageHealthGraphic")
    initImageHealthGraphic(result, animationInterface, healthInterface, location, direction)

method paint*(this: ImageHealthGraphic, graphics: Graphics) =
        graphics.drawImage(this.image[this.max], this.x, this.y, Anchor.TOP_LEFT)

when declared(newImageHealthGraphicHook4):
    newImageHealthGraphicHook4 = proc (animationInterface: AnimationInterface, healthInterface: HealthInterface, location: int32, direction: int32): HealthGraphic = newImageHealthGraphic(animationInterface, healthInterface, location, direction)

