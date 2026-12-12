# Generated Code Do Not Modify
# package org.platform.opengl

{.warning[UnusedImport]: off.}
import allbinary_java
import java/nio/ByteBuffer as ByteBufferModule
export ByteBufferModule
import javax/microedition/khronos/opengles/GL10 as GL10Module
export GL10Module
import org/allbinary/graphics/OpenGLBitmap as OpenGLBitmapModule
export OpenGLBitmapModule
import org/allbinary/image/opengles/OpenGLESImage as OpenGLESImageModule
export OpenGLESImageModule

type
    OpenGLGLUUtils* = ref object of JObject

proc newOpenGLGLUUtils*(): OpenGLGLUUtils
proc getInstance*(t: typedesc[OpenGLGLUUtils]): OpenGLGLUUtils {.discardable.}
method makeByteBuffer*(this: OpenGLGLUUtils, bmp: OpenGLBitmap, flip: bool): ByteBuffer {.base, discardable.}
method texImage2D*(this: OpenGLGLUUtils, gl: GL10, glVersion: string, target: int32, level: int32, generateMipMap: bool, openGLESImage: OpenGLESImage, border: int32, flip: bool) {.base.}
method texImage2D*(this: OpenGLGLUUtils, gl: GL10, glVersion: string, target: int32, level: int32, generateMipMap: bool, bitmap: OpenGLBitmap, border: int32, flip: bool) {.base.}


var OpenGLGLUUtils_instanceValue: OpenGLGLUUtils
var OpenGLGLUUtils_instanceSet = false
var OpenGLGLUUtils_instanceFailed = false
proc instance*(t: typedesc[OpenGLGLUUtils]): OpenGLGLUUtils =
    if not OpenGLGLUUtils_instanceSet:
        OpenGLGLUUtils_instanceSet = true
        try:
            OpenGLGLUUtils_instanceValue = newOpenGLGLUUtils()
        except JException:
            OpenGLGLUUtils_instanceFailed = true
            raise
    elif OpenGLGLUUtils_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OpenGLGLUUtils")
    OpenGLGLUUtils_instanceValue


proc initOpenGLGLUUtils*(this: OpenGLGLUUtils) =
    discard

proc newOpenGLGLUUtils*(): OpenGLGLUUtils =
    result = jnewNamed(OpenGLGLUUtils(), "org.platform.opengl.OpenGLGLUUtils")
    initOpenGLGLUUtils(result)

proc getInstance*(t: typedesc[OpenGLGLUUtils]): OpenGLGLUUtils {.discardable.} =
        return OpenGLGLUUtils.instance

method makeByteBuffer*(this: OpenGLGLUUtils, bmp: OpenGLBitmap, flip: bool): ByteBuffer {.base, discardable.} =
        raise newJException("RuntimeException", "")

method texImage2D*(this: OpenGLGLUUtils, gl: GL10, glVersion: string, target: int32, level: int32, generateMipMap: bool, openGLESImage: OpenGLESImage, border: int32, flip: bool) {.base.} =
        raise newJException("RuntimeException", "")

method texImage2D*(this: OpenGLGLUUtils, gl: GL10, glVersion: string, target: int32, level: int32, generateMipMap: bool, bitmap: OpenGLBitmap, border: int32, flip: bool) {.base.} =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckOpenGLGLUUtils() {.used.} =
        discard OpenGLGLUUtils.getInstance()
        discard OpenGLGLUUtils.instance


when defined(jClinits):
    proc jclinitOpenGLGLUUtils*() =
        discard OpenGLGLUUtils.instance


