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
import com/jogamp/opengl/GL as GLModule
export GLModule
import com/jogamp/opengl/GL2 as GL2Module
export GL2Module
import java/nio/Buffer as BufferModule
export BufferModule
import java/nio/FloatBuffer as FloatBufferModule
export FloatBufferModule
import java/nio/IntBuffer as IntBufferModule
export IntBufferModule
import javax/microedition/khronos/opengles/GL11 as GL11Module
export GL11Module
import org/allbinary/opengles/JOGL10 as JOGL10Module
export JOGL10Module

#JOGLEToKhronosGL11
type
    JOGL11* = ref object of JOGL10
        gl11*: GL2

converter jAsGL11*(value: JOGL11): GL11 = cast[GL11](value)
proc newJOGL11*(gl: GL): JOGL11
proc newJOGL11*(gl: GL, gl2: GL2): JOGL11
proc initJOGL11*(this: JOGL11, gl: GL)
proc initJOGL11*(this: JOGL11, gl: GL, gl2: GL2)
method glBindBuffer*(this: JOGL11, target: int32, buffer: int32) {.base.}
method glBufferData*(this: JOGL11, target: int32, size: int32, data: Buffer, usage: int32) {.base.}
method glBufferSubData*(this: JOGL11, target: int32, offset: int32, size: int32, data: Buffer) {.base.}
method glClipPlanef*(this: JOGL11, plane: int32, equation: JArray[float32], offset: int32) {.base.}
method glClipPlanef*(this: JOGL11, plane: int32, equation: FloatBuffer) {.base.}
method glColor4ub*(this: JOGL11, red: int8, green: int8, blue: int8, alpha: int8) {.base.}
method glColorPointer*(this: JOGL11, size: int32, `type`: int32, stride: int32, offset: int32)
method glDeleteBuffers*(this: JOGL11, n: int32, buffers: JArray[int32], offset: int32) {.base.}
method glDeleteBuffers*(this: JOGL11, n: int32, buffers: IntBuffer) {.base.}
method glDrawElements*(this: JOGL11, mode: int32, count: int32, `type`: int32, offset: int32)
method glGenBuffers*(this: JOGL11, n: int32, buffers: JArray[int32], offset: int32) {.base.}
method glGenBuffers*(this: JOGL11, n: int32, buffers: IntBuffer) {.base.}
method glGetBufferParameteriv*(this: JOGL11, target: int32, pname: int32, params: JArray[int32], offset: int32) {.base.}
method glGetBufferParameteriv*(this: JOGL11, target: int32, pname: int32, params: IntBuffer) {.base.}
method glGetClipPlanef*(this: JOGL11, pname: int32, eqn: JArray[float32], offset: int32) {.base.}
method glGetClipPlanef*(this: JOGL11, pname: int32, eqn: FloatBuffer) {.base.}
method glGetFloatv*(this: JOGL11, pname: int32, params: JArray[float32], offset: int32) {.base.}
method glGetFloatv*(this: JOGL11, pname: int32, params: FloatBuffer) {.base.}
method glGetLightfv*(this: JOGL11, light: int32, pname: int32, params: JArray[float32], offset: int32) {.base.}
method glGetLightfv*(this: JOGL11, light: int32, pname: int32, params: FloatBuffer) {.base.}
method glGetMaterialfv*(this: JOGL11, face: int32, pname: int32, params: JArray[float32], offset: int32) {.base.}
method glGetMaterialfv*(this: JOGL11, face: int32, pname: int32, params: FloatBuffer) {.base.}
method glGetTexEnviv*(this: JOGL11, env: int32, pname: int32, params: JArray[int32], offset: int32) {.base.}
method glGetTexEnviv*(this: JOGL11, env: int32, pname: int32, params: IntBuffer) {.base.}
method glGetTexParameterfv*(this: JOGL11, target: int32, pname: int32, params: JArray[float32], offset: int32) {.base.}
method glGetTexParameterfv*(this: JOGL11, target: int32, pname: int32, params: FloatBuffer) {.base.}
method glGetTexParameteriv*(this: JOGL11, target: int32, pname: int32, params: JArray[int32], offset: int32) {.base.}
method glGetTexParameteriv*(this: JOGL11, target: int32, pname: int32, params: IntBuffer) {.base.}
method glIsBuffer*(this: JOGL11, buffer: int32): bool {.base, discardable.}
method glIsEnabled*(this: JOGL11, cap: int32): bool {.base, discardable.}
method glIsTexture*(this: JOGL11, texture: int32): bool {.base, discardable.}
method glNormalPointer*(this: JOGL11, `type`: int32, stride: int32, offset: int32)
method glPointParameterf*(this: JOGL11, pname: int32, param: float32) {.base.}
method glPointParameterfv*(this: JOGL11, pname: int32, params: JArray[float32], offset: int32) {.base.}
method glPointParameterfv*(this: JOGL11, pname: int32, params: FloatBuffer) {.base.}
method glTexCoordPointer*(this: JOGL11, size: int32, `type`: int32, stride: int32, offset: int32)
method glTexEnvi*(this: JOGL11, target: int32, pname: int32, param: int32) {.base.}
method glTexEnviv*(this: JOGL11, target: int32, pname: int32, params: JArray[int32], offset: int32) {.base.}
method glTexEnviv*(this: JOGL11, target: int32, pname: int32, params: IntBuffer) {.base.}
method glTexParameterfv*(this: JOGL11, target: int32, pname: int32, params: JArray[float32], offset: int32) {.base.}
method glTexParameterfv*(this: JOGL11, target: int32, pname: int32, params: FloatBuffer) {.base.}
method glTexParameteri*(this: JOGL11, target: int32, pname: int32, param: int32)
method glTexParameteriv*(this: JOGL11, target: int32, pname: int32, params: JArray[int32], offset: int32) {.base.}
method glTexParameteriv*(this: JOGL11, target: int32, pname: int32, params: IntBuffer) {.base.}
method glTexParameterxv*(this: JOGL11, target: int32, pname: int32, params: JArray[int32], offset: int32) {.base.}
method glVertexPointer*(this: JOGL11, size: int32, `type`: int32, stride: int32, offset: int32)



