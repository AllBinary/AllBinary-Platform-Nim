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
import org/allbinary/animation/image/AllBinaryJ2SEImageRotationAnimation as AllBinaryJ2SEImageRotationAnimationModule
export AllBinaryJ2SEImageRotationAnimationModule

type
    AllBinaryAdjustedJ2SEImageRotationAnimation* = ref object of AllBinaryJ2SEImageRotationAnimation
        dx*: int32
        dy*: int32

proc newAllBinaryAdjustedJ2SEImageRotationAnimation*(originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, dx: int32, dy: int32, animationBehavior: AnimationBehavior): AllBinaryAdjustedJ2SEImageRotationAnimation
proc initAllBinaryAdjustedJ2SEImageRotationAnimation*(this: AllBinaryAdjustedJ2SEImageRotationAnimation, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, dx: int32, dy: int32, animationBehavior: AnimationBehavior)
method init*(this: AllBinaryAdjustedJ2SEImageRotationAnimation, dx: int32, dy: int32) {.base.}
method setDx*(this: AllBinaryAdjustedJ2SEImageRotationAnimation, dx: int32)
method getDx*(this: AllBinaryAdjustedJ2SEImageRotationAnimation): int32 {.discardable.}
method setDy*(this: AllBinaryAdjustedJ2SEImageRotationAnimation, dy: int32)
method getDy*(this: AllBinaryAdjustedJ2SEImageRotationAnimation): int32 {.discardable.}
method paintXY*(this: AllBinaryAdjustedJ2SEImageRotationAnimation, graphics: Graphics, x: int32, y: int32)



# Java field initializers run after the base initializer
proc initFieldsAllBinaryAdjustedJ2SEImageRotationAnimation(this: AllBinaryAdjustedJ2SEImageRotationAnimation) =
    this.dx = 0
    this.dy = 0
    discard

proc initAllBinaryAdjustedJ2SEImageRotationAnimation*(this: AllBinaryAdjustedJ2SEImageRotationAnimation, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, dx: int32, dy: int32, animationBehavior: AnimationBehavior) =
        initAllBinaryJ2SEImageRotationAnimation(this, originalImage, image, angleInfo, totalAngle, animationBehavior)
        this.initFieldsAllBinaryAdjustedJ2SEImageRotationAnimation()
        this.init(dx, dy)

proc newAllBinaryAdjustedJ2SEImageRotationAnimation*(originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, dx: int32, dy: int32, animationBehavior: AnimationBehavior): AllBinaryAdjustedJ2SEImageRotationAnimation =
    result = jnewNamed(AllBinaryAdjustedJ2SEImageRotationAnimation(), "org.allbinary.animation.image.AllBinaryAdjustedJ2SEImageRotationAnimation")
    initAllBinaryAdjustedJ2SEImageRotationAnimation(result, originalImage, image, angleInfo, totalAngle, dx, dy, animationBehavior)

method init*(this: AllBinaryAdjustedJ2SEImageRotationAnimation, dx: int32, dy: int32) {.base.} =
        this.dx = dx
        this.dy = dy

method setDx*(this: AllBinaryAdjustedJ2SEImageRotationAnimation, dx: int32) =
        this.dx = dx

method getDx*(this: AllBinaryAdjustedJ2SEImageRotationAnimation): int32 {.discardable.} =
        return this.dx

method setDy*(this: AllBinaryAdjustedJ2SEImageRotationAnimation, dy: int32) =
        this.dy = dy

method getDy*(this: AllBinaryAdjustedJ2SEImageRotationAnimation): int32 {.discardable.} =
        return this.dy

method paintXY*(this: AllBinaryAdjustedJ2SEImageRotationAnimation, graphics: Graphics, x: int32, y: int32) =
        jSuperStatement(procCall(AllBinaryJ2SEImageRotationAnimation(this).paintXY(graphics, x +% this.dx, y +% this.dy)))

when declared(newAllBinaryAdjustedJ2SEImageRotationAnimationHook7):
    newAllBinaryAdjustedJ2SEImageRotationAnimationHook7 = proc (originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, dx: int32, dy: int32, animationBehavior: AnimationBehavior): AllBinaryJ2SEImageRotationAnimation = newAllBinaryAdjustedJ2SEImageRotationAnimation(originalImage, image, angleInfo, totalAngle, dx, dy, animationBehavior)

