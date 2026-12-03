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
import javax/microedition/lcdui/Image as ImageModule
export ImageModule
import org/allbinary/platform/graphics/PlatformBitmapBaseFactory as PlatformBitmapBaseFactoryModule
export PlatformBitmapBaseFactoryModule
import org/allbinary/platform/opengles/PlatformTextureBaseFactory as PlatformTextureBaseFactoryModule
export PlatformTextureBaseFactoryModule
import org/allbinary/image/opengles/OpenGLESImage as OpenGLESImageModule
export OpenGLESImageModule
import org/allbinary/image/opengles/OpenGLESImageDraw as OpenGLESImageDrawModule
export OpenGLESImageDrawModule

type
    OpenGLESGL10Image* = ref object of OpenGLESImage
        textureVertexFloatBuffer*: FloatBuffer
        realOpenGLESImageDraw*: OpenGLESImageDraw
        openGLESImageDraw*: OpenGLESImageDraw

proc newOpenGLESGL10Image*(image: Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): OpenGLESGL10Image
proc initOpenGLESGL10Image*(this: OpenGLESGL10Image, image: Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory)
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
    this.realOpenGLESImageDraw = newOpenGLESImageDraw() #[ Java anonymous class body: implement it as a named subclass
        this.glUtil = GLUtil.getInstance()
        this.displayInfoSingleton = DisplayInfoSingleton.getInstance()
        this.textureVertexFloatBuffer = this.textureVertexFloatBuffer
        this.regionTextureRectangleFloatArray = newJArray[float32](8, default(float32))
        this.regionTextureVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 *% 2).order(ByteOrder.nativeOrder()).asFloatBuffer()
        this.regionRectangleFloatArray = newJArrayFrom[float32]([0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32])
        this.regionRectangleVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 *% 3).order(ByteOrder.nativeOrder()).asFloatBuffer()
        this.openGLESImageProperties = this.openGLESImageProperties
        
method drawRegion*(this: OpenGLESGL10Image, gl: GL10, viewHeight: int32, x_src: float32, y_src: float32, width: float32, height: float32, x: int32, y: int32, z: int32) =
            let imageWidth: int32 = this.getWidth()
            let imageHeight: int32 = this.getHeight()
            this.regionRectangleFloatArray[7] = float32(viewHeight)
            this.regionRectangleFloatArray[1] = this.regionRectangleFloatArray[7] -% height
            this.regionRectangleFloatArray[3] = width
            this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1]
            this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3]
            this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7]
            this.regionTextureRectangleFloatArray[0] = x_src div imageWidth
            this.regionTextureRectangleFloatArray[1] = (y_src +% height) div imageHeight
            this.regionTextureRectangleFloatArray[2] = (x_src +% width) div imageWidth
            this.regionTextureRectangleFloatArray[3] = this.regionTextureRectangleFloatArray[1]
            this.regionTextureRectangleFloatArray[4] = this.regionTextureRectangleFloatArray[0]
            this.regionTextureRectangleFloatArray[5] = y_src div imageHeight
            this.regionTextureRectangleFloatArray[6] = this.regionTextureRectangleFloatArray[2]
            this.regionTextureRectangleFloatArray[7] = this.regionTextureRectangleFloatArray[5]
            let u_center: float32 = (this.regionTextureRectangleFloatArray[0] + this.regionTextureRectangleFloatArray[2]) / 2.0'f32
            let v_center: float32 = (this.regionTextureRectangleFloatArray[5] + this.regionTextureRectangleFloatArray[1]) / 2.0'f32
            this.glUtil.rotateUVs(this.regionTextureRectangleFloatArray, float32(-this.openGLESImageProperties.angle), u_center, v_center)
            gl.glPushMatrix()
            let imageProcessor: OpenGLESImageProcessor = this.imageProcessor
            this.openGLESImageTranslate.translate(gl, this, float32(x), float32(-y))
            imageProcessor.scale(gl, this.openGLESImageProperties.scaleX, this.openGLESImageProperties.scaleY)
            imageProcessor.colorMask(gl, this.openGLESImageProperties.redf, this.openGLESImageProperties.greenf, this.openGLESImageProperties.bluef, this.openGLESImageProperties.alphaf)
            this.openGLESImageTranslate.translate2(gl, this)
            this.regionRectangleVertexFloatBuffer.put(this.regionRectangleFloatArray)
            this.glUtil.position(this.regionRectangleVertexFloatBuffer, 0)
            gl.glVertexPointer(3, GL10.GL_FLOAT, 0, this.regionRectangleVertexFloatBuffer)
            gl.glEnableClientState(GL10.GL_VERTEX_ARRAY)
            gl.glEnable(GL10.GL_TEXTURE_2D)
            gl.glBindTexture(GL10.GL_TEXTURE_2D, this.openGLESImageProperties.textureID)
            gl.glEnableClientState(GL10.GL_TEXTURE_COORD_ARRAY)
            this.regionTextureVertexFloatBuffer.put(this.regionTextureRectangleFloatArray)
            this.glUtil.position(this.regionTextureVertexFloatBuffer, 0)
            gl.glTexCoordPointer(2, GL10.GL_FLOAT, 0, this.regionTextureVertexFloatBuffer)
            gl.glDrawArrays(GL10.GL_TRIANGLE_STRIP, 0, 4)
            gl.glDisableClientState(GL10.GL_VERTEX_ARRAY)
            gl.glDisableClientState(GL10.GL_TEXTURE_COORD_ARRAY)
            gl.glDisable(GL10.GL_TEXTURE_2D)
            gl.glPopMatrix()
        
