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
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import java/awt/image/ColorModel as ColorModelModule
export ColorModelModule
import java/awt/image/WritableRaster as WritableRasterModule
export WritableRasterModule
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/graphics/color/BasicColor as BasicColorModule
export BasicColorModule
import org/allbinary/media/image/ImageUtil as ImageUtilModule
export ImageUtilModule

type
    ImageModifierUtil* = ref object of JObject
        imageUtil*: ImageUtil
        colorArray*: JArray[int32]

proc newImageModifierUtil*(): ImageModifierUtil
proc getInstanceOrCreate*(t: typedesc[ImageModifierUtil]): ImageModifierUtil {.discardable.}
method setBasicColorP*(this: ImageModifierUtil, basicColor: BasicColor) {.base.}
method setColor*(this: ImageModifierUtil, unusedOriginalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, basicColor: BasicColor) {.base.}
method changeColor*(this: ImageModifierUtil, unusedOriginalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, basicColor: BasicColor) {.base.}
method setAlpha*(this: ImageModifierUtil, unusedOriginalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, alphaInt: int32) {.base.}
method getImageArray*(this: ImageModifierUtil, originalImageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image]): JArray[JQ_javax_microedition_lcdui_ImageModule.Image] {.base, discardable.}
method handleImage*(this: ImageModifierUtil, imageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], index: int32, image: JQ_javax_microedition_lcdui_ImageModule.Image) {.base.}
method reset*(this: ImageModifierUtil) {.base.}

import org/allbinary/graphics/Anchor as AnchorModule
export AnchorModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/image/ImageCreationUtil as ImageCreationUtilModule
export ImageCreationUtilModule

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
    this.imageUtil = ImageUtil.getInstance()
    this.colorArray = newJArray[int32](1, default(int32))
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
        let newBufferedImage: BufferedImage = this.imageUtil.getBufferedImage(image)
        let r: int16 = basicColor.red
        let g: int16 = basicColor.green
        let b: int16 = basicColor.blue
        let width: int32 = image.getWidth()
        let height: int32 = image.getHeight()
        var colorModel: ColorModel = nil
        var dataElements: JObject = nil
        var ax: int32 = 0
        var rx: int32 = 0
        var gx: int32 = 0
        var bx: int32 = 0
        block:
            var index: int32 = 0
            while index < width:
                defer: index = index +% 1
                block:
                    var index2: int32 = 0
                    while index2 < height:
                        defer: index2 = index2 +% 1
                        colorModel = newBufferedImage.getColorModel()
                        dataElements = newBufferedImage.getRaster().getDataElements(index, index2, nil)
                        ax = colorModel.getAlpha(dataElements)
                        rx = colorModel.getRed(dataElements)
                        gx = colorModel.getGreen(dataElements)
                        bx = colorModel.getBlue(dataElements)
                        if rx != 0 or gx != 0 or bx != 0:
                            newBufferedImage.setRGB(index, index2, (ax shl 24) or ((int32(r) shl 16)) or ((int32(g) shl 8)) or int32((b)))

method changeColor*(this: ImageModifierUtil, unusedOriginalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, basicColor: BasicColor) {.base.} =
        let newBufferedImage: BufferedImage = this.imageUtil.getBufferedImage(image)
        let MAX: float32 = 255'f32
        let r: float32 = (float32(basicColor.red)) / MAX
        let g: float32 = (float32(basicColor.green)) / MAX
        let b: float32 = (float32(basicColor.blue)) / MAX
        let width: int32 = image.getWidth()
        let height: int32 = image.getHeight()
        var colorModel: ColorModel = nil
        var dataElements: JObject = nil
        var ax: int32 = 0
        var rx: int32 = 0
        var gx: int32 = 0
        var bx: int32 = 0
        block:
            var index: int32 = 0
            while index < width:
                defer: index = index +% 1
                block:
                    var index2: int32 = 0
                    while index2 < height:
                        defer: index2 = index2 +% 1
                        colorModel = newBufferedImage.getColorModel()
                        dataElements = newBufferedImage.getRaster().getDataElements(index, index2, nil)
                        ax = colorModel.getAlpha(dataElements)
                        rx = colorModel.getRed(dataElements)
                        gx = colorModel.getGreen(dataElements)
                        bx = colorModel.getBlue(dataElements)
                        rx = jToInt32(float64(float32(rx) * r))
                        gx = jToInt32(float64(float32(gx) * g))
                        bx = jToInt32(float64(float32(bx) * b))
                        newBufferedImage.setRGB(index, index2, (ax shl 24) or (rx shl 16) or (gx shl 8) or (bx))

method setAlpha*(this: ImageModifierUtil, unusedOriginalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, imageIndex: int32, alphaInt: int32) {.base.} =
        var alpha: int8 = jToInt8(alphaInt)
        let newBufferedImage: BufferedImage = this.imageUtil.getBufferedImage(image)
        let width: int32 = image.getWidth()
        let height: int32 = image.getHeight()
        let raster: WritableRaster = newBufferedImage.getAlphaRaster()
        block:
            var index: int32 = 0
            while index < width:
                defer: index = index +% 1
                block:
                    var index2: int32 = 0
                    while index2 < height:
                        defer: index2 = index2 +% 1
                        raster.getPixel(index, index2, this.colorArray)
                        this.colorArray[0] = int32(alpha) and this.colorArray[0]
                        raster.setPixel(index, index2, this.colorArray)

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
                    let image: JQ_javax_microedition_lcdui_ImageModule.Image = ImageCreationUtil.getInstance().createImageWH(originalImage.getWidth(), originalImage.getHeight())
                    image.getGraphics().drawImage(originalImage, 0, 0, Anchor.TOP_LEFT)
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


