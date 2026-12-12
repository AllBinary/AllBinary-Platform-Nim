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
# package org.allbinary.media.image

{.warning[UnusedImport]: off.}
import allbinary_java
import java/awt/Graphics2D as Graphics2DModule
export Graphics2DModule
import java/awt/GraphicsConfiguration as GraphicsConfigurationModule
export GraphicsConfigurationModule
import java/awt/GraphicsDevice as GraphicsDeviceModule
export GraphicsDeviceModule
import java/awt/GraphicsEnvironment as GraphicsEnvironmentModule
export GraphicsEnvironmentModule
import java/awt/Transparency as TransparencyModule
export TransparencyModule
import java/awt/geom/AffineTransform as AffineTransformModule
export AffineTransformModule
import java/awt/image/BufferedImage as BufferedImageModule
export BufferedImageModule
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    ImageUtil* = ref object of JObject
        commonStrings*: CommonStrings
        commonSeps*: CommonSeps
        IIOIMAGE_POOL_NAME*: string
        CREATE_BUFFERED_IMAGE*: string

proc newImageUtil*(): ImageUtil
proc initImageUtil*(this: ImageUtil)
proc getInstance*(t: typedesc[ImageUtil]): ImageUtil {.discardable.}
method getDefaultConfiguration*(this: ImageUtil): GraphicsConfiguration {.base, discardable.}
method create*(this: ImageUtil, width: int32, height: int32): BufferedImage {.base, discardable.}
method createBufferedImageForResize*(this: ImageUtil, bufferedImageArray: JArray[BufferedImage], percent: int32, scale: bool): JArray[BufferedImage] {.base, discardable.}
method createBufferedImage2*(this: ImageUtil, bufferedImageArray: JArray[BufferedImage], percent: float32, scale: bool): JArray[BufferedImage] {.base, discardable.}
method createBufferedImage3*(this: ImageUtil, bufferedImageArray: JArray[BufferedImage], width: int32, height: int32, scale: bool): JArray[BufferedImage] {.base, discardable.}
method createBufferedImageForSave*(this: ImageUtil, bufferedImage: BufferedImage, newWidth: int32, newHeight: int32): BufferedImage {.base, discardable.}
method createBufferedImage*(this: ImageUtil, bufferedImage: BufferedImage, newWidth: int32, newHeight: int32, scale: bool): BufferedImage {.base, discardable.}
method createBufferedImageAllowTranslate*(this: ImageUtil, bufferedImage: BufferedImage, newWidth: int32, newHeight: int32, scale: bool, allowTranslate: bool): BufferedImage {.base, discardable.}
method createBufferedImageWithLargerCanvas*(this: ImageUtil, bufferedImage: BufferedImage, newWidth: int32, newHeight: int32): BufferedImage {.base, discardable.}
method convertToBufferedImage*(this: ImageUtil, toolkitImage: Image): BufferedImage {.base, discardable.}
method getBufferedImage*(this: ImageUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image): BufferedImage {.base, discardable.}
method toString*(this: ImageUtil, bufferedImage: BufferedImage): string {.base, discardable.}

import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonLabels as CommonLabelsModule
export CommonLabelsModule
import org/microemu/device/j2se/J2SEImmutableImage as J2SEImmutableImageModule
export J2SEImmutableImageModule
import org/microemu/device/j2se/J2SEMutableImage as J2SEMutableImageModule
export J2SEMutableImageModule

var ImageUtil_instanceValue: ImageUtil
var ImageUtil_instanceSet = false
var ImageUtil_instanceFailed = false
proc instance*(t: typedesc[ImageUtil]): ImageUtil =
    if not ImageUtil_instanceSet:
        ImageUtil_instanceSet = true
        try:
            ImageUtil_instanceValue = newImageUtil()
        except JException:
            ImageUtil_instanceFailed = true
            raise
    elif ImageUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageUtil")
    ImageUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsImageUtil(this: ImageUtil) =
    this.commonStrings = CommonStrings.getInstance()
    this.commonSeps = CommonSeps.getInstance()
    this.IIOIMAGE_POOL_NAME = "IIOIMAGE_POOL_NAME"
    this.CREATE_BUFFERED_IMAGE = "createBufferedImage"
    discard

