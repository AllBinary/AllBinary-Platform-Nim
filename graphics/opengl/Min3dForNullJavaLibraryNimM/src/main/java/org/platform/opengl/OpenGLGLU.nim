# Generated Code Do Not Modify
# package org.platform.opengl

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/khronos/opengles/GL10 as GL10Module
export GL10Module

type
    OpenGLGLU* = ref object of JObject

proc newOpenGLGLU*(): OpenGLGLU
proc getInstance*(t: typedesc[OpenGLGLU]): OpenGLGLU {.discardable.}
method gluLookAt*(this: OpenGLGLU, gl: GL10, eyeX: float32, eyeY: float32, eyeZ: float32, centerX: float32, centerY: float32, centerZ: float32, upX: float32, upY: float32, upZ: float32) {.base.}
method gluProject*(this: OpenGLGLU, gl: GL10, objX: float32, objY: float32, objZ: float32, model: JArray[float32], modelOffset: int32, project: JArray[float32], projectOffset: int32, view: JArray[int32], viewOffset: int32, win: JArray[float32], winOffset: int32): int32 {.base, discardable.}
method gluUnProject*(this: OpenGLGLU, gl: GL10, winX: float32, winY: float32, winZ: float32, model: JArray[float32], modelOffset: int32, project: JArray[float32], projectOffset: int32, view: JArray[int32], viewOffset: int32, obj: JArray[float32], objOffset: int32): int32 {.base, discardable.}
method glFrustumf*(this: OpenGLGLU, gl: GL10, lt: float32, rt: float32, btm: float32, top: float32, zNear: float32, zFar: float32) {.base.}


var OpenGLGLU_instanceValue: OpenGLGLU
var OpenGLGLU_instanceSet = false
var OpenGLGLU_instanceFailed = false
proc instance*(t: typedesc[OpenGLGLU]): OpenGLGLU =
    if not OpenGLGLU_instanceSet:
        OpenGLGLU_instanceSet = true
        try:
            OpenGLGLU_instanceValue = newOpenGLGLU()
        except JException:
            OpenGLGLU_instanceFailed = true
            raise
    elif OpenGLGLU_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OpenGLGLU")
    OpenGLGLU_instanceValue


proc initOpenGLGLU*(this: OpenGLGLU) =
    discard

proc newOpenGLGLU*(): OpenGLGLU =
    result = jnewNamed(OpenGLGLU(), "org.platform.opengl.OpenGLGLU")
    initOpenGLGLU(result)

proc getInstance*(t: typedesc[OpenGLGLU]): OpenGLGLU {.discardable.} =
        return OpenGLGLU.instance

method gluLookAt*(this: OpenGLGLU, gl: GL10, eyeX: float32, eyeY: float32, eyeZ: float32, centerX: float32, centerY: float32, centerZ: float32, upX: float32, upY: float32, upZ: float32) {.base.} =
        raise newJException("RuntimeException", "")

method gluProject*(this: OpenGLGLU, gl: GL10, objX: float32, objY: float32, objZ: float32, model: JArray[float32], modelOffset: int32, project: JArray[float32], projectOffset: int32, view: JArray[int32], viewOffset: int32, win: JArray[float32], winOffset: int32): int32 {.base, discardable.} =
        raise newJException("RuntimeException", "")

method gluUnProject*(this: OpenGLGLU, gl: GL10, winX: float32, winY: float32, winZ: float32, model: JArray[float32], modelOffset: int32, project: JArray[float32], projectOffset: int32, view: JArray[int32], viewOffset: int32, obj: JArray[float32], objOffset: int32): int32 {.base, discardable.} =
        raise newJException("RuntimeException", "")

method glFrustumf*(this: OpenGLGLU, gl: GL10, lt: float32, rt: float32, btm: float32, top: float32, zNear: float32, zFar: float32) {.base.} =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckOpenGLGLU() {.used.} =
        discard OpenGLGLU.getInstance()
        discard OpenGLGLU.instance


when defined(jClinits):
    proc jclinitOpenGLGLU*() =
        discard OpenGLGLU.instance


