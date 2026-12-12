# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/khronos/opengles/GL10 as GL10Module
export GL10Module
import javax/microedition/lcdui/Image as JQ_javax_microedition_lcdui_ImageModule
export JQ_javax_microedition_lcdui_ImageModule

type
    OpenGLLogUtil* = ref object of JObject
        MAX_TEXTURE*: string
        LOG_ERROR*: string
        IMAGE*: string

proc newOpenGLLogUtil*(): OpenGLLogUtil
proc getInstance*(t: typedesc[OpenGLLogUtil]): OpenGLLogUtil {.discardable.}
method logError*(this: OpenGLLogUtil, gl: GL10) {.base.}
method logError*(this: OpenGLLogUtil, gl: GL10, image: JQ_javax_microedition_lcdui_ImageModule.Image) {.base.}

import org/allbinary/image/opengles/OpenGLStrings as OpenGLStringsModule
export OpenGLStringsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/communication/log/ForcedLogUtil as ForcedLogUtilModule
export ForcedLogUtilModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule

var OpenGLLogUtil_instanceValue: OpenGLLogUtil
var OpenGLLogUtil_instanceSet = false
var OpenGLLogUtil_instanceFailed = false
proc instance*(t: typedesc[OpenGLLogUtil]): OpenGLLogUtil =
    if not OpenGLLogUtil_instanceSet:
        OpenGLLogUtil_instanceSet = true
        try:
            OpenGLLogUtil_instanceValue = newOpenGLLogUtil()
        except JException:
            OpenGLLogUtil_instanceFailed = true
            raise
    elif OpenGLLogUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OpenGLLogUtil")
    OpenGLLogUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsOpenGLLogUtil(this: OpenGLLogUtil) =
    this.MAX_TEXTURE = " Max Texture Size: "
    this.LOG_ERROR = "logError"
    this.IMAGE = " Image: "
    discard

proc initOpenGLLogUtil*(this: OpenGLLogUtil) =
    this.initFieldsOpenGLLogUtil()

proc newOpenGLLogUtil*(): OpenGLLogUtil =
    result = jnewNamed(OpenGLLogUtil(), "org.allbinary.graphics.opengles.OpenGLLogUtil")
    initOpenGLLogUtil(result)

proc getInstance*(t: typedesc[OpenGLLogUtil]): OpenGLLogUtil {.discardable.} =
        return OpenGLLogUtil.instance

method logError*(this: OpenGLLogUtil, gl: GL10) {.base.} =
        let error: int32 = gl.glGetError()
        if error != GL10.GL_NO_ERROR:
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(OpenGLStrings.getInstance().GL_ERROR_LABEL)
            stringBuffer.appendint(error)
            if error == 1281:
                stringBuffer.append(this.MAX_TEXTURE)
                let maxTextureSize: JArray[int32] = newJArray[int32](1, default(int32))
                gl.glGetIntegerv(GL10.GL_MAX_TEXTURE_SIZE, maxTextureSize, 0)
                stringBuffer.appendint(maxTextureSize[0])
            if error == 1280:
                PreLogUtil.put(stringBuffer.toString(), this, OpenGLStrings.getInstance().SET)
                discard
            else:
                ForcedLogUtil.log(stringBuffer.toString(), this)

method logError*(this: OpenGLLogUtil, gl: GL10, image: JQ_javax_microedition_lcdui_ImageModule.Image) {.base.} =
        let error: int32 = gl.glGetError()
        if error != GL10.GL_NO_ERROR:
            let stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append(OpenGLStrings.getInstance().GL_ERROR_LABEL)
            stringBuffer.appendint(error)
            if error == 1281:
                stringBuffer.append(this.MAX_TEXTURE)
                let maxTextureSize: JArray[int32] = newJArray[int32](1, default(int32))
                gl.glGetIntegerv(GL10.GL_MAX_TEXTURE_SIZE, maxTextureSize, 0)
                stringBuffer.appendint(maxTextureSize[0])
            stringBuffer.append(this.IMAGE)
            stringBuffer.append(image.toString())
            PreLogUtil.put(stringBuffer.toString(), this, this.LOG_ERROR)

when defined(jStaticCheck):
    proc jStaticCheckOpenGLLogUtil() {.used.} =
        discard OpenGLLogUtil.getInstance()
        discard OpenGLLogUtil.instance


when defined(jClinits):
    proc jclinitOpenGLLogUtil*() =
        discard OpenGLLogUtil.instance


