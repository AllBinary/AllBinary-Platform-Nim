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
import java/io/Closeable as CloseableModule
export CloseableModule
import java/io/DataInputStream as DataInputStreamModule
export DataInputStreamModule
import java/io/InputStream as InputStreamModule
export InputStreamModule
import java/io/OutputStream as OutputStreamModule
export OutputStreamModule
import org/allbinary/TsUtil as TsUtilModule
export TsUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/game/configuration/feature/Feature as FeatureModule
export FeatureModule
import org/allbinary/graphics/opengles/OpenGLFeature as OpenGLFeatureModule
export OpenGLFeatureModule

type
    OpenGLConfiguration* = ref object of JObject
        logUtil*: LogUtil
        FILE*: string
        commonStrings*: CommonStrings
        tsUtil*: TsUtil
        opengl*: bool
        `type`*: OpenGLFeature
        imageColor*: OpenGLFeature
        color*: OpenGLFeature
        versionSelector*: OpenGLFeature

proc newOpenGLConfiguration*(): OpenGLConfiguration
proc initOpenGLConfiguration*(this: OpenGLConfiguration)
proc getInstance*(t: typedesc[OpenGLConfiguration]): OpenGLConfiguration {.discardable.}
method read*(this: OpenGLConfiguration) {.base.}
method write*(this: OpenGLConfiguration) {.base.}
method init*(this: OpenGLConfiguration) {.base.}
method update*(this: OpenGLConfiguration, gameFeature: Feature, colorLocked: bool) {.base.}
method setOpenGL*(this: OpenGLConfiguration, opengl: bool) {.base.}
method isOpenGL*(this: OpenGLConfiguration): bool {.base, discardable.}
method setImageColor*(this: OpenGLConfiguration, imageColor: OpenGLFeature) {.base.}
method getImageColor*(this: OpenGLConfiguration): OpenGLFeature {.base, discardable.}
method setColor*(this: OpenGLConfiguration, color: OpenGLFeature) {.base.}
method getColor*(this: OpenGLConfiguration): OpenGLFeature {.base, discardable.}
method setVersionSelector*(this: OpenGLConfiguration, versionSelector: OpenGLFeature) {.base.}
method getVersionSelector*(this: OpenGLConfiguration): OpenGLFeature {.base, discardable.}
method setType*(this: OpenGLConfiguration, `type`: OpenGLFeature) {.base.}
method getType*(this: OpenGLConfiguration): OpenGLFeature {.base, discardable.}
method toString*(this: OpenGLConfiguration): string {.discardable.}

import org/allbinary/logic/io/AbDataOutputStream as AbDataOutputStreamModule
export AbDataOutputStreamModule
import org/allbinary/logic/io/FileStreamFactory as FileStreamFactoryModule
export FileStreamFactoryModule
import org/allbinary/logic/io/StreamUtil as StreamUtilModule
export StreamUtilModule
import org/allbinary/logic/io/file/FileFactory as FileFactoryModule
export FileFactoryModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/game/configuration/event/ChangedGameFeatureListener as ChangedGameFeatureListenerModule
export ChangedGameFeatureListenerModule
import org/allbinary/game/configuration/feature/Features as FeaturesModule
export FeaturesModule
import org/allbinary/game/configuration/feature/MainFeatureFactory as MainFeatureFactoryModule
export MainFeatureFactoryModule
import org/allbinary/logic/NullUtil as NullUtilModule
export NullUtilModule
import org/allbinary/logic/io/NullCloseable as NullCloseableModule
export NullCloseableModule
import org/allbinary/graphics/opengles/OpenGLFeatureFactory as OpenGLFeatureFactoryModule
export OpenGLFeatureFactoryModule

var OpenGLConfiguration_instanceValue: JObject
var OpenGLConfiguration_instanceSet = false
var OpenGLConfiguration_instanceFailed = false
proc instance*(t: typedesc[OpenGLConfiguration]): JObject =
    if not OpenGLConfiguration_instanceSet:
        OpenGLConfiguration_instanceSet = true
        try:
            OpenGLConfiguration_instanceValue = NullUtil.getInstance().NULL_OBJECT
        except JException:
            OpenGLConfiguration_instanceFailed = true
            raise
    elif OpenGLConfiguration_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class OpenGLConfiguration")
    OpenGLConfiguration_instanceValue
