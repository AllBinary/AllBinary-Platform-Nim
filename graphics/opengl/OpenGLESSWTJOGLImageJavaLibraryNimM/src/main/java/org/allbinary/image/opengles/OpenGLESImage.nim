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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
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
import org/allbinary/image/opengles/OpenGLESImageProcessor as OpenGLESImageProcessorModule
export OpenGLESImageProcessorModule
import org/allbinary/image/opengles/OpenGLESImageTranslate as OpenGLESImageTranslateModule
export OpenGLESImageTranslateModule
import org/allbinary/image/opengles/OpenGLESImageProperties as OpenGLESImagePropertiesModule
export OpenGLESImagePropertiesModule

#OpenGLESSWTJOGLImageJavaLibrary
type
    OpenGLESImage* = ref object of JQ_javax_microedition_lcdui_ImageModule.Image
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        textureFactory*: PlatformTextureBaseFactory
        openGLBitmap*: PlatformBitmapBase
        imageProcessor*: OpenGLESImageProcessor
        openGLESImageTranslate*: OpenGLESImageTranslate
        openGLESImageProperties*: OpenGLESImageProperties

converter jAsOpenGLSurfaceChangedInterface*(value: OpenGLESImage): OpenGLSurfaceChangedInterface = cast[OpenGLSurfaceChangedInterface](value)
proc newOpenGLESImage*(image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): OpenGLESImage
proc initOpenGLESImage*(this: OpenGLESImage, image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory)
method getHeight*(this: OpenGLESImage): int32 {.discardable.}
method getWidth*(this: OpenGLESImage): int32 {.discardable.}
method set*(this: OpenGLESImage, gl: GL) {.base.}
method initTexture*(this: OpenGLESImage, gl: GL10): bool {.base, discardable.}
method drawRegion*(this: OpenGLESImage, gl: GL10, viewHeight: int32, x_src: float32, y_src: float32, width: float32, height: float32, x: int32, y: int32, z: int32) {.base.}
method draw*(this: OpenGLESImage, gl: GL10, x: int32, y: int32, z: int32) {.base.}
method getType*(this: OpenGLESImage): int32 {.discardable.}
method toString*(this: OpenGLESImage): string {.discardable.}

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
import javax/microedition/lcdui/OpenGLESPostLoadPlatformImage as OpenGLESPostLoadPlatformImageModule
export OpenGLESPostLoadPlatformImageModule
import javax/microedition/lcdui/PostLoadImageProcessor as PostLoadImageProcessorModule
export PostLoadImageProcessorModule
import org/allbinary/graphics/GraphicsStrings as GraphicsStringsModule
export GraphicsStringsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/image/opengles/OpenGLImageCacheFactory as OpenGLImageCacheFactoryModule
export OpenGLImageCacheFactoryModule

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
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    this.imageProcessor = OpenGLESImageProcessor.getInstance()
    this.openGLESImageTranslate = OpenGLESImageTranslate.getInstance()
    this.openGLESImageProperties = newOpenGLESImageProperties()
    discard

proc initOpenGLESImage*(this: OpenGLESImage, image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory) =
        initImage(this, image.getName(), PostLoadImageProcessor.NULL_POST_LOAD_IMAGE_PROCESSOR)
        this.initFieldsOpenGLESImage()
        this.openGLBitmap = bitmapFactory.createBitmap(image)
        this.textureFactory = textureFactory
        OpenGLImageCacheFactory.getInstance().init(this)
        this.platformImage = OpenGLESPostLoadPlatformImage.getInstance()

proc newOpenGLESImage*(image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): OpenGLESImage =
    result = jnewNamed(OpenGLESImage(), "org.allbinary.image.opengles.OpenGLESImage")
    initOpenGLESImage(result, image, bitmapFactory, textureFactory)

method getHeight*(this: OpenGLESImage): int32 {.discardable.} =
        return int32((this.openGLBitmap.getHeight() * this.openGLESImageProperties.scaleY2))

method getWidth*(this: OpenGLESImage): int32 {.discardable.} =
        return int32((this.openGLBitmap.getWidth() * this.openGLESImageProperties.scaleX2))

method set*(this: OpenGLESImage, gl: GL) {.base.} =
        raise newJException("Exception", this.commonStrings.NOT_IMPLEMENTED)

method initTexture*(this: OpenGLESImage, gl: GL10): bool {.base, discardable.} =
        if (not OpenGLESImage.texture2dList.contains(this)):
            OpenGLESImage.texture2dList.add(this)
            let textures: JArray[int32] = newJArray[int32](1, default(int32))
            gl.glEnable(GL10.GL_TEXTURE_2D)
            if this.openGLESImageProperties.textureID != -1:
                textures[0] = this.openGLESImageProperties.textureID
                gl.glDeleteTextures(1, textures, 0)
            gl.glGenTextures(1, textures, 0)
            this.openGLESImageProperties.textureID = textures[0]
            gl.glBindTexture(GL10.GL_TEXTURE_2D, this.openGLESImageProperties.textureID)
            gl.glTexParameterf(GL10.GL_TEXTURE_2D, GL10.GL_TEXTURE_MIN_FILTER, float32(GL10.GL_NEAREST))
            gl.glTexParameterf(GL10.GL_TEXTURE_2D, GL10.GL_TEXTURE_WRAP_S, float32(GL10.GL_CLAMP_TO_EDGE))
            gl.glTexParameterf(GL10.GL_TEXTURE_2D, GL10.GL_TEXTURE_WRAP_T, float32(GL10.GL_CLAMP_TO_EDGE))
            return true
        return false

method drawRegion*(this: OpenGLESImage, gl: GL10, viewHeight: int32, x_src: float32, y_src: float32, width: float32, height: float32, x: int32, y: int32, z: int32) {.base.} =
        discard

method draw*(this: OpenGLESImage, gl: GL10, x: int32, y: int32, z: int32) {.base.} =
        discard

method getType*(this: OpenGLESImage): int32 {.discardable.} =
        return OpenGLESImage.TYPE

method toString*(this: OpenGLESImage): string {.discardable.} =
        let graphicsStrings: GraphicsStrings = GraphicsStrings.getInstance()
        return newStringMaker().append(this.getName()).append(procCall(Image(this).toString())).append(graphicsStrings.OPACITY).appendfloat(this.openGLESImageProperties.alphaf).toString()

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

