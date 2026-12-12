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
import org/allbinary/animation/AnimationInterfaceFactoryInterface as AnimationInterfaceFactoryInterfaceModule
export AnimationInterfaceFactoryInterfaceModule
import org/allbinary/media/ScaleProperties as ScalePropertiesModule
export ScalePropertiesModule

type
    AllBinaryFlickerAndroidImageRotationAnimationFactory* = ref object of AnimationInterfaceFactoryInterface
        image*: JQ_javax_microedition_lcdui_ImageModule.Image
        angleIncrement*: int16
        animationBehaviorFactory*: AnimationBehaviorFactory

proc newAllBinaryFlickerAndroidImageRotationAnimationFactory*(image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory): AllBinaryFlickerAndroidImageRotationAnimationFactory
proc initAllBinaryFlickerAndroidImageRotationAnimationFactory*(this: AllBinaryFlickerAndroidImageRotationAnimationFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory)
method getInstance*(this: AllBinaryFlickerAndroidImageRotationAnimationFactory, instanceId: int32): Animation {.discardable.}
method getAngleIncrement*(this: AllBinaryFlickerAndroidImageRotationAnimationFactory): int16 {.base, discardable.}
method setImage*(this: AllBinaryFlickerAndroidImageRotationAnimationFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image) {.base.}
method getImage*(this: AllBinaryFlickerAndroidImageRotationAnimationFactory): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method setInitialScale*(this: AllBinaryFlickerAndroidImageRotationAnimationFactory, scaleProperties: ScaleProperties)

import javax/microedition/lcdui/NullImage as NullImageModule
export NullImageModule
import org/allbinary/media/image/ImageCopyUtil as ImageCopyUtilModule
export ImageCopyUtilModule
import org/allbinary/math/AngleFactory as AngleFactoryModule
export AngleFactoryModule
import org/allbinary/math/AngleInfo as AngleInfoModule
export AngleInfoModule
import org/allbinary/animation/image/AllBinaryFlickerAndroidImageRotationAnimation as AllBinaryFlickerAndroidImageRotationAnimationModule
export AllBinaryFlickerAndroidImageRotationAnimationModule


# Java field initializers run after the base initializer
proc initFieldsAllBinaryFlickerAndroidImageRotationAnimationFactory(this: AllBinaryFlickerAndroidImageRotationAnimationFactory) =
    this.image = NullImage.NULL_IMAGEStatic
    
    
    discard

proc initAllBinaryFlickerAndroidImageRotationAnimationFactory*(this: AllBinaryFlickerAndroidImageRotationAnimationFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory) =
        this.initFieldsAllBinaryFlickerAndroidImageRotationAnimationFactory()
        this.setImage(image)
        this.angleIncrement = angleIncrement
        this.animationBehaviorFactory = animationBehaviorFactory

proc newAllBinaryFlickerAndroidImageRotationAnimationFactory*(image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory): AllBinaryFlickerAndroidImageRotationAnimationFactory =
    result = jnewNamed(AllBinaryFlickerAndroidImageRotationAnimationFactory(), "org.allbinary.animation.image.AllBinaryFlickerAndroidImageRotationAnimationFactory")
    initAllBinaryFlickerAndroidImageRotationAnimationFactory(result, image, width, height, angleIncrement, animationBehaviorFactory)

method getInstance*(this: AllBinaryFlickerAndroidImageRotationAnimationFactory, instanceId: int32): Animation {.discardable.} =
        let image: JQ_javax_microedition_lcdui_ImageModule.Image = ImageCopyUtil.getInstance().createImage(this.getImage())
        return newAllBinaryFlickerAndroidImageRotationAnimation(this.getImage(), image, AngleInfo.getInstance(this.angleIncrement), AngleFactory.getInstance().TOTAL_ANGLE, this.animationBehaviorFactory.getOrCreateInstance())

method getAngleIncrement*(this: AllBinaryFlickerAndroidImageRotationAnimationFactory): int16 {.base, discardable.} =
        return this.angleIncrement

method setImage*(this: AllBinaryFlickerAndroidImageRotationAnimationFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image) {.base.} =
        this.image = image

method getImage*(this: AllBinaryFlickerAndroidImageRotationAnimationFactory): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        return this.image

method setInitialScale*(this: AllBinaryFlickerAndroidImageRotationAnimationFactory, scaleProperties: ScaleProperties) =
        discard