proc `instance=`*(t: typedesc[OpenGLConfiguration], value: JObject) =
    OpenGLConfiguration_instanceSet = true
    OpenGLConfiguration_instanceValue = value


# Java field initializers run after the base initializer
proc initFieldsOpenGLConfiguration(this: OpenGLConfiguration) =
    this.logUtil = LogUtil.getInstance()
    this.FILE = "OpenGLConfiguration.dat"
    this.commonStrings = CommonStrings.getInstance()
    this.tsUtil = TsUtil.getInstance()
    this.opengl = false
    this.`type` = OpenGLFeatureFactory.getInstance().OPENGL_AS_GAME_THREAD
    this.imageColor = OpenGLFeatureFactory.getInstance().IMAGE_COLOR_DEPTH_4444
    this.color = OpenGLFeatureFactory.getInstance().IMAGE_COLOR_DEPTH_4444
    this.versionSelector = OpenGLFeatureFactory.getInstance().OPENGL_AUTO_SELECT
    discard

proc getInstance*(t: typedesc[OpenGLConfiguration]): OpenGLConfiguration {.discardable.} =
        if OpenGLConfiguration.instance == NullUtil.getInstance().NULL_OBJECT:
            OpenGLConfiguration.instance = newOpenGLConfiguration()
        return OpenGLConfiguration(JObject(OpenGLConfiguration.instance))

proc initOpenGLConfiguration*(this: OpenGLConfiguration) =
        this.initFieldsOpenGLConfiguration()
        try:
            if FileFactory.getInstance().isFile(this.FILE):
                this.read()
                discard
            else:
                this.write()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)

proc newOpenGLConfiguration*(): OpenGLConfiguration =
    result = jnewNamed(OpenGLConfiguration(), "org.allbinary.graphics.opengles.OpenGLConfiguration")
    initOpenGLConfiguration(result)

method read*(this: OpenGLConfiguration) {.base.} =
        let openGLFeatureFactory: OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        let fileInputStreamFactory: FileStreamFactory = FileStreamFactory.getInstance()
        let fileInputStream: InputStream = fileInputStreamFactory.getFileInputStreamInstance(StringUtil.getInstance().EMPTY_STRING, this.FILE)
        let dataInputStream: DataInputStream = newDataInputStream(fileInputStream)
        let openGLValue: int32 = dataInputStream.readInt()
        if openGLValue == 0:
            this.setOpenGL(false)
            discard
        elif openGLValue == 1:
            this.setOpenGL(true)
            discard
        else:
            raise newJException("Exception", "Invalid OpenGL Setting")
        let version: string = dataInputStream.readUTF()
        if this.tsUtil.compareTo(version, openGLFeatureFactory.OPENGL_AUTO_SELECT.getName()) == 0:
            this.setVersionSelector(openGLFeatureFactory.OPENGL_AUTO_SELECT)
            discard
        elif this.tsUtil.compareTo(version, openGLFeatureFactory.OPENGL_MINIMUM.getName()) == 0:
            this.setVersionSelector(openGLFeatureFactory.OPENGL_MINIMUM)
            discard
        else:
            raise newJException("Exception", jstr("OpenGLConfiguration: Error reading version selector: ") & jstr(version))
        let `type`: string = dataInputStream.readUTF()
        if this.tsUtil.compareTo(`type`, openGLFeatureFactory.OPENGL_AS_GAME_THREAD.getName()) == 0:
            this.setType(openGLFeatureFactory.OPENGL_AS_GAME_THREAD)
            discard
        elif this.tsUtil.compareTo(`type`, openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS.getName()) == 0:
            this.setType(openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)
            discard
        else:
            raise newJException("Exception", "OpenGLConfiguration: Error reading image color")
        let imageColor: string = dataInputStream.readUTF()
        if this.tsUtil.compareTo(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName()) == 0:
            this.setImageColor(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
            discard
        elif this.tsUtil.compareTo(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName()) == 0:
            this.setImageColor(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
            discard
        elif this.tsUtil.compareTo(imageColor, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444.getName()) == 0:
            this.setImageColor(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)
            discard
        else:
            raise newJException("Exception", jstr("OpenGLConfiguration: Error reading image color: ") & jstr(imageColor))
        let color: string = dataInputStream.readUTF()
        if this.tsUtil.compareTo(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444.getName()) == 0:
            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444)
            discard
        elif this.tsUtil.compareTo(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_565.getName()) == 0:
            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)
            discard
        elif this.tsUtil.compareTo(color, openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888.getName()) == 0:
            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)
            discard
        else:
            raise newJException("Exception", jstr("OpenGLConfiguration: Error reading color: ") & jstr(color))
        PreLogUtil.put(jstr("Read Configuration: ") & jstr(this.toString()), this, "read")

