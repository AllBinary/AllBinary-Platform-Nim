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
    OpenGLESGL11VBOImageFactory* = ref object of OpenGLImageFactory

proc newOpenGLESGL11VBOImageFactory*(): OpenGLESGL11VBOImageFactory
method getInstance*(this: OpenGLESGL11VBOImageFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.}

import org/allbinary/image/opengles/OpenGLESGL10Image as OpenGLESGL10ImageModule
export OpenGLESGL10ImageModule


proc initOpenGLESGL11VBOImageFactory*(this: OpenGLESGL11VBOImageFactory) =
    initOpenGLImageFactory(this)

proc newOpenGLESGL11VBOImageFactory*(): OpenGLESGL11VBOImageFactory =
    result = jnewNamed(OpenGLESGL11VBOImageFactory(), "org.allbinary.image.opengles.OpenGLESGL11VBOImageFactory")
    initOpenGLESGL11VBOImageFactory(result)

method getInstance*(this: OpenGLESGL11VBOImageFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.} =
        return newOpenGLESGL10Image(image, bitmapFactory, textureFactory)

when declared(newOpenGLESGL11VBOImageFactoryHook0):
    newOpenGLESGL11VBOImageFactoryHook0 = proc (): OpenGLImageFactory = newOpenGLESGL11VBOImageFactory()

