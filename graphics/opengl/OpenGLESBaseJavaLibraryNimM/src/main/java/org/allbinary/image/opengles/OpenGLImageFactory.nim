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
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/platform/graphics/PlatformBitmapBaseFactory as PlatformBitmapBaseFactoryModule
export PlatformBitmapBaseFactoryModule
import org/allbinary/platform/opengles/PlatformTextureBaseFactory as PlatformTextureBaseFactoryModule
export PlatformTextureBaseFactoryModule

type
    OpenGLImageFactory* = ref object of JObject

proc newOpenGLImageFactory*(): OpenGLImageFactory
method getInstance*(this: OpenGLImageFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.}


var OpenGLImageFactory_NULL_OPENGL_IMAGE_FACTORYValue: OpenGLImageFactory
var OpenGLImageFactory_NULL_OPENGL_IMAGE_FACTORYSet = false
var OpenGLImageFactory_NULL_OPENGL_IMAGE_FACTORYFailed = false
proc NULL_OPENGL_IMAGE_FACTORY*(t: typedesc[OpenGLImageFactory]): OpenGLImageFactory =
    if not OpenGLImageFactory_NULL_OPENGL_IMAGE_FACTORYSet:
        OpenGLImageFactory_NULL_OPENGL_IMAGE_FACTORYSet = true
        try:
            OpenGLImageFactory_NULL_OPENGL_IMAGE_FACTORYValue = newOpenGLImageFactory()
        except JException:
            OpenGLImageFactory_NULL_OPENGL_IMAGE_FACTORYFailed = true
            raise
    elif OpenGLImageFactory_NULL_OPENGL_IMAGE_FACTORYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OpenGLImageFactory")
    OpenGLImageFactory_NULL_OPENGL_IMAGE_FACTORYValue
proc `NULL_OPENGL_IMAGE_FACTORY=`*(t: typedesc[OpenGLImageFactory], value: OpenGLImageFactory) =
    OpenGLImageFactory_NULL_OPENGL_IMAGE_FACTORYSet = true
    OpenGLImageFactory_NULL_OPENGL_IMAGE_FACTORYValue = value


proc initOpenGLImageFactory*(this: OpenGLImageFactory) =
    discard

proc newOpenGLImageFactory*(): OpenGLImageFactory =
    result = jnewNamed(OpenGLImageFactory(), "org.allbinary.image.opengles.OpenGLImageFactory")
    initOpenGLImageFactory(result)

method getInstance*(this: OpenGLImageFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): JQ_javax_microedition_lcdui_ImageModule.Image {.base, discardable.} =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckOpenGLImageFactory() {.used.} =
        discard OpenGLImageFactory.NULL_OPENGL_IMAGE_FACTORY


when defined(jClinits):
    proc jclinitOpenGLImageFactory*() =
        discard OpenGLImageFactory.NULL_OPENGL_IMAGE_FACTORY


