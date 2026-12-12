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
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/math/AngleInfo as AngleInfoModule
export AngleInfoModule
import org/allbinary/media/image/ImageModifierUtil as ImageModifierUtilModule
export ImageModifierUtilModule
import org/allbinary/media/image/ImageRotationUtil as ImageRotationUtilModule
export ImageRotationUtilModule
import org/allbinary/animation/image/ImageBaseRotationAnimation as ImageBaseRotationAnimationModule
export ImageBaseRotationAnimationModule
import org/allbinary/animation/image/ModifierBaseProcessor as ModifierBaseProcessorModule
export ModifierBaseProcessorModule
import org/allbinary/animation/image/ScaleBaseProcessor as ScaleBaseProcessorModule
export ScaleBaseProcessorModule

type
    AllBinaryJ2SEImageRotationAnimation* = ref object of ImageBaseRotationAnimation
        imageRotationUtil*: ImageRotationUtil
        imageModifierUtil*: ImageModifierUtil
        realOriginalImage*: JQ_javax_microedition_lcdui_ImageModule.Image
        originalImageArray*: JArray[JQ_javax_microedition_lcdui_ImageModule.Image]
        twoImages*: JArray[JQ_javax_microedition_lcdui_ImageModule.Image]
        imageToShow*: JQ_javax_microedition_lcdui_ImageModule.Image
        bufferedImageIndex*: int32
        lastScaleX*: float32
        lastScaleY*: float32
        scaleX*: float32
        scaleY*: float32
        maxScaleX*: float32
        maxScaleY*: float32
        alphaProcessor*: ModifierBaseProcessor
        setColorProcessor*: ModifierBaseProcessor
        changeColorProcessor*: ModifierBaseProcessor
        scaleProcessor*: ScaleBaseProcessor

proc newAllBinaryJ2SEImageRotationAnimation*(originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, animationBehavior: AnimationBehavior): AllBinaryJ2SEImageRotationAnimation
proc initAllBinaryJ2SEImageRotationAnimation*(this: AllBinaryJ2SEImageRotationAnimation, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, animationBehavior: AnimationBehavior)
method setBasicColorP*(this: AllBinaryJ2SEImageRotationAnimation, basicColor: BasicColor)
method changeBasicColor*(this: AllBinaryJ2SEImageRotationAnimation, basicColor: BasicColor)
method setAlpha*(this: AllBinaryJ2SEImageRotationAnimation, alpha: int32)
method setScale*(this: AllBinaryJ2SEImageRotationAnimation, scaleX: float32, scaleY: float32)
method setMaxScale*(this: AllBinaryJ2SEImageRotationAnimation, maxScaleX: float32, maxScaleY: float32)
method nextRotation*(this: AllBinaryJ2SEImageRotationAnimation)
method previousRotation*(this: AllBinaryJ2SEImageRotationAnimation)
method updateImage*(this: AllBinaryJ2SEImageRotationAnimation) {.base.}
method setFrame*(this: AllBinaryJ2SEImageRotationAnimation, index: int32)
method swap*(this: AllBinaryJ2SEImageRotationAnimation) {.base.}
method paintXY*(this: AllBinaryJ2SEImageRotationAnimation, graphics: Graphics, x: int32, y: int32)
method close*(this: AllBinaryJ2SEImageRotationAnimation)
method finalize*(this: AllBinaryJ2SEImageRotationAnimation)

import javax/microedition/lcdui/NullImage as NullImageModule
export NullImageModule
import org/allbinary/DisposalUtil as DisposalUtilModule
export DisposalUtilModule
import org/allbinary/media/image/ImageCopyUtil as ImageCopyUtilModule
export ImageCopyUtilModule
import org/allbinary/animation/image/ScaleProcessor as ScaleProcessorModule
export ScaleProcessorModule
import org/allbinary/animation/image/SetColorProcessor as SetColorProcessorModule
export SetColorProcessorModule
import org/allbinary/animation/image/ChangeColorProcessor as ChangeColorProcessorModule
export ChangeColorProcessorModule
import org/allbinary/animation/image/AlphaProcessor as AlphaProcessorModule
export AlphaProcessorModule


