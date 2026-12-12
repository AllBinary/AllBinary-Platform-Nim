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
import com/jogamp/opengl/glu/GLU as GLUModule
export GLUModule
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
import javax/microedition/khronos/opengles/GL10 as GL10Module
export GL10Module

#JOGLEToKhronosGL10
type
    JOGL10* = ref object of GL10
        RED*: string
        GREEN*: string
        BLUE*: string
        ALPHA*: string
        PNAME*: string
        U_PNAME*: string
        PARAM*: string
        PARAMS*: string
        LIGHT*: string
        FACE*: string
        TARGET*: string
        gl10*: GL2
        glu*: GLU
        GL_LINE*: int32
        GL_QUAD_STRIP*: int32

proc newJOGL10*(gl: GL, gl2: GL2): JOGL10
proc initJOGL10*(this: JOGL10, gl: GL, gl2: GL2)
method getJOGLGL*(this: JOGL10): GL2 {.base, discardable.}
method glActiveTexture*(this: JOGL10, texture: int32)
method glAlphaFunc*(this: JOGL10, `func`: int32, `ref`: float32)
method glBindTexture*(this: JOGL10, target: int32, texture: int32)
method glBlendFunc*(this: JOGL10, sfactor: int32, dfactor: int32)
method glClear*(this: JOGL10, mask: int32)
method glClearColor*(this: JOGL10, red: float32, green: float32, blue: float32, alpha: float32)
method glClearDepthf*(this: JOGL10, depth: float32)
method glClearStencil*(this: JOGL10, s: int32)
method glClientActiveTexture*(this: JOGL10, texture: int32)
method glColor4f*(this: JOGL10, red: float32, green: float32, blue: float32, alpha: float32)
method glColorMask*(this: JOGL10, red: bool, green: bool, blue: bool, alpha: bool)
method glColorPointer*(this: JOGL10, size: int32, `type`: int32, stride: int32, pointer: Buffer)
method glCompressedTexImage2D*(this: JOGL10, target: int32, level: int32, internalformat: int32, width: int32, height: int32, border: int32, imageSize: int32, data: Buffer)
method glCompressedTexSubImage2D*(this: JOGL10, target: int32, level: int32, xoffset: int32, yoffset: int32, width: int32, height: int32, format: int32, imageSize: int32, data: Buffer)
method glCopyTexImage2D*(this: JOGL10, target: int32, level: int32, internalformat: int32, x: int32, y: int32, width: int32, height: int32, border: int32)
method glCopyTexSubImage2D*(this: JOGL10, target: int32, level: int32, xoffset: int32, yoffset: int32, x: int32, y: int32, width: int32, height: int32)
method glCullFace*(this: JOGL10, mode: int32)
method glDeleteTextures*(this: JOGL10, n: int32, textures: JArray[int32], offset: int32)
method glDeleteTextures*(this: JOGL10, n: int32, textures: IntBuffer)
method glDepthFunc*(this: JOGL10, `func`: int32)
method glDepthMask*(this: JOGL10, flag: bool)
method glDepthRangef*(this: JOGL10, zNear: float32, zFar: float32)
method glDisable*(this: JOGL10, cap: int32)
method glDisableClientState*(this: JOGL10, array: int32)
method glDrawArrays*(this: JOGL10, mode: int32, first: int32, count: int32)
method glDrawElements*(this: JOGL10, mode: int32, count: int32, `type`: int32, indices: Buffer)
method glEnable*(this: JOGL10, cap: int32)
method glEnableClientState*(this: JOGL10, array: int32)
method glFinish*(this: JOGL10)
method glFlush*(this: JOGL10)
method glFogf*(this: JOGL10, pname: int32, param: float32)
method glFogfv*(this: JOGL10, pname: int32, params: JArray[float32], offset: int32)
method glFogfv*(this: JOGL10, pname: int32, params: FloatBuffer)
method glFrontFace*(this: JOGL10, mode: int32)
method glFrustumf*(this: JOGL10, left: float32, right: float32, bottom: float32, top: float32, zNear: float32, zFar: float32)
method glGenTextures*(this: JOGL10, n: int32, textures: JArray[int32], offset: int32)
method glGenTextures*(this: JOGL10, n: int32, textures: IntBuffer)
method glGetError*(this: JOGL10): int32 {.discardable.}
method glGetIntegerv*(this: JOGL10, pname: int32, params: JArray[int32], offset: int32)
method glGetIntegerv*(this: JOGL10, pname: int32, params: IntBuffer)
method glGetString*(this: JOGL10, name: int32): string {.discardable.}
method glHint*(this: JOGL10, target: int32, mode: int32)
method glLightModelf*(this: JOGL10, pname: int32, param: float32)
method glLightModelfv*(this: JOGL10, pname: int32, params: JArray[float32], offset: int32)
method glLightModelfv*(this: JOGL10, pname: int32, params: FloatBuffer)
method glLightf*(this: JOGL10, light: int32, pname: int32, param: float32)
method glLightfv*(this: JOGL10, light: int32, pname: int32, params: JArray[float32], offset: int32)
method glLightfv*(this: JOGL10, light: int32, pname: int32, params: FloatBuffer)
method glLineWidth*(this: JOGL10, width: float32)
method glLoadIdentity*(this: JOGL10)
method glLoadMatrixf*(this: JOGL10, m: JArray[float32], offset: int32)
method glLoadMatrixf*(this: JOGL10, m: FloatBuffer)
method glLogicOp*(this: JOGL10, opcode: int32)
method glMaterialf*(this: JOGL10, face: int32, pname: int32, param: float32)
method glMaterialfv*(this: JOGL10, face: int32, pname: int32, params: JArray[float32], offset: int32)
method glMaterialfv*(this: JOGL10, face: int32, pname: int32, params: FloatBuffer)
method glMatrixMode*(this: JOGL10, mode: int32)
method glMultMatrixf*(this: JOGL10, m: JArray[float32], offset: int32)
method glMultMatrixf*(this: JOGL10, m: FloatBuffer)
method glMultiTexCoord4f*(this: JOGL10, target: int32, s: float32, jt: float32, r: float32, q: float32)
method glNormal3f*(this: JOGL10, nx: float32, ny: float32, nz: float32)
method glNormalPointer*(this: JOGL10, `type`: int32, stride: int32, pointer: Buffer)
method glOrthof*(this: JOGL10, left: float32, right: float32, bottom: float32, top: float32, zNear: float32, zFar: float32)
method glPixelStorei*(this: JOGL10, pname: int32, param: int32)
method glPointSize*(this: JOGL10, size: float32)
method glPolygonOffset*(this: JOGL10, factor: float32, units: float32)
method glPopMatrix*(this: JOGL10)
method glPushMatrix*(this: JOGL10)
method glReadPixels*(this: JOGL10, x: int32, y: int32, width: int32, height: int32, format: int32, `type`: int32, pixels: Buffer)
method glRotatef*(this: JOGL10, angle: float32, x: float32, y: float32, z: float32)
method glRotatex*(this: JOGL10, angle: int32, x: int32, y: int32, z: int32)
method glSampleCoverage*(this: JOGL10, value: float32, invert: bool)
method glScalef*(this: JOGL10, x: float32, y: float32, z: float32)
method glScalex*(this: JOGL10, x: int32, y: int32, z: int32)
method glScissor*(this: JOGL10, x: int32, y: int32, width: int32, height: int32)
method glShadeModel*(this: JOGL10, mode: int32)
method glStencilFunc*(this: JOGL10, `func`: int32, `ref`: int32, mask: int32)
method glStencilMask*(this: JOGL10, mask: int32)
method glStencilOp*(this: JOGL10, fail: int32, zfail: int32, zpass: int32)
method glTexCoordPointer*(this: JOGL10, size: int32, `type`: int32, stride: int32, pointer: Buffer)
method glTexEnvf*(this: JOGL10, target: int32, pname: int32, param: float32)
method glTexEnvfv*(this: JOGL10, target: int32, pname: int32, params: JArray[float32], offset: int32)
method glTexEnvfv*(this: JOGL10, target: int32, pname: int32, params: FloatBuffer)
method glTexImage2D*(this: JOGL10, target: int32, level: int32, internalformat: int32, width: int32, height: int32, border: int32, format: int32, `type`: int32, pixels: Buffer)
method glTexParameterf*(this: JOGL10, target: int32, pname: int32, param: float32)
method glTexParameteri*(this: JOGL10, target: int32, pname: int32, param: int32)
method glTexSubImage2D*(this: JOGL10, target: int32, level: int32, xoffset: int32, yoffset: int32, width: int32, height: int32, format: int32, `type`: int32, pixels: Buffer)
method glTranslatef*(this: JOGL10, x: float32, y: float32, z: float32)
method glVertexPointer*(this: JOGL10, size: int32, `type`: int32, stride: int32, pointer: Buffer)
method glViewport*(this: JOGL10, x: int32, y: int32, width: int32, height: int32)
method glBegin*(this: JOGL10, i: int32)
method glEnd*(this: JOGL10)
method glVertex3f*(this: JOGL10, f: float32, f2: float32, f3: float32)
method glPolygonMode*(this: JOGL10, i: int32, i1: int32)



