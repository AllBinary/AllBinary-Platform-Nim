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
# package org.allbinary.graphics.opengles

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import javax/microedition/khronos/opengles/GL10 as GL10Module
export GL10Module
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/graphics/opengles/OpenGLFeature as OpenGLFeatureModule
export OpenGLFeatureModule

type
    OpenGLCapabilities* = ref object of JObject
        logUtil*: LogUtil
        CUSTOM_GL_SURFACE_VIEW*: bool
        stringUtil*: StringUtil
        initialized*: bool
        glVersionString*: string
        glShaderVersionString*: string
        shaderVersion*: int32
        glRenderer*: string
        glVendor*: string
        glExtensions*: string
        possiblyAccelerated*: bool
        acceleratedString*: string
        maxTextureSize*: int32
        VERSION_1_0*: string
        VERSION_1_1*: string
        VERSION_2_0*: string
        VERSION_3_0*: string
        VERSION_3_1*: string
        VERSION_3_2*: string
        VERSION_HIGHER_THAN_EXISTS*: string
        VERSION_UNK*: string
        GL_EXT_GPU_SHADER_100*: string
        GL_EXT_GPU_SHADER4*: string
        glVersion*: string
        glInstanceVersion*: string
        glExtensionDrawTexture*: bool
        glThreedDrawTexture*: bool
        glExtensionGPUShader4*: bool
        glExtensionGPUShader100*: bool
        vertexBufferObjectSupport*: bool

proc newOpenGLCapabilities*(): OpenGLCapabilities
proc initOpenGLCapabilities*(this: OpenGLCapabilities)
proc getInstance*(t: typedesc[OpenGLCapabilities]): OpenGLCapabilities {.discardable.}
method isInitialized*(this: OpenGLCapabilities): bool {.base, discardable.}
method requireInitialization*(this: OpenGLCapabilities) {.base.}
method initCapabilities*(this: OpenGLCapabilities, gl: GL10) {.base.}
method isExtension*(this: OpenGLCapabilities, gameFeature: OpenGLFeature): bool {.base, discardable.}
method isGlExtensionDrawTexture*(this: OpenGLCapabilities): bool {.base, discardable.}
method isGlExtensionGPUShader100*(this: OpenGLCapabilities): bool {.base, discardable.}
method isGlExtensionGPUShader4*(this: OpenGLCapabilities): bool {.base, discardable.}
method getGlVersion*(this: OpenGLCapabilities): string {.base, discardable.}
method getGlVersionString*(this: OpenGLCapabilities): string {.base, discardable.}
method getGlShaderVersion*(this: OpenGLCapabilities): string {.base, discardable.}
method isGlThreedDrawTexture*(this: OpenGLCapabilities): bool {.base, discardable.}
method getGlRenderer*(this: OpenGLCapabilities): string {.base, discardable.}
method isVertexBufferObjectSupport*(this: OpenGLCapabilities): bool {.base, discardable.}
method isTextureSizeValid*(this: OpenGLCapabilities, widthAndHeight: int32): bool {.base, discardable.}
method toString*(this: OpenGLCapabilities): string {.discardable.}

import javax/microedition/khronos/opengles/GL11 as GL11Module
export GL11Module
import org/allbinary/AndroidUtil as AndroidUtilModule
export AndroidUtilModule
import org/allbinary/image/opengles/OpenGLESGL10ImageFactory as OpenGLESGL10ImageFactoryModule
export OpenGLESGL10ImageFactoryModule
import org/allbinary/image/opengles/OpenGLESGL11VBOImageFactory as OpenGLESGL11VBOImageFactoryModule
export OpenGLESGL11VBOImageFactoryModule
import org/allbinary/image/opengles/OpenGLImageSpecificFactory as OpenGLImageSpecificFactoryModule
export OpenGLImageSpecificFactoryModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/tokens/Tokenizer as TokenizerModule
export TokenizerModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/game/configuration/feature/Features as FeaturesModule
export FeaturesModule
import org/allbinary/graphics/opengles/OpenGLFeatureFactory as OpenGLFeatureFactoryModule
export OpenGLFeatureFactoryModule

