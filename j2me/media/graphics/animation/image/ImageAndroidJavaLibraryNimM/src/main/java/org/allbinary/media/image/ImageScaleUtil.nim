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
import java/lang/Float as FloatModule
export FloatModule
import android/graphics/Matrix as MatrixModule
export MatrixModule
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/image/ImageCache as ImageCacheModule
export ImageCacheModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule

type
    ImageScaleUtil* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        anchor*: int32
        imageBasicArrayList*: BasicArrayList
        scaledImageBasicArrayList*: BasicArrayList
        scaleXBasicArrayList*: BasicArrayList
        scaleYBasicArrayList*: BasicArrayList

proc newImageScaleUtil*(): ImageScaleUtil
proc initImageScaleUtil*(this: ImageScaleUtil)
proc getInstance*(t: typedesc[ImageScaleUtil]): ImageScaleUtil {.discardable.}
method createImage2*(this: ImageScaleUtil, imageCache: ImageCache, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, scaleNominatorX: float32, scaleDenominatorX: float32, scaleNominatorY: float32, scaleDenominatorY: float32, cached: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method createImage3*(this: ImageScaleUtil, imageCache: ImageCache, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, scaleNominatorX: float32, scaleDenominatorX: float32, scaleNominatorY: float32, scaleDenominatorY: float32, cached: bool, mutable: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method createImage*(this: ImageScaleUtil, imageCache: ImageCache, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, scaleX: float32, scaleY: float32, cached: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method getScaledImage*(this: ImageScaleUtil, imageCache: ImageCache, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, scaleX: float32, scaleY: float32, width: int32, height: int32, cached: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method scale*(this: ImageScaleUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, matrix: Matrix, scaleX: float32, scaleY: float32) {.base.}

import android/graphics/Bitmap as BitmapModule
export BitmapModule
import android/graphics/Canvas as CanvasModule
export CanvasModule
import javax/microedition/lcdui/NullImage as NullImageModule
export NullImageModule
import org/allbinary/graphics/Anchor as AnchorModule
export AnchorModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/microemu/android/device/AndroidImageInterface as AndroidImageInterfaceModule
export AndroidImageInterfaceModule

var ImageScaleUtil_instanceValue: ImageScaleUtil
var ImageScaleUtil_instanceSet = false
var ImageScaleUtil_instanceFailed = false
proc instance*(t: typedesc[ImageScaleUtil]): ImageScaleUtil =
    if not ImageScaleUtil_instanceSet:
        ImageScaleUtil_instanceSet = true
        try:
            ImageScaleUtil_instanceValue = newImageScaleUtil()
        except JException:
            ImageScaleUtil_instanceFailed = true
            raise
    elif ImageScaleUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageScaleUtil")
    ImageScaleUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsImageScaleUtil(this: ImageScaleUtil) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.anchor = Anchor.TOP_LEFT
    this.imageBasicArrayList = newBasicArrayListD()
    this.scaledImageBasicArrayList = newBasicArrayListD()
    this.scaleXBasicArrayList = newBasicArrayListD()
    this.scaleYBasicArrayList = newBasicArrayListD()
    discard

proc getInstance*(t: typedesc[ImageScaleUtil]): ImageScaleUtil {.discardable.} =
        return ImageScaleUtil.instance

proc initImageScaleUtil*(this: ImageScaleUtil) =
        this.initFieldsImageScaleUtil()
        discard

proc newImageScaleUtil*(): ImageScaleUtil =
    result = jnewNamed(ImageScaleUtil(), "org.allbinary.media.image.ImageScaleUtil")
    initImageScaleUtil(result)

method createImage2*(this: ImageScaleUtil, imageCache: ImageCache, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, scaleNominatorX: float32, scaleDenominatorX: float32, scaleNominatorY: float32, scaleDenominatorY: float32, cached: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        return this.createImage3(imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, true)

method createImage3*(this: ImageScaleUtil, imageCache: ImageCache, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, scaleNominatorX: float32, scaleDenominatorX: float32, scaleNominatorY: float32, scaleDenominatorY: float32, cached: bool, mutable: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        var scaleX: float32 = scaleNominatorX / scaleDenominatorX
        var scaleY: float32 = scaleNominatorY / scaleDenominatorY
        return this.createImage(imageCache, originalImage, scaleX, scaleY, cached)

method createImage*(this: ImageScaleUtil, imageCache: ImageCache, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, scaleX: float32, scaleY: float32, cached: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        let originalAndroidImage: AndroidImageInterface = AndroidImageInterface(JObject(originalImage))
        let originalBitmap: Bitmap = originalAndroidImage.getBitmap()
        let width: int32 = jToInt32(float64((float32(float32(originalBitmap.getWidth())) * scaleX)))
        let height: int32 = jToInt32(float64((float32(float32(originalBitmap.getHeight())) * scaleY)))
        let index: int32 = this.imageBasicArrayList.indexOf(originalImage)
        var alreadyAvailable: bool = false
        if index >= 0:
            let scaleX2Float: float32 = jUnboxFloat(this.scaleXBasicArrayList.get(index))
            let scaleX2: float32 = scaleX2Float.floatValue()
            let scaleY2Float: float32 = jUnboxFloat(this.scaleYBasicArrayList.get(index))
            let scaleY2: float32 = scaleY2Float.floatValue()
            if scaleX2 == scaleX and scaleY2 == scaleY:
                alreadyAvailable = true
        if alreadyAvailable:
            return JQ_javax_microedition_lcdui_ImageModule.Image(JObject(this.scaledImageBasicArrayList.get(index)))
        else:
            let scaledImage: JQ_javax_microedition_lcdui_ImageModule.Image = this.getScaledImage(imageCache, originalImage, scaleX, scaleY, width, height, cached)
            this.imageBasicArrayList.add(originalImage)
            this.scaledImageBasicArrayList.add(scaledImage)
            this.scaleXBasicArrayList.add(scaleX)
            this.scaleYBasicArrayList.add(scaleY)
            return scaledImage

method getScaledImage*(this: ImageScaleUtil, imageCache: ImageCache, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, scaleX: float32, scaleY: float32, width: int32, height: int32, cached: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        var image: JQ_javax_microedition_lcdui_ImageModule.Image = NullImage.NULL_IMAGEStatic
        if cached:
            image = imageCache.get(jClassName(this), width, height)
            discard
        else:
            image = imageCache.get(this.commonStrings.CREATE_IMAGE, width, height)
        if image.isMutable():
            let matrix: Matrix = newMatrix()
            this.scale(image, matrix, scaleX, scaleY)
            image.getGraphics().drawImage(originalImage, 0, 0, this.anchor)
            return image
        else:
            raise newJException("Exception", "Not Mutable")

method scale*(this: ImageScaleUtil, image: JQ_javax_microedition_lcdui_ImageModule.Image, matrix: Matrix, scaleX: float32, scaleY: float32) {.base.} =
        matrix.setScale(scaleX, scaleY)
        let canvas: Canvas = (AndroidImageInterface(JObject(image))).getCanvas()
        canvas.concat(matrix)

when defined(jStaticCheck):
    proc jStaticCheckImageScaleUtil() {.used.} =
        discard ImageScaleUtil.getInstance()
        discard ImageScaleUtil.instance


when defined(jClinits):
    proc jclinitImageScaleUtil*() =
        discard ImageScaleUtil.instance