# Java field initializers run after the base initializer
proc initFieldsJOGL10(this: JOGL10) =
    this.RED = "red: "
    this.GREEN = " green: "
    this.BLUE = " blue: "
    this.ALPHA = " alpha: "
    this.PNAME = "pname: "
    this.U_PNAME = " pname: "
    this.PARAM = " param: "
    this.PARAMS = " params: "
    this.LIGHT = "light: "
    this.FACE = "face: "
    this.TARGET = "target: "
    
    
    
    
    discard

proc initJOGL10*(this: JOGL10, gl: GL, gl2: GL2) =
        this.initFieldsJOGL10()
        this.gl10 = gl2
        this.glu = GLU.createGLU(this.gl10)
        this.GL_LINE = GL2.GL_LINE
        this.GL_QUAD_STRIP = GL2.GL_QUAD_STRIP

proc newJOGL10*(gl: GL, gl2: GL2): JOGL10 =
    result = jnewNamed(JOGL10(), "org.allbinary.opengles.JOGL10")
    initJOGL10(result, gl, gl2)

method getJOGLGL*(this: JOGL10): GL2 {.base, discardable.} =
        return this.gl10

method glActiveTexture*(this: JOGL10, texture: int32) =
        this.gl10.glActiveTexture(texture)

method glAlphaFunc*(this: JOGL10, `func`: int32, `ref`: float32) =
        this.gl10.glAlphaFunc(`func`, `ref`)