# Java field initializers run after the base initializer
proc initFieldsJOGL11(this: JOGL11) =
    
    discard

proc initJOGL11*(this: JOGL11, gl: GL) =
        initJOGL11(this, gl, GL2(JObject(gl)))

proc newJOGL11*(gl: GL): JOGL11 =
    result = jnewNamed(JOGL11(), "org.allbinary.opengles.JOGL11")
    initJOGL11(result, gl)

proc initJOGL11*(this: JOGL11, gl: GL, gl2: GL2) =
        initJOGL10(this, gl, gl2)
        this.initFieldsJOGL11()
        this.gl11 = this.getJOGLGL()

proc newJOGL11*(gl: GL, gl2: GL2): JOGL11 =
    result = jnewNamed(JOGL11(), "org.allbinary.opengles.JOGL11")
    initJOGL11(result, gl, gl2)

method glBindBuffer*(this: JOGL11, target: int32, buffer: int32) {.base.} =
        this.gl11.glBindBuffer(target, buffer)

method glBufferData*(this: JOGL11, target: int32, size: int32, data: Buffer, usage: int32) {.base.} =
        this.gl11.glBufferData(target, size, data, usage)

method glBufferSubData*(this: JOGL11, target: int32, offset: int32, size: int32, data: Buffer) {.base.} =
        this.gl11.glBufferSubData(target, offset, size, data)

method glClipPlanef*(this: JOGL11, plane: int32, equation: JArray[float32], offset: int32) {.base.} =
        this.gl11.glClipPlanef(plane, equation, offset)

