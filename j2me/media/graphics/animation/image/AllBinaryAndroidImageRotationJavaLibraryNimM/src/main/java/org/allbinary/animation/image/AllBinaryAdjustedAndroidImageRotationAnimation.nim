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
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/animation/AnimationBehavior as AnimationBehaviorModule
export AnimationBehaviorModule
import org/allbinary/math/AngleInfo as AngleInfoModule
export AngleInfoModule
import org/allbinary/animation/image/AllBinaryFlickerAndroidImageRotationAnimation as AllBinaryFlickerAndroidImageRotationAnimationModule
export AllBinaryFlickerAndroidImageRotationAnimationModule

type
    AllBinaryAdjustedAndroidImageRotationAnimation* = ref object of AllBinaryFlickerAndroidImageRotationAnimation
        dx*: int32
        dy*: int32

proc newAllBinaryAdjustedAndroidImageRotationAnimation*(originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, dx: int32, dy: int32, animationBehavior: AnimationBehavior): AllBinaryAdjustedAndroidImageRotationAnimation
proc initAllBinaryAdjustedAndroidImageRotationAnimation*(this: AllBinaryAdjustedAndroidImageRotationAnimation, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, dx: int32, dy: int32, animationBehavior: AnimationBehavior)
method init*(this: AllBinaryAdjustedAndroidImageRotationAnimation, dx: int32, dy: int32) {.base.}
method setDx*(this: AllBinaryAdjustedAndroidImageRotationAnimation, dx: int32)
method getDx*(this: AllBinaryAdjustedAndroidImageRotationAnimation): int32 {.discardable.}
method setDy*(this: AllBinaryAdjustedAndroidImageRotationAnimation, dy: int32)
method getDy*(this: AllBinaryAdjustedAndroidImageRotationAnimation): int32 {.discardable.}
method paintXY*(this: AllBinaryAdjustedAndroidImageRotationAnimation, graphics: Graphics, x: int32, y: int32)



# Java field initializers run after the base initializer
proc initFieldsAllBinaryAdjustedAndroidImageRotationAnimation(this: AllBinaryAdjustedAndroidImageRotationAnimation) =
    this.dx = 0
    this.dy = 0
    discard

proc initAllBinaryAdjustedAndroidImageRotationAnimation*(this: AllBinaryAdjustedAndroidImageRotationAnimation, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, dx: int32, dy: int32, animationBehavior: AnimationBehavior) =
        initAllBinaryFlickerAndroidImageRotationAnimation(this, originalImage, image, angleInfo, totalAngle, animationBehavior)
        this.initFieldsAllBinaryAdjustedAndroidImageRotationAnimation()
        this.init(dx, dy)

proc newAllBinaryAdjustedAndroidImageRotationAnimation*(originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, dx: int32, dy: int32, animationBehavior: AnimationBehavior): AllBinaryAdjustedAndroidImageRotationAnimation =
    result = jnewNamed(AllBinaryAdjustedAndroidImageRotationAnimation(), "org.allbinary.animation.image.AllBinaryAdjustedAndroidImageRotationAnimation")
    initAllBinaryAdjustedAndroidImageRotationAnimation(result, originalImage, image, angleInfo, totalAngle, dx, dy, animationBehavior)

method init*(this: AllBinaryAdjustedAndroidImageRotationAnimation, dx: int32, dy: int32) {.base.} =
        this.dx = dx
        this.dy = dy

method setDx*(this: AllBinaryAdjustedAndroidImageRotationAnimation, dx: int32) =
        this.dx = dx

method getDx*(this: AllBinaryAdjustedAndroidImageRotationAnimation): int32 {.discardable.} =
        return this.dx

method setDy*(this: AllBinaryAdjustedAndroidImageRotationAnimation, dy: int32) =
        this.dy = dy

method getDy*(this: AllBinaryAdjustedAndroidImageRotationAnimation): int32 {.discardable.} =
        return this.dy

method paintXY*(this: AllBinaryAdjustedAndroidImageRotationAnimation, graphics: Graphics, x: int32, y: int32) =
        jSuperStatement(procCall(AllBinaryFlickerAndroidImageRotationAnimation(this).paintXY(graphics, x +% this.dx, y +% this.dy)))

when declared(newAllBinaryAdjustedAndroidImageRotationAnimationHook7):
    newAllBinaryAdjustedAndroidImageRotationAnimationHook7 = proc (originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, dx: int32, dy: int32, animationBehavior: AnimationBehavior): AllBinaryFlickerAndroidImageRotationAnimation = newAllBinaryAdjustedAndroidImageRotationAnimation(originalImage, image, angleInfo, totalAngle, dx, dy, animationBehavior)

