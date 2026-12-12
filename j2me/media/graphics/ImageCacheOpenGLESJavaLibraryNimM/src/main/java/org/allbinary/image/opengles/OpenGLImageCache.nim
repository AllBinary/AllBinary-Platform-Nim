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
import java/io/InputStream as InputStreamModule
export InputStreamModule
import javax/microedition/khronos/opengles/GL10 as GL10Module
export GL10Module
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/graphics/opengles/renderer/AllBinaryRendererBase3 as AllBinaryRendererBase3Module
export AllBinaryRendererBase3Module
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/image/ImageCache as ImageCacheModule
export ImageCacheModule
import org/allbinary/image/PreResourceImageUtil as PreResourceImageUtilModule
export PreResourceImageUtilModule
import org/allbinary/thread/SynchObject as SynchObjectModule
export SynchObjectModule

#ImageCacheOpenGLESJavaLibrary
type
    OpenGLImageCache* = ref object of ImageCache
        imageCache*: ImageCache
        preResourceImageUtil*: PreResourceImageUtil
        gl*: GL10
        lockOfOpenGLImageCache*: SynchObject
        list*: BasicArrayList
        renderer*: AllBinaryRendererBase3

proc newOpenGLImageCache*(): OpenGLImageCache
proc initOpenGLImageCache*(this: OpenGLImageCache)
method addListener*(this: OpenGLImageCache, renderer: JObject)
method update*(this: OpenGLImageCache, gl: GL10) {.base.}
method createImage*(this: OpenGLImageCache, caller: string, width: int32, height: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.}
method createImageFromInputStream*(this: OpenGLImageCache, key: JObject, inputStream: InputStream): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.}
method getGlP*(this: OpenGLImageCache): GL10 {.base, discardable.}
method init*(this: OpenGLImageCache, image: JQ_javax_microedition_lcdui_ImageModule.Image)

import javax/microedition/lcdui/NullImage as NullImageModule
export NullImageModule
import org/allbinary/device/NullGL10 as NullGL10Module
export NullGL10Module
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/image/ImageCacheFactory as ImageCacheFactoryModule
export ImageCacheFactoryModule
import org/allbinary/image/opengles/OpenGLESImage as OpenGLESImageModule
export OpenGLESImageModule


# Java field initializers run after the base initializer
proc initFieldsOpenGLImageCache(this: OpenGLImageCache) =
    this.imageCache = ImageCacheFactory.getInstance()
    this.preResourceImageUtil = PreResourceImageUtil.getInstance()
    this.gl = NullGL10.NULL_GL10Static
    this.lockOfOpenGLImageCache = newSynchObject()
    this.list = newBasicArrayListD()
    this.renderer = newAllBinaryRendererBase3()
    discard

proc initOpenGLImageCache*(this: OpenGLImageCache) =
        initImageCache(this)
        this.initFieldsOpenGLImageCache()
        discard

proc newOpenGLImageCache*(): OpenGLImageCache =
    result = jnewNamed(OpenGLImageCache(), "org.allbinary.image.opengles.OpenGLImageCache")
    initOpenGLImageCache(result)

method addListener*(this: OpenGLImageCache, renderer: JObject) =
        this.renderer = AllBinaryRendererBase3(JObject(renderer))

method update*(this: OpenGLImageCache, gl: GL10) {.base.} =
        this.gl = gl
        block:
            block:
                var index: int32 = this.list.size() -% 1
                while index >= 0:
                    defer: index = index -% 1
                    var openGLESImage: OpenGLESImage = (OpenGLESImage(JObject(this.list.objectArray[index])))
                    if (not jSame(openGLESImage, OpenGLESImage.NULL_OPENGL_IMAGE)):
                        openGLESImage.set(gl)

method createImage*(this: OpenGLImageCache, caller: string, width: int32, height: int32): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.} =
        var width = width
        var height = height
        var textureSize: int32 = width
        if height > width:
            textureSize = height
        while (textureSize mod 4) != 0:
            textureSize = textureSize +% 1
        width = textureSize
        height = textureSize
        let image2: JQ_javax_microedition_lcdui_ImageModule.Image = this.imageCache.get(caller, width, height)
        let image: JQ_javax_microedition_lcdui_ImageModule.Image = this.preResourceImageUtil.encapsulate(image2)
        block:
            if (not jSame(image, NullImage.NULL_IMAGEStatic)):
                this.list.add(image)
        return image

method createImageFromInputStream*(this: OpenGLImageCache, key: JObject, inputStream: InputStream): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.} =
        let cachedImage: JQ_javax_microedition_lcdui_ImageModule.Image = this.imageCache.getWithKey(key)
        let image: JQ_javax_microedition_lcdui_ImageModule.Image = this.preResourceImageUtil.encapsulate(cachedImage)
        block:
            if (not jSame(image, NullImage.NULL_IMAGEStatic)):
                this.list.add(image)
        return image

method getGlP*(this: OpenGLImageCache): GL10 {.base, discardable.} =
        return this.gl

method init*(this: OpenGLImageCache, image: JQ_javax_microedition_lcdui_ImageModule.Image) =
        try:
            block:
                if this.list.contains(image):
                    raise newJException("RuntimeException", "")
                this.list.add(image)
            this.renderer.add(image)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e)

when declared(newOpenGLImageCacheHook0):
    newOpenGLImageCacheHook0 = proc (): ImageCache = newOpenGLImageCache()

