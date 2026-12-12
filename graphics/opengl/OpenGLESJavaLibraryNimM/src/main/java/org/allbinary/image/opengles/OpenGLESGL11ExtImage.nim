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
import org/allbinary/graphics/displayable/event/DisplayChangeEvent as DisplayChangeEventModule
export DisplayChangeEventModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/platform/graphics/PlatformBitmapBaseFactory as PlatformBitmapBaseFactoryModule
export PlatformBitmapBaseFactoryModule
import org/allbinary/platform/opengles/PlatformTextureBaseFactory as PlatformTextureBaseFactoryModule
export PlatformTextureBaseFactoryModule
import org/allbinary/image/opengles/OpenGLESImage as OpenGLESImageModule
export OpenGLESImageModule

#Many devices don't support this even though it is supposed to
type
    OpenGLESGL11ExtImage* = ref object of OpenGLESImage
        logUtilOfOpenGLESGL11ExtImage*: LogUtil
        a*: int32
        rectangle*: JArray[int32]

proc newOpenGLESGL11ExtImage*(image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): OpenGLESGL11ExtImage
proc initOpenGLESGL11ExtImage*(this: OpenGLESGL11ExtImage, image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory)
method onDisplayChangeEvent*(this: OpenGLESGL11ExtImage, displayChangeEvent: DisplayChangeEvent) {.base.}
method set*(this: OpenGLESGL11ExtImage, gl: GL)
method draw*(this: OpenGLESGL11ExtImage, gl: GL10, x: int32, y: int32, z: int32)

import javax/microedition/khronos/opengles/GL11 as GL11Module
export GL11Module
import javax/microedition/khronos/opengles/GL11Ext as GL11ExtModule
export GL11ExtModule
import org/allbinary/graphics/displayable/DisplayInfoSingleton as DisplayInfoSingletonModule
export DisplayInfoSingletonModule
import org/allbinary/graphics/opengles/OpenGLLogUtil as OpenGLLogUtilModule
export OpenGLLogUtilModule


# Java field initializers run after the base initializer
proc initFieldsOpenGLESGL11ExtImage(this: OpenGLESGL11ExtImage) =
    this.logUtilOfOpenGLESGL11ExtImage = LogUtil.getInstance()
    this.a = 0
    
    discard

proc initOpenGLESGL11ExtImage*(this: OpenGLESGL11ExtImage, image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory) =
        initOpenGLESImage(this, image, bitmapFactory, textureFactory)
        this.initFieldsOpenGLESGL11ExtImage()
        this.onDisplayChangeEvent(DisplayInfoSingleton.getInstance().displayChangeEvent)
        this.rectangle = newJArrayFrom[int32]([0, this.getHeight(), this.getWidth(), -this.getHeight()])

proc newOpenGLESGL11ExtImage*(image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): OpenGLESGL11ExtImage =
    result = jnewNamed(OpenGLESGL11ExtImage(), "org.allbinary.image.opengles.OpenGLESGL11ExtImage")
    initOpenGLESGL11ExtImage(result, image, bitmapFactory, textureFactory)

method onDisplayChangeEvent*(this: OpenGLESGL11ExtImage, displayChangeEvent: DisplayChangeEvent) {.base.} =
        try:
            this.logUtilOfOpenGLESGL11ExtImage.putF(this.commonStrings.START, this, "onResize")
            this.a = DisplayInfoSingleton.getInstance().getLastHeight() -% this.getHeight()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtilOfOpenGLESGL11ExtImage.put(this.commonStrings.EXCEPTION, this, "onResize", e)

method set*(this: OpenGLESGL11ExtImage, gl: GL) =
        this.onDisplayChangeEvent(DisplayInfoSingleton.getInstance().displayChangeEvent)
        let gl11: GL11 = GL11(JObject(gl))
        if procCall(OpenGLESImage(this).initTexture(gl11)):
            this.textureFactory.load(gl11, GL10.GL_TEXTURE_2D, 0, this, 0, true)
            gl11.glTexParameteriv(GL10.GL_TEXTURE_2D, GL11Ext.GL_TEXTURE_CROP_RECT_OES, this.rectangle, 0)
            gl11.glDisable(GL10.GL_TEXTURE_2D)
            OpenGLLogUtil.getInstance().logError(gl11, this)

method draw*(this: OpenGLESGL11ExtImage, gl: GL10, x: int32, y: int32, z: int32) =
        gl.glEnable(GL10.GL_TEXTURE_2D)
        gl.glBindTexture(GL10.GL_TEXTURE_2D, this.openGLESImageProperties.textureID)
        let gl11Ext: GL11Ext = GL11Ext(JObject(gl))
        gl11Ext.glDrawTexfOES(float32(x), float32((this.a -% y)), float32(z), float32(this.getWidth()), float32(this.getHeight()))
        gl.glDisable(GL10.GL_TEXTURE_2D)

when declared(newOpenGLESGL11ExtImageHook3):
    newOpenGLESGL11ExtImageHook3 = proc (image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): OpenGLESImage = newOpenGLESGL11ExtImage(image, bitmapFactory, textureFactory)

