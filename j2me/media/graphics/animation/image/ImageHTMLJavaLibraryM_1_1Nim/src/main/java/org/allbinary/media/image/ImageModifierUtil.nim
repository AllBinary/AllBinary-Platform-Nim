#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.media.image

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Image as ImageModule
export ImageModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/microemu/device/ResourceCallbackStrings as ResourceCallbackStringsModule
export ResourceCallbackStringsModule
import org/allbinary/media/image/ImageModifierUtil_Anon_handleImage_1 as ImageModifierUtil_Anon_handleImage_1Module
export ImageModifierUtil_Anon_handleImage_1Module

type
    ImageModifierUtil* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        resourceCallbackStrings*: ResourceCallbackStrings
        alphaArray*: JArray[bool]

proc newImageModifierUtil*(): ImageModifierUtil
proc getInstanceOrCreate*(t: typedesc[ImageModifierUtil]): ImageModifierUtil {.discardable.}
method setColor*(this: ImageModifierUtil, unusedOriginalImage: Image, image: Image, imageIndex: int32, basicColor: BasicColor) {.base.}
method changeColor*(this: ImageModifierUtil, unusedOriginalImage: Image, image: Image, imageIndex: int32, basicColor: BasicColor) {.base.}
method setAlpha*(this: ImageModifierUtil, originalImage: Image, image: Image, imageIndex: int32, alpha: int32) {.base.}
method setAlphaF*(this: ImageModifierUtil, originalImage: Image, image: Image, imageIndex: int32, alpha: float32) {.base.}
method setAlpha2*(this: ImageModifierUtil, originalImage: Image, image: Image, imageIndex: int32, alpha: float32) {.base.}
method setAlpha3*(this: ImageModifierUtil, image: Image, alpha: float32) {.base.}
method getImageArray*(this: ImageModifierUtil, originalImageArray: JArray[Image]): JArray[Image] {.base, discardable.}
method handleImage*(this: ImageModifierUtil, imageArray: JArray[Image], index: int32, image: Image) {.base.}
method copy*(this: ImageModifierUtil, imageArray: JArray[Image], index: int32, image: Image, image3: Image) {.base.}
method reset*(this: ImageModifierUtil) {.base.}

import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/graphics/Anchor as AnchorModule
export AnchorModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/microemu/device/playn/PlaynImage as PlaynImageModule
export PlaynImageModule
import playn/core/Canvas as CanvasModule
export CanvasModule
import playn/core/CanvasImage as CanvasImageModule
export CanvasImageModule
import playn/core/util/Callback as CallbackModule
export CallbackModule


# Java field initializers run after the base initializer
proc initFieldsImageModifierUtil(this: ImageModifierUtil) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.resourceCallbackStrings = ResourceCallbackStrings.getInstance()
    
    discard

proc initImageModifierUtil*(this: ImageModifierUtil) =
    this.initFieldsImageModifierUtil()

proc newImageModifierUtil*(): ImageModifierUtil =
    result = ImageModifierUtil()
    initImageModifierUtil(result)

proc getInstanceOrCreate*(t: typedesc[ImageModifierUtil]): ImageModifierUtil {.discardable.} =
        return newImageModifierUtil()

method setColor*(this: ImageModifierUtil, unusedOriginalImage: Image, image: Image, imageIndex: int32, basicColor: BasicColor) {.base.} =
        discard

method changeColor*(this: ImageModifierUtil, unusedOriginalImage: Image, image: Image, imageIndex: int32, basicColor: BasicColor) {.base.} =
        discard

method setAlpha*(this: ImageModifierUtil, originalImage: Image, image: Image, imageIndex: int32, alpha: int32) {.base.} =
        let alphaF: float32 = float32(alpha)
        let alphaFloat: float32 = alphaF / float32(255'f32)
        this.setAlphaF(originalImage, image, imageIndex, alphaFloat)

method setAlphaF*(this: ImageModifierUtil, originalImage: Image, image: Image, imageIndex: int32, alpha: float32) {.base.} =
        if this.alphaArray[imageIndex]:
            this.alphaArray[imageIndex] = false
            this.setAlpha2(originalImage, image, imageIndex, alpha)

method setAlpha2*(this: ImageModifierUtil, originalImage: Image, image: Image, imageIndex: int32, alpha: float32) {.base.} =
        let htmlImage: PlaynImage = PlaynImage(JObject(image))
        let canvasImage: CanvasImage = CanvasImage(JObject(htmlImage.getImage()))
        let originalPlaynImage: Image = Image(JObject((PlaynImage(JObject(originalImage))).getImage()))
        let canvas: Canvas = canvasImage.canvas()
        canvas.clear()
        canvas.setAlpha(alpha)
        canvas.drawImage(originalPlaynImage, 0, 0)

method setAlpha3*(this: ImageModifierUtil, image: Image, alpha: float32) {.base.} =
        let alphaF: float32 = alpha
        let alphaFloat: float32 = alphaF / float32(255'f32)
        let htmlImage: PlaynImage = PlaynImage(JObject(image))
        let canvasImage: CanvasImage = CanvasImage(JObject(htmlImage.getImage()))
        let canvas: Canvas = canvasImage.canvas()
        canvas.setAlpha(alphaFloat)

method getImageArray*(this: ImageModifierUtil, originalImageArray: JArray[Image]): JArray[Image] {.base, discardable.} =
        let size: int32 = originalImageArray.length
        this.alphaArray = newJArray[bool](size, default(bool))
        let imageArray: JArray[Image] = newJArray[Image](size, default(Image))
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                imageArray[index] = originalImageArray[index]
                this.handleImage(imageArray, index, originalImageArray[index])
        return imageArray

method handleImage*(this: ImageModifierUtil, imageArray: JArray[Image], index: int32, image: Image) {.base.} =
        let image3: Image = Image(JObject((PlaynImage(JObject(image))).getImage()))
        if (not jIsNil(image3)):
            if image3.isReady() or image3.width() + image3.height() <= 0 or image.getName() == this.resourceCallbackStrings.FROM_DATA:
                this.copy(imageArray, index, image, image3)
                discard
            else:
                let callback: Callback = newImageModifierUtil_Anon_handleImage_1(image, imageArray, index, image3, this)
                image3.addCallback(callback)
        else:
            this.logUtil.putF(this.resourceCallbackStrings.NULL + image.isMutable(), this, this.resourceCallbackStrings.HANDLE_IMAGE)

method copy*(this: ImageModifierUtil, imageArray: JArray[Image], index: int32, image: Image, image3: Image) {.base.} =
        try:
            let image2: Image = Image.createImageWH(image3.width(), image3.height())
            let graphics: Graphics = image2.getGraphics()
            graphics.drawImage(image, 0, 0, Anchor.TOP_LEFT)
            imageArray[index] = image2
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.putF(jstr(this.commonStrings.EXCEPTION_LABEL) & jstr(this.resourceCallbackStrings.DONE), this, this.resourceCallbackStrings.HANDLE_IMAGE)

method reset*(this: ImageModifierUtil) {.base.} =
        let size: int32 = this.alphaArray.length
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                this.alphaArray[index] = true

when defined(jStaticCheck):
    proc jStaticCheckImageModifierUtil() {.used.} =
        discard ImageModifierUtil.getInstanceOrCreate()