method glBindTexture*(this: JOGL10, target: int32, texture: int32) =
        this.gl10.glBindTexture(target, texture)

method glBlendFunc*(this: JOGL10, sfactor: int32, dfactor: int32) =
        this.gl10.glBlendFunc(sfactor, dfactor)

method glClear*(this: JOGL10, mask: int32) =
        this.gl10.glClear(mask)

method glClearColor*(this: JOGL10, red: float32, green: float32, blue: float32, alpha: float32) =
        this.gl10.glClearColor(red, green, blue, alpha)

method glClearDepthf*(this: JOGL10, depth: float32) =
        this.gl10.glClearDepthf(depth)

method glClearStencil*(this: JOGL10, s: int32) =
        this.gl10.glClearStencil(s)

method glClientActiveTexture*(this: JOGL10, texture: int32) =
        this.gl10.glClientActiveTexture(texture)

method glColor4f*(this: JOGL10, red: float32, green: float32, blue: float32, alpha: float32) =
        this.gl10.glColor4f(red, green, blue, alpha)

method glColorMask*(this: JOGL10, red: bool, green: bool, blue: bool, alpha: bool) =
        this.gl10.glColorMask(red, green, blue, alpha)

method glColorPointer*(this: JOGL10, size: int32, `type`: int32, stride: int32, pointer: Buffer) =
        this.gl10.glColorPointer(size, `type`, stride, pointer)