var OpenGLCapabilities_instanceValue: OpenGLCapabilities
var OpenGLCapabilities_instanceSet = false
var OpenGLCapabilities_instanceFailed = false
proc instance*(t: typedesc[OpenGLCapabilities]): OpenGLCapabilities =
    if not OpenGLCapabilities_instanceSet:
        OpenGLCapabilities_instanceSet = true
        try:
            OpenGLCapabilities_instanceValue = newOpenGLCapabilities()
        except JException:
            OpenGLCapabilities_instanceFailed = true
            raise
    elif OpenGLCapabilities_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OpenGLCapabilities")
    OpenGLCapabilities_instanceValue


# Java field initializers run after the base initializer
proc initFieldsOpenGLCapabilities(this: OpenGLCapabilities) =
    this.logUtil = LogUtil.getInstance()
    this.CUSTOM_GL_SURFACE_VIEW = true
    this.stringUtil = StringUtil.getInstance()
    this.initialized = false
    this.glVersionString = this.stringUtil.EMPTY_STRING
    this.glShaderVersionString = this.stringUtil.EMPTY_STRING
    this.shaderVersion = 0
    this.glRenderer = this.stringUtil.EMPTY_STRING
    this.glVendor = this.stringUtil.EMPTY_STRING
    this.glExtensions = this.stringUtil.EMPTY_STRING
    this.possiblyAccelerated = false
    this.acceleratedString = this.stringUtil.EMPTY_STRING
    this.maxTextureSize = 64
    this.VERSION_1_0 = "1.0"
    this.VERSION_1_1 = "1.1"
    this.VERSION_2_0 = "2.0"
    this.VERSION_3_0 = "3.0"
    this.VERSION_3_1 = "3.1"
    this.VERSION_3_2 = "3.2"
    this.VERSION_HIGHER_THAN_EXISTS = "999.999"
    this.VERSION_UNK = "Unk"
    this.GL_EXT_GPU_SHADER_100 = "GL_ARB_shading_language_100"
    this.GL_EXT_GPU_SHADER4 = "GL_EXT_gpu_shader4"
    this.glVersion = this.glVersionString
    this.glInstanceVersion = this.VERSION_UNK
    this.glExtensionDrawTexture = false
    this.glThreedDrawTexture = false
    this.glExtensionGPUShader4 = false
    this.glExtensionGPUShader100 = false
    this.vertexBufferObjectSupport = false
    discard

proc getInstance*(t: typedesc[OpenGLCapabilities]): OpenGLCapabilities {.discardable.} =
        return OpenGLCapabilities.instance

proc initOpenGLCapabilities*(this: OpenGLCapabilities) =
        this.initFieldsOpenGLCapabilities()
        discard

proc newOpenGLCapabilities*(): OpenGLCapabilities =
    result = jnewNamed(OpenGLCapabilities(), "org.allbinary.graphics.opengles.OpenGLCapabilities")
    initOpenGLCapabilities(result)

method isInitialized*(this: OpenGLCapabilities): bool {.base, discardable.} =
        return this.initialized

method requireInitialization*(this: OpenGLCapabilities) {.base.} =
        discard

