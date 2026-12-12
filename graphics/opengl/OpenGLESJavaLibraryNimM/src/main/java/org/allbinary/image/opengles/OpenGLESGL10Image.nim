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
import java/nio/ByteBuffer as ByteBufferModule
export ByteBufferModule
import java/nio/ByteOrder as ByteOrderModule
export ByteOrderModule
import java/nio/FloatBuffer as FloatBufferModule
export FloatBufferModule
import javax/microedition/khronos/opengles/GL as GLModule
export GLModule
import javax/microedition/khronos/opengles/GL10 as GL10Module
export GL10Module
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/platform/graphics/PlatformBitmapBaseFactory as PlatformBitmapBaseFactoryModule
export PlatformBitmapBaseFactoryModule
import org/allbinary/platform/opengles/PlatformTextureBaseFactory as PlatformTextureBaseFactoryModule
export PlatformTextureBaseFactoryModule
import org/allbinary/image/opengles/OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1 as OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1Module
export OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1Module
import org/allbinary/image/opengles/OpenGLESImage as OpenGLESImageModule
export OpenGLESImageModule
import org/allbinary/image/opengles/OpenGLESImageDraw as OpenGLESImageDrawModule
export OpenGLESImageDrawModule

type
    OpenGLESGL10Image* = ref object of OpenGLESImage
        textureVertexFloatBuffer*: FloatBuffer
        realOpenGLESImageDraw*: OpenGLESImageDraw
        openGLESImageDraw*: OpenGLESImageDraw

proc newOpenGLESGL10Image*(image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): OpenGLESGL10Image
proc initOpenGLESGL10Image*(this: OpenGLESGL10Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory)
method initVertices*(this: OpenGLESGL10Image) {.base.}
method set*(this: OpenGLESGL10Image, gl: GL)
method drawRegion*(this: OpenGLESGL10Image, gl: GL10, viewHeight: int32, x_src: float32, y_src: float32, width: float32, height: float32, x: int32, y: int32, z: int32)
method draw*(this: OpenGLESGL10Image, gl: GL10, x: int32, y: int32, z: int32)

import org/allbinary/graphics/displayable/DisplayInfoSingleton as DisplayInfoSingletonModule
export DisplayInfoSingletonModule
import org/allbinary/graphics/opengles/OpenGLLogUtil as OpenGLLogUtilModule
export OpenGLLogUtilModule
import org/allbinary/opengles/GLUtil as GLUtilModule
export GLUtilModule
import org/allbinary/image/opengles/OpenGLESImageProperties as OpenGLESImagePropertiesModule
export OpenGLESImagePropertiesModule
import org/allbinary/image/opengles/OpenGLESImageProcessor as OpenGLESImageProcessorModule
export OpenGLESImageProcessorModule


# Java field initializers run after the base initializer
proc initFieldsOpenGLESGL10Image(this: OpenGLESGL10Image) =
    this.textureVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 *% 2).order(ByteOrder.nativeOrder()).asFloatBuffer()
    this.realOpenGLESImageDraw = newOpenGLESGL10Image_Anon_realOpenGLESImageDraw_1(this)
    this.openGLESImageDraw = OpenGLESImageDraw.getInstance()
    discard

proc initOpenGLESGL10Image*(this: OpenGLESGL10Image, image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory) =
        initOpenGLESImage(this, image, bitmapFactory, textureFactory)
        this.initFieldsOpenGLESGL10Image()
        this.initVertices()

proc newOpenGLESGL10Image*(image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): OpenGLESGL10Image =
    result = jnewNamed(OpenGLESGL10Image(), "org.allbinary.image.opengles.OpenGLESGL10Image")
    initOpenGLESGL10Image(result, image, bitmapFactory, textureFactory)

method initVertices*(this: OpenGLESGL10Image) {.base.} =
        this.textureVertexFloatBuffer.put(0.0'f32)
        this.textureVertexFloatBuffer.put(1.0'f32)
        this.textureVertexFloatBuffer.put(1.0'f32)
        this.textureVertexFloatBuffer.put(1.0'f32)
        this.textureVertexFloatBuffer.put(0.0'f32)
        this.textureVertexFloatBuffer.put(0.0'f32)
        this.textureVertexFloatBuffer.put(1.0'f32)
        this.textureVertexFloatBuffer.put(0.0'f32)
        this.textureVertexFloatBuffer.rewind()

method set*(this: OpenGLESGL10Image, gl: GL) =
        let gl10: GL10 = GL10(JObject(gl))
        if procCall(OpenGLESImage(this).initTexture(gl10)):
            this.textureFactory.load(gl10, GL10.GL_TEXTURE_2D, 0, this, 0, true)
            gl10.glDisable(GL10.GL_TEXTURE_2D)
            this.openGLESImageDraw = this.realOpenGLESImageDraw
            OpenGLLogUtil.getInstance().logError(gl10, this)

method drawRegion*(this: OpenGLESGL10Image, gl: GL10, viewHeight: int32, x_src: float32, y_src: float32, width: float32, height: float32, x: int32, y: int32, z: int32) =
        this.openGLESImageDraw.drawRegion(gl, viewHeight, x_src, y_src, width, height, x, y, z)

method draw*(this: OpenGLESGL10Image, gl: GL10, x: int32, y: int32, z: int32) =
        this.openGLESImageDraw.draw(gl, x, y, z)

when declared(newOpenGLESGL10ImageHook3):
    newOpenGLESGL10ImageHook3 = proc (image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): OpenGLESImage = newOpenGLESGL10Image(image, bitmapFactory, textureFactory)