method glCompressedTexImage2D*(this: JOGL10, target: int32, level: int32, internalformat: int32, width: int32, height: int32, border: int32, imageSize: int32, data: Buffer) =
        this.gl10.glCompressedTexImage2D(target, level, internalformat, width, height, border, imageSize, data)

method glCompressedTexSubImage2D*(this: JOGL10, target: int32, level: int32, xoffset: int32, yoffset: int32, width: int32, height: int32, format: int32, imageSize: int32, data: Buffer) =
        this.gl10.glCompressedTexSubImage2D(target, level, xoffset, yoffset, width, height, format, imageSize, data)

method glCopyTexImage2D*(this: JOGL10, target: int32, level: int32, internalformat: int32, x: int32, y: int32, width: int32, height: int32, border: int32) =
        this.gl10.glCopyTexImage2D(target, level, internalformat, x, y, width, height, border)

method glCopyTexSubImage2D*(this: JOGL10, target: int32, level: int32, xoffset: int32, yoffset: int32, x: int32, y: int32, width: int32, height: int32) =
        this.gl10.glCopyTexSubImage2D(target, level, xoffset, yoffset, x, y, width, height)

method glCullFace*(this: JOGL10, mode: int32) =
        this.gl10.glCullFace(mode)

method glDeleteTextures*(this: JOGL10, n: int32, textures: JArray[int32], offset: int32) =
        this.gl10.glDeleteTextures(n, textures, offset)

method glDeleteTextures*(this: JOGL10, n: int32, textures: IntBuffer) =
        this.gl10.glDeleteTextures(n, textures)

method glDepthFunc*(this: JOGL10, `func`: int32) =
        this.gl10.glDepthFunc(`func`)

method glDepthMask*(this: JOGL10, flag: bool) =
        this.gl10.glDepthMask(flag)

method glDepthRangef*(this: JOGL10, zNear: float32, zFar: float32) =
        this.gl10.glDepthRangef(zNear, zFar)

method glDisable*(this: JOGL10, cap: int32) =
        this.gl10.glDisable(cap)

method glDisableClientState*(this: JOGL10, array: int32) =
        this.gl10.glDisableClientState(array)

method glDrawArrays*(this: JOGL10, mode: int32, first: int32, count: int32) =
        this.gl10.glDrawArrays(mode, first, count)

method glDrawElements*(this: JOGL10, mode: int32, count: int32, `type`: int32, indices: Buffer) =
        this.gl10.glDrawElements(mode, count, `type`, indices)

method glEnable*(this: JOGL10, cap: int32) =
        this.gl10.glEnable(cap)

method glEnableClientState*(this: JOGL10, array: int32) =
        this.gl10.glEnableClientState(array)

method glFinish*(this: JOGL10) =
        this.gl10.glFinish()

method glFlush*(this: JOGL10) =
        this.gl10.glFlush()

method glFogf*(this: JOGL10, pname: int32, param: float32) =
        this.gl10.glFogf(pname, param)

method glFogfv*(this: JOGL10, pname: int32, params: JArray[float32], offset: int32) =
        this.gl10.glFogfv(pname, params, offset)

method glFogfv*(this: JOGL10, pname: int32, params: FloatBuffer) =
        this.gl10.glFogfv(pname, params)

method glFrontFace*(this: JOGL10, mode: int32) =
        this.gl10.glFrontFace(mode)

method glFrustumf*(this: JOGL10, left: float32, right: float32, bottom: float32, top: float32, zNear: float32, zFar: float32) =
        this.gl10.glFrustumf(left, right, bottom, top, zNear, zFar)

method glGenTextures*(this: JOGL10, n: int32, textures: JArray[int32], offset: int32) =
        this.gl10.glGenTextures(n, textures, offset)

method glGenTextures*(this: JOGL10, n: int32, textures: IntBuffer) =
        this.gl10.glGenTextures(n, textures)

method glGetError*(this: JOGL10): int32 {.discardable.} =
        return this.gl10.glGetError()

method glGetIntegerv*(this: JOGL10, pname: int32, params: JArray[int32], offset: int32) =
        this.gl10.glGetIntegerv(pname, params, offset)

