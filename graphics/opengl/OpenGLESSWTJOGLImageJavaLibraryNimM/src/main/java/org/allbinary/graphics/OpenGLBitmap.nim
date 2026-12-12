# Generated Code Do Not Modify
# package org.allbinary.graphics

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/platform/graphics/PlatformBitmapBase as PlatformBitmapBaseModule
export PlatformBitmapBaseModule

type
    OpenGLBitmap* = ref object of PlatformBitmapBase
        image*: JQ_javax_microedition_lcdui_ImageModule.Image

proc newOpenGLBitmap*(bitmap: JObject): OpenGLBitmap
proc initOpenGLBitmap*(this: OpenGLBitmap, bitmap: JObject)
method getImage*(this: OpenGLBitmap): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.}
method getDepth*(this: OpenGLBitmap): int32 {.base, discardable.}
method getPixels*(this: OpenGLBitmap, pixels: JArray[int32], offset: int32, stride: int32, x: int32, y: int32, width: int32, height: int32) {.base.}
method setPixels*(this: OpenGLBitmap, pixels: JArray[int32], offset: int32, stride: int32, x: int32, y: int32, width: int32, height: int32) {.base.}
method getWidth*(this: OpenGLBitmap): int32 {.discardable.}
method getHeight*(this: OpenGLBitmap): int32 {.discardable.}
method recycle*(this: OpenGLBitmap) {.base.}

import org/allbinary/DisposalUtil as DisposalUtilModule
export DisposalUtilModule
import org/microemu/device/swt/SwtImmutableImage as SwtImmutableImageModule
export SwtImmutableImageModule
import org/microemu/device/swt/SwtMutableImage as SwtMutableImageModule
export SwtMutableImageModule


# Java field initializers run after the base initializer
proc initFieldsOpenGLBitmap(this: OpenGLBitmap) =
    
    discard

proc initOpenGLBitmap*(this: OpenGLBitmap, bitmap: JObject) =
        initPlatformBitmapBase(this)
        this.initFieldsOpenGLBitmap()
        this.image = JQ_javax_microedition_lcdui_ImageModule.Image(JObject(bitmap))

proc newOpenGLBitmap*(bitmap: JObject): OpenGLBitmap =
    result = jnewNamed(OpenGLBitmap(), "org.allbinary.graphics.OpenGLBitmap")
    initOpenGLBitmap(result, bitmap)

method getImage*(this: OpenGLBitmap): JQ_javax_microedition_lcdui_ImageModule.Image {.discardable.} =
        return this.image

method getDepth*(this: OpenGLBitmap): int32 {.base, discardable.} =
        if this.image.isMutable():
            let mutableImage: SwtMutableImage = SwtMutableImage(JObject(this.image))
            return mutableImage.getDepth()
        else:
            let immutableImage: SwtImmutableImage = SwtImmutableImage(JObject(this.image))
            return immutableImage.getDepth()

method getPixels*(this: OpenGLBitmap, pixels: JArray[int32], offset: int32, stride: int32, x: int32, y: int32, width: int32, height: int32) {.base.} =
        if this.image.isMutable():
            let mutableImage: SwtMutableImage = SwtMutableImage(JObject(this.image))
            mutableImage.getRGB(pixels, offset, stride, x, y, width, height)
            discard
        else:
            let immutableImage: SwtImmutableImage = SwtImmutableImage(JObject(this.image))
            immutableImage.getRGB(pixels, offset, stride, x, y, width, height)

method setPixels*(this: OpenGLBitmap, pixels: JArray[int32], offset: int32, stride: int32, x: int32, y: int32, width: int32, height: int32) {.base.} =
        this.image.setRGB2(pixels, offset, height, x, y, width, height)

method getWidth*(this: OpenGLBitmap): int32 {.discardable.} =
        return this.image.getWidth()

method getHeight*(this: OpenGLBitmap): int32 {.discardable.} =
        return this.image.getHeight()

method recycle*(this: OpenGLBitmap) {.base.} =
        DisposalUtil.getInstance().disposeImage(this.image)

when declared(newOpenGLBitmapHook1):
    newOpenGLBitmapHook1 = proc (bitmap: JObject): PlatformBitmapBase = newOpenGLBitmap(bitmap)