method write*(this: OpenGLConfiguration) {.base.} =
        var closeable: Closeable = NullCloseable.NULL_CLOSEABLEStatic
        try:
            PreLogUtil.put(jstr("Write Configuration: ") & jstr(this.toString()), this, "write")
            let fileInputStreamFactory: FileStreamFactory = FileStreamFactory.getInstance()
            let fileOutputStream: OutputStream = fileInputStreamFactory.getFileOutputStreamInstance(StringUtil.getInstance().EMPTY_STRING, this.FILE)
            let dataOutputStream: AbDataOutputStream = newAbDataOutputStream(fileOutputStream)
            closeable = dataOutputStream
            if this.isOpenGL():
                dataOutputStream.writeInt(1)
                discard
            else:
                dataOutputStream.writeInt(0)
            dataOutputStream.writeUTF(this.getVersionSelector().getName())
            dataOutputStream.writeUTF(this.getType().getName())
            dataOutputStream.writeUTF(this.getImageColor().getName())
            dataOutputStream.writeUTF(this.getColor().getName())
            dataOutputStream.flush()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            raise e
        finally:
            StreamUtil.getInstance().close(closeable)

method init*(this: OpenGLConfiguration) {.base.} =
        let features: Features = Features.getInstance()
        if ChangedGameFeatureListener.getInstance().isChangedFeature(MainFeatureFactory.getInstance().STATIC):
            let openGLFeatureFactory: OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
            if this.isOpenGL():
                if features.isFeature(openGLFeatureFactory.OPENGL_2D) or features.isFeature(openGLFeatureFactory.OPENGL_3D) or features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D):
                    if (not features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)):
                        this.logUtil.putF("Turning on OpenGL as Default", this, this.commonStrings.INIT)
                        features.addDefault(OpenGLFeatureFactory.getInstance().OPENGL)
                        this.logUtil.putF(jstr("Using OpenGL Type Feature: ") & jstr(this.getType()), this, this.commonStrings.INIT)
                        features.addDefault(this.getType())
                        this.logUtil.putF(jstr("Using OpenGL ImageColor Feature: ") & jstr(this.getImageColor()), this, this.commonStrings.INIT)
                        features.addDefault(this.getImageColor())
                        this.logUtil.putF(jstr("Using OpenGL Color Feature: ") & jstr(this.getColor()), this, this.commonStrings.INIT)
                        features.addDefault(this.getColor())
                        this.logUtil.putF(jstr("Using OpenGL Version Selector Feature: ") & jstr(this.getVersionSelector()), this, this.commonStrings.INIT)
                        features.addDefault(this.getVersionSelector())
                else:
                    this.logUtil.putF("OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)", this, this.commonStrings.INIT)
            else:
                this.logUtil.putF("OpenGL is Off", this, this.commonStrings.INIT)
        else:
            if this.isOpenGL() and (not features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL)):
                PreLogUtil.put("OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)", this, this.commonStrings.INIT)
        PreLogUtil.put(this.toString(), this, this.commonStrings.INIT)