method glGetIntegerv*(this: JOGL10, pname: int32, params: IntBuffer) =
        this.gl10.glGetIntegerv(pname, params)

method glGetString*(this: JOGL10, name: int32): string {.discardable.} =
        return this.gl10.glGetString(name)

method glHint*(this: JOGL10, target: int32, mode: int32) =
        this.gl10.glHint(target, mode)

method glLightModelf*(this: JOGL10, pname: int32, param: float32) =
        this.gl10.glLightModelf(pname, param)

method glLightModelfv*(this: JOGL10, pname: int32, params: JArray[float32], offset: int32) =
        this.gl10.glLightModelfv(pname, params, offset)

method glLightModelfv*(this: JOGL10, pname: int32, params: FloatBuffer) =
        this.gl10.glLightModelfv(pname, params)

method glLightf*(this: JOGL10, light: int32, pname: int32, param: float32) =
        this.gl10.glLightf(light, pname, param)

method glLightfv*(this: JOGL10, light: int32, pname: int32, params: JArray[float32], offset: int32) =
        this.gl10.glLightfv(light, pname, params, offset)

method glLightfv*(this: JOGL10, light: int32, pname: int32, params: FloatBuffer) =
        this.gl10.glLightfv(light, pname, params)

method glLineWidth*(this: JOGL10, width: float32) =
        this.gl10.glLineWidth(width)

method glLoadIdentity*(this: JOGL10) =
        this.gl10.glLoadIdentity()

method glLoadMatrixf*(this: JOGL10, m: JArray[float32], offset: int32) =
        this.gl10.glLoadMatrixf(m, offset)

method glLoadMatrixf*(this: JOGL10, m: FloatBuffer) =
        this.gl10.glLoadMatrixf(m)

method glLogicOp*(this: JOGL10, opcode: int32) =
        this.gl10.glLogicOp(opcode)

method glMaterialf*(this: JOGL10, face: int32, pname: int32, param: float32) =
        this.gl10.glMaterialf(face, pname, param)

method glMaterialfv*(this: JOGL10, face: int32, pname: int32, params: JArray[float32], offset: int32) =
        this.gl10.glMaterialfv(face, pname, params, offset)

method glMaterialfv*(this: JOGL10, face: int32, pname: int32, params: FloatBuffer) =
        this.gl10.glMaterialfv(face, pname, params)

method glMatrixMode*(this: JOGL10, mode: int32) =
        this.gl10.glMatrixMode(mode)

method glMultMatrixf*(this: JOGL10, m: JArray[float32], offset: int32) =
        this.gl10.glMultMatrixf(m, offset)

method glMultMatrixf*(this: JOGL10, m: FloatBuffer) =
        this.gl10.glMultMatrixf(m)

method glMultiTexCoord4f*(this: JOGL10, target: int32, s: float32, jt: float32, r: float32, q: float32) =
        this.gl10.glMultiTexCoord4f(target, s, jt, r, q)

method glNormal3f*(this: JOGL10, nx: float32, ny: float32, nz: float32) =
        this.gl10.glNormal3f(nx, ny, nz)

method glNormalPointer*(this: JOGL10, `type`: int32, stride: int32, pointer: Buffer) =
        this.gl10.glNormalPointer(`type`, stride, pointer)

method glOrthof*(this: JOGL10, left: float32, right: float32, bottom: float32, top: float32, zNear: float32, zFar: float32) =
        this.gl10.glOrthof(left, right, bottom, top, zNear, zFar)

method glPixelStorei*(this: JOGL10, pname: int32, param: int32) =
        this.gl10.glPixelStorei(pname, param)

method glPointSize*(this: JOGL10, size: float32) =
        this.gl10.glPointSize(size)

method glPolygonOffset*(this: JOGL10, factor: float32, units: float32) =
        this.gl10.glPolygonOffset(factor, units)

method glPopMatrix*(this: JOGL10) =
        this.gl10.glPopMatrix()

method glPushMatrix*(this: JOGL10) =
        this.gl10.glPushMatrix()