method initCapabilities*(this: OpenGLCapabilities, gl: GL10) {.base.} =
        let METHOD_NAME: string = "initGLCapabilities"
        try:
            let features: Features = Features.getInstance()
            let openGLFeatureFactory: OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
            let openGLImageSpecificFactory: OpenGLImageSpecificFactory = OpenGLImageSpecificFactory.getInstance()
            let stringBuffer: StringMaker = newStringMaker()
            this.glVersionString = gl.glGetString(GL10.GL_VERSION)
            let GL_SHADING_LANGUAGE_VERSION: int32 = 0x8b8c
            this.glShaderVersionString = gl.glGetString(GL_SHADING_LANGUAGE_VERSION)
            if (jIsNil(this.glShaderVersionString)):
                this.glShaderVersionString = this.stringUtil.EMPTY_STRING
            try:
                if (not jIsNil(this.glShaderVersionString)) and jIndexOf(this.glShaderVersionString, uint16(ord('.'))) >= 0:
                    let startIndex: int32 = jLastIndexOf(this.glShaderVersionString, uint16(ord(' ')))
                    if startIndex >= 0:
                        this.glShaderVersionString = jSubstring(this.glShaderVersionString, startIndex +% 1)
                    this.shaderVersion = jParseInt(jReplace(this.glShaderVersionString, CommonSeps.getInstance().PERIOD, StringUtil.getInstance().EMPTY_STRING))
            except CatchableError as jcaught:
                let e = jToException(jcaught)
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtil.put(commonStrings.EXCEPTION, this, METHOD_NAME, e)
            this.glRenderer = gl.glGetString(GL10.GL_RENDERER)
            this.glVendor = gl.glGetString(GL10.GL_VENDOR)
            this.glExtensions = gl.glGetString(GL10.GL_EXTENSIONS)
            if jIndexOf(this.glExtensions, this.GL_EXT_GPU_SHADER_100) >= 0:
                this.glExtensionGPUShader100 = true
                discard
            else:
                this.glExtensionGPUShader100 = false
            if jIndexOf(this.glExtensions, this.GL_EXT_GPU_SHADER4) >= 0:
                this.glExtensionGPUShader4 = true
                discard
            else:
                this.glExtensionGPUShader4 = false
            if (jIsNil(this.glRenderer)):
                this.glRenderer = this.stringUtil.EMPTY_STRING
            if jIndexOf(jToLowerCase(this.glRenderer), "pixelflinger") >= 0:
                this.acceleratedString = jstr("Probably Not for ") & jstr(this.glRenderer)
                this.possiblyAccelerated = false
                discard
            else:
                this.acceleratedString = jstr("Probably for ") & jstr(this.glRenderer)
                this.possiblyAccelerated = true
            this.glExtensionDrawTexture = false
            if (jIsNil(this.glVersionString)):
                this.glVersionString = this.stringUtil.EMPTY_STRING
                this.glVersion = this.VERSION_UNK
                discard
            elif jIndexOf(this.glVersionString, " 1.0") >= 0:
                this.glVersion = this.VERSION_1_0
                discard
            elif jIndexOf(this.glVersionString, " 1.1") >= 0:
                this.glVersion = this.VERSION_1_1
                discard
            else:
                this.glVersion = this.VERSION_UNK
            if (gl of GL11):
                this.glInstanceVersion = this.VERSION_1_1
                discard
            elif (gl of GL10):
                this.glInstanceVersion = this.VERSION_1_0
            if (jIsNil(this.glVendor)):
                this.glVendor = this.stringUtil.EMPTY_STRING
            if (jIsNil(this.glExtensions)):
                this.glExtensions = this.stringUtil.EMPTY_STRING
            if this.possiblyAccelerated:
                PreLogUtil.put(newStringMaker().append("VBO:?").appendboolean((this.glInstanceVersion == this.VERSION_1_1)).append("||").appendboolean(this.isExtension(openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT)).toString(), this, METHOD_NAME)
                if (this.glInstanceVersion == this.VERSION_1_1 or this.isExtension(openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT)):
                    if AndroidUtil.isAndroid():
                        PreLogUtil.put("VBO implementation was detected, but disabled by default for Android", this, METHOD_NAME)
                        discard
                    else:
                        PreLogUtil.put("VBO implementation was detected, but disabled for now", this, METHOD_NAME)
            let stringUtil: StringUtil = StringUtil.getInstance()
            if features.isDefault(openGLFeatureFactory.OPENGL_AUTO_SELECT):
                if this.vertexBufferObjectSupport:
                    openGLImageSpecificFactory.setImageFactory(newOpenGLESGL11VBOImageFactory())
                    discard
                else:
                    stringBuffer.append("OpenGL is on but ")
                    stringBuffer.append(stringUtil.toString(openGLFeatureFactory.OPENGL_DRAW_TEXTURE))
                    stringBuffer.append(" was not available")
                    PreLogUtil.put(stringBuffer.toString(), this, METHOD_NAME)
                    openGLImageSpecificFactory.setImageFactory(newOpenGLESGL10ImageFactory())
            else:
                stringBuffer.append(stringUtil.toString(openGLFeatureFactory.OPENGL_AUTO_SELECT))
                stringBuffer.append(" is not on")
                PreLogUtil.put(stringBuffer.toString(), this, METHOD_NAME)
                openGLImageSpecificFactory.setImageFactory(newOpenGLESGL10ImageFactory())
            let maxTextureSizeArray: JArray[int32] = newJArray[int32](1, default(int32))
            gl.glGetIntegerv(GL10.GL_MAX_TEXTURE_SIZE, maxTextureSizeArray, 0)
            this.maxTextureSize = maxTextureSizeArray[0]
            this.initialized = true
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, METHOD_NAME, e)

