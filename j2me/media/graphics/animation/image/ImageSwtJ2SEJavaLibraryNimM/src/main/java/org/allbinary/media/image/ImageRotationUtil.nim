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
import javax/microedition/lcdui/Image as ImageModule
export ImageModule
import org/allbinary/game/configuration/feature/Features as FeaturesModule
export FeaturesModule
import org/allbinary/media/image/ImageSwtRotationUtil as ImageSwtRotationUtilModule
export ImageSwtRotationUtilModule

type
    ImageRotationUtil* = ref object of JObject
        imageSwtRotationUtil*: ImageSwtRotationUtil
        features*: Features

proc newImageRotationUtil*(): ImageRotationUtil
proc initImageRotationUtil*(this: ImageRotationUtil)
proc getInstance*(t: typedesc[ImageRotationUtil]): ImageRotationUtil {.discardable.}
method rotateImage*(this: ImageRotationUtil, originalImage: Image, image: Image, totalAngle: int32) {.base.}
method createRotatedImage*(this: ImageRotationUtil, originalImage: Image, rotationInDegrees: int32): Image {.base, discardable.}

import org/allbinary/graphics/opengles/OpenGLFeatureFactory as OpenGLFeatureFactoryModule
export OpenGLFeatureFactoryModule
import org/allbinary/image/opengles/OpenGLESImage as OpenGLESImageModule
export OpenGLESImageModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/eclipse/swt/graphics/GC as GCModule
export GCModule
import org/microemu/device/swt/SwtMutableImage as SwtMutableImageModule
export SwtMutableImageModule
import org/allbinary/media/image/SwtOpenGLESImageBridge as SwtOpenGLESImageBridgeModule
export SwtOpenGLESImageBridgeModule

var ImageRotationUtil_instanceValue: ImageRotationUtil
var ImageRotationUtil_instanceSet = false
proc instance*(t: typedesc[ImageRotationUtil]): ImageRotationUtil =
    if not ImageRotationUtil_instanceSet:
        ImageRotationUtil_instanceSet = true
        ImageRotationUtil_instanceValue = newImageRotationUtil()
    ImageRotationUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsImageRotationUtil(this: ImageRotationUtil) =
    this.imageSwtRotationUtil = ImageSwtRotationUtil.getInstance()
    this.features = Features.getInstance()
    discard

proc getInstance*(t: typedesc[ImageRotationUtil]): ImageRotationUtil {.discardable.} =
        return ImageRotationUtil.instance

proc initImageRotationUtil*(this: ImageRotationUtil) =
        this.initFieldsImageRotationUtil()
        discard

proc newImageRotationUtil*(): ImageRotationUtil =
    result = ImageRotationUtil()
    initImageRotationUtil(result)

method rotateImage*(this: ImageRotationUtil, originalImage: Image, image: Image, totalAngle: int32) {.base.} =
        var originalImage2: Image = originalImage
        if this.features.isFeature(OpenGLFeatureFactory.getInstance().OPENGL):
            if image.getType() >= OpenGLESImage.TYPE:
                let openGLESImage: OpenGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(image)
                openGLESImage.openGLESImageProperties.angle = totalAngle
                return
            else:
                PreLogUtil.put(jstr(jstr(jstr("OpenGL but image is: ") & jstr(image)) & jstr(" type: ")) & jstr(image.getType()), this, "rotateImage")
        let originalSwtImage: Image = (Image(JObject(originalImage2.getImage())))
        var gc: GC = nil
        var copySwtImage: Image = nil
        if image.isMutable():
            let swtImage: SwtMutableImage = SwtMutableImage(JObject(image))
            copySwtImage = Image(JObject(swtImage.getImage()))
            gc = swtImage.getGc()
            this.imageSwtRotationUtil.rotateImage(originalSwtImage, copySwtImage, gc, totalAngle)
            discard
        else:
            PreLogUtil.put(jstr("No rotation for: ") & jstr(image.toString()), this, "rotateImage")

method createRotatedImage*(this: ImageRotationUtil, originalImage: Image, rotationInDegrees: int32): Image {.base, discardable.} =
        return originalImage

