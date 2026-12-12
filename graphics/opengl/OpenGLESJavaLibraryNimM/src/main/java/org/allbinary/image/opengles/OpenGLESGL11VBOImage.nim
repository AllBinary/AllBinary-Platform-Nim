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
import org/allbinary/opengles/GLUtil as GLUtilModule
export GLUtilModule
import org/allbinary/platform/graphics/PlatformBitmapBaseFactory as PlatformBitmapBaseFactoryModule
export PlatformBitmapBaseFactoryModule
import org/allbinary/platform/opengles/PlatformTextureBaseFactory as PlatformTextureBaseFactoryModule
export PlatformTextureBaseFactoryModule
import org/allbinary/image/opengles/OpenGLESImage as OpenGLESImageModule
export OpenGLESImageModule

#This is not actually VBO impl
type
    OpenGLESGL11VBOImage* = ref object of OpenGLESImage
        glUtil*: GLUtil
        textureVertexFloatBuffer*: FloatBuffer
        regionRectangleFloatArray*: JArray[float32]
        regionRectangleVertexFloatBuffer*: FloatBuffer
        regionTextureRectangleFloatArray*: JArray[float32]
        regionTextureVertexFloatBuffer*: FloatBuffer

proc newOpenGLESGL11VBOImage*(image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): OpenGLESGL11VBOImage
proc initOpenGLESGL11VBOImage*(this: OpenGLESGL11VBOImage, image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory)
method initVertices*(this: OpenGLESGL11VBOImage) {.base.}
method set*(this: OpenGLESGL11VBOImage, gl: GL)
method drawRegion*(this: OpenGLESGL11VBOImage, gl: GL10, viewHeight: int32, x_src: float32, y_src: float32, width: float32, height: float32, x: int32, y: int32, z: int32)
method draw*(this: OpenGLESGL11VBOImage, gl: GL10, x: int32, y: int32, z: int32)

import org/allbinary/graphics/opengles/OpenGLLogUtil as OpenGLLogUtilModule
export OpenGLLogUtilModule
import org/allbinary/graphics/displayable/DisplayInfoSingleton as DisplayInfoSingletonModule
export DisplayInfoSingletonModule


# Java field initializers run after the base initializer
proc initFieldsOpenGLESGL11VBOImage(this: OpenGLESGL11VBOImage) =
    this.glUtil = GLUtil.getInstance()
    this.textureVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 *% 2).order(ByteOrder.nativeOrder()).asFloatBuffer()
    this.regionRectangleFloatArray = newJArrayFrom[float32]([0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32])
    this.regionRectangleVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 *% 3).order(ByteOrder.nativeOrder()).asFloatBuffer()
    this.regionTextureRectangleFloatArray = newJArray[float32](8, default(float32))
    this.regionTextureVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 *% 2).order(ByteOrder.nativeOrder()).asFloatBuffer()
    discard

proc initOpenGLESGL11VBOImage*(this: OpenGLESGL11VBOImage, image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory) =
        initOpenGLESImage(this, image, bitmapFactory, textureFactory)
        this.initFieldsOpenGLESGL11VBOImage()
        this.initVertices()
        this.regionRectangleVertexFloatBuffer.put(FloatBuffer.wrap(this.regionRectangleFloatArray))
        this.regionTextureVertexFloatBuffer.put(FloatBuffer.wrap(this.regionTextureRectangleFloatArray))

proc newOpenGLESGL11VBOImage*(image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): OpenGLESGL11VBOImage =
    result = jnewNamed(OpenGLESGL11VBOImage(), "org.allbinary.image.opengles.OpenGLESGL11VBOImage")
    initOpenGLESGL11VBOImage(result, image, bitmapFactory, textureFactory)

