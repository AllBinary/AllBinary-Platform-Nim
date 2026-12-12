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
# package org.allbinary.logic.visual.transform

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/ByteArrayInputStream as ByteArrayInputStreamModule
export ByteArrayInputStreamModule
import java/io/ByteArrayOutputStream as ByteArrayOutputStreamModule
export ByteArrayOutputStreamModule
import java/io/InputStream as InputStreamModule
export InputStreamModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/StreamUtil as StreamUtilModule
export StreamUtilModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/system/security/licensing/AbeClientInformationInterface as AbeClientInformationInterfaceModule
export AbeClientInformationInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/logic/visual/transform/AbTransformer as AbTransformerModule
export AbTransformerModule

type
    BasicTransformer* = ref object of AbTransformer
        logUtilOfBasicTransformer*: LogUtil
        streamUtil*: StreamUtil
        abeClientInformation*: AbeClientInformationInterface

proc newBasicTransformer*(abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): BasicTransformer
proc initBasicTransformer*(this: BasicTransformer, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface)
method setEncryptedTemplateFileAsInputStream*(this: BasicTransformer, file: AbFile) {.base.}
method setEncryptedTemplateAsInputStream*(this: BasicTransformer) {.base.}
method setTemplateAsInputStream*(this: BasicTransformer) {.base.}

import org/allbinary/data/tree/dom/BasicUriResolver as BasicUriResolverModule
export BasicUriResolverModule
import org/allbinary/logic/control/crypt/jcehelper/AbCrypt as AbCryptModule
export AbCryptModule
import org/allbinary/logic/control/crypt/jcehelper/KeySpecFactory as KeySpecFactoryModule
export KeySpecFactoryModule
import org/allbinary/logic/io/AbFileInputStream as AbFileInputStreamModule
export AbFileInputStreamModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/io/path/PathUtil as PathUtilModule
export PathUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/system/security/AbKeys as AbKeysModule
export AbKeysModule
import org/allbinary/logic/visual/transform/info/template/TransformInfoTemplateData as TransformInfoTemplateDataModule
export TransformInfoTemplateDataModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsBasicTransformer(this: BasicTransformer) =
    this.logUtilOfBasicTransformer = LogUtil.getInstance()
    this.streamUtil = StreamUtil.getInstance()
    
    discard

proc initBasicTransformer*(this: BasicTransformer, abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface) =
        initAbTransformer(this, transformInfoInterface)
        this.initFieldsBasicTransformer()
        this.abeClientInformation = abeClientInformation
        this.setTemplateAsInputStream()

proc newBasicTransformer*(abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): BasicTransformer =
    result = jnewNamed(BasicTransformer(), "org.allbinary.logic.visual.transform.BasicTransformer")
    initBasicTransformer(result, abeClientInformation, transformInfoInterface)

method setEncryptedTemplateFileAsInputStream*(this: BasicTransformer, file: AbFile) {.base.} =
        var outputStream: ByteArrayOutputStream = nil
        var inputStream: AbFileInputStream = nil
        try:
            outputStream = newByteArrayOutputStream()
            inputStream = AbFileInputStream.createFromAbFile(file)
            outputStream = ByteArrayOutputStream(JObject(this.streamUtil.get(inputStream, outputStream, newJArray[int8](16384, default(int8)))))
            let abCrypt: AbCrypt = newAbCrypt(KeySpecFactory.DESEDE, AbKeys.getInstance().getKey(this.abeClientInformation, file.getAbsolutePath()))
            let decrypted: JArray[int8] = abCrypt.decrypt(outputStream.toByteArray())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY):
                this.logUtilOfBasicTransformer.putF(jstr("Decrypted Template: \n") & jstr(jNewString(decrypted)), this, "setEncryptedTemplateFileAsInputStream(file)")
            this.setInputStream(InputStream(JObject(newByteArrayInputStream(decrypted))))
            this.setURIResolver(URIResolver(JObject(newBasicUriResolver(TransformInfoTemplateData.getInstance().ENCRYPTED_EXTENSION))))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Failed to get Encrypted File: ")
                stringBuffer.append(file.getPath())
                stringBuffer.append(" \nName:")
                stringBuffer.append(file.getName())
                this.logUtilOfBasicTransformer.put(stringBuffer.toString(), this, "setEncryptedTemplateFileAsInputStream()", e)
            raise e
        finally:
            this.streamUtil.close(outputStream)
            this.streamUtil.close(inputStream)

method setEncryptedTemplateAsInputStream*(this: BasicTransformer) {.base.} =
        var outputStream: ByteArrayOutputStream = nil
        var inputStream: ByteArrayInputStream = nil
        try:
            outputStream = newByteArrayOutputStream()
            inputStream = newByteArrayInputStream(this.getTransformInfoInterface().getTemplate().getBytes())
            outputStream = ByteArrayOutputStream(JObject(this.streamUtil.get(inputStream, outputStream, newJArray[int8](16384, default(int8)))))
            let abCrypt: AbCrypt = newAbCrypt(KeySpecFactory.DESEDE, AbKeys.getInstance().getKey(this.abeClientInformation, this.getTransformInfoInterface().getName()))
            let decrypted: JArray[int8] = abCrypt.decrypt(outputStream.toByteArray())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY):
                this.logUtilOfBasicTransformer.putF(jstr("Decrypted Template: \n") & jstr(decrypted.toString()), this, "setEncryptedTemplateAsInputStream()")
            this.setInputStream(InputStream(JObject(newByteArrayInputStream(decrypted))))
            this.setURIResolver(URIResolver(JObject(newBasicUriResolver(TransformInfoTemplateData.getInstance().ENCRYPTED_EXTENSION))))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                this.logUtilOfBasicTransformer.put(jstr("Failed to set with template: ") & jstr(this.getTransformInfoInterface().getTemplateFilePath()), this, "setEncryptedTemplateFileAsInputStream()", e)
            raise e
        finally:
            this.streamUtil.close(outputStream)
            this.streamUtil.close(inputStream)

