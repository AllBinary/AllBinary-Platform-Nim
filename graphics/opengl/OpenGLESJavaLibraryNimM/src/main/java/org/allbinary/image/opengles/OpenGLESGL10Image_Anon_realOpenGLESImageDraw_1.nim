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
import javax/microedition/khronos/opengles/GL10 as GL10Module
export GL10Module
import org/allbinary/graphics/displayable/DisplayInfoSingleton as DisplayInfoSingletonModule
export DisplayInfoSingletonModule
import org/allbinary/opengles/GLUtil as GLUtilModule
export GLUtilModule
import org/allbinary/image/opengles/OpenGLESGL10Image as OpenGLESGL10ImageModule
export OpenGLESGL10ImageModule
import org/allbinary/image/opengles/OpenGLESImageProperties as OpenGLESImagePropertiesModule
export OpenGLESImagePropertiesModule
import org/allbinary/image/opengles/OpenGLESImageDraw as OpenGLESImageDrawModule
export OpenGLESImageDrawModule

type
    OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1* = ref object of OpenGLESImageDraw
        jouter*: OpenGLESGL10Image
        glUtil*: GLUtil
        displayInfoSingleton*: DisplayInfoSingleton
        textureVertexFloatBuffer*: FloatBuffer
        regionTextureRectangleFloatArray*: JArray[float32]
        regionTextureVertexFloatBuffer*: FloatBuffer
        regionRectangleFloatArray*: JArray[float32]
        regionRectangleVertexFloatBuffer*: FloatBuffer
        openGLESImageProperties*: OpenGLESImageProperties

proc newOpenGLESGL10Image_Anon_realOpenGLESImageDraw_1*(jouter: OpenGLESGL10Image): OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1
proc initOpenGLESGL10Image_Anon_realOpenGLESImageDraw_1*(this: OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1, jouter: OpenGLESGL10Image)
method drawRegion*(this: OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1, gl: GL10, viewHeight: int32, x_src: float32, y_src: float32, width: float32, height: float32, x: int32, y: int32, z: int32)
method draw*(this: OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1, gl: GL10, x: int32, y: int32, z: int32)

import org/allbinary/image/opengles/OpenGLESGL10Image as OpenGLESGL10ImageOuterModule
import org/allbinary/image/opengles/OpenGLESImageProcessor as OpenGLESImageProcessorModule
export OpenGLESImageProcessorModule


# Java field initializers run after the base initializer
proc initFieldsOpenGLESGL10Image_Anon_realOpenGLESImageDraw_1(this: OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1) =
    
    
    
    
    
    
    
    
    
    discard

