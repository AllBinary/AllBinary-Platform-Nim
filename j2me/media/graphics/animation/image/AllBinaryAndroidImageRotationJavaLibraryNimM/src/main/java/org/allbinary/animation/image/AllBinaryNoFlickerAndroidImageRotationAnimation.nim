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
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/math/AngleInfo as AngleInfoModule
export AngleInfoModule
import org/allbinary/animation/AnimationBehavior as AnimationBehaviorModule
export AnimationBehaviorModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/media/image/AndroidImageUtil as AndroidImageUtilModule
export AndroidImageUtilModule
import org/allbinary/media/image/ImageModifierUtil as ImageModifierUtilModule
export ImageModifierUtilModule
import org/allbinary/animation/image/ImageBaseRotationAnimation as ImageBaseRotationAnimationModule
export ImageBaseRotationAnimationModule

type
    AllBinaryNoFlickerAndroidImageRotationAnimation* = ref object of ImageBaseRotationAnimation
        imageModifierUtil*: ImageModifierUtil
        androidImageUtil*: AndroidImageUtil
        matrix*: Matrix
        halfWidth*: int32
        halfHeight*: int32
        increment*: int16
        originalImage*: JQ_javax_microedition_lcdui_ImageModule.Image
        twoImages*: JArray[JQ_javax_microedition_lcdui_ImageModule.Image]
        imageToShow*: JQ_javax_microedition_lcdui_ImageModule.Image
        bufferedImageIndex*: int32

proc newAllBinaryNoFlickerAndroidImageRotationAnimation*(originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, animationBehavior: AnimationBehavior): AllBinaryNoFlickerAndroidImageRotationAnimation
proc initAllBinaryNoFlickerAndroidImageRotationAnimation*(this: AllBinaryNoFlickerAndroidImageRotationAnimation, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, animationBehavior: AnimationBehavior)
method setBasicColorP*(this: AllBinaryNoFlickerAndroidImageRotationAnimation, basicColor: BasicColor)
method changeBasicColor*(this: AllBinaryNoFlickerAndroidImageRotationAnimation, basicColor: BasicColor)
method setAlpha*(this: AllBinaryNoFlickerAndroidImageRotationAnimation, alpha: int32)
method nextRotation*(this: AllBinaryNoFlickerAndroidImageRotationAnimation)
method previousRotation*(this: AllBinaryNoFlickerAndroidImageRotationAnimation)
method updateImage*(this: AllBinaryNoFlickerAndroidImageRotationAnimation) {.base.}
method setFrame*(this: AllBinaryNoFlickerAndroidImageRotationAnimation, index: int32)
method swap*(this: AllBinaryNoFlickerAndroidImageRotationAnimation) {.base.}
method paintXY*(this: AllBinaryNoFlickerAndroidImageRotationAnimation, graphics: Graphics, x: int32, y: int32)

import org/allbinary/media/image/ImageCopyUtil as ImageCopyUtilModule
export ImageCopyUtilModule


# Java field initializers run after the base initializer
proc initFieldsAllBinaryNoFlickerAndroidImageRotationAnimation(this: AllBinaryNoFlickerAndroidImageRotationAnimation) =
    this.imageModifierUtil = ImageModifierUtil.getInstanceOrCreate()
    this.androidImageUtil = AndroidImageUtil.getInstance()
    this.matrix = newMatrix()
    
    
    
    
    this.twoImages = newJArray[JQ_javax_microedition_lcdui_ImageModule.Image](2, default(JQ_javax_microedition_lcdui_ImageModule.Image))
    
    this.bufferedImageIndex = 0
    discard

proc initAllBinaryNoFlickerAndroidImageRotationAnimation*(this: AllBinaryNoFlickerAndroidImageRotationAnimation, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, animationBehavior: AnimationBehavior) =
        initImageBaseRotationAnimation(this, image, angleInfo, totalAngle, animationBehavior)
        this.initFieldsAllBinaryNoFlickerAndroidImageRotationAnimation()
        this.originalImage = originalImage
        this.halfWidth = (ashr(image.getWidth(), 1))
        this.halfHeight = (ashr(image.getHeight(), 1))
        this.increment = (this.angleInfo.getAngleIncrementInfo().getAngleIncrement())
        this.imageToShow = image
        this.twoImages[0] = image
        this.twoImages[1] = ImageCopyUtil.getInstance().createImage(image)

