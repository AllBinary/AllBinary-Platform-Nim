# Generated Code Do Not Modify
# package org.platform.opengl

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/khronos/opengles/GL10 as GL10Module
export GL10Module
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule
import org/allbinary/platform/opengles/PlatformTextureBaseFactory as PlatformTextureBaseFactoryModule
export PlatformTextureBaseFactoryModule
import org/platform/opengl/OpenGLGLUUtils as OpenGLGLUUtilsModule
export OpenGLGLUUtilsModule

type
    OpenGLTextureFactory* = ref object of PlatformTextureBaseFactory
        gluUtils*: OpenGLGLUUtils

proc newOpenGLTextureFactory*(): OpenGLTextureFactory
proc initOpenGLTextureFactory*(this: OpenGLTextureFactory)
proc getInstance*(t: typedesc[OpenGLTextureFactory]): OpenGLTextureFactory {.discardable.}
method load*(this: OpenGLTextureFactory, gl: GL10, target: int32, level: int32, image: JQ_javax_microedition_lcdui_ImageModule.Image, border: int32, flip: bool)


var OpenGLTextureFactory_instanceValue: OpenGLTextureFactory
var OpenGLTextureFactory_instanceSet = false
var OpenGLTextureFactory_instanceFailed = false
proc instance*(t: typedesc[OpenGLTextureFactory]): OpenGLTextureFactory =
    if not OpenGLTextureFactory_instanceSet:
        OpenGLTextureFactory_instanceSet = true
        try:
            OpenGLTextureFactory_instanceValue = newOpenGLTextureFactory()
        except JException:
            OpenGLTextureFactory_instanceFailed = true
            raise
    elif OpenGLTextureFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OpenGLTextureFactory")
    OpenGLTextureFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsOpenGLTextureFactory(this: OpenGLTextureFactory) =
    this.gluUtils = OpenGLGLUUtils.getInstance()
    discard

proc getInstance*(t: typedesc[OpenGLTextureFactory]): OpenGLTextureFactory {.discardable.} =
        return OpenGLTextureFactory.instance

proc initOpenGLTextureFactory*(this: OpenGLTextureFactory) =
        initPlatformTextureBaseFactory(this)
        this.initFieldsOpenGLTextureFactory()
        discard

proc newOpenGLTextureFactory*(): OpenGLTextureFactory =
    result = jnewNamed(OpenGLTextureFactory(), "org.platform.opengl.OpenGLTextureFactory")
    initOpenGLTextureFactory(result)

method load*(this: OpenGLTextureFactory, gl: GL10, target: int32, level: int32, image: JQ_javax_microedition_lcdui_ImageModule.Image, border: int32, flip: bool) =
        raise newJException("RuntimeException", "")

when defined(jStaticCheck):
    proc jStaticCheckOpenGLTextureFactory() {.used.} =
        discard OpenGLTextureFactory.getInstance()
        discard OpenGLTextureFactory.instance


when defined(jClinits):
    proc jclinitOpenGLTextureFactory*() =
        discard OpenGLTextureFactory.instance


when declared(newOpenGLTextureFactoryHook0):
    newOpenGLTextureFactoryHook0 = proc (): PlatformTextureBaseFactory = newOpenGLTextureFactory()

