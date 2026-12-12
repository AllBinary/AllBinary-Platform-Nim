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
import org/allbinary/image/opengles/OpenGLImageFactory as OpenGLImageFactoryModule
export OpenGLImageFactoryModule

type
    OpenGLESGL11ExtImageFactory* = ref object of OpenGLImageFactory

proc newOpenGLESGL11ExtImageFactory*(): OpenGLESGL11ExtImageFactory
method getInstance*(this: OpenGLESGL11ExtImageFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.}

import org/allbinary/image/opengles/OpenGLESGL11ExtImage as OpenGLESGL11ExtImageModule
export OpenGLESGL11ExtImageModule


proc initOpenGLESGL11ExtImageFactory*(this: OpenGLESGL11ExtImageFactory) =
    initOpenGLImageFactory(this)

proc newOpenGLESGL11ExtImageFactory*(): OpenGLESGL11ExtImageFactory =
    result = jnewNamed(OpenGLESGL11ExtImageFactory(), "org.allbinary.image.opengles.OpenGLESGL11ExtImageFactory")
    initOpenGLESGL11ExtImageFactory(result)

method getInstance*(this: OpenGLESGL11ExtImageFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.} =
        return newOpenGLESGL11ExtImage(image, bitmapFactory, textureFactory)

when declared(newOpenGLESGL11ExtImageFactoryHook0):
    newOpenGLESGL11ExtImageFactoryHook0 = proc (): OpenGLImageFactory = newOpenGLESGL11ExtImageFactory()

