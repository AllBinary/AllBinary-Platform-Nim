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
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/game/configuration/feature/Features as FeaturesModule
export FeaturesModule
import org/allbinary/game/configuration/feature/GameFeatureFactory as GameFeatureFactoryModule
export GameFeatureFactoryModule
import org/allbinary/image/ImageCache as ImageCacheModule
export ImageCacheModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/media/image/ImageCopyUtil as ImageCopyUtilModule
export ImageCopyUtilModule

type
    ImageScaleUtil* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        imageCopyUtil*: ImageCopyUtil
        gameFeatureFactory*: GameFeatureFactory
        features*: Features
        NO_COPY*: string

proc newImageScaleUtil*(): ImageScaleUtil
proc initImageScaleUtil*(this: ImageScaleUtil)
proc getInstance*(t: typedesc[ImageScaleUtil]): ImageScaleUtil {.discardable.}
method createImage2*(this: ImageScaleUtil, imageCache: ImageCache, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, scaleNominatorX: float32, scaleDenominatorX: float32, scaleNominatorY: float32, scaleDenominatorY: float32, cached: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method createImage3*(this: ImageScaleUtil, imageCache: ImageCache, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, scaleNominatorX: float32, scaleDenominatorX: float32, scaleNominatorY: float32, scaleDenominatorY: float32, cached: bool, mutable: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method scale2*(this: ImageScaleUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, originalImageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], ximageToShowArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], unused: int32, scaleX: float32, scaleY: float32, maxScaleX: float32, maxScaleY: float32) {.base.}
method scale*(this: ImageScaleUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, originalImageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], ximageToShowArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], unused: int32, scaleX: float32, scaleY: float32, maxScaleX: float32, maxScaleY: float32, mutable: bool) {.base.}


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
    this.imageCopyUtil = ImageCopyUtil.getInstance()
    this.gameFeatureFactory = GameFeatureFactory.getInstance()
    this.features = Features.getInstance()
    this.NO_COPY = "SWT should not copy images after initial loading as the alpha is not honored"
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
        if (not this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)):
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR)
            return originalImage
        let width: int32 = originalImage.getWidth()
        let height: int32 = originalImage.getHeight()
        let scaleX: float32 = scaleNominatorX / scaleDenominatorX
        let scaleY: float32 = scaleNominatorY / scaleDenominatorY
        let scaledImage: JQ_javax_microedition_lcdui_ImageModule.Image = this.imageCopyUtil.createImageWH(originalImage, jToInt32(float64((scaleX * float32(float32(width))))), jToInt32(float64((scaleY * float32(float32(height))))), mutable)
        return scaledImage

method scale2*(this: ImageScaleUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, originalImageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], ximageToShowArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], unused: int32, scaleX: float32, scaleY: float32, maxScaleX: float32, maxScaleY: float32) {.base.} =
        this.scale(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY, true)

method scale*(this: ImageScaleUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, originalImageArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], ximageToShowArray: JArray[JQ_javax_microedition_lcdui_ImageModule.Image], unused: int32, scaleX: float32, scaleY: float32, maxScaleX: float32, maxScaleY: float32, mutable: bool) {.base.} =
        let width: int32 = originalImage.getWidth()
        let height: int32 = originalImage.getHeight()
        let scaledImage: JQ_javax_microedition_lcdui_ImageModule.Image = this.imageCopyUtil.createImageWH(originalImage, jToInt32(float64((scaleX * float32(float32(width))))), jToInt32(float64((scaleY * float32(float32(height))))), mutable)
        originalImageArray[0] = scaledImage

when defined(jStaticCheck):
    proc jStaticCheckImageScaleUtil() {.used.} =
        discard ImageScaleUtil.getInstance()
        discard ImageScaleUtil.instance


when defined(jClinits):
    proc jclinitImageScaleUtil*() =
        discard ImageScaleUtil.instance