method glClipPlanef*(this: JOGL11, plane: int32, equation: FloatBuffer) {.base.} =
        this.gl11.glClipPlanef(plane, equation)

method glColor4ub*(this: JOGL11, red: int8, green: int8, blue: int8, alpha: int8) {.base.} =
        this.gl11.glColor4ub(red, green, blue, alpha)

method glColorPointer*(this: JOGL11, size: int32, `type`: int32, stride: int32, offset: int32) =
        this.gl11.glColorPointer(size, `type`, stride, offset)

method glDeleteBuffers*(this: JOGL11, n: int32, buffers: JArray[int32], offset: int32) {.base.} =
        this.gl11.glDeleteBuffers(n, buffers, offset)

method glDeleteBuffers*(this: JOGL11, n: int32, buffers: IntBuffer) {.base.} =
        this.gl11.glDeleteBuffers(n, buffers)

method glDrawElements*(this: JOGL11, mode: int32, count: int32, `type`: int32, offset: int32) =
        this.gl11.glDrawElements(mode, count, `type`, offset)

method glGenBuffers*(this: JOGL11, n: int32, buffers: JArray[int32], offset: int32) {.base.} =
        this.gl11.glGenBuffers(n, buffers, offset)

method glGenBuffers*(this: JOGL11, n: int32, buffers: IntBuffer) {.base.} =
        this.gl11.glGenBuffers(n, buffers)

method glGetBufferParameteriv*(this: JOGL11, target: int32, pname: int32, params: JArray[int32], offset: int32) {.base.} =
        this.gl11.glGetBufferParameteriv(target, pname, params, offset)

method glGetBufferParameteriv*(this: JOGL11, target: int32, pname: int32, params: IntBuffer) {.base.} =
        this.gl11.glGetBufferParameteriv(target, pname, params)

method glGetClipPlanef*(this: JOGL11, pname: int32, eqn: JArray[float32], offset: int32) {.base.} =
        this.gl11.glGetClipPlanef(pname, eqn, offset)

method glGetClipPlanef*(this: JOGL11, pname: int32, eqn: FloatBuffer) {.base.} =
        this.gl11.glGetClipPlanef(pname, eqn)

method glGetFloatv*(this: JOGL11, pname: int32, params: JArray[float32], offset: int32) {.base.} =
        this.gl11.glGetFloatv(pname, params, offset)

method glGetFloatv*(this: JOGL11, pname: int32, params: FloatBuffer) {.base.} =
        this.gl11.glGetFloatv(pname, params)

method glGetLightfv*(this: JOGL11, light: int32, pname: int32, params: JArray[float32], offset: int32) {.base.} =
        this.gl11.glGetLightfv(light, pname, params, offset)

method glGetLightfv*(this: JOGL11, light: int32, pname: int32, params: FloatBuffer) {.base.} =
        this.gl11.glGetLightfv(light, pname, params)

method glGetMaterialfv*(this: JOGL11, face: int32, pname: int32, params: JArray[float32], offset: int32) {.base.} =
        this.gl11.glGetMaterialfv(face, pname, params, offset)

method glGetMaterialfv*(this: JOGL11, face: int32, pname: int32, params: FloatBuffer) {.base.} =
        this.gl11.glGetMaterialfv(face, pname, params)

method glGetTexEnviv*(this: JOGL11, env: int32, pname: int32, params: JArray[int32], offset: int32) {.base.} =
        this.gl11.glGetTexEnviv(env, pname, params, offset)

method glGetTexEnviv*(this: JOGL11, env: int32, pname: int32, params: IntBuffer) {.base.} =
        this.gl11.glGetTexEnviv(env, pname, params)

method glGetTexParameterfv*(this: JOGL11, target: int32, pname: int32, params: JArray[float32], offset: int32) {.base.} =
        this.gl11.glGetTexParameterfv(target, pname, params, offset)

