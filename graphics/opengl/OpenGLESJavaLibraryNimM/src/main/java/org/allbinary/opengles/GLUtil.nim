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
# package org.allbinary.opengles

{.warning[UnusedImport]: off.}
import allbinary_java
import java/nio/Buffer as BufferModule
export BufferModule
import java/nio/ByteBuffer as ByteBufferModule
export ByteBufferModule
import java/nio/ByteOrder as ByteOrderModule
export ByteOrderModule
import java/nio/FloatBuffer as FloatBufferModule
export FloatBufferModule

type
    GLUtil* = ref object of JObject
        BYTES_PER_FLOAT*: int32
        NULL_FLOAT_BUFFER*: FloatBuffer

proc newGLUtil*(): GLUtil
proc getInstance*(t: typedesc[GLUtil]): GLUtil {.discardable.}
method makeFloatBuffer3*(this: GLUtil, p_a: float32, p_b: float32, p_c: float32): FloatBuffer {.base, discardable.}
method makeFloatBuffer4*(this: GLUtil, p_a: float32, p_b: float32, p_c: float32, p_d: float32): FloatBuffer {.base, discardable.}
method makeFloatBuffer*(this: GLUtil, byteBuffer: ByteBuffer): FloatBuffer {.base, discardable.}
method position*(this: GLUtil, buffer: Buffer, newPosition: int32): Buffer {.base, discardable.}
method rotateUVs*(this: GLUtil, uvs: JArray[float32], angleDegrees: float32, pivotU: float32, pivotV: float32) {.base.}


var GLUtil_instanceValue: GLUtil
var GLUtil_instanceSet = false
var GLUtil_instanceFailed = false
proc instance*(t: typedesc[GLUtil]): GLUtil =
    if not GLUtil_instanceSet:
        GLUtil_instanceSet = true
        try:
            GLUtil_instanceValue = newGLUtil()
        except JException:
            GLUtil_instanceFailed = true
            raise
    elif GLUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLUtil")
    GLUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsGLUtil(this: GLUtil) =
    this.BYTES_PER_FLOAT = 4
    this.NULL_FLOAT_BUFFER = ByteBuffer.allocateDirect(0).asFloatBuffer()
    discard

proc initGLUtil*(this: GLUtil) =
    this.initFieldsGLUtil()

proc newGLUtil*(): GLUtil =
    result = jnewNamed(GLUtil(), "org.allbinary.opengles.GLUtil")
    initGLUtil(result)

proc getInstance*(t: typedesc[GLUtil]): GLUtil {.discardable.} =
        return GLUtil.instance

method makeFloatBuffer3*(this: GLUtil, p_a: float32, p_b: float32, p_c: float32): FloatBuffer {.base, discardable.} =
        let b: ByteBuffer = ByteBuffer.allocateDirect(3 *% this.BYTES_PER_FLOAT)
        b.order(ByteOrder.nativeOrder())
        let buffer: FloatBuffer = b.asFloatBuffer()
        buffer.put(p_a)
        buffer.put(p_b)
        buffer.put(p_c)
        this.position(buffer, 0)
        return buffer

method makeFloatBuffer4*(this: GLUtil, p_a: float32, p_b: float32, p_c: float32, p_d: float32): FloatBuffer {.base, discardable.} =
        let b: ByteBuffer = ByteBuffer.allocateDirect(4 *% this.BYTES_PER_FLOAT)
        b.order(ByteOrder.nativeOrder())
        let buffer: FloatBuffer = b.asFloatBuffer()
        buffer.put(p_a)
        buffer.put(p_b)
        buffer.put(p_c)
        buffer.put(p_d)
        this.position(buffer, 0)
        return buffer

method makeFloatBuffer*(this: GLUtil, byteBuffer: ByteBuffer): FloatBuffer {.base, discardable.} =
        let b: ByteBuffer = ByteBuffer.allocateDirect(byteBuffer.limit() *% this.BYTES_PER_FLOAT)
        b.order(ByteOrder.nativeOrder())
        let buffer: FloatBuffer = b.asFloatBuffer()
        var unsigned: int32 = 0
        var v: float32 = 0.0'f32
        while byteBuffer.hasRemaining():
            unsigned = (int32(byteBuffer.get())) and 0xFF
            v = (float32(unsigned)) / 255.0'f32
            buffer.put(v)
        this.position(buffer, 0)
        return buffer

method position*(this: GLUtil, buffer: Buffer, newPosition: int32): Buffer {.base, discardable.} =
        return buffer.position(newPosition)

method rotateUVs*(this: GLUtil, uvs: JArray[float32], angleDegrees: float32, pivotU: float32, pivotV: float32) {.base.} =
        let angleRad: float64 = jtoRadians(float64(angleDegrees))
        let cosA: float64 = jcos(angleRad)
        let sinA: float64 = jsin(angleRad)
        block:
            var i: int32 = 0
            while i < uvs.length:
                defer: i = i +% 2
                var u: float32 = uvs[i]
                var v: float32 = uvs[i +% 1]
                var du: float32 = u - pivotU
                var dv: float32 = v - pivotV
                var ru: float32 = float32((float64(du) * cosA - float64(dv) * sinA)) + pivotU
                var rv: float32 = float32((float64(du) * sinA + float64(dv) * cosA)) + pivotV
                uvs[i] = ru
                uvs[i +% 1] = rv

when defined(jStaticCheck):
    proc jStaticCheckGLUtil() {.used.} =
        discard GLUtil.getInstance()
        discard GLUtil.instance


when defined(jClinits):
    proc jclinitGLUtil*() =
        discard GLUtil.instance


