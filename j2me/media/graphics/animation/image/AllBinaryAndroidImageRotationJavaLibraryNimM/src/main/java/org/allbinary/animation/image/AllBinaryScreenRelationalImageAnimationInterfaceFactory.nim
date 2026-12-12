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
# package org.allbinary.animation.image

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/animation/Animation as AnimationModule
export AnimationModule
import org/allbinary/animation/AnimationBehaviorFactory as AnimationBehaviorFactoryModule
export AnimationBehaviorFactoryModule
import org/allbinary/animation/image/BaseImageAnimationFactory as BaseImageAnimationFactoryModule
export BaseImageAnimationFactoryModule

type
    AllBinaryScreenRelationalImageAnimationInterfaceFactory* = ref object of BaseImageAnimationFactory
        lastImage*: JQ_javax_microedition_lcdui_ImageModule.Image

proc newAllBinaryScreenRelationalImageAnimationInterfaceFactory*(image: JQ_javax_microedition_lcdui_ImageModule.Image, animationBehaviorFactory: AnimationBehaviorFactory): AllBinaryScreenRelationalImageAnimationInterfaceFactory
proc initAllBinaryScreenRelationalImageAnimationInterfaceFactory*(this: AllBinaryScreenRelationalImageAnimationInterfaceFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image, animationBehaviorFactory: AnimationBehaviorFactory)
method getInstance*(this: AllBinaryScreenRelationalImageAnimationInterfaceFactory, instanceId: int32): Animation {.discardable.}

import javax/microedition/lcdui/NullImage as NullImageModule
export NullImageModule
import org/allbinary/image/GameFeatureImageCacheFactory as GameFeatureImageCacheFactoryModule
export GameFeatureImageCacheFactoryModule
import org/allbinary/graphics/displayable/ScreenRelationalUtil as ScreenRelationalUtilModule
export ScreenRelationalUtilModule
import org/allbinary/logic/math/PrimitiveIntUtil as PrimitiveIntUtilModule
export PrimitiveIntUtilModule
import org/allbinary/media/image/ImageScaleUtil as ImageScaleUtilModule
export ImageScaleUtilModule
import org/microemu/android/device/AndroidImageInterface as AndroidImageInterfaceModule
export AndroidImageInterfaceModule
import org/allbinary/animation/image/ImageAnimation as ImageAnimationModule
export ImageAnimationModule


# Java field initializers run after the base initializer
proc initFieldsAllBinaryScreenRelationalImageAnimationInterfaceFactory(this: AllBinaryScreenRelationalImageAnimationInterfaceFactory) =
    this.lastImage = NullImage.NULL_IMAGEStatic
    discard

proc initAllBinaryScreenRelationalImageAnimationInterfaceFactory*(this: AllBinaryScreenRelationalImageAnimationInterfaceFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image, animationBehaviorFactory: AnimationBehaviorFactory) =
        initBaseImageAnimationFactory(this, image, PrimitiveIntUtil.getArrayInstance(), 0, 0, 0, 0, animationBehaviorFactory)
        this.initFieldsAllBinaryScreenRelationalImageAnimationInterfaceFactory()
        if (not jSame(this.lastImage, NullImage.NULL_IMAGEStatic)):
            let androidImageInterface: AndroidImageInterface = AndroidImageInterface(JObject(this.lastImage))
            androidImageInterface.getBitmap().recycle()
        var scale: float32 = ScreenRelationalUtil.getInstance().getScaleImage(image)
        this.lastImage = ImageScaleUtil.getInstance().createImage(GameFeatureImageCacheFactory.getInstance(), this.getImage(), scale, scale, false)

proc newAllBinaryScreenRelationalImageAnimationInterfaceFactory*(image: JQ_javax_microedition_lcdui_ImageModule.Image, animationBehaviorFactory: AnimationBehaviorFactory): AllBinaryScreenRelationalImageAnimationInterfaceFactory =
    result = jnewNamed(AllBinaryScreenRelationalImageAnimationInterfaceFactory(), "org.allbinary.animation.image.AllBinaryScreenRelationalImageAnimationInterfaceFactory")
    initAllBinaryScreenRelationalImageAnimationInterfaceFactory(result, image, animationBehaviorFactory)

method getInstance*(this: AllBinaryScreenRelationalImageAnimationInterfaceFactory, instanceId: int32): Animation {.discardable.} =
        return newImageAnimation(this.lastImage, this.animationBehaviorFactory.getOrCreateInstance())

when declared(newAllBinaryScreenRelationalImageAnimationInterfaceFactoryHook2):
    newAllBinaryScreenRelationalImageAnimationInterfaceFactoryHook2 = proc (image: JQ_javax_microedition_lcdui_ImageModule.Image, animationBehaviorFactory: AnimationBehaviorFactory): BaseImageAnimationFactory = newAllBinaryScreenRelationalImageAnimationInterfaceFactory(image, animationBehaviorFactory)