method isExtension*(this: OpenGLCapabilities, gameFeature: OpenGLFeature): bool {.base, discardable.} =
        var index: int32 = jIndexOf(this.glExtensions, gameFeature.getName())
        if index >= 0:
            return true
        else:
            return false

method isGlExtensionDrawTexture*(this: OpenGLCapabilities): bool {.base, discardable.} =
        this.requireInitialization()
        return this.glExtensionDrawTexture

method isGlExtensionGPUShader100*(this: OpenGLCapabilities): bool {.base, discardable.} =
        return this.glExtensionGPUShader100

method isGlExtensionGPUShader4*(this: OpenGLCapabilities): bool {.base, discardable.} =
        this.requireInitialization()
        return this.glExtensionGPUShader4

method getGlVersion*(this: OpenGLCapabilities): string {.base, discardable.} =
        this.requireInitialization()
        return this.glVersion

method getGlVersionString*(this: OpenGLCapabilities): string {.base, discardable.} =
        this.requireInitialization()
        return this.glVersionString

method getGlShaderVersion*(this: OpenGLCapabilities): string {.base, discardable.} =
        this.requireInitialization()
        return this.glShaderVersionString

method isGlThreedDrawTexture*(this: OpenGLCapabilities): bool {.base, discardable.} =
        this.requireInitialization()
        return this.glThreedDrawTexture

method getGlRenderer*(this: OpenGLCapabilities): string {.base, discardable.} =
        this.requireInitialization()
        return this.glRenderer

method isVertexBufferObjectSupport*(this: OpenGLCapabilities): bool {.base, discardable.} =
        this.requireInitialization()
        return this.vertexBufferObjectSupport

method isTextureSizeValid*(this: OpenGLCapabilities, widthAndHeight: int32): bool {.base, discardable.} =
        this.requireInitialization()
        if this.maxTextureSize >= widthAndHeight:
            return true
        return false

method toString*(this: OpenGLCapabilities): string {.discardable.} =
        let commonSeps: CommonSeps = CommonSeps.getInstance()
        let stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append("GL_VERSION: ")
        stringBuffer.append(this.glVersionString)
        stringBuffer.append(" GL_SHADING_LANGUAGE_VERSION: ")
        stringBuffer.append(this.glShaderVersionString)
        stringBuffer.append(" GL_RENDERER: ")
        stringBuffer.append(this.glRenderer)
        stringBuffer.append(" GL_VENDOR: ")
        stringBuffer.append(this.glVendor)
        stringBuffer.append(commonSeps.NEW_LINE)
        stringBuffer.append(" Is Accelerated: ")
        stringBuffer.append(this.acceleratedString)
        stringBuffer.append(commonSeps.NEW_LINE)
        stringBuffer.append(" VBO Support: ")
        stringBuffer.appendboolean(this.isVertexBufferObjectSupport())
        stringBuffer.append(commonSeps.NEW_LINE)
        stringBuffer.append(" Max Texture Size: ")
        stringBuffer.appendint(this.maxTextureSize)
        stringBuffer.append(commonSeps.NEW_LINE)
        stringBuffer.append(" GL_EXTENSIONS: ")
        try:
            var tokenizer: Tokenizer = newTokenizer(commonSeps.SPACE)
            var list: BasicArrayList = tokenizer.getTokensFromString(this.glExtensions, newBasicArrayListD())
            let size: int32 = list.size()
            block:
                var index: int32 = 0
                while index < size:
                    defer: index = index +% 1
                    stringBuffer.append(commonSeps.NEW_LINE)
                    stringBuffer.append(this.stringUtil.toString(list.objectArray[index]))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, commonStrings.TOSTRING, e)
        return stringBuffer.toString()

when defined(jStaticCheck):
    proc jStaticCheckOpenGLCapabilities() {.used.} =
        discard OpenGLCapabilities.getInstance()
        discard OpenGLCapabilities.instance


when defined(jClinits):
    proc jclinitOpenGLCapabilities*() =
        discard OpenGLCapabilities.instance


