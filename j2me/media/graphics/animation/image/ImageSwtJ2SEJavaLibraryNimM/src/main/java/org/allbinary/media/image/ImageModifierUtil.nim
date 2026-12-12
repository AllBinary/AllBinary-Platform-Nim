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
import org/allbinary/game/configuration/feature/Features as FeaturesModule
export FeaturesModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/eclipse/swt/graphics/Image as JQ_org_eclipse_swt_graphics_ImageModule
export JQ_org_eclipse_swt_graphics_ImageModule
import org/allbinary/media/image/ImageCopyUtil as ImageCopyUtilModule
export ImageCopyUtilModule

type
    ImageModifierUtil* = ref object of JObject
        logUtil*: LogUtil
        imageCopyUtil*: ImageCopyUtil
        features*: Features

proc newImageModifierUtil*(): ImageModifierUtil
proc getInstanceOrCreate*(t: typedesc[ImageModifierUtil]): ImageModifierUtil {.discardable.}
method setBasicColorP*(this: ImageModifierUtil, basicColor: BasicColor) {.base.}
method setColor*(this: ImageModifierUtil, unusedOriginalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, basicColor: BasicColor) {.base.}
method changeColor*(this: ImageModifierUtil, unusedOriginalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, basicColor: BasicColor) {.base.}
method setAlpha*(this: ImageModifierUtil, unusedOriginalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, alphaInt: int32) {.base.}
method setAlphaSWT*(this: ImageModifierUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, alphaInt: int32) {.base.}
method getImageArray*(this: ImageModifierUtil, originalImageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image]): JArray[JQ_javax_microedition_lcdui_ImageModule.Image] {.base, discardable.}
method handleImage*(this: ImageModifierUtil, imageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], index: int32, image: JQ_javax_microedition_lcdui_ImageModule.Image) {.base.}
method reset*(this: ImageModifierUtil) {.base.}

import org/allbinary/graphics/opengles/OpenGLFeatureFactory as OpenGLFeatureFactoryModule
export OpenGLFeatureFactoryModule
import org/allbinary/image/opengles/ModifierOpenGLESImageProcessor as ModifierOpenGLESImageProcessorModule
export ModifierOpenGLESImageProcessorModule
import org/allbinary/image/opengles/OpenGLESImage as OpenGLESImageModule
export OpenGLESImageModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/eclipse/swt/graphics/ImageData as ImageDataModule
export ImageDataModule
import org/microemu/device/swt/SwtImmutableImage as SwtImmutableImageModule
export SwtImmutableImageModule
import org/microemu/device/swt/SwtMutableImage as SwtMutableImageModule
export SwtMutableImageModule
import org/allbinary/media/image/SwtOpenGLESImageBridge as SwtOpenGLESImageBridgeModule
export SwtOpenGLESImageBridgeModule

var ImageModifierUtil_instanceValue: ImageModifierUtil
var ImageModifierUtil_instanceSet = false
var ImageModifierUtil_instanceFailed = false
proc instance*(t: typedesc[ImageModifierUtil]): ImageModifierUtil =
    if not ImageModifierUtil_instanceSet:
        ImageModifierUtil_instanceSet = true
        try:
            ImageModifierUtil_instanceValue = newImageModifierUtil()
        except JException:
            ImageModifierUtil_instanceFailed = true
            raise
    elif ImageModifierUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageModifierUtil")
    ImageModifierUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsImageModifierUtil(this: ImageModifierUtil) =
    this.logUtil = LogUtil.getInstance()
    this.imageCopyUtil = ImageCopyUtil.getInstance()
    this.features = Features.getInstance()
    discard

proc initImageModifierUtil*(this: ImageModifierUtil) =
    this.initFieldsImageModifierUtil()

proc newImageModifierUtil*(): ImageModifierUtil =
    result = jnewNamed(ImageModifierUtil(), "org.allbinary.media.image.ImageModifierUtil")
    initImageModifierUtil(result)

proc getInstanceOrCreate*(t: typedesc[ImageModifierUtil]): ImageModifierUtil {.discardable.} =
        return ImageModifierUtil.instance

method setBasicColorP*(this: ImageModifierUtil, basicColor: BasicColor) {.base.} =
        discard

method setColor*(this: ImageModifierUtil, unusedOriginalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, basicColor: BasicColor) {.base.} =
        var newBufferedImage: JQ_org_eclipse_swt_graphics_ImageModule.Image = nil
        if image.isMutable():
            let swtImage: SwtMutableImage = SwtMutableImage(JObject(image))
            newBufferedImage = JQ_org_eclipse_swt_graphics_ImageModule.Image(JObject(swtImage.getImage()))
            discard
        else:
            let swtImage: SwtImmutableImage = SwtImmutableImage(JObject(image))
            newBufferedImage = JQ_org_eclipse_swt_graphics_ImageModule.Image(JObject(swtImage.getImage()))
        let r: int16 = basicColor.red
        let g: int16 = basicColor.green
        let b: int16 = basicColor.blue
        let width: int32 = image.getWidth()
        let height: int32 = image.getHeight()
        let imageData: ImageData = newBufferedImage.getImageData()
        if imageData.depth == 24:
            var rx: int32 = 0
            var gx: int32 = 0
            var bx: int32 = 0
            var index3: int32 = 0
            block:
                var index: int32 = 0
                while index < width:
                    defer: index = index +% 1
                    block:
                        var index2: int32 = 0
                        while index2 < height:
                            defer: index2 = index2 +% 1
                            index3 = (index2 *% imageData.bytesPerLine) +% (index *% 4)
                            rx = ((int32(imageData.data[index3]) and 0xFF)) shl 16
                            gx = ((int32(imageData.data[index3 +% 1]) and 0xFF)) shl 8
                            bx = ((int32(imageData.data[index3 +% 2]) and 0xFF))
                            if rx != 0 or gx != 0 or bx != 0:
                                imageData.data[index3] = jToInt8(r)
                                imageData.data[index3 +% 1] = jToInt8(g)
                                imageData.data[index3 +% 2] = jToInt8(b)