method glGetTexParameterfv*(this: JOGL11, target: int32, pname: int32, params: FloatBuffer) {.base.} =
        this.gl11.glGetTexParameterfv(target, pname, params)

method glGetTexParameteriv*(this: JOGL11, target: int32, pname: int32, params: JArray[int32], offset: int32) {.base.} =
        this.gl11.glGetTexParameteriv(target, pname, params, offset)

method glGetTexParameteriv*(this: JOGL11, target: int32, pname: int32, params: IntBuffer) {.base.} =
        this.gl11.glGetTexParameteriv(target, pname, params)

method glIsBuffer*(this: JOGL11, buffer: int32): bool {.base, discardable.} =
        return this.gl11.glIsBuffer(buffer)

method glIsEnabled*(this: JOGL11, cap: int32): bool {.base, discardable.} =
        return this.gl11.glIsEnabled(cap)

method glIsTexture*(this: JOGL11, texture: int32): bool {.base, discardable.} =
        return this.gl11.glIsTexture(texture)

method glNormalPointer*(this: JOGL11, `type`: int32, stride: int32, offset: int32) =
        this.gl11.glNormalPointer(`type`, stride, offset)

method glPointParameterf*(this: JOGL11, pname: int32, param: float32) {.base.} =
        this.gl11.glPointParameterf(pname, param)

method glPointParameterfv*(this: JOGL11, pname: int32, params: JArray[float32], offset: int32) {.base.} =
        this.gl11.glPointParameterfv(pname, params, offset)

method glPointParameterfv*(this: JOGL11, pname: int32, params: FloatBuffer) {.base.} =
        this.gl11.glPointParameterfv(pname, params)

method glTexCoordPointer*(this: JOGL11, size: int32, `type`: int32, stride: int32, offset: int32) =
        this.gl11.glTexCoordPointer(size, `type`, stride, offset)

method glTexEnvi*(this: JOGL11, target: int32, pname: int32, param: int32) {.base.} =
        this.gl11.glTexEnvi(target, pname, param)

method glTexEnviv*(this: JOGL11, target: int32, pname: int32, params: JArray[int32], offset: int32) {.base.} =
        this.gl11.glTexEnviv(target, pname, params, offset)

method glTexEnviv*(this: JOGL11, target: int32, pname: int32, params: IntBuffer) {.base.} =
        this.gl11.glTexEnviv(target, pname, params)

method glTexParameterfv*(this: JOGL11, target: int32, pname: int32, params: JArray[float32], offset: int32) {.base.} =
        this.gl11.glTexParameterfv(target, pname, params, offset)

method glTexParameterfv*(this: JOGL11, target: int32, pname: int32, params: FloatBuffer) {.base.} =
        this.gl11.glTexParameterfv(target, pname, params)

method glTexParameteri*(this: JOGL11, target: int32, pname: int32, param: int32) =
        this.gl11.glTexParameteri(target, pname, param)

method glTexParameteriv*(this: JOGL11, target: int32, pname: int32, params: JArray[int32], offset: int32) {.base.} =
        this.gl11.glTexParameteriv(target, pname, params, offset)

method glTexParameteriv*(this: JOGL11, target: int32, pname: int32, params: IntBuffer) {.base.} =
        this.gl11.glTexParameteriv(target, pname, params)

method glTexParameterxv*(this: JOGL11, target: int32, pname: int32, params: JArray[int32], offset: int32) {.base.} =
        this.gl11.glTexParameteriv(target, pname, params, offset)

method glVertexPointer*(this: JOGL11, size: int32, `type`: int32, stride: int32, offset: int32) =
        this.gl11.glVertexPointer(size, `type`, stride, offset)

when declared(newJOGL11Hook1):
    newJOGL11Hook1 = proc (gl: GL): JOGL10 = newJOGL11(gl)

when declared(newJOGL11Hook2):
    newJOGL11Hook2 = proc (gl: GL, gl2: GL2): JOGL10 = newJOGL11(gl, gl2)