proc getInstance*(t: typedesc[ImageUtil]): ImageUtil {.discardable.} =
        return ImageUtil.instance

proc initImageUtil*(this: ImageUtil) =
        this.initFieldsImageUtil()
        discard

proc newImageUtil*(): ImageUtil =
    result = jnewNamed(ImageUtil(), "org.allbinary.media.image.ImageUtil")
    initImageUtil(result)

method getDefaultConfiguration*(this: ImageUtil): GraphicsConfiguration {.base, discardable.} =
        let ge: GraphicsEnvironment = GraphicsEnvironment.getLocalGraphicsEnvironment()
        let gd: GraphicsDevice = ge.getDefaultScreenDevice()
        return gd.getDefaultConfiguration()

method create*(this: ImageUtil, width: int32, height: int32): BufferedImage {.base, discardable.} =
        let graphicsConfiguration: GraphicsConfiguration = this.getDefaultConfiguration()
        return graphicsConfiguration.createCompatibleImage(width, height, Transparency.TRANSLUCENT)

method createBufferedImageForResize*(this: ImageUtil, bufferedImageArray: JArray[BufferedImage], percent: int32, scale: bool): JArray[BufferedImage] {.base, discardable.} =
        let size: int32 = bufferedImageArray.length
        let scaledBufferedImageArray: JArray[BufferedImage] = newJArray[BufferedImage](size, default(BufferedImage))
        var bufferedImage: BufferedImage = nil
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                bufferedImage = bufferedImageArray[index]
                let newWidth: int32 = (bufferedImage.getWidth() *% percent div 100)
                let newHeight: int32 = (bufferedImage.getHeight() *% percent div 100)
                scaledBufferedImageArray[index] = this.createBufferedImage(bufferedImage, newWidth, newHeight, scale)
        return scaledBufferedImageArray

method createBufferedImage2*(this: ImageUtil, bufferedImageArray: JArray[BufferedImage], percent: float32, scale: bool): JArray[BufferedImage] {.base, discardable.} =
        let size: int32 = bufferedImageArray.length
        let scaledBufferedImageArray: JArray[BufferedImage] = newJArray[BufferedImage](size, default(BufferedImage))
        var bufferedImage: BufferedImage = nil
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                bufferedImage = bufferedImageArray[index]
                let newWidth: int32 = jToInt32(float64((float32(float32(bufferedImage.getWidth())) * percent)))
                let newHeight: int32 = jToInt32(float64((float32(float32(bufferedImage.getHeight())) * percent)))
                scaledBufferedImageArray[index] = this.createBufferedImage(bufferedImage, newWidth, newHeight, scale)
        return scaledBufferedImageArray

method createBufferedImage3*(this: ImageUtil, bufferedImageArray: JArray[BufferedImage], width: int32, height: int32, scale: bool): JArray[BufferedImage] {.base, discardable.} =
        let size: int32 = bufferedImageArray.length
        let scaledBufferedImageArray: JArray[BufferedImage] = newJArray[BufferedImage](size, default(BufferedImage))
        block:
            var index: int32 = 0
            while index < size:
                defer: index = index +% 1
                scaledBufferedImageArray[index] = this.createBufferedImage(bufferedImageArray[index], width, height, scale)
        return scaledBufferedImageArray

method createBufferedImageForSave*(this: ImageUtil, bufferedImage: BufferedImage, newWidth: int32, newHeight: int32): BufferedImage {.base, discardable.} =
        return this.createBufferedImage(bufferedImage, newWidth, newHeight, true)

method createBufferedImage*(this: ImageUtil, bufferedImage: BufferedImage, newWidth: int32, newHeight: int32, scale: bool): BufferedImage {.base, discardable.} =
        return this.createBufferedImageAllowTranslate(bufferedImage, newWidth, newHeight, scale, false)

