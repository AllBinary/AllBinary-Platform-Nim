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
import org/eclipse/swt/graphics/Image as JQ_org_eclipse_swt_graphics_ImageModule
export JQ_org_eclipse_swt_graphics_ImageModule
import org/allbinary/media/image/ImageSwtRotationUtil as ImageSwtRotationUtilModule
export ImageSwtRotationUtilModule

type
    ImageRotationUtil* = ref object of JObject
        imageSwtRotationUtil*: ImageSwtRotationUtil
        features*: Features

proc newImageRotationUtil*(): ImageRotationUtil
proc initImageRotationUtil*(this: ImageRotationUtil)
proc getInstance*(t: typedesc[ImageRotationUtil]): ImageRotationUtil {.discardable.}
method rotateImage*(this: ImageRotationUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, totalAngle: int32) {.base.}
method createRotatedImage*(this: ImageRotationUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, rotationInDegrees: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}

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
var ImageRotationUtil_instanceFailed = false
proc instance*(t: typedesc[ImageRotationUtil]): ImageRotationUtil =
    if not ImageRotationUtil_instanceSet:
        ImageRotationUtil_instanceSet = true
        try:
            ImageRotationUtil_instanceValue = newImageRotationUtil()
        except JException:
            ImageRotationUtil_instanceFailed = true
            raise
    elif ImageRotationUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ImageRotationUtil")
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
    result = jnewNamed(ImageRotationUtil(), "org.allbinary.media.image.ImageRotationUtil")
    initImageRotationUtil(result)

method rotateImage*(this: ImageRotationUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, totalAngle: int32) {.base.} =
        var originalImage2: JQ_javax_microedition_lcdui_ImageModule.Image = originalImage
        if this.features.isFeature(OpenGLFeatureFactory.getInstance().OPENGL):
            if image.getType() >= OpenGLESImage.TYPE:
                let openGLESImage: OpenGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage(image)
                openGLESImage.openGLESImageProperties.angle = totalAngle
                return
            else:
                PreLogUtil.put(jstr(jstr(jstr("OpenGL but image is: ") & jstr(image)) & jstr(" type: ")) & jstr(image.getType()), this, "rotateImage")
        let originalSwtImage: JQ_org_eclipse_swt_graphics_ImageModule.Image = (JQ_org_eclipse_swt_graphics_ImageModule.Image(JObject(originalImage2.getImage())))
        var gc: GC = nil
        var copySwtImage: JQ_org_eclipse_swt_graphics_ImageModule.Image = nil
        if image.isMutable():
            let swtImage: SwtMutableImage = SwtMutableImage(JObject(image))
            copySwtImage = JQ_org_eclipse_swt_graphics_ImageModule.Image(JObject(swtImage.getImage()))
            gc = swtImage.getGc()
            this.imageSwtRotationUtil.rotateImage(originalSwtImage, copySwtImage, gc, totalAngle)
            discard
        else:
            PreLogUtil.put(jstr("No rotation for: ") & jstr(image.toString()), this, "rotateImage")

method createRotatedImage*(this: ImageRotationUtil, originalImage: JQ_javax_microedition_lcdui_ImageModule.Image, rotationInDegrees: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        return originalImage

when defined(jStaticCheck):
    proc jStaticCheckImageRotationUtil() {.used.} =
        discard ImageRotationUtil.getInstance()
        discard ImageRotationUtil.instance


when defined(jClinits):
    proc jclinitImageRotationUtil*() =
        discard ImageRotationUtil.instance


