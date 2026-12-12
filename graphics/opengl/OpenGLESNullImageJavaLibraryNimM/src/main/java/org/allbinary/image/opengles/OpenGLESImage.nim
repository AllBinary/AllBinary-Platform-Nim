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
# package org.allbinary.image.opengles

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/khronos/opengles/GL as GLModule
export GLModule
import javax/microedition/khronos/opengles/GL10 as GL10Module
export GL10Module
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/platform/graphics/PlatformBitmapBase as PlatformBitmapBaseModule
export PlatformBitmapBaseModule
import org/allbinary/platform/graphics/PlatformBitmapBaseFactory as PlatformBitmapBaseFactoryModule
export PlatformBitmapBaseFactoryModule
import org/allbinary/platform/opengles/PlatformTextureBaseFactory as PlatformTextureBaseFactoryModule
export PlatformTextureBaseFactoryModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/image/opengles/OpenGLSurfaceChangedInterface as OpenGLSurfaceChangedInterfaceModule
export OpenGLSurfaceChangedInterfaceModule
import org/allbinary/image/opengles/OpenGLESImageProperties as OpenGLESImagePropertiesModule
export OpenGLESImagePropertiesModule
import org/allbinary/image/opengles/OpenGLESImageProcessor as OpenGLESImageProcessorModule
export OpenGLESImageProcessorModule
import org/allbinary/image/opengles/OpenGLESImageTranslate as OpenGLESImageTranslateModule
export OpenGLESImageTranslateModule

#OpenGLESNullImageJavaLibrary
type
    OpenGLESImage* = ref object of JQ_javax_microedition_lcdui_ImageModule.Image
        commonStrings*: CommonStrings
        textureFactory*: PlatformTextureBaseFactory
        openGLBitmap*: PlatformBitmapBase
        openGLESImageProperties*: OpenGLESImageProperties
        imageProcessor*: OpenGLESImageProcessor
        openGLESImageTranslate*: OpenGLESImageTranslate

converter jAsOpenGLSurfaceChangedInterface*(value: OpenGLESImage): OpenGLSurfaceChangedInterface = cast[OpenGLSurfaceChangedInterface](value)
proc newOpenGLESImage*(image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): OpenGLESImage
proc initOpenGLESImage*(this: OpenGLESImage, image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory)
method set*(this: OpenGLESImage, gl: GL)
method initTexture*(this: OpenGLESImage, gl: GL10): bool {.base, discardable.}
method drawRegion*(this: OpenGLESImage, gl: GL10, viewHeight: int32, x_src: float32, y_src: float32, width: float32, height: float32, x: int32, y: int32, z: int32) {.base.}
method draw*(this: OpenGLESImage, gl: GL10, x: int32, y: int32, z: int32) {.base.}
method getType*(this: OpenGLESImage): int32 {.discardable.}

var OpenGLESImage_TYPEValue: int32
var OpenGLESImage_TYPESet = false
var OpenGLESImage_TYPEFailed = false
proc TYPE*(t: typedesc[OpenGLESImage]): int32 =
    if not OpenGLESImage_TYPESet:
        OpenGLESImage_TYPESet = true
        try:
            OpenGLESImage_TYPEValue = 4
        except JException:
            OpenGLESImage_TYPEFailed = true
            raise
    elif OpenGLESImage_TYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OpenGLESImage")
    OpenGLESImage_TYPEValue

import javax/microedition/lcdui/NullImage as NullImageModule
export NullImageModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule

var OpenGLESImage_NULL_OPENGL_IMAGEValue: OpenGLESImage
var OpenGLESImage_NULL_OPENGL_IMAGESet = false
var OpenGLESImage_NULL_OPENGL_IMAGEFailed = false
proc NULL_OPENGL_IMAGE*(t: typedesc[OpenGLESImage]): OpenGLESImage =
    if not OpenGLESImage_NULL_OPENGL_IMAGESet:
        OpenGLESImage_NULL_OPENGL_IMAGESet = true
        try:
            OpenGLESImage_NULL_OPENGL_IMAGEValue = newOpenGLESImage(NullImage.NULL_IMAGEStatic, PlatformBitmapBaseFactory.NULL_PLATFORM_BITMAP_BASE_FACTORY, PlatformTextureBaseFactory.NULL_PLATFORM_TEXTURE_BASE_FACTORY)
        except JException:
            OpenGLESImage_NULL_OPENGL_IMAGEFailed = true
            raise
    elif OpenGLESImage_NULL_OPENGL_IMAGEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OpenGLESImage")
    OpenGLESImage_NULL_OPENGL_IMAGEValue

var OpenGLESImage_texture2dListValue: BasicArrayList
var OpenGLESImage_texture2dListSet = false
var OpenGLESImage_texture2dListFailed = false
proc texture2dList*(t: typedesc[OpenGLESImage]): BasicArrayList =
    if not OpenGLESImage_texture2dListSet:
        OpenGLESImage_texture2dListSet = true
        try:
            OpenGLESImage_texture2dListValue = newBasicArrayListD()
        except JException:
            OpenGLESImage_texture2dListFailed = true
            raise
    elif OpenGLESImage_texture2dListFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OpenGLESImage")
    OpenGLESImage_texture2dListValue


# Java field initializers run after the base initializer
proc initFieldsOpenGLESImage(this: OpenGLESImage) =
    this.commonStrings = CommonStrings.getInstance()
    
    
    this.openGLESImageProperties = newOpenGLESImageProperties()
    this.imageProcessor = OpenGLESImageProcessor.getInstance()
    this.openGLESImageTranslate = OpenGLESImageTranslate.getInstance()
    discard

proc initOpenGLESImage*(this: OpenGLESImage, image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory) =
        initImage(this)
        this.initFieldsOpenGLESImage()
        this.openGLBitmap = bitmapFactory.createBitmap(image)
        this.textureFactory = textureFactory

proc newOpenGLESImage*(image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): OpenGLESImage =
    result = jnewNamed(OpenGLESImage(), "org.allbinary.image.opengles.OpenGLESImage")
    initOpenGLESImage(result, image, bitmapFactory, textureFactory)

method set*(this: OpenGLESImage, gl: GL) =
        raise newJException("Exception", this.commonStrings.NOT_IMPLEMENTED)

method initTexture*(this: OpenGLESImage, gl: GL10): bool {.base, discardable.} =
        return false

method drawRegion*(this: OpenGLESImage, gl: GL10, viewHeight: int32, x_src: float32, y_src: float32, width: float32, height: float32, x: int32, y: int32, z: int32) {.base.} =
        discard

method draw*(this: OpenGLESImage, gl: GL10, x: int32, y: int32, z: int32) {.base.} =
        discard

method getType*(this: OpenGLESImage): int32 {.discardable.} =
        return OpenGLESImage.TYPE

when defined(jStaticCheck):
    proc jStaticCheckOpenGLESImage() {.used.} =
        discard OpenGLESImage.NULL_OPENGL_IMAGE
        discard OpenGLESImage.texture2dList


when defined(jClinits):
    proc jclinitOpenGLESImage*() =
        discard OpenGLESImage.NULL_OPENGL_IMAGE
        discard OpenGLESImage.texture2dList


when declared(newOpenGLESImageHook3):
    newOpenGLESImageHook3 = proc (image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): Image = newOpenGLESImage(image, bitmapFactory, textureFactory)