# Java field initializers run after the base initializer
proc initFieldsAllBinaryJ2SEImageRotationAnimation(this: AllBinaryJ2SEImageRotationAnimation) =
    this.imageRotationUtil = ImageRotationUtil.getInstance()
    this.imageModifierUtil = ImageModifierUtil.getInstanceOrCreate()
    
    this.originalImageArray = newJArray[JQ_javax_microedition_lcdui_ImageModule.Image](1, default(JQ_javax_microedition_lcdui_ImageModule.Image))
    this.twoImages = newJArray[JQ_javax_microedition_lcdui_ImageModule.Image](2, default(JQ_javax_microedition_lcdui_ImageModule.Image))
    
    this.bufferedImageIndex = 0
    this.lastScaleX = 1.0'f32
    this.lastScaleY = 1.0'f32
    this.scaleX = 1.0'f32
    this.scaleY = 1.0'f32
    this.maxScaleX = 0.0'f32
    this.maxScaleY = 0.0'f32
    this.alphaProcessor = ModifierBaseProcessor.getInstance()
    this.setColorProcessor = ModifierBaseProcessor.getInstance()
    this.changeColorProcessor = ModifierBaseProcessor.getInstance()
    this.scaleProcessor = ScaleProcessor.getInstance()
    discard

proc initAllBinaryJ2SEImageRotationAnimation*(this: AllBinaryJ2SEImageRotationAnimation, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, animationBehavior: AnimationBehavior) =
        initImageBaseRotationAnimation(this, image, angleInfo, totalAngle, animationBehavior)
        this.initFieldsAllBinaryJ2SEImageRotationAnimation()
        this.realOriginalImage = originalImage
        this.originalImageArray[0] = originalImage
        this.imageToShow = image
        this.twoImages[0] = image
        this.twoImages[1] = ImageCopyUtil.getInstance().createImageForRotation(image)

proc newAllBinaryJ2SEImageRotationAnimation*(originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, animationBehavior: AnimationBehavior): AllBinaryJ2SEImageRotationAnimation =
    result = jnewNamed(AllBinaryJ2SEImageRotationAnimation(), "org.allbinary.animation.image.AllBinaryJ2SEImageRotationAnimation")
    initAllBinaryJ2SEImageRotationAnimation(result, originalImage, image, angleInfo, totalAngle, animationBehavior)

method setBasicColorP*(this: AllBinaryJ2SEImageRotationAnimation, basicColor: BasicColor) =
        var changed: bool = false
        if (jIsNil(this.getBasicColorP())) or this.getBasicColorP().intValue() != basicColor.intValue():
            changed = true
        jSuperStatement(procCall(ImageBaseRotationAnimation(this).setBasicColorP(basicColor)))
        if changed:
            this.setColorProcessor = SetColorProcessor.getInstance()
            this.updateImage()

method changeBasicColor*(this: AllBinaryJ2SEImageRotationAnimation, basicColor: BasicColor) =
        var changed: bool = false
        if (jIsNil(this.getChangeBasicColor())) or this.getChangeBasicColor().intValue() != basicColor.intValue():
            changed = true
        jSuperStatement(procCall(ImageBaseRotationAnimation(this).changeBasicColor(basicColor)))
        if changed:
            this.changeColorProcessor = ChangeColorProcessor.getInstance()
            this.updateImage()

method setAlpha*(this: AllBinaryJ2SEImageRotationAnimation, alpha: int32) =
        var changed: bool = false
        if this.alphaP != alpha:
            changed = true
        jSuperStatement(procCall(ImageBaseRotationAnimation(this).setAlpha(alpha)))
        if changed:
            this.alphaProcessor = AlphaProcessor.getInstance()
            this.updateImage()

method setScale*(this: AllBinaryJ2SEImageRotationAnimation, scaleX: float32, scaleY: float32) =
        this.scaleX = scaleX
        this.scaleY = scaleY
        if this.scaleX != this.lastScaleX or this.scaleY != this.lastScaleY:
            this.scaleProcessor.update(this.realOriginalImage, this.originalImageArray, this.twoImages, this.bufferedImageIndex, this.scaleX, this.scaleY, this.maxScaleX, this.maxScaleY)
            this.updateImage()
        this.lastScaleX = this.scaleX
        this.lastScaleY = this.scaleY

