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
# package org.allbinary.logic.system.security.licensing.registration

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/DataInputStream as DataInputStreamModule
export DataInputStreamModule
import java/io/InputStream as InputStreamModule
export InputStreamModule
import java/io/OutputStream as OutputStreamModule
export OutputStreamModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    RegistrationConfiguration* = ref object of JObject
        logUtil*: LogUtil
        registrationCode*: string
        NAME*: string
        FILE*: string

proc newRegistrationConfiguration*(): RegistrationConfiguration
proc initRegistrationConfiguration*(this: RegistrationConfiguration)
proc getInstance*(t: typedesc[RegistrationConfiguration]): RegistrationConfiguration {.discardable.}
method read*(this: RegistrationConfiguration) {.base.}
method write*(this: RegistrationConfiguration) {.base.}
method toString*(this: RegistrationConfiguration): string {.discardable.}
method setRegistrationCode*(this: RegistrationConfiguration, registrationCode: string) {.base.}
method getRegistrationCode*(this: RegistrationConfiguration): string {.base, discardable.}

import org/allbinary/logic/io/AbDataOutputStream as AbDataOutputStreamModule
export AbDataOutputStreamModule
import org/allbinary/logic/io/FileStreamFactory as FileStreamFactoryModule
export FileStreamFactoryModule
import org/allbinary/logic/io/StreamUtil as StreamUtilModule
export StreamUtilModule
import org/allbinary/logic/io/file/FileFactory as FileFactoryModule
export FileFactoryModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule

var RegistrationConfiguration_SINGLETONValue: RegistrationConfiguration
var RegistrationConfiguration_SINGLETONSet = false
var RegistrationConfiguration_SINGLETONFailed = false
proc SINGLETON*(t: typedesc[RegistrationConfiguration]): RegistrationConfiguration =
    if not RegistrationConfiguration_SINGLETONSet:
        RegistrationConfiguration_SINGLETONSet = true
        try:
            RegistrationConfiguration_SINGLETONValue = newRegistrationConfiguration()
        except JException:
            RegistrationConfiguration_SINGLETONFailed = true
            raise
    elif RegistrationConfiguration_SINGLETONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class RegistrationConfiguration")
    RegistrationConfiguration_SINGLETONValue


# Java field initializers run after the base initializer
proc initFieldsRegistrationConfiguration(this: RegistrationConfiguration) =
    this.logUtil = LogUtil.getInstance()
    this.registrationCode = "No Registration Code"
    this.NAME = "registrationid"
    this.FILE = "Registration.dat"
    discard

proc initRegistrationConfiguration*(this: RegistrationConfiguration) =
        this.initFieldsRegistrationConfiguration()
        try:
            if FileFactory.getInstance().isFile(this.FILE):
                this.read()
                discard
            else:
                this.write()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e)

proc newRegistrationConfiguration*(): RegistrationConfiguration =
    result = jnewNamed(RegistrationConfiguration(), "org.allbinary.logic.system.security.licensing.registration.RegistrationConfiguration")
    initRegistrationConfiguration(result)

proc getInstance*(t: typedesc[RegistrationConfiguration]): RegistrationConfiguration {.discardable.} =
        return RegistrationConfiguration.SINGLETON

method read*(this: RegistrationConfiguration) {.base.} =
        var fileInputStreamFactory: FileStreamFactory = FileStreamFactory.getInstance()
        var fileInputStream: InputStream = fileInputStreamFactory.getFileInputStreamInstance(StringUtil.getInstance().EMPTY_STRING, this.FILE)
        var dataInputStream: DataInputStream = newDataInputStream(fileInputStream)
        this.setRegistrationCode(dataInputStream.readUTF())
        PreLogUtil.put(newStringMaker().append("Read Configuration: ").append(this.toString()).toString(), this, "read")

method write*(this: RegistrationConfiguration) {.base.} =
        var dataOutputStream: AbDataOutputStream = nil
        try:
            this.logUtil.putF(newStringMaker().append("Write Configuration: ").append(this.toString()).toString(), this, "write")
            var fileInputStreamFactory: FileStreamFactory = FileStreamFactory.getInstance()
            var fileOutputStream: OutputStream = fileInputStreamFactory.getFileOutputStreamInstance(StringUtil.getInstance().EMPTY_STRING, this.FILE)
            dataOutputStream = newAbDataOutputStream(fileOutputStream)
            dataOutputStream.writeUTF(this.getRegistrationCode())
            dataOutputStream.flush()
        finally:
            StreamUtil.getInstance().close(dataOutputStream)

method toString*(this: RegistrationConfiguration): string {.discardable.} =
        return newStringMaker().append("Registration Code: ").append(this.getRegistrationCode()).toString()

method setRegistrationCode*(this: RegistrationConfiguration, registrationCode: string) {.base.} =
        this.registrationCode = registrationCode

method getRegistrationCode*(this: RegistrationConfiguration): string {.base, discardable.} =
        return this.registrationCode

when defined(jStaticCheck):
    proc jStaticCheckRegistrationConfiguration() {.used.} =
        discard RegistrationConfiguration.getInstance()
        discard RegistrationConfiguration.SINGLETON


when defined(jClinits):
    proc jclinitRegistrationConfiguration*() =
        discard RegistrationConfiguration.SINGLETON


