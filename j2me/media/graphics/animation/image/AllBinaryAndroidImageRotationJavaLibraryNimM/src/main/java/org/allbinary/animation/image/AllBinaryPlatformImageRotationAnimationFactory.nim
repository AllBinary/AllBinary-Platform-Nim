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
# package org.allbinary.animation.image

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/animation/AnimationBehaviorFactory as AnimationBehaviorFactoryModule
export AnimationBehaviorFactoryModule
import org/allbinary/animation/image/AllBinaryAndroidImageRotationAnimationFactory as AllBinaryAndroidImageRotationAnimationFactoryModule
export AllBinaryAndroidImageRotationAnimationFactoryModule

type
    AllBinaryPlatformImageRotationAnimationFactory* = ref object of AllBinaryAndroidImageRotationAnimationFactory

proc newAllBinaryPlatformImageRotationAnimationFactory*(image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory, resizeCanvasForRotation: bool): AllBinaryPlatformImageRotationAnimationFactory
proc initAllBinaryPlatformImageRotationAnimationFactory*(this: AllBinaryPlatformImageRotationAnimationFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory, resizeCanvasForRotation: bool)



proc initAllBinaryPlatformImageRotationAnimationFactory*(this: AllBinaryPlatformImageRotationAnimationFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory, resizeCanvasForRotation: bool) =
        initAllBinaryAndroidImageRotationAnimationFactory(this, image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation)

proc newAllBinaryPlatformImageRotationAnimationFactory*(image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory, resizeCanvasForRotation: bool): AllBinaryPlatformImageRotationAnimationFactory =
    result = jnewNamed(AllBinaryPlatformImageRotationAnimationFactory(), "org.allbinary.animation.image.AllBinaryPlatformImageRotationAnimationFactory")
    initAllBinaryPlatformImageRotationAnimationFactory(result, image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation)

when declared(newAllBinaryPlatformImageRotationAnimationFactoryHook6):
    newAllBinaryPlatformImageRotationAnimationFactoryHook6 = proc (image: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, angleIncrement: int16, animationBehaviorFactory: AnimationBehaviorFactory, resizeCanvasForRotation: bool): AllBinaryAndroidImageRotationAnimationFactory = newAllBinaryPlatformImageRotationAnimationFactory(image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation)