method glReadPixels*(this: JOGL10, x: int32, y: int32, width: int32, height: int32, format: int32, `type`: int32, pixels: Buffer) =
        this.gl10.glReadPixels(x, y, width, height, format, `type`, pixels)

method glRotatef*(this: JOGL10, angle: float32, x: float32, y: float32, z: float32) =
        this.gl10.glRotatef(angle, x, y, z)

method glRotatex*(this: JOGL10, angle: int32, x: int32, y: int32, z: int32) =
        this.gl10.glRotatef(angle, x, y, z)

method glSampleCoverage*(this: JOGL10, value: float32, invert: bool) =
        this.gl10.glSampleCoverage(value, invert)

method glScalef*(this: JOGL10, x: float32, y: float32, z: float32) =
        this.gl10.glScalef(x, y, z)

method glScalex*(this: JOGL10, x: int32, y: int32, z: int32) =
        this.gl10.glScalef(x, y, z)

method glScissor*(this: JOGL10, x: int32, y: int32, width: int32, height: int32) =
        this.gl10.glScissor(x, y, width, height)

method glShadeModel*(this: JOGL10, mode: int32) =
        this.gl10.glShadeModel(mode)

method glStencilFunc*(this: JOGL10, `func`: int32, `ref`: int32, mask: int32) =
        this.gl10.glStencilFunc(`func`, `ref`, mask)

method glStencilMask*(this: JOGL10, mask: int32) =
        this.gl10.glStencilMask(mask)

method glStencilOp*(this: JOGL10, fail: int32, zfail: int32, zpass: int32) =
        this.gl10.glStencilOp(fail, zfail, zpass)

method glTexCoordPointer*(this: JOGL10, size: int32, `type`: int32, stride: int32, pointer: Buffer) =
        this.gl10.glTexCoordPointer(size, `type`, stride, pointer)

method glTexEnvf*(this: JOGL10, target: int32, pname: int32, param: float32) =
        this.gl10.glTexEnvf(target, pname, param)

method glTexEnvfv*(this: JOGL10, target: int32, pname: int32, params: JArray[float32], offset: int32) =
        this.gl10.glTexEnvfv(target, pname, params, offset)

method glTexEnvfv*(this: JOGL10, target: int32, pname: int32, params: FloatBuffer) =
        this.gl10.glTexEnvfv(target, pname, params)

method glTexImage2D*(this: JOGL10, target: int32, level: int32, internalformat: int32, width: int32, height: int32, border: int32, format: int32, `type`: int32, pixels: Buffer) =
        this.gl10.glTexImage2D(target, level, internalformat, width, height, border, format, `type`, pixels)

method glTexParameterf*(this: JOGL10, target: int32, pname: int32, param: float32) =
        this.gl10.glTexParameterf(target, pname, param)

method glTexParameteri*(this: JOGL10, target: int32, pname: int32, param: int32) =
        this.gl10.glTexParameteri(target, pname, param)

method glTexSubImage2D*(this: JOGL10, target: int32, level: int32, xoffset: int32, yoffset: int32, width: int32, height: int32, format: int32, `type`: int32, pixels: Buffer) =
        this.gl10.glTexSubImage2D(target, level, xoffset, yoffset, width, height, format, `type`, pixels)

method glTranslatef*(this: JOGL10, x: float32, y: float32, z: float32) =
        this.gl10.glTranslatef(x, y, z)

method glVertexPointer*(this: JOGL10, size: int32, `type`: int32, stride: int32, pointer: Buffer) =
        this.gl10.glVertexPointer(size, `type`, stride, pointer)

method glViewport*(this: JOGL10, x: int32, y: int32, width: int32, height: int32) =
        this.gl10.glViewport(x, y, width, height)

method glBegin*(this: JOGL10, i: int32) =
        this.gl10.glBegin(i)

method glEnd*(this: JOGL10) =
        this.gl10.glEnd()

method glVertex3f*(this: JOGL10, f: float32, f2: float32, f3: float32) =
        this.gl10.glVertex3f(f, f2, f3)

method glPolygonMode*(this: JOGL10, i: int32, i1: int32) =
        this.gl10.glPolygonMode(i, i1)

