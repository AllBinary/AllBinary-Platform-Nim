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
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/media/image/ImageModifierUtil as ImageModifierUtilModule
export ImageModifierUtilModule
import org/allbinary/media/image/ImageRotationUtil as ImageRotationUtilModule
export ImageRotationUtilModule
import playn/core/Canvas as CanvasModule
export CanvasModule
import org/allbinary/animation/image/ImageBaseRotationAnimation as ImageBaseRotationAnimationModule
export ImageBaseRotationAnimationModule
import org/allbinary/animation/image/AlphaBaseProcessor as AlphaBaseProcessorModule
export AlphaBaseProcessorModule

type
    AllBinaryHTMLImageRotationAnimation* = ref object of ImageBaseRotationAnimation
        imageRotationUtil*: ImageRotationUtil
        imageModifierUtil*: ImageModifierUtil
        originalImage*: JQ_javax_microedition_lcdui_ImageModule.Image
        twoImages*: JArray[JQ_javax_microedition_lcdui_ImageModule.Image]
        canvasSurfaceArray*: JArray[Canvas]
        imageToShow*: JQ_javax_microedition_lcdui_ImageModule.Image
        bufferedImageIndex*: int32
        alphaProcessor*: AlphaBaseProcessor

proc newAllBinaryHTMLImageRotationAnimation*(originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, animationBehavior: AnimationBehavior): AllBinaryHTMLImageRotationAnimation
proc initAllBinaryHTMLImageRotationAnimation*(this: AllBinaryHTMLImageRotationAnimation, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, animationBehavior: AnimationBehavior)
method getCanvasSurface*(this: AllBinaryHTMLImageRotationAnimation, image: JQ_javax_microedition_lcdui_ImageModule.Image): Canvas {.base, discardable.}
method setBasicColorP*(this: AllBinaryHTMLImageRotationAnimation, basicColor: BasicColor)
method setAlpha*(this: AllBinaryHTMLImageRotationAnimation, alpha: int32)
method nextRotation*(this: AllBinaryHTMLImageRotationAnimation)
method previousRotation*(this: AllBinaryHTMLImageRotationAnimation)
method updateImage*(this: AllBinaryHTMLImageRotationAnimation) {.base.}
method setFrame*(this: AllBinaryHTMLImageRotationAnimation, index: int32)
method swap*(this: AllBinaryHTMLImageRotationAnimation) {.base.}
method paintXY*(this: AllBinaryHTMLImageRotationAnimation, graphics: Graphics, x: int32, y: int32)

import org/allbinary/media/image/ImageCopyUtil as ImageCopyUtilModule
export ImageCopyUtilModule
import org/microemu/device/playn/PlaynMutableImage as PlaynMutableImageModule
export PlaynMutableImageModule
import playn/core/ImageImpl as ImageImplModule
export ImageImplModule
import playn/core/PlayN as PlayNModule
export PlayNModule
import playn/html/HtmlGraphics as HtmlGraphicsModule
export HtmlGraphicsModule
import playn/html/HtmlImage as HtmlImageModule
export HtmlImageModule
import org/allbinary/animation/image/AlphaProcessor as AlphaProcessorModule
export AlphaProcessorModule


# Java field initializers run after the base initializer
proc initFieldsAllBinaryHTMLImageRotationAnimation(this: AllBinaryHTMLImageRotationAnimation) =
    this.imageRotationUtil = ImageRotationUtil.getInstance()
    this.imageModifierUtil = ImageModifierUtil.getInstanceOrCreate()
    
    this.twoImages = newJArray[JQ_javax_microedition_lcdui_ImageModule.Image](2, default(JQ_javax_microedition_lcdui_ImageModule.Image))
    this.canvasSurfaceArray = newJArray[Canvas](2, default(Canvas))
    
    this.bufferedImageIndex = 0
    this.alphaProcessor = AlphaBaseProcessor.getInstance()
    discard

proc initAllBinaryHTMLImageRotationAnimation*(this: AllBinaryHTMLImageRotationAnimation, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, animationBehavior: AnimationBehavior) =
        initImageBaseRotationAnimation(this, image, angleInfo, totalAngle, animationBehavior)
        this.initFieldsAllBinaryHTMLImageRotationAnimation()
        this.originalImage = originalImage
        this.imageToShow = image
        this.twoImages[0] = image
        this.twoImages[1] = ImageCopyUtil.getInstance().createImage(image)
        this.canvasSurfaceArray[0] = this.getCanvasSurface(this.twoImages[0])
        this.canvasSurfaceArray[1] = this.getCanvasSurface(this.twoImages[1])

