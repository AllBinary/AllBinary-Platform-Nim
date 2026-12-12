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
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/microemu/device/ResourceCallbackStrings as ResourceCallbackStringsModule
export ResourceCallbackStringsModule
import playn/core/CoreImage as CoreImageModule
export CoreImageModule
import playn/html/HTMLPlaynUtil as HTMLPlaynUtilModule
export HTMLPlaynUtilModule
import org/allbinary/media/image/ImageCopyCallback as ImageCopyCallbackModule
export ImageCopyCallbackModule

type
    ImageModifierUtil* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        resourceCallbackStrings*: ResourceCallbackStrings
        playnUtil*: HTMLPlaynUtil
        alphaArray*: JArray[bool]

proc newImageModifierUtil*(): ImageModifierUtil
proc getInstanceOrCreate*(t: typedesc[ImageModifierUtil]): ImageModifierUtil {.discardable.}
method setColor*(this: ImageModifierUtil, unusedOriginalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, basicColor: BasicColor) {.base.}
method changeColor*(this: ImageModifierUtil, unusedOriginalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, basicColor: BasicColor) {.base.}
method setAlpha*(this: ImageModifierUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, alpha: int32) {.base.}
method setAlphaF*(this: ImageModifierUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, alpha: float32) {.base.}
method setAlpha2*(this: ImageModifierUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, alpha: float32) {.base.}
method setAlpha3*(this: ImageModifierUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, alpha: float32) {.base.}
method getImageArray*(this: ImageModifierUtil, originalImageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image]): JArray[JQ_javax_microedition_lcdui_ImageModule.Image] {.base, discardable.}
method handleImage*(this: ImageModifierUtil, imageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], index: int32, image: JQ_javax_microedition_lcdui_ImageModule.Image) {.base.}
method copy*(this: ImageModifierUtil, imageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], index: int32, image: JQ_javax_microedition_lcdui_ImageModule.Image, image3: CoreImage) {.base.}
method reset*(this: ImageModifierUtil) {.base.}

import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule
import org/allbinary/graphics/Anchor as AnchorModule
export AnchorModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/microemu/device/playn/PlaynImage as PlaynImageModule
export PlaynImageModule
import playn/core/Callback as CallbackModule
export CallbackModule
import playn/core/Canvas as CanvasModule
export CanvasModule
import playn/core/ImageImpl as ImageImplModule
export ImageImplModule


# Java field initializers run after the base initializer
proc initFieldsImageModifierUtil(this: ImageModifierUtil) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.resourceCallbackStrings = ResourceCallbackStrings.getInstance()
    this.playnUtil = HTMLPlaynUtil.getInstance()
    
    discard

proc initImageModifierUtil*(this: ImageModifierUtil) =
    this.initFieldsImageModifierUtil()

proc newImageModifierUtil*(): ImageModifierUtil =
    result = jnewNamed(ImageModifierUtil(), "org.allbinary.media.image.ImageModifierUtil")
    initImageModifierUtil(result)

proc getInstanceOrCreate*(t: typedesc[ImageModifierUtil]): ImageModifierUtil {.discardable.} =
        return newImageModifierUtil()

method setColor*(this: ImageModifierUtil, unusedOriginalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, basicColor: BasicColor) {.base.} =
        discard

method changeColor*(this: ImageModifierUtil, unusedOriginalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, basicColor: BasicColor) {.base.} =
        discard

method setAlpha*(this: ImageModifierUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, alpha: int32) {.base.} =
        let alphaF: float32 = float32(alpha)
        let alphaFloat: float32 = alphaF / float32(255'f32)
        this.setAlphaF(originalImage, image, imageIndex, alphaFloat)

method setAlphaF*(this: ImageModifierUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, alpha: float32) {.base.} =
        if this.alphaArray[imageIndex]:
            this.alphaArray[imageIndex] = false
            this.setAlpha2(originalImage, image, imageIndex, alpha)

method setAlpha2*(this: ImageModifierUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, alpha: float32) {.base.} =
        let htmlImage: PlaynImage = PlaynImage(JObject(image))
        let canvasImage: ImageImpl = ImageImpl(JObject(htmlImage.getImage()))
        let originalPlaynImage: CoreImage = CoreImage(JObject((PlaynImage(JObject(originalImage))).getImage()))
        let canvas: Canvas = this.playnUtil.getCanvas(canvasImage)
        canvas.clear()
        canvas.setAlpha(alpha)
        canvas.draw(originalPlaynImage, 0, 0)

method setAlpha3*(this: ImageModifierUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, alpha: float32) {.base.} =
        let alphaF: float32 = alpha
        let alphaFloat: float32 = alphaF / float32(255'f32)
        let htmlImage: PlaynImage = PlaynImage(JObject(image))
        let canvasImage: ImageImpl = ImageImpl(JObject(htmlImage.getImage()))
        let canvas: Canvas = this.playnUtil.getCanvas(canvasImage)
        canvas.setAlpha(alphaFloat)

method getImageArray*(this: ImageModifierUtil, originalImageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image]): JArray[JQ_javax_microedition_lcdui_ImageModule.Image] {.base, discardable.} =
        let size: int32 = originalImageArray.length
        this.alphaArray = newJArray[bool](size, default(bool))
        let imageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image] = newJArray[JQ_javax_microedition_lcdui_ImageModule.Image](size, default(JQ_javax_microedition_lcdui_ImageModule.Image))
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                imageArray[index] = originalImageArray[index]
                this.handleImage(imageArray, index, originalImageArray[index])
        return imageArray

method handleImage*(this: ImageModifierUtil, imageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], index: int32, image: JQ_javax_microedition_lcdui_ImageModule.Image) {.base.} =
        let image3: CoreImage = CoreImage(JObject((PlaynImage(JObject(image))).getImage()))
        if (not jIsNil(image3)):
            if image3.isReady() or image3.width() + image3.height() <= 0 or image.getName() == this.resourceCallbackStrings.FROM_DATA:
                this.copy(imageArray, index, image, image3)
                discard
            else:
                let callback: Callback = newImageCopyCallback(this, this, imageArray, index, image, image3)
                image3.addCallback(callback)
        else:
            this.logUtil.putF(this.resourceCallbackStrings.NULL + image.isMutable(), this, this.resourceCallbackStrings.HANDLE_IMAGE)

method copy*(this: ImageModifierUtil, imageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], index: int32, image: JQ_javax_microedition_lcdui_ImageModule.Image, image3: CoreImage) {.base.} =
        try:
            let image2: JQ_javax_microedition_lcdui_ImageModule.Image = JQ_javax_microedition_lcdui_ImageModule.Image.createImageWH(int32(image3.width()), int32(image3.height()))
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