method setTemplateAsInputStream*(this: BasicTransformer) {.base.} =
        var inputStream: AbFileInputStream = nil
        var outputStream: ByteArrayOutputStream = nil
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY):
                this.logUtilOfBasicTransformer.putF(this.getTransformInfoInterface().log(), this, "setTemplateAsInputStream()")
            let transformInfoTemplateData: TransformInfoTemplateData = TransformInfoTemplateData.getInstance()
            let pathUtil: PathUtil = PathUtil.getInstance()
            if (not jIsNil(this.getTransformInfoInterface().getTemplateFilePath())):
                let extension: string = pathUtil.getExtensionWithAbPath(this.getTransformInfoInterface().getTemplateFilePath())
                let filePath: string = pathUtil.getWithoutExtensionWithAbPath(this.getTransformInfoInterface().getTemplateFilePath())
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY):
                    this.logUtilOfBasicTransformer.putF(this.getTransformInfoInterface().log(), this, "setTemplateAsInputStream()")
                if jCompareTo(extension, transformInfoTemplateData.UNCRYPTED_EXTENSION) == 0:
                    var stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append(filePath)
                    stringBuffer.append(AbPathData.getInstance().EXTENSION_SEP)
                    stringBuffer.append(transformInfoTemplateData.ENCRYPTED_EXTENSION)
                    let encFile: AbFile = AbFile.createAbFile(stringBuffer.toString())
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY):
                        this.logUtilOfBasicTransformer.putF(this.getTransformInfoInterface().log(), this, "setTemplateAsInputStream()")
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY):
                        stringBuffer = newStringMaker()
                        stringBuffer.append("Encrypted Template File isFile=")
                        stringBuffer.appendboolean(encFile.isFile())
                        stringBuffer.append("\nEncTemplateFilePath: ")
                        stringBuffer.append(encFile.getPath())
                        this.logUtilOfBasicTransformer.putF(stringBuffer.toString(), this, "setTemplateAsInputStream()")
                    if encFile.isFile():
                        this.setEncryptedTemplateFileAsInputStream(encFile)
                        return
                    else:
                        let file: AbFile = AbFile.createAbFileFromAbPath(this.getTransformInfoInterface().getTemplateFilePath())
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY):
                            this.logUtilOfBasicTransformer.putF(this.getTransformInfoInterface().log(), this, "setTemplateAsInputStream()")
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY):
                            this.logUtilOfBasicTransformer.putF(jstr("Template File isFile=") & jstr(file.isFile()), this, "setTemplateAsInputStream()")
                        if file.isFile():
                            inputStream = AbFileInputStream.createFromAbFile(file)
                            outputStream = newByteArrayOutputStream()
                            outputStream = ByteArrayOutputStream(JObject(this.streamUtil.get(inputStream, outputStream, newJArray[int8](16384, default(int8)))))
                            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY):
                                this.logUtilOfBasicTransformer.putF(jstr("Template: ") & jstr(outputStream.toString()), this, "getTemplateAsInputStream()")
                            this.setInputStream(InputStream(JObject(newByteArrayInputStream(outputStream.toByteArray()))))
                            this.setURIResolver(URIResolver(JObject(newBasicUriResolver(transformInfoTemplateData.UNCRYPTED_EXTENSION))))
                            return
                elif jCompareTo(extension, transformInfoTemplateData.ENCRYPTED_EXTENSION) == 0:
                    let stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append(filePath)
                    stringBuffer.append(AbPathData.getInstance().EXTENSION_SEP)
                    stringBuffer.append(transformInfoTemplateData.ENCRYPTED_EXTENSION)
                    let file: AbFile = AbFile.createAbFile(stringBuffer.toString())
                    if file.isFile():
                        this.setEncryptedTemplateFileAsInputStream(file)
                else:
                    raise newJException("Exception", jstr("View Template File Type Is Not Recognized: ") & jstr(this.getTransformInfoInterface().getTemplateFilePath()))
            else:
                this.setEncryptedTemplateAsInputStream()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                this.logUtilOfBasicTransformer.put("Failed to get Template Data", this, "setTemplateAsInputStream()", e)
            raise e
        finally:
            this.streamUtil.close(outputStream)
            this.streamUtil.close(inputStream)
        raise newJException("Exception", "Error setTemplateAsInputStream()")

when declared(newBasicTransformerHook2):
    newBasicTransformerHook2 = proc (abeClientInformation: AbeClientInformationInterface, transformInfoInterface: TransformInfoInterface): AbTransformer = newBasicTransformer(abeClientInformation, transformInfoInterface)