proc newAllBinaryHTMLImageRotationAnimation*(originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, animationBehavior: AnimationBehavior): AllBinaryHTMLImageRotationAnimation =
    result = jnewNamed(AllBinaryHTMLImageRotationAnimation(), "org.allbinary.animation.image.AllBinaryHTMLImageRotationAnimation")
    initAllBinaryHTMLImageRotationAnimation(result, originalImage, image, angleInfo, totalAngle, animationBehavior)

method getCanvasSurface*(this: AllBinaryHTMLImageRotationAnimation, image: JQ_javax_microedition_lcdui_ImageModule.Image): Canvas {.base, discardable.} =
        let htmlImage: PlaynMutableImage = PlaynMutableImage(JObject(image))
        let canvasImage: ImageImpl = ImageImpl(JObject(htmlImage.getImage()))
        let playN: PlayN = PlayN.getInstance()
        let htmlGraphics: HtmlGraphics = HtmlGraphics(JObject(playN.graphics()))
        let canvas: Canvas = htmlGraphics.get(HtmlImage(JObject(canvasImage)))
        canvas.translate(this.originalImage.getWidth() div 2, this.originalImage.getHeight() div 2)
        return canvas

method setBasicColorP*(this: AllBinaryHTMLImageRotationAnimation, basicColor: BasicColor) =
        var changed: bool = false
        if (jIsNil(this.getBasicColorP())) or this.getBasicColorP().intValue() != basicColor.intValue():
            changed = true
        jSuperStatement(procCall(ImageBaseRotationAnimation(this).setBasicColorP(basicColor)))
        if changed:
            this.updateImage()

method setAlpha*(this: AllBinaryHTMLImageRotationAnimation, alpha: int32) =
        var changed: bool = false
        if this.alphaP != alpha:
            changed = true
        jSuperStatement(procCall(ImageBaseRotationAnimation(this).setAlpha(alpha)))
        if changed:
            this.alphaProcessor = AlphaProcessor.getInstance()
            this.updateImage()

method nextRotation*(this: AllBinaryHTMLImageRotationAnimation) =
        jSuperStatement(procCall(ImageBaseRotationAnimation(this).nextRotation()))
        this.updateImage()

method previousRotation*(this: AllBinaryHTMLImageRotationAnimation) =
        jSuperStatement(procCall(ImageBaseRotationAnimation(this).previousRotation()))
        this.updateImage()

method updateImage*(this: AllBinaryHTMLImageRotationAnimation) {.base.} =
        let canvasSurface: Canvas = this.canvasSurfaceArray[this.bufferedImageIndex]
        canvasSurface.save()
        this.imageRotationUtil.rotateImageCanvasSurfaceClear(this.originalImage, this.twoImages[this.bufferedImageIndex], canvasSurface, int32(this.angleInfo.getAngle()) +% 90)
        this.alphaProcessor.setAlpha(this.imageModifierUtil, this.originalImage, this.twoImages[this.bufferedImageIndex], this.alphaP)
        this.imageRotationUtil.drawImage(this.originalImage, this.imageToShow, canvasSurface)
        canvasSurface.restore()
        this.swap()

method setFrame*(this: AllBinaryHTMLImageRotationAnimation, index: int32) =
        jSuperStatement(procCall(ImageBaseRotationAnimation(this).setFrame(index)))
        this.updateImage()

method swap*(this: AllBinaryHTMLImageRotationAnimation) {.base.} =
        this.imageToShow = this.twoImages[this.bufferedImageIndex]
        if this.bufferedImageIndex == 0:
            this.bufferedImageIndex = 1
            discard
        else:
            this.bufferedImageIndex = 0

method paintXY*(this: AllBinaryHTMLImageRotationAnimation, graphics: Graphics, x: int32, y: int32) =
        graphics.drawImage(this.imageToShow, x, y, this.anchor)

when declared(newAllBinaryHTMLImageRotationAnimationHook5):
    newAllBinaryHTMLImageRotationAnimationHook5 = proc (originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, angleInfo: AngleInfo, totalAngle: int16, animationBehavior: AnimationBehavior): ImageBaseRotationAnimation = newAllBinaryHTMLImageRotationAnimation(originalImage, image, angleInfo, totalAngle, animationBehavior)