proc initOpenGLESGL10Image_Anon_realOpenGLESImageDraw_1*(this: OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1, jouter: OpenGLESGL10Image) =
        initOpenGLESImageDraw(this)
        this.initFieldsOpenGLESGL10Image_Anon_realOpenGLESImageDraw_1()
        this.jouter = jouter
        this.glUtil = GLUtil.getInstance()
        this.displayInfoSingleton = DisplayInfoSingleton.getInstance()
        this.textureVertexFloatBuffer = jouter.textureVertexFloatBuffer
        this.regionTextureRectangleFloatArray = newJArray[float32](8, default(float32))
        this.regionTextureVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 *% 2).order(ByteOrder.nativeOrder()).asFloatBuffer()
        this.regionRectangleFloatArray = newJArrayFrom[float32]([0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32, 0.0'f32])
        this.regionRectangleVertexFloatBuffer = ByteBuffer.allocateDirect(4 * 4 *% 3).order(ByteOrder.nativeOrder()).asFloatBuffer()
        this.openGLESImageProperties = jouter.openGLESImageProperties

proc newOpenGLESGL10Image_Anon_realOpenGLESImageDraw_1*(jouter: OpenGLESGL10Image): OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1 =
    result = jnewNamed(OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1(), "org.allbinary.image.opengles.OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1")
    initOpenGLESGL10Image_Anon_realOpenGLESImageDraw_1(result, jouter)

method drawRegion*(this: OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1, gl: GL10, viewHeight: int32, x_src: float32, y_src: float32, width: float32, height: float32, x: int32, y: int32, z: int32) =
        let imageWidth: int32 = this.jouter.getWidth()
        let imageHeight: int32 = this.jouter.getHeight()
        this.regionRectangleFloatArray[7] = float32(viewHeight)
        this.regionRectangleFloatArray[1] = this.regionRectangleFloatArray[7] - height
        this.regionRectangleFloatArray[3] = width
        this.regionRectangleFloatArray[4] = this.regionRectangleFloatArray[1]
        this.regionRectangleFloatArray[9] = this.regionRectangleFloatArray[3]
        this.regionRectangleFloatArray[10] = this.regionRectangleFloatArray[7]
        this.regionTextureRectangleFloatArray[0] = x_src / float32(float32(imageWidth))
        this.regionTextureRectangleFloatArray[1] = (y_src + height) / float32(float32(imageHeight))
        this.regionTextureRectangleFloatArray[2] = (x_src + width) / float32(float32(imageWidth))
        this.regionTextureRectangleFloatArray[3] = this.regionTextureRectangleFloatArray[1]
        this.regionTextureRectangleFloatArray[4] = this.regionTextureRectangleFloatArray[0]
        this.regionTextureRectangleFloatArray[5] = y_src / float32(float32(imageHeight))
        this.regionTextureRectangleFloatArray[6] = this.regionTextureRectangleFloatArray[2]
        this.regionTextureRectangleFloatArray[7] = this.regionTextureRectangleFloatArray[5]
        let u_center: float32 = (this.regionTextureRectangleFloatArray[0] + this.regionTextureRectangleFloatArray[2]) / 2.0'f32
        let v_center: float32 = (this.regionTextureRectangleFloatArray[5] + this.regionTextureRectangleFloatArray[1]) / 2.0'f32
        this.glUtil.rotateUVs(this.regionTextureRectangleFloatArray, float32(-this.openGLESImageProperties.angle), u_center, v_center)
        gl.glPushMatrix()
        let imageProcessor: OpenGLESImageProcessor = this.jouter.imageProcessor
        this.jouter.openGLESImageTranslate.translate(gl, this.jouter, float32(x), float32(-y))
        imageProcessor.scale(gl, this.openGLESImageProperties.scaleX, this.openGLESImageProperties.scaleY)
        imageProcessor.colorMask(gl, this.openGLESImageProperties.redf, this.openGLESImageProperties.greenf, this.openGLESImageProperties.bluef, this.openGLESImageProperties.alphaf)
        this.jouter.openGLESImageTranslate.translate2(gl, this.jouter)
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

method draw*(this: OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1, gl: GL10, x: int32, y: int32, z: int32) =
        let width: int32 = this.jouter.getWidth()
        let height: int32 = this.jouter.getHeight()
        this.regionRectangleFloatArray[7] = float32(this.displayInfoSingleton.getLastHeight())
        this.regionRectangleFloatArray[1] = this.regionRectangleFloatArray[7] - float32(float32(height))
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
        this.jouter.openGLESImageTranslate.translate(gl, this.jouter, float32(x), float32(-y))
        let imageProcessor: OpenGLESImageProcessor = this.jouter.imageProcessor
        imageProcessor.scale(gl, this.openGLESImageProperties.scaleX, this.openGLESImageProperties.scaleY)
        imageProcessor.colorMask(gl, this.openGLESImageProperties.redf, this.openGLESImageProperties.greenf, this.openGLESImageProperties.bluef, this.openGLESImageProperties.alphaf)
        this.jouter.openGLESImageTranslate.translate2(gl, this.jouter)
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
        gl.glPopMatrix()

when declared(newOpenGLESGL10Image_Anon_realOpenGLESImageDraw_1Hook1):
    newOpenGLESGL10Image_Anon_realOpenGLESImageDraw_1Hook1 = proc (jouter: OpenGLESGL10Image): OpenGLESImageDraw = newOpenGLESGL10Image_Anon_realOpenGLESImageDraw_1(jouter)