proc newAllBinaryNoFlickerAndroidImageRotationAnimation*(originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, animationBehavior: AnimationBehavior): AllBinaryNoFlickerAndroidImageRotationAnimation =
    result = jnewNamed(AllBinaryNoFlickerAndroidImageRotationAnimation(), "org.allbinary.animation.image.AllBinaryNoFlickerAndroidImageRotationAnimation")
    initAllBinaryNoFlickerAndroidImageRotationAnimation(result, originalImage, image, angleInfo, totalAngle, animationBehavior)

method setBasicColorP*(this: AllBinaryNoFlickerAndroidImageRotationAnimation, basicColor: BasicColor) =
        var changed: bool = false
        if (jIsNil(this.getBasicColorP())) or this.getBasicColorP().intValue() != basicColor.intValue():
            this.imageModifierUtil.setColor(this.originalImage, this.imageToShow, 0, basicColor)
            changed = true
        jSuperStatement(procCall(ImageBaseRotationAnimation(this).setBasicColorP(basicColor)))
        if changed:
            this.matrix.setRotate(0.0'f32, float32(this.halfWidth), float32(this.halfHeight))
            this.updateImage()

method changeBasicColor*(this: AllBinaryNoFlickerAndroidImageRotationAnimation, basicColor: BasicColor) =
        this.setBasicColorP(basicColor)

method setAlpha*(this: AllBinaryNoFlickerAndroidImageRotationAnimation, alpha: int32) =
        var changed: bool = false
        if this.alphaP != alpha:
            changed = true
        jSuperStatement(procCall(ImageBaseRotationAnimation(this).setAlpha(alpha)))
        this.imageModifierUtil.setAlpha(this.originalImage, this.imageToShow, 0, this.alphaP)
        if changed:
            this.matrix.setRotate(0.0'f32, float32(this.halfWidth), float32(this.halfHeight))
            this.updateImage()

method nextRotation*(this: AllBinaryNoFlickerAndroidImageRotationAnimation) =
        jSuperStatement(procCall(ImageBaseRotationAnimation(this).nextRotation()))
        this.matrix.setRotate(float32(this.increment), float32(this.halfWidth), float32(this.halfHeight))
        this.updateImage()

method previousRotation*(this: AllBinaryNoFlickerAndroidImageRotationAnimation) =
        jSuperStatement(procCall(ImageBaseRotationAnimation(this).previousRotation()))
        this.matrix.setRotate(float32(-this.increment), float32(this.halfWidth), float32(this.halfHeight))
        this.updateImage()

method updateImage*(this: AllBinaryNoFlickerAndroidImageRotationAnimation) {.base.} =
        this.androidImageUtil.rotate(this.twoImages[this.bufferedImageIndex], this.originalImage, this.matrix, this.imageModifierUtil.paint)
        this.swap()

method setFrame*(this: AllBinaryNoFlickerAndroidImageRotationAnimation, index: int32) =
        let currentFrame: int32 = this.circularIndexUtil.getIndex()
        this.circularIndexUtil.setIndex(index)
        let newFrame: int32 = this.circularIndexUtil.getIndex()
        this.angleInfo.adjustAngle(newFrame)
        this.matrix.setRotate(float32((newFrame -% currentFrame)) * float32(float32(this.increment)), float32(this.halfWidth), float32(this.halfHeight))
        this.updateImage()

method swap*(this: AllBinaryNoFlickerAndroidImageRotationAnimation) {.base.} =
        this.imageToShow = this.twoImages[this.bufferedImageIndex]
        if this.bufferedImageIndex == 0:
            this.bufferedImageIndex = 1
            discard
        else:
            this.bufferedImageIndex = 0

method paintXY*(this: AllBinaryNoFlickerAndroidImageRotationAnimation, graphics: Graphics, x: int32, y: int32) =
        graphics.drawImage(this.imageToShow, x, y, this.anchor)

when declared(newAllBinaryNoFlickerAndroidImageRotationAnimationHook5):
    newAllBinaryNoFlickerAndroidImageRotationAnimationHook5 = proc (originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, animationBehavior: AnimationBehavior): ImageBaseRotationAnimation = newAllBinaryNoFlickerAndroidImageRotationAnimation(originalImage, image, angleInfo, totalAngle, animationBehavior)

