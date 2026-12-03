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
import javax/microedition/lcdui/Image as ImageModule
export ImageModule
import org/allbinary/platform/graphics/PlatformBitmapBaseFactory as PlatformBitmapBaseFactoryModule
export PlatformBitmapBaseFactoryModule
import org/allbinary/platform/opengles/PlatformTextureBaseFactory as PlatformTextureBaseFactoryModule
export PlatformTextureBaseFactoryModule
import org/allbinary/image/opengles/OpenGLImageFactory as OpenGLImageFactoryModule
export OpenGLImageFactoryModule

type
    OpenGLESGL10ImageFactory* = ref object of OpenGLImageFactory

proc newOpenGLESGL10ImageFactory*(): OpenGLESGL10ImageFactory
method getInstance*(this: OpenGLESGL10ImageFactory, image: Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): Image {.discardable.}

import org/allbinary/image/opengles/OpenGLESGL10Image as OpenGLESGL10ImageModule
export OpenGLESGL10ImageModule


proc initOpenGLESGL10ImageFactory*(this: OpenGLESGL10ImageFactory) =
    initOpenGLImageFactory(this)

proc newOpenGLESGL10ImageFactory*(): OpenGLESGL10ImageFactory =
    result = OpenGLESGL10ImageFactory()
    initOpenGLESGL10ImageFactory(result)

method getInstance*(this: OpenGLESGL10ImageFactory, image: Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): Image {.discardable.} =
        return newOpenGLESGL10Image(image, bitmapFactory, textureFactory)

when declared(newOpenGLESGL10ImageFactoryHook0):
    newOpenGLESGL10ImageFactoryHook0 = proc (): OpenGLImageFactory = newOpenGLESGL10ImageFactory()