method initVertices*(this: OpenGLESGL11VBOImage) {.base.} =
        this.textureVertexFloatBuffer.put(0.0'f32)
        this.textureVertexFloatBuffer.put(1.0'f32)
        this.textureVertexFloatBuffer.put(1.0'f32)
        this.textureVertexFloatBuffer.put(1.0'f32)
        this.textureVertexFloatBuffer.put(0.0'f32)
        this.textureVertexFloatBuffer.put(0.0'f32)
        this.textureVertexFloatBuffer.put(1.0'f32)
        this.textureVertexFloatBuffer.put(0.0'f32)
        this.textureVertexFloatBuffer.rewind()

method set*(this: OpenGLESGL11VBOImage, gl: GL) =
        let gl10: GL10 = GL10(JObject(gl))
        if procCall(OpenGLESImage(this).initTexture(gl10)):
            this.textureFactory.load(gl10, GL10.GL_TEXTURE_2D, 0, this, 0, true)
            gl10.glDisable(GL10.GL_TEXTURE_2D)
            OpenGLLogUtil.getInstance().logError(gl10, this)

method drawRegion*(this: OpenGLESGL11VBOImage, gl: GL10, viewHeight: int32, x_src: float32, y_src: float32, width: float32, height: float32, x: int32, y: int32, z: int32) =
        this.regionRectangleFloatArray[0] = float32(x)
        this.regionRectangleFloatArray[7] = float32(viewHeight -% y)
        this.regionRectangleFloatArray[1] = this.regionRectangleFloatArray[7] - height
        this.regionRectangleFloatArray[3] = float32(float32(x)) + width
        this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1]
        this.regionRectangleFloatArray[6] = float32(x)
        this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3]
        this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7]
        this.regionTextureRectangleFloatArray[0] = x_src / float32(float32(this.getWidth()))
        this.regionTextureRectangleFloatArray[1] = (y_src + height) / float32(float32(this.getHeight()))
        this.regionTextureRectangleFloatArray[2] = (x_src + width) / float32(float32(this.getWidth()))
        this.regionTextureRectangleFloatArray[3] = this.regionTextureRectangleFloatArray[1]
        this.regionTextureRectangleFloatArray[4] = this.regionTextureRectangleFloatArray[0]
        this.regionTextureRectangleFloatArray[5] = y_src / float32(float32(this.getHeight()))
        this.regionTextureRectangleFloatArray[6] = this.regionTextureRectangleFloatArray[2]
        this.regionTextureRectangleFloatArray[7] = this.regionTextureRectangleFloatArray[5]
        this.glUtil.position(this.regionRectangleVertexFloatBuffer, 0)
        gl.glVertexPointer(3, GL10.GL_FLOAT, 0, this.regionRectangleVertexFloatBuffer)
        gl.glEnableClientState(GL10.GL_VERTEX_ARRAY)
        gl.glEnable(GL10.GL_TEXTURE_2D)
        gl.glBindTexture(GL10.GL_TEXTURE_2D, this.openGLESImageProperties.textureID)
        gl.glEnableClientState(GL10.GL_TEXTURE_COORD_ARRAY)
        this.glUtil.position(this.regionTextureVertexFloatBuffer, 0)
        gl.glTexCoordPointer(2, GL10.GL_FLOAT, 0, this.regionTextureVertexFloatBuffer)
        gl.glDrawArrays(GL10.GL_TRIANGLE_STRIP, 0, 4)
        gl.glDisableClientState(GL10.GL_VERTEX_ARRAY)
        gl.glDisableClientState(GL10.GL_TEXTURE_COORD_ARRAY)
        gl.glDisable(GL10.GL_TEXTURE_2D)

method draw*(this: OpenGLESGL11VBOImage, gl: GL10, x: int32, y: int32, z: int32) =
        this.regionRectangleFloatArray[0] = float32(x)
        this.regionRectangleFloatArray[7] = float32((DisplayInfoSingleton.getInstance().getLastHeight() -% y))
        this.regionRectangleFloatArray[1] = this.regionRectangleFloatArray[7] - float32(float32(this.getHeight()))
        this.regionRectangleFloatArray[3] = float32((x +% this.getWidth()))
        this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1]
        this.regionRectangleFloatArray[6] = float32(x)
        this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3]
        this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7]
        this.glUtil.position(this.regionRectangleVertexFloatBuffer, 0)
        gl.glVertexPointer(3, GL10.GL_FLOAT, 0, this.regionRectangleVertexFloatBuffer)
        gl.glEnableClientState(GL10.GL_VERTEX_ARRAY)
        gl.glEnable(GL10.GL_TEXTURE_2D)
        gl.glBindTexture(GL10.GL_TEXTURE_2D, this.openGLESImageProperties.textureID)
        gl.glEnableClientState(GL10.GL_TEXTURE_COORD_ARRAY)
        this.glUtil.position(this.textureVertexFloatBuffer, 0)
        gl.glTexCoordPointer(2, GL10.GL_FLOAT, 0, this.textureVertexFloatBuffer)
        gl.glDrawArrays(GL10.GL_TRIANGLE_STRIP, 0, 4)
        gl.glDisableClientState(GL10.GL_VERTEX_ARRAY)
        gl.glDisableClientState(GL10.GL_TEXTURE_COORD_ARRAY)
        gl.glDisable(GL10.GL_TEXTURE_2D)

when declared(newOpenGLESGL11VBOImageHook3):
    newOpenGLESGL11VBOImageHook3 = proc (image: JQ_javax_microedition_lcdui_ImageModule.Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): OpenGLESImage = newOpenGLESGL11VBOImage(image, bitmapFactory, textureFactory)

