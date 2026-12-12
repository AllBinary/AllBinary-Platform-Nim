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
import org/allbinary/image/ImageCache as ImageCacheModule
export ImageCacheModule

#OpenGLESNullImageJavaLibrary
type
    OpenGLImageCacheFactory* = ref object of JObject

proc newOpenGLImageCacheFactory*(): OpenGLImageCacheFactory
proc getInstance*(t: typedesc[OpenGLImageCacheFactory]): ImageCache {.discardable.}
proc init*(t: typedesc[OpenGLImageCacheFactory])


var OpenGLImageCacheFactory_IMAGE_CACHEValue: ImageCache
var OpenGLImageCacheFactory_IMAGE_CACHESet = false
var OpenGLImageCacheFactory_IMAGE_CACHEFailed = false
proc IMAGE_CACHE*(t: typedesc[OpenGLImageCacheFactory]): ImageCache =
    if not OpenGLImageCacheFactory_IMAGE_CACHESet:
        OpenGLImageCacheFactory_IMAGE_CACHESet = true
        try:
            OpenGLImageCacheFactory_IMAGE_CACHEValue = ImageCache.NULL_IMAGE_CACHE
        except JException:
            OpenGLImageCacheFactory_IMAGE_CACHEFailed = true
            raise
    elif OpenGLImageCacheFactory_IMAGE_CACHEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OpenGLImageCacheFactory")
    OpenGLImageCacheFactory_IMAGE_CACHEValue
proc `IMAGE_CACHE=`*(t: typedesc[OpenGLImageCacheFactory], value: ImageCache) =
    OpenGLImageCacheFactory_IMAGE_CACHESet = true
    OpenGLImageCacheFactory_IMAGE_CACHEValue = value


proc initOpenGLImageCacheFactory*(this: OpenGLImageCacheFactory) =
    discard

proc newOpenGLImageCacheFactory*(): OpenGLImageCacheFactory =
    result = jnewNamed(OpenGLImageCacheFactory(), "org.allbinary.image.opengles.OpenGLImageCacheFactory")
    initOpenGLImageCacheFactory(result)

proc getInstance*(t: typedesc[OpenGLImageCacheFactory]): ImageCache {.discardable.} =
        return OpenGLImageCacheFactory.IMAGE_CACHE

proc init*(t: typedesc[OpenGLImageCacheFactory]) =
        if (jIsNil(OpenGLImageCacheFactory.IMAGE_CACHE)):
            discard

when defined(jStaticCheck):
    proc jStaticCheckOpenGLImageCacheFactory() {.used.} =
        discard OpenGLImageCacheFactory.getInstance()
        OpenGLImageCacheFactory.init()
        discard OpenGLImageCacheFactory.IMAGE_CACHE


when defined(jClinits):
    proc jclinitOpenGLImageCacheFactory*() =
        discard OpenGLImageCacheFactory.IMAGE_CACHE


