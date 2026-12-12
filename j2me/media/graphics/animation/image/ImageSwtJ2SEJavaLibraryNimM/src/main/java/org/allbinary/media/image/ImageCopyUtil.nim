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
import org/allbinary/graphics/opengles/OpenGLFeatureFactory as OpenGLFeatureFactoryModule
export OpenGLFeatureFactoryModule
import org/allbinary/graphics/opengles/OpenGLUtil as OpenGLUtilModule
export OpenGLUtilModule
import org/allbinary/image/opengles/OpenGLESImageExclusionUtil as OpenGLESImageExclusionUtilModule
export OpenGLESImageExclusionUtilModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/eclipse/swt/graphics/Image as JQ_org_eclipse_swt_graphics_ImageModule
export JQ_org_eclipse_swt_graphics_ImageModule

type
    ImageCopyUtil* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        gameFeatureFactory*: GameFeatureFactory
        features*: Features
        openGLFeatureFactory*: OpenGLFeatureFactory
        openGLUtil*: OpenGLUtil
        openGLESImageExclusionUtil*: OpenGLESImageExclusionUtil
        NO_COPY*: string
        UNABLE*: string
        INFORMATION*: string
        LEADERBOARD*: string

proc newImageCopyUtil*(): ImageCopyUtil
proc initImageCopyUtil*(this: ImageCopyUtil)
proc getInstance*(t: typedesc[ImageCopyUtil]): ImageCopyUtil {.discardable.}
method createImageForRotation*(this: ImageCopyUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method createImage*(this: ImageCopyUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method createImageWH*(this: ImageCopyUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, mutable: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method createImage2*(this: ImageCopyUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, mutable: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}
method createImageScale*(this: ImageCopyUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, canvasScale: float32, resize: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}

import org/allbinary/graphics/displayable/DisplayInfoSingleton as DisplayInfoSingletonModule
export DisplayInfoSingletonModule
import org/allbinary/image/opengles/OpenGLESDeviceImageTranslate as OpenGLESDeviceImageTranslateModule
export OpenGLESDeviceImageTranslateModule
import org/allbinary/image/opengles/OpenGLESImage as OpenGLESImageModule
export OpenGLESImageModule
import org/allbinary/image/opengles/OpenGLESImageProperties as OpenGLESImagePropertiesModule
export OpenGLESImagePropertiesModule
import org/eclipse/swt/graphics/ImageData as ImageDataModule
export ImageDataModule
import org/microemu/app/ui/swt/SwtDeviceComponent as SwtDeviceComponentModule
export SwtDeviceComponentModule
import org/microemu/device/swt/PostLoadSwtImmutableImageProcessor as PostLoadSwtImmutableImageProcessorModule
export PostLoadSwtImmutableImageProcessorModule
import org/microemu/device/swt/PostLoadSwtMutableImageProcessor as PostLoadSwtMutableImageProcessorModule
export PostLoadSwtMutableImageProcessorModule
import org/microemu/device/swt/SwtImmutableImage as SwtImmutableImageModule
export SwtImmutableImageModule
import org/microemu/device/swt/SwtMutableImage as SwtMutableImageModule
export SwtMutableImageModule
import org/allbinary/media/image/SwtOpenGLESImageBridge as SwtOpenGLESImageBridgeModule
export SwtOpenGLESImageBridgeModule

var ImageCopyUtil_instanceValue: ImageCopyUtil
var ImageCopyUtil_instanceSet = false
var ImageCopyUtil_instanceFailed = false
proc instance*(t: typedesc[ImageCopyUtil]): ImageCopyUtil =
    if not ImageCopyUtil_instanceSet:
        ImageCopyUtil_instanceSet = true
        try:
            ImageCopyUtil_instanceValue = newImageCopyUtil()
        except JException:
            ImageCopyUtil_instanceFailed = true
            raise
    elif ImageCopyUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageCopyUtil")
    ImageCopyUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsImageCopyUtil(this: ImageCopyUtil) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.gameFeatureFactory = GameFeatureFactory.getInstance()
    this.features = Features.getInstance()
    this.openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
    this.openGLUtil = OpenGLUtil.getInstance()
    this.openGLESImageExclusionUtil = OpenGLESImageExclusionUtil.getInstance()
    this.NO_COPY = "SWT should not copy images after initial loading as the alpha is not honored"
    this.UNABLE = "Unable to scale image without dimensions"
    this.INFORMATION = "about_"
    this.LEADERBOARD = "leaderboard"
    discard

proc getInstance*(t: typedesc[ImageCopyUtil]): ImageCopyUtil {.discardable.} =
        return ImageCopyUtil.instance

proc initImageCopyUtil*(this: ImageCopyUtil) =
        this.initFieldsImageCopyUtil()
        discard

proc newImageCopyUtil*(): ImageCopyUtil =
    result = jnewNamed(ImageCopyUtil(), "org.allbinary.media.image.ImageCopyUtil")
    initImageCopyUtil(result)

method createImageForRotation*(this: ImageCopyUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        if this.features.isFeature(this.openGLFeatureFactory.OPENGL):
            var image: JQ_javax_microedition_lcdui_ImageModule.Image = originalImage
            image = SwtOpenGLESImageBridge.addImage(this.openGLUtil, image)
            return image
        else:
            return this.createImage(originalImage)

method createImage*(this: ImageCopyUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        if (not this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)):
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR)
            return originalImage
        var originalImage2: JQ_javax_microedition_lcdui_ImageModule.Image = originalImage
        if this.features.isFeature(this.openGLFeatureFactory.OPENGL):
            if originalImage.getType() >= OpenGLESImage.TYPE:
                let openGLESImage: OpenGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(originalImage)
                originalImage2 = SwtOpenGLESImageBridge.getBitmapImage(openGLESImage)
        var image: JQ_javax_microedition_lcdui_ImageModule.Image = nil
        if originalImage2.isMutable():
            let originalMutableImage: SwtMutableImage = SwtMutableImage(JObject(originalImage2))
            image = newSwtMutableImage(SwtDeviceComponent.createImage(originalMutableImage.image.getImageData()))
            discard
        else:
            let originalImmutableImage: SwtImmutableImage = SwtImmutableImage(JObject(originalImage2))
            image = newSwtMutableImage(SwtDeviceComponent.createImage(originalImmutableImage.image.getImageData()))
        image = SwtOpenGLESImageBridge.addImage(this.openGLUtil, image)
        return image

method createImageWH*(this: ImageCopyUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, mutable: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        var originalImage2: JQ_javax_microedition_lcdui_ImageModule.Image = originalImage
        if (not this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)):
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR)
            return originalImage
        if this.features.isFeature(this.openGLFeatureFactory.OPENGL):
            if SwtOpenGLESImageBridge.isCustomScaling(this.openGLESImageExclusionUtil, originalImage):
                return this.createImage2(originalImage, width, height, mutable)
            if originalImage.getType() >= OpenGLESImage.TYPE:
                let openGLESImage: OpenGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(originalImage)
                originalImage2 = SwtOpenGLESImageBridge.getBitmapImage(openGLESImage)
        var image: JQ_javax_microedition_lcdui_ImageModule.Image = nil
        if originalImage2.isMutable() and mutable:
            let originalMutableImage: SwtMutableImage = SwtMutableImage(JObject(originalImage2))
            if (not jIsNil(originalMutableImage.getImage())):
                let imageData2: ImageData = originalMutableImage.image.getImageData()
                let imageData: ImageData = imageData2.scaledTo(width, height)
                image = newSwtMutableImage(SwtDeviceComponent.createImage(imageData))
                discard
            else:
                image = newSwtMutableImage(originalMutableImage.getName(), newPostLoadSwtMutableImageProcessor(originalMutableImage))
        else:
            let originalImmutableImage: SwtImmutableImage = SwtImmutableImage(JObject(originalImage2))
            if (not jIsNil(originalImmutableImage.getImage())):
                let imageData2: ImageData = originalImmutableImage.image.getImageData()
                if width > 0 and height > 0:
                    let imageData: ImageData = imageData2.scaledTo(width, height)
                    image = newSwtImmutableImage(originalImage.getName(), SwtDeviceComponent.createImage(imageData))
                    discard
                else:
                    this.logUtil.putF(this.UNABLE, this, this.commonStrings.CONSTRUCTOR)
                    image = newSwtImmutableImage(originalImmutableImage.getName(), newPostLoadSwtImmutableImageProcessor(originalImmutableImage))
            else:
                image = newSwtImmutableImage(originalImmutableImage.getName(), newPostLoadSwtImmutableImageProcessor(originalImmutableImage))
        image = SwtOpenGLESImageBridge.addImage(this.openGLUtil, image)
        return image

method createImage2*(this: ImageCopyUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, width: int32, height: int32, mutable: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        var originalImage2: JQ_javax_microedition_lcdui_ImageModule.Image = originalImage
        if (not this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)):
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR)
            return originalImage
        var image: JQ_javax_microedition_lcdui_ImageModule.Image = nil
        if this.features.isFeature(this.openGLFeatureFactory.OPENGL):
            let displayInfoSingleton: DisplayInfoSingleton = DisplayInfoSingleton.getInstance()
            if originalImage.getType() >= OpenGLESImage.TYPE:
                let openGLESImage: OpenGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(originalImage)
                let openGLESImageProperties: OpenGLESImageProperties = openGLESImage.openGLESImageProperties
                let openGLWidth: int32 = openGLESImage.openGLBitmap.getWidth()
                let openGLHeight: int32 = openGLESImage.openGLBitmap.getHeight()
                openGLESImageProperties.scaleX2 = ((float32(width)) / float32(float32(openGLWidth)))
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX2
                openGLESImageProperties.scaleY2 = ((float32(height)) / float32(float32(openGLHeight)))
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY2
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.75'f32
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.75'f32
                if originalImage.getHeight() mod 2 != 0:
                    openGLESImageProperties.scaleX2 = openGLESImageProperties.scaleX2 + (1.0'f32 / float32(float32(openGLWidth)))
                    openGLESImageProperties.scaleY2 = openGLESImageProperties.scaleY2 + (1.0'f32 / float32(float32(openGLHeight)))
                image = SwtOpenGLESImageBridge.asImage(openGLESImage)
                discard
            else:
                image = originalImage
                let openGLESImage: OpenGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(SwtOpenGLESImageBridge.addImage(this.openGLUtil, image))
                let openGLESImageProperties: OpenGLESImageProperties = openGLESImage.openGLESImageProperties
                openGLESImageProperties.scaleX2 = ((float32(width)) / float32(float32(openGLESImage.getWidth())))
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX2
                openGLESImageProperties.scaleY2 = ((float32(height)) / float32(float32(openGLESImage.getHeight())))
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY2
                if image.getName().startsWith(this.INFORMATION):
                    openGLESImage.openGLESImageTranslate = newOpenGLESDeviceImageTranslate()
                    let openGLESDeviceImageTranslate: OpenGLESDeviceImageTranslate = OpenGLESDeviceImageTranslate(JObject(openGLESImage.openGLESImageTranslate))
                    openGLESDeviceImageTranslate.translateX = float32(float32(displayInfoSingleton.getLastWidth())) / 1.4'f32 / openGLESImageProperties.scaleX
                    openGLESDeviceImageTranslate.translateY = float32(float32(displayInfoSingleton.getLastHeight() div 4)) / openGLESImageProperties.scaleY
                    openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.25'f32
                    openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.25'f32
                    discard
                else:
                    openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.75'f32
                    openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.75'f32
                    if image.getName().startsWith(this.LEADERBOARD):
                        openGLESImage.openGLESImageTranslate = newOpenGLESDeviceImageTranslate()
                        let openGLESDeviceImageTranslate: OpenGLESDeviceImageTranslate = OpenGLESDeviceImageTranslate(JObject(openGLESImage.openGLESImageTranslate))
                        openGLESDeviceImageTranslate.translateX = float32(float32(-displayInfoSingleton.getLastWidth() div 40)) / openGLESImageProperties.scaleX
                    if image.getName().startsWith(this.LEADERBOARD):
                        discard
                    else:
                        openGLESImageProperties.scaleX = 1.0'f32
                        openGLESImageProperties.scaleY = 1.0'f32
                image = SwtOpenGLESImageBridge.asImage(openGLESImage)
        else:
            if originalImage2.isMutable() and mutable:
                let originalMutableImage: SwtMutableImage = SwtMutableImage(JObject(originalImage2))
                if (not jIsNil(originalMutableImage.getImage())):
                    let imageData2: ImageData = originalMutableImage.image.getImageData()
                    let imageData: ImageData = imageData2.scaledTo(width, height)
                    image = newSwtMutableImage(SwtDeviceComponent.createImage(imageData))
                    discard
                else:
                    image = newSwtMutableImage(originalMutableImage.getName(), newPostLoadSwtMutableImageProcessor(originalMutableImage))
            else:
                let originalImmutableImage: SwtImmutableImage = SwtImmutableImage(JObject(originalImage2))
                if (not jIsNil(originalImmutableImage.getImage())):
                    let imageData2: ImageData = originalImmutableImage.image.getImageData()
                    let imageData: ImageData = imageData2.scaledTo(width, height)
                    image = newSwtImmutableImage(originalImage.getName(), SwtDeviceComponent.createImage(imageData))
                    discard
                else:
                    image = newSwtImmutableImage(originalImmutableImage.getName(), newPostLoadSwtImmutableImageProcessor(originalImmutableImage))
            image = SwtOpenGLESImageBridge.addImage(this.openGLUtil, image)
        return image

method createImageScale*(this: ImageCopyUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, canvasScale: float32, resize: bool): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        if (not this.features.isFeature(this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)):
            this.logUtil.putF(this.NO_COPY, this, this.commonStrings.CONSTRUCTOR)
            return originalImage
        var newWidth: int32 = jToInt32(float64((float32(float32(originalImage.getWidth())) * canvasScale)))
        var newHeight: int32 = jToInt32(float64((float32(float32(originalImage.getHeight())) * canvasScale)))
        if resize:
            if newWidth < newHeight:
                newWidth = newHeight
            if newHeight < newWidth:
                newHeight = newWidth
        let image: JQ_javax_microedition_lcdui_ImageModule.Image = this.createImageWH(originalImage, newWidth, newHeight, true)
        if image.isMutable():
            var originalImageData: ImageData = (JQ_org_eclipse_swt_graphics_ImageModule.Image(JObject(originalImage.getImage()))).getImageData()
            let mutableImage2: SwtMutableImage = SwtMutableImage(JObject(image))
            let halfWidthDelta: int32 = (newWidth -% originalImage.getWidth()) div 2
            let halfHeightDelta: int32 = (newHeight -% originalImage.getHeight()) div 2
            let originalPixelArray: JArray[int32] = newJArray[int32](originalImage.getWidth() *% originalImage.getHeight(), default(int32))
            let newPixelArray: JArray[int32] = newJArray[int32](image.getWidth() *% image.getHeight(), default(int32))
            let width: int32 = originalImage.getWidth()
            let height: int32 = originalImage.getHeight()
            block:
                var i: int32 = 0
                while i < height:
                    defer: i = i +% 1
                    originalImageData.getPixels(0, i, width, originalPixelArray, (i *% width))
            block:
                var index: int32 = halfWidthDelta
                while index < width:
                    defer: index = index +% 1
                    block:
                        var index2: int32 = halfHeightDelta
                        while index2 < height:
                            defer: index2 = index2 +% 1
                            newPixelArray[index +% (index2 *% width)] = originalPixelArray[(index -% halfWidthDelta) +% ((index2 -% halfHeightDelta) *% width)]
            (JQ_org_eclipse_swt_graphics_ImageModule.Image(JObject(mutableImage2.getImage()))).getImageData().setPixels(0, 0, image.getWidth(), newPixelArray, 0)
            return image
        else:
            let originalImmutableImage: SwtImmutableImage = SwtImmutableImage(JObject(image))
            var originalImageData: ImageData = (JQ_org_eclipse_swt_graphics_ImageModule.Image(JObject(originalImage.getImage()))).getImageData()
            let halfWidthDelta: int32 = (newWidth -% originalImage.getWidth()) div 2
            let halfHeightDelta: int32 = (newHeight -% originalImage.getHeight()) div 2
            let originalPixelArray: JArray[int32] = newJArray[int32](originalImage.getWidth() *% originalImage.getHeight(), default(int32))
            let newPixelArray: JArray[int32] = newJArray[int32](image.getWidth() *% image.getHeight(), default(int32))
            let width: int32 = originalImage.getWidth()
            let height: int32 = originalImage.getHeight()
            block:
                var i: int32 = 0
                while i < height:
                    defer: i = i +% 1
                    originalImageData.getPixels(0, i, width, originalPixelArray, (i *% width))
            block:
                var index: int32 = halfWidthDelta
                while index < width:
                    defer: index = index +% 1
                    block:
                        var index2: int32 = halfHeightDelta
                        while index2 < height:
                            defer: index2 = index2 +% 1
                            newPixelArray[index +% (index2 *% width)] = originalPixelArray[(index -% halfWidthDelta) +% ((index2 -% halfHeightDelta) *% width)]
            (JQ_org_eclipse_swt_graphics_ImageModule.Image(JObject(originalImmutableImage.getImage()))).getImageData().setPixels(0, 0, image.getWidth(), newPixelArray, 0)
            return image

when defined(jStaticCheck):
    proc jStaticCheckImageCopyUtil() {.used.} =
        discard ImageCopyUtil.getInstance()
        discard ImageCopyUtil.instance


when defined(jClinits):
    proc jclinitImageCopyUtil*() =
        discard ImageCopyUtil.instance