method draw*(this: OpenGLESGL10Image, gl: GL10, x: int32, y: int32, z: int32) =
            let width: int32 = this.getWidth()
            let height: int32 = this.getHeight()
            this.regionRectangleFloatArray[7] = float32(this.displayInfoSingleton.getLastHeight())
            this.regionRectangleFloatArray[1] = this.regionRectangleFloatArray[7] -% height
            this.regionRectangleFloatArray[3] = float32(width)
            this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1]
            this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3]
            this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7]
            this.regionTextureRectangleFloatArray[0] = 0.0'f32
            this.regionTextureRectangleFloatArray[1] = 1.0'f32
            this.regionTextureRectangleFloatArray[2] = 1.0'f32
            this.regionTextureRectangleFloatArray[3] = 1.0'f32
            this.regionTextureRectangleFloatArray[4] = 0.0'f32
            this.regionTextureRectangleFloatArray[5] = 0.0'f32
            this.regionTextureRectangleFloatArray[6] = 1.0'f32
            this.regionTextureRectangleFloatArray[7] = 0.0'f32
            gl.glPushMatrix()
            this.openGLESImageTranslate.translate(gl, this, float32(x), float32(-y))
            let imageProcessor: OpenGLESImageProcessor = this.imageProcessor
            imageProcessor.scale(gl, this.openGLESImageProperties.scaleX, this.openGLESImageProperties.scaleY)
            imageProcessor.colorMask(gl, this.openGLESImageProperties.redf, this.openGLESImageProperties.greenf, this.openGLESImageProperties.bluef, this.openGLESImageProperties.alphaf)
            this.openGLESImageTranslate.translate2(gl, this)
            this.regionRectangleVertexFloatBuffer.put(this.regionRectangleFloatArray)
            this.glUtil.position(this.regionRectangleVertexFloatBuffer, 0)
            gl.glVertexPointer(3, GL10.GL_FLOAT, 0, this.regionRectangleVertexFloatBuffer)
            gl.glEnableClientState(GL10.GL_VERTEX_ARRAY)
            gl.glEnable(GL10.GL_TEXTURE_2D)
            gl.glBindTexture(GL10.GL_TEXTURE_2D, this.openGLESImageProperties.textureID)
            gl.glEnableClientState(GL10.GL_TEXTURE_COORD_ARRAY)
            this.glUtil.rotateUVs(this.regionTextureRectangleFloatArray, float32(-this.openGLESImageProperties.angle), 0.5'f32, 0.5'f32)
            this.glUtil.position(this.textureVertexFloatBuffer, 0)
            this.textureVertexFloatBuffer.put(this.regionTextureRectangleFloatArray)
            this.glUtil.position(this.textureVertexFloatBuffer, 0)
            gl.glTexCoordPointer(2, GL10.GL_FLOAT, 0, this.textureVertexFloatBuffer)
            gl.glDrawArrays(GL10.GL_TRIANGLE_STRIP, 0, 4)
            gl.glDisableClientState(GL10.GL_VERTEX_ARRAY)
            gl.glDisableClientState(GL10.GL_TEXTURE_COORD_ARRAY)
            gl.glDisable(GL10.GL_TEXTURE_2D)
            gl.glPopMatrix() ]#
    this.openGLESImageDraw = OpenGLESImageDraw.getInstance()
    discard

proc initOpenGLESGL10Image*(this: OpenGLESGL10Image, image: Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory) =
        initOpenGLESImage(this, image, bitmapFactory, textureFactory)
        this.initFieldsOpenGLESGL10Image()
        this.initVertices()

proc newOpenGLESGL10Image*(image: Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): OpenGLESGL10Image =
    result = OpenGLESGL10Image()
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
        if procCall OpenGLESImage(this).initTexture(gl10):
            this.textureFactory.load(gl10, GL10.GL_TEXTURE_2D, 0, this, 0, true)
            gl10.glDisable(GL10.GL_TEXTURE_2D)
            this.openGLESImageDraw = this.realOpenGLESImageDraw
            OpenGLLogUtil.getInstance().logError(gl10, this)

method drawRegion*(this: OpenGLESGL10Image, gl: GL10, viewHeight: int32, x_src: float32, y_src: float32, width: float32, height: float32, x: int32, y: int32, z: int32) =
        this.openGLESImageDraw.drawRegion(gl, viewHeight, x_src, y_src, width, height, x, y, z)

method draw*(this: OpenGLESGL10Image, gl: GL10, x: int32, y: int32, z: int32) =
        this.openGLESImageDraw.draw(gl, x, y, z)

when declared(newOpenGLESGL10ImageHook3):
    newOpenGLESGL10ImageHook3 = proc (image: Image, bitmapFactory: PlatformBitmapBaseFactory, textureFactory: PlatformTextureBaseFactory): OpenGLESImage = newOpenGLESGL10Image(image, bitmapFactory, textureFactory)

