# Generated Code Do Not Modify
# package org.allbinary.graphics

{.warning[UnusedImport]: off.}
import allbinary_java
import android/graphics/Bitmap as BitmapModule
export BitmapModule
import org/allbinary/platform/graphics/PlatformBitmapBase as PlatformBitmapBaseModule
export PlatformBitmapBaseModule

type
    OpenGLBitmap* = ref object of PlatformBitmapBase
        bitmap*: Bitmap

proc newOpenGLBitmap*(bitmap: JObject): OpenGLBitmap
proc initOpenGLBitmap*(this: OpenGLBitmap, bitmap: JObject)
method getPixels*(this: OpenGLBitmap, pixels: JArray[int32], offset: int32, stride: int32, x: int32, y: int32, width: int32, height: int32) {.base.}
method setPixels*(this: OpenGLBitmap, pixels: JArray[int32], offset: int32, stride: int32, x: int32, y: int32, width: int32, height: int32) {.base.}
method getWidth*(this: OpenGLBitmap): int32 {.discardable.}
method getHeight*(this: OpenGLBitmap): int32 {.discardable.}
method recycle*(this: OpenGLBitmap) {.base.}



# Java field initializers run after the base initializer
proc initFieldsOpenGLBitmap(this: OpenGLBitmap) =
    
    discard

proc initOpenGLBitmap*(this: OpenGLBitmap, bitmap: JObject) =
        initPlatformBitmapBase(this)
        this.initFieldsOpenGLBitmap()
        this.bitmap = Bitmap(JObject(bitmap))

proc newOpenGLBitmap*(bitmap: JObject): OpenGLBitmap =
    result = jnewNamed(OpenGLBitmap(), "org.allbinary.graphics.OpenGLBitmap")
    initOpenGLBitmap(result, bitmap)

method getPixels*(this: OpenGLBitmap, pixels: JArray[int32], offset: int32, stride: int32, x: int32, y: int32, width: int32, height: int32) {.base.} =
        this.bitmap.getPixels(pixels, offset, stride, x, y, width, height)

method setPixels*(this: OpenGLBitmap, pixels: JArray[int32], offset: int32, stride: int32, x: int32, y: int32, width: int32, height: int32) {.base.} =
        this.bitmap.setPixels(pixels, offset, stride, x, y, width, height)

method getWidth*(this: OpenGLBitmap): int32 {.discardable.} =
        return this.bitmap.getWidth()

method getHeight*(this: OpenGLBitmap): int32 {.discardable.} =
        return this.bitmap.getHeight()

method recycle*(this: OpenGLBitmap) {.base.} =
        this.bitmap.recycle()

when declared(newOpenGLBitmapHook1):
    newOpenGLBitmapHook1 = proc (bitmap: JObject): PlatformBitmapBase = newOpenGLBitmap(bitmap)

