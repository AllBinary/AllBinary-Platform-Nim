# Generated Code Do Not Modify
# package org.allbinary.graphics

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/InputStream as InputStreamModule
export InputStreamModule
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import org/allbinary/platform/graphics/PlatformBitmapBaseFactory as PlatformBitmapBaseFactoryModule
export PlatformBitmapBaseFactoryModule
import org/allbinary/platform/graphics/PlatformBitmapBase as PlatformBitmapBaseModule
export PlatformBitmapBaseModule
import org/allbinary/graphics/OpenGLBitmapConfig as OpenGLBitmapConfigModule
export OpenGLBitmapConfigModule
import org/allbinary/graphics/OpenGLBitmap as OpenGLBitmapModule
export OpenGLBitmapModule

type
    OpenGLBitmapFactory* = ref object of PlatformBitmapBaseFactory
        ARGB_8888*: OpenGLBitmapConfig

proc newOpenGLBitmapFactory*(): OpenGLBitmapFactory
proc getInstance*(t: typedesc[OpenGLBitmapFactory]): OpenGLBitmapFactory {.discardable.}
method createBitmap*(this: OpenGLBitmapFactory, width: int32, height: int32, config: OpenGLBitmapConfig): OpenGLBitmap {.base, discardable.}
method decodeStream*(this: OpenGLBitmapFactory, inputStream: InputStream): OpenGLBitmap {.base, discardable.}
method createBitmap*(this: OpenGLBitmapFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image): PlatformBitmapBase {.discardable.}

import android/graphics/Bitmap as BitmapModule
export BitmapModule
import android/graphics/BitmapFactory as BitmapFactoryModule
export BitmapFactoryModule
import org/microemu/android/device/AndroidImageInterface as AndroidImageInterfaceModule
export AndroidImageInterfaceModule

var OpenGLBitmapFactory_instanceValue: OpenGLBitmapFactory
var OpenGLBitmapFactory_instanceSet = false
var OpenGLBitmapFactory_instanceFailed = false
proc instance*(t: typedesc[OpenGLBitmapFactory]): OpenGLBitmapFactory =
    if not OpenGLBitmapFactory_instanceSet:
        OpenGLBitmapFactory_instanceSet = true
        try:
            OpenGLBitmapFactory_instanceValue = newOpenGLBitmapFactory()
        except JException:
            OpenGLBitmapFactory_instanceFailed = true
            raise
    elif OpenGLBitmapFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OpenGLBitmapFactory")
    OpenGLBitmapFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsOpenGLBitmapFactory(this: OpenGLBitmapFactory) =
    this.ARGB_8888 = newOpenGLBitmapConfig(Bitmap.Config.ARGB_8888)
    discard

proc initOpenGLBitmapFactory*(this: OpenGLBitmapFactory) =
    initPlatformBitmapBaseFactory(this)
    this.initFieldsOpenGLBitmapFactory()

proc newOpenGLBitmapFactory*(): OpenGLBitmapFactory =
    result = jnewNamed(OpenGLBitmapFactory(), "org.allbinary.graphics.OpenGLBitmapFactory")
    initOpenGLBitmapFactory(result)

proc getInstance*(t: typedesc[OpenGLBitmapFactory]): OpenGLBitmapFactory {.discardable.} =
        return OpenGLBitmapFactory.instance

method createBitmap*(this: OpenGLBitmapFactory, width: int32, height: int32, config: OpenGLBitmapConfig): OpenGLBitmap {.base, discardable.} =
        return newOpenGLBitmap(Bitmap.createBitmap(width, height, config.bitmapConfig))

method decodeStream*(this: OpenGLBitmapFactory, inputStream: InputStream): OpenGLBitmap {.base, discardable.} =
        return newOpenGLBitmap(BitmapFactory.decodeStream(inputStream))

method createBitmap*(this: OpenGLBitmapFactory, image: JQ_javax_microedition_lcdui_ImageModule.Image): PlatformBitmapBase {.discardable.} =
        return newOpenGLBitmap((AndroidImageInterface(JObject(image))).getBitmap())

when defined(jStaticCheck):
    proc jStaticCheckOpenGLBitmapFactory() {.used.} =
        discard OpenGLBitmapFactory.getInstance()
        discard OpenGLBitmapFactory.instance


when defined(jClinits):
    proc jclinitOpenGLBitmapFactory*() =
        discard OpenGLBitmapFactory.instance


when declared(newOpenGLBitmapFactoryHook0):
    newOpenGLBitmapFactoryHook0 = proc (): PlatformBitmapBaseFactory = newOpenGLBitmapFactory()

