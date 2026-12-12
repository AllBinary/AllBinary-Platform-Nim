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
import android/graphics/Matrix as MatrixModule
export MatrixModule
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/animation/AnimationBehavior as AnimationBehaviorModule
export AnimationBehaviorModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/math/AngleInfo as AngleInfoModule
export AngleInfoModule
import org/allbinary/media/image/AndroidImageUtil as AndroidImageUtilModule
export AndroidImageUtilModule
import org/allbinary/media/image/ImageModifierUtil as ImageModifierUtilModule
export ImageModifierUtilModule
import org/allbinary/animation/image/ImageBaseRotationAnimation as ImageBaseRotationAnimationModule
export ImageBaseRotationAnimationModule

type
    AllBinaryFlickerAndroidImageRotationAnimation* = ref object of ImageBaseRotationAnimation
        imageModifierUtil*: ImageModifierUtil
        androidImageUtil*: AndroidImageUtil
        matrix*: Matrix
        halfWidth*: int32
        halfHeight*: int32
        increment*: int16
        originalImage*: JQ_javax_microedition_lcdui_ImageModule.Image

proc newAllBinaryFlickerAndroidImageRotationAnimation*(originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, animationBehavior: AnimationBehavior): AllBinaryFlickerAndroidImageRotationAnimation
proc initAllBinaryFlickerAndroidImageRotationAnimation*(this: AllBinaryFlickerAndroidImageRotationAnimation, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, animationBehavior: AnimationBehavior)
method setBasicColorP*(this: AllBinaryFlickerAndroidImageRotationAnimation, basicColor: BasicColor)
method changeBasicColor*(this: AllBinaryFlickerAndroidImageRotationAnimation, basicColor: BasicColor)
method setAlpha*(this: AllBinaryFlickerAndroidImageRotationAnimation, alpha: int32)
method nextRotation*(this: AllBinaryFlickerAndroidImageRotationAnimation)
method previousRotation*(this: AllBinaryFlickerAndroidImageRotationAnimation)
method updateImage*(this: AllBinaryFlickerAndroidImageRotationAnimation) {.base.}
method setFrame*(this: AllBinaryFlickerAndroidImageRotationAnimation, index: int32)



# Java field initializers run after the base initializer
proc initFieldsAllBinaryFlickerAndroidImageRotationAnimation(this: AllBinaryFlickerAndroidImageRotationAnimation) =
    this.imageModifierUtil = ImageModifierUtil.getInstanceOrCreate()
    this.androidImageUtil = AndroidImageUtil.getInstance()
    this.matrix = newMatrix()
    
    
    
    
    discard

proc initAllBinaryFlickerAndroidImageRotationAnimation*(this: AllBinaryFlickerAndroidImageRotationAnimation, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, animationBehavior: AnimationBehavior) =
        initImageBaseRotationAnimation(this, image, angleInfo, totalAngle, animationBehavior)
        this.initFieldsAllBinaryFlickerAndroidImageRotationAnimation()
        this.originalImage = originalImage
        this.halfWidth = (ashr(image.getWidth(), 1))
        this.halfHeight = (ashr(image.getHeight(), 1))
        this.increment = (this.angleInfo.getAngleIncrementInfo().getAngleIncrement())

proc newAllBinaryFlickerAndroidImageRotationAnimation*(originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, animationBehavior: AnimationBehavior): AllBinaryFlickerAndroidImageRotationAnimation =
    result = jnewNamed(AllBinaryFlickerAndroidImageRotationAnimation(), "org.allbinary.animation.image.AllBinaryFlickerAndroidImageRotationAnimation")
    initAllBinaryFlickerAndroidImageRotationAnimation(result, originalImage, image, angleInfo, totalAngle, animationBehavior)

method setBasicColorP*(this: AllBinaryFlickerAndroidImageRotationAnimation, basicColor: BasicColor) =
        var changed: bool = false
        if (jIsNil(this.getBasicColorP())) or this.getBasicColorP().intValue() != basicColor.intValue():
            this.imageModifierUtil.setColor(this.originalImage, this.getImage(), 0, basicColor)
            changed = true
        jSuperStatement(procCall(ImageBaseRotationAnimation(this).setBasicColorP(basicColor)))
        if changed:
            this.matrix.setRotate(0.0'f32, float32(this.halfWidth), float32(this.halfHeight))
            this.updateImage()

method changeBasicColor*(this: AllBinaryFlickerAndroidImageRotationAnimation, basicColor: BasicColor) =
        this.setBasicColorP(basicColor)

method setAlpha*(this: AllBinaryFlickerAndroidImageRotationAnimation, alpha: int32) =
        var changed: bool = false
        if this.alphaP != alpha:
            changed = true
        jSuperStatement(procCall(ImageBaseRotationAnimation(this).setAlpha(alpha)))
        this.imageModifierUtil.setAlpha(this.originalImage, this.getImage(), 0, this.alphaP)
        if changed:
            this.matrix.setRotate(0.0'f32, float32(this.halfWidth), float32(this.halfHeight))
            this.updateImage()

method nextRotation*(this: AllBinaryFlickerAndroidImageRotationAnimation) =
        jSuperStatement(procCall(ImageBaseRotationAnimation(this).nextRotation()))
        this.matrix.setRotate(float32(this.increment), float32(this.halfWidth), float32(this.halfHeight))
        this.updateImage()

method previousRotation*(this: AllBinaryFlickerAndroidImageRotationAnimation) =
        jSuperStatement(procCall(ImageBaseRotationAnimation(this).previousRotation()))
        this.matrix.setRotate(float32(-this.increment), float32(this.halfWidth), float32(this.halfHeight))
        this.updateImage()

method updateImage*(this: AllBinaryFlickerAndroidImageRotationAnimation) {.base.} =
        this.androidImageUtil.rotate(this.getImage(), this.originalImage, this.matrix, this.imageModifierUtil.paint)

method setFrame*(this: AllBinaryFlickerAndroidImageRotationAnimation, index: int32) =
        let currentFrame: int32 = this.circularIndexUtil.getIndex()
        this.circularIndexUtil.setIndex(index)
        let newFrame: int32 = this.circularIndexUtil.getIndex()
        this.angleInfo.adjustAngle(newFrame)
        this.matrix.setRotate(float32((newFrame -% currentFrame)) * float32(float32(this.increment)), float32(this.halfWidth), float32(this.halfHeight))
        this.updateImage()

when declared(newAllBinaryFlickerAndroidImageRotationAnimationHook5):
    newAllBinaryFlickerAndroidImageRotationAnimationHook5 = proc (originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, animationBehavior: AnimationBehavior): ImageBaseRotationAnimation = newAllBinaryFlickerAndroidImageRotationAnimation(originalImage, image, angleInfo, totalAngle, animationBehavior)