method setMaxScale*(this: AllBinaryJ2SEImageRotationAnimation, maxScaleX: float32, maxScaleY: float32) =
        this.maxScaleX = maxScaleX
        this.maxScaleY = maxScaleY
        this.scaleProcessor.update(this.realOriginalImage, this.originalImageArray, this.twoImages, this.bufferedImageIndex, this.scaleX, this.scaleY, this.maxScaleX, this.maxScaleY)
        this.updateImage()

method nextRotation*(this: AllBinaryJ2SEImageRotationAnimation) =
        jSuperStatement(procCall(ImageBaseRotationAnimation(this).nextRotation()))
        this.updateImage()

method previousRotation*(this: AllBinaryJ2SEImageRotationAnimation) =
        jSuperStatement(procCall(ImageBaseRotationAnimation(this).previousRotation()))
        this.updateImage()

method updateImage*(this: AllBinaryJ2SEImageRotationAnimation) {.base.} =
        this.imageRotationUtil.rotateImage(this.originalImageArray[0], this.twoImages[this.bufferedImageIndex], int32(this.angleInfo.getAngle()) +% 90)
        this.alphaProcessor.updateAlpha(this.imageModifierUtil, NullImage.NULL_IMAGEStatic, this.twoImages[this.bufferedImageIndex], 0, this.alphaP)
        this.setColorProcessor.updateColor(this.imageModifierUtil, NullImage.NULL_IMAGEStatic, this.twoImages[this.bufferedImageIndex], 0, this.basicColor)
        this.changeColorProcessor.updateColor(this.imageModifierUtil, NullImage.NULL_IMAGEStatic, this.twoImages[this.bufferedImageIndex], 0, this.changeBasicColorP)
        this.swap()

method setFrame*(this: AllBinaryJ2SEImageRotationAnimation, index: int32) =
        jSuperStatement(procCall(ImageBaseRotationAnimation(this).setFrame(index)))
        this.updateImage()

method swap*(this: AllBinaryJ2SEImageRotationAnimation) {.base.} =
        this.imageToShow = this.twoImages[this.bufferedImageIndex]
        if this.bufferedImageIndex == 0:
            this.bufferedImageIndex = 1
            discard
        else:
            this.bufferedImageIndex = 0

method paintXY*(this: AllBinaryJ2SEImageRotationAnimation, graphics: Graphics, x: int32, y: int32) =
        graphics.drawImage(this.imageToShow, x, y, this.anchor)

method close*(this: AllBinaryJ2SEImageRotationAnimation) =
        jSuperStatement(procCall(ImageBaseRotationAnimation(this).close()))
        let disposalUtil: DisposalUtil = DisposalUtil.getInstance()
        let size2: int32 = this.twoImages.length
        block:
            var index: int32 = 0
            while index < size2:
                defer: index = index +% 1
                disposalUtil.disposeImage(this.twoImages[index])
        let size: int32 = this.originalImageArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                disposalUtil.disposeImage(this.originalImageArray[index])
        disposalUtil.disposeImage(this.realOriginalImage)
        disposalUtil.disposeImage(this.imageToShow)

method finalize*(this: AllBinaryJ2SEImageRotationAnimation) =
        jSuperStatement(procCall(ImageBaseRotationAnimation(this).finalize()))
        let disposalUtil: DisposalUtil = DisposalUtil.getInstance()
        let size2: int32 = this.twoImages.length
        block:
            var index: int32 = 0
            while index < size2:
                defer: index = index +% 1
                disposalUtil.disposeImage(this.twoImages[index])
        let size: int32 = this.originalImageArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                disposalUtil.disposeImage(this.originalImageArray[index])
        disposalUtil.disposeImage(this.realOriginalImage)
        disposalUtil.disposeImage(this.imageToShow)

when declared(newAllBinaryJ2SEImageRotationAnimationHook5):
    newAllBinaryJ2SEImageRotationAnimationHook5 = proc (originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, animationBehavior: AnimationBehavior): ImageBaseRotationAnimation = newAllBinaryJ2SEImageRotationAnimation(originalImage, image, angleInfo, totalAngle, animationBehavior)