method update*(this: OpenGLConfiguration, gameFeature: Feature, colorLocked: bool) {.base.} =
        let features: Features = Features.getInstance()
        let openGLFeatureFactory: OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        var modified: bool = false
        if (jSame(gameFeature, openGLFeatureFactory.OPENGL)):
            if features.isFeature(gameFeature):
                if (not this.isOpenGL()):
                    this.setOpenGL(true)
                    modified = true
            else:
                if this.isOpenGL():
                    this.setOpenGL(false)
                    modified = true
        if (jSame(gameFeature, openGLFeatureFactory.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)) or (jSame(gameFeature, openGLFeatureFactory.OPENGL_AS_GAME_THREAD)):
            if features.isFeature(gameFeature):
                if (not jSame(gameFeature, this.getType())):
                    this.setType(OpenGLFeature(JObject(gameFeature)))
                    modified = true
        if (jSame(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)) or (jSame(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_565)) or (jSame(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888)):
            if features.isFeature(gameFeature):
                if (not jSame(this.getImageColor(), gameFeature)):
                    this.setImageColor(OpenGLFeature(JObject(gameFeature)))
                    if colorLocked:
                        if (jSame(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444)):
                            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444)
                            discard
                        elif (jSame(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_565)):
                            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)
                            discard
                        elif (jSame(gameFeature, openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888)):
                            this.setColor(openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)
                    modified = true
        if (jSame(gameFeature, openGLFeatureFactory.OPENGL_COLOR_DEPTH_4444)) or (jSame(gameFeature, openGLFeatureFactory.OPENGL_COLOR_DEPTH_565)) or (jSame(gameFeature, openGLFeatureFactory.OPENGL_COLOR_DEPTH_8888)):
            if features.isFeature(gameFeature):
                if (not jSame(this.getColor(), gameFeature)):
                    this.setColor(OpenGLFeature(JObject(gameFeature)))
                    modified = true
        if (jSame(gameFeature, openGLFeatureFactory.OPENGL_AUTO_SELECT)) or (jSame(gameFeature, openGLFeatureFactory.OPENGL_MINIMUM)):
            if features.isFeature(gameFeature):
                this.setVersionSelector(OpenGLFeature(JObject(gameFeature)))
            modified = true
        if modified:
            this.write()

method setOpenGL*(this: OpenGLConfiguration, opengl: bool) {.base.} =
        this.opengl = opengl

method isOpenGL*(this: OpenGLConfiguration): bool {.base, discardable.} =
        return this.opengl

method setImageColor*(this: OpenGLConfiguration, imageColor: OpenGLFeature) {.base.} =
        this.imageColor = imageColor

method getImageColor*(this: OpenGLConfiguration): OpenGLFeature {.base, discardable.} =
        return this.imageColor

method setColor*(this: OpenGLConfiguration, color: OpenGLFeature) {.base.} =
        this.color = color

method getColor*(this: OpenGLConfiguration): OpenGLFeature {.base, discardable.} =
        return this.color

method setVersionSelector*(this: OpenGLConfiguration, versionSelector: OpenGLFeature) {.base.} =
        this.versionSelector = versionSelector

method getVersionSelector*(this: OpenGLConfiguration): OpenGLFeature {.base, discardable.} =
        return this.versionSelector

method setType*(this: OpenGLConfiguration, `type`: OpenGLFeature) {.base.} =
        this.`type` = `type`

method getType*(this: OpenGLConfiguration): OpenGLFeature {.base, discardable.} =
        return this.`type`

method toString*(this: OpenGLConfiguration): string {.discardable.} =
        let stringBuffer: StringMaker = newStringMaker()
        let stringUtil: StringUtil = StringUtil.getInstance()
        stringBuffer.append(" isOpenGL: ")
        stringBuffer.appendboolean(this.isOpenGL())
        stringBuffer.append(" VersionSelector: ")
        stringBuffer.append(stringUtil.toString(this.getVersionSelector()))
        stringBuffer.append(" Type: ")
        stringBuffer.append(stringUtil.toString(this.getType()))
        stringBuffer.append(" Image Color: ")
        stringBuffer.append(stringUtil.toString(this.getImageColor()))
        stringBuffer.append(" Color: ")
        stringBuffer.append(stringUtil.toString(this.getColor()))
        return stringBuffer.toString()

when defined(jStaticCheck):
    proc jStaticCheckOpenGLConfiguration() {.used.} =
        discard OpenGLConfiguration.getInstance()
        discard OpenGLConfiguration.instance


when defined(jClinits):
    proc jclinitOpenGLConfiguration*() =
        discard OpenGLConfiguration.instance