method changeColor*(this: ImageModifierUtil, unusedOriginalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, basicColor: BasicColor) {.base.} =
        if this.features.isFeature(OpenGLFeatureFactory.getInstance().OPENGL):
            if image.getType() >= OpenGLESImage.TYPE:
                let openGLESImage: OpenGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(image)
                openGLESImage.imageProcessor = ModifierOpenGLESImageProcessor.getInstance()
                openGLESImage.openGLESImageProperties.redf = basicColor.getRedComponent()
                openGLESImage.openGLESImageProperties.greenf = basicColor.getGreenComponent()
                openGLESImage.openGLESImageProperties.bluef = basicColor.getBlueComponent()
                return
        var newBufferedImage: JQ_org_eclipse_swt_graphics_ImageModule.Image = nil
        if image.isMutable():
            let swtImage: SwtMutableImage = SwtMutableImage(JObject(image))
            newBufferedImage = JQ_org_eclipse_swt_graphics_ImageModule.Image(JObject(swtImage.getImage()))
            discard
        else:
            let swtImage: SwtImmutableImage = SwtImmutableImage(JObject(image))
            newBufferedImage = JQ_org_eclipse_swt_graphics_ImageModule.Image(JObject(swtImage.getImage()))
        let MAX: float32 = 255'f32
        let r: float32 = (float32(basicColor.red)) / MAX
        let g: float32 = (float32(basicColor.green)) / MAX
        let b: float32 = (float32(basicColor.blue)) / MAX
        var rx: int32 = 0
        var gx: int32 = 0
        var bx: int32 = 0
        let imageData: ImageData = newBufferedImage.getImageData()
        if imageData.depth == 24:
            let size: int32 = imageData.data.length
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 4
                    rx = ((int32(imageData.data[index]) and 0xFF)) shl 16
                    gx = ((int32(imageData.data[index +% 1]) and 0xFF)) shl 8
                    bx = ((int32(imageData.data[index +% 2]) and 0xFF))
                    rx = jToInt32(float64(float32(rx) * r))
                    gx = jToInt32(float64(float32(gx) * g))
                    bx = jToInt32(float64(float32(bx) * b))
                    imageData.data[index] = jToInt8(rx)
                    imageData.data[index +% 1] = jToInt8(gx)
                    imageData.data[index +% 2] = jToInt8(bx)

method setAlpha*(this: ImageModifierUtil, unusedOriginalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, alphaInt: int32) {.base.} =
        if this.features.isFeature(OpenGLFeatureFactory.getInstance().OPENGL):
            if image.getType() >= OpenGLESImage.TYPE:
                let openGLESImage: OpenGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(image)
                openGLESImage.imageProcessor = ModifierOpenGLESImageProcessor.getInstance()
                openGLESImage.openGLESImageProperties.alphaf = (float32(alphaInt)) / 255.0'f32
                return
        this.setAlphaSWT(image, alphaInt)

method setAlphaSWT*(this: ImageModifierUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, alphaInt: int32) {.base.} =
        var alpha: int8 = jToInt8(alphaInt)
        var newBufferedImage: JQ_org_eclipse_swt_graphics_ImageModule.Image = nil
        if image.isMutable():
            let swtImage: SwtMutableImage = SwtMutableImage(JObject(image))
            newBufferedImage = JQ_org_eclipse_swt_graphics_ImageModule.Image(JObject(swtImage.getImage()))
            discard
        else:
            let swtImage: SwtImmutableImage = SwtImmutableImage(JObject(image))
            newBufferedImage = JQ_org_eclipse_swt_graphics_ImageModule.Image(JObject(swtImage.getImage()))
        newBufferedImage.getImageData().alpha = alpha

method getImageArray*(this: ImageModifierUtil, originalImageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image]): JArray[JQ_javax_microedition_lcdui_ImageModule.Image] {.base, discardable.} =
        try:
            let newImageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image] = newJArray[JQ_javax_microedition_lcdui_ImageModule.Image](originalImageArray.length, default(JQ_javax_microedition_lcdui_ImageModule.Image))
            let size: int32 = newImageArray.length
            var originalImage: JQ_javax_microedition_lcdui_ImageModule.Image = nil
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    originalImage = originalImageArray[index]
                    let image: JQ_javax_microedition_lcdui_ImageModule.Image = this.imageCopyUtil.createImage(originalImage)
                    newImageArray[index] = image
            return newImageArray
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, "getImageArray", e)
            return originalImageArray

method handleImage*(this: ImageModifierUtil, imageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], index: int32, image: JQ_javax_microedition_lcdui_ImageModule.Image) {.base.} =
        discard

method reset*(this: ImageModifierUtil) {.base.} =
        discard

when defined(jStaticCheck):
    proc jStaticCheckImageModifierUtil() {.used.} =
        discard ImageModifierUtil.getInstanceOrCreate()
        discard ImageModifierUtil.instance


when defined(jClinits):
    proc jclinitImageModifierUtil*() =
        discard ImageModifierUtil.instance