method createBufferedImageAllowTranslate*(this: ImageUtil, bufferedImage: BufferedImage, newWidth: int32, newHeight: int32, scale: bool, allowTranslate: bool): BufferedImage {.base, discardable.} =
        let width: float64 = float64(bufferedImage.getWidth())
        let height: float64 = float64(bufferedImage.getHeight())
        let d_newWidth: float64 = float64(newWidth)
        let d_newHeight: float64 = float64(newHeight)
        let widthRatio: float64 = d_newWidth / width
        let heightRatio: float64 = d_newHeight / height
        var ratioX: float64 = 1.0
        var ratioY: float64 = 1.0
        if scale:
            ratioX = widthRatio
            ratioY = heightRatio
        let affineTransform: AffineTransform = AffineTransform.getScaleInstance(ratioX, ratioY)
        if (not scale) and allowTranslate:
            let dx: float64 = (float64(float64(newWidth)) - width) / float64(2.0)
            let dy: float64 = (float64(float64(newHeight)) - height) / float64(2.0)
            affineTransform.translate(dx, dy)
        let newBufferedImage: BufferedImage = newBufferedImage(newWidth, newHeight, BufferedImage.TYPE_INT_ARGB_PRE)
        let graphics: Graphics2D = newBufferedImage.createGraphics()
        graphics.drawRenderedImage(bufferedImage, affineTransform)
        return newBufferedImage

method createBufferedImageWithLargerCanvas*(this: ImageUtil, bufferedImage: BufferedImage, newWidth: int32, newHeight: int32): BufferedImage {.base, discardable.} =
        let width: float64 = float64(bufferedImage.getWidth())
        let height: float64 = float64(bufferedImage.getHeight())
        let d_newWidth: float64 = float64(newWidth)
        let d_newHeight: float64 = float64(newHeight)
        let widthRatio: float64 = d_newWidth / width
        let heightRatio: float64 = d_newHeight / height
        let dx2: int32 = jToInt32(float64((float64(float64(newWidth)) - width)))
        let dy2: int32 = jToInt32(float64((float64(float64(newHeight)) - height)))
        let dx: int32 = dx2 div 2
        let dy: int32 = dy2 div 2
        let dx4: int32 = dx2 div 4
        let dy4: int32 = dy2 div 4
        let newBufferedImage: BufferedImage = newBufferedImage(newWidth, newHeight, BufferedImage.TYPE_INT_ARGB_PRE)
        let graphics: Graphics2D = newBufferedImage.createGraphics()
        graphics.drawImage(bufferedImage, dx4, dy4, nil)
        return newBufferedImage

method convertToBufferedImage*(this: ImageUtil, toolkitImage: Image): BufferedImage {.base, discardable.} =
        if (jIsNil(toolkitImage)):
            return nil
        let bufferedImage: BufferedImage = newBufferedImage(toolkitImage.getWidth(nil), toolkitImage.getHeight(nil), BufferedImage.TYPE_INT_ARGB)
        let g2d: Graphics2D = bufferedImage.createGraphics()
        g2d.drawImage(toolkitImage, 0, 0, nil)
        g2d.dispose()
        return bufferedImage

method getBufferedImage*(this: ImageUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image): BufferedImage {.base, discardable.} =
        var bufferedImage: BufferedImage = nil
        if image.isMutable():
            let j2seImage: J2SEMutableImage = J2SEMutableImage(JObject(image))
            bufferedImage = BufferedImage(JObject(j2seImage.getImage()))
            discard
        else:
            let j2seImage: J2SEImmutableImage = J2SEImmutableImage(JObject(image))
            bufferedImage = BufferedImage(JObject(j2seImage.getImage()))
        return bufferedImage

method toString*(this: ImageUtil, bufferedImage: BufferedImage): string {.base, discardable.} =
        let commonLabels: CommonLabels = CommonLabels.getInstance()
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(" BufferedImage -")
        stringBuffer.append(commonLabels.WIDTH_LABEL)
        stringBuffer.appendint(bufferedImage.getWidth())
        stringBuffer.append(commonLabels.HEIGHT_LABEL)
        stringBuffer.appendint(bufferedImage.getHeight())
        stringBuffer.append(" Type: ")
        stringBuffer.appendint(bufferedImage.getType())
        return stringBuffer.toString()

when defined(jStaticCheck):
    proc jStaticCheckImageUtil() {.used.} =
        discard ImageUtil.getInstance()
        discard ImageUtil.instance


when defined(jClinits):
    proc jclinitImageUtil*() =
        discard ImageUtil.instance


