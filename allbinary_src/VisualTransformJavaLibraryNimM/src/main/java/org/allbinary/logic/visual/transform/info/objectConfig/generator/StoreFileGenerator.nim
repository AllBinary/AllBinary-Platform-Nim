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
# package org.allbinary.logic.visual.transform.info.objectConfig.generator

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/ByteArrayInputStream as ByteArrayInputStreamModule
export ByteArrayInputStreamModule
import java/io/InputStream as InputStreamModule
export InputStreamModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/visual/transform/info/objectConfig/generator/TransformInfoObjectConfigGenerator as TransformInfoObjectConfigGeneratorModule
export TransformInfoObjectConfigGeneratorModule

type
    StoreFileGenerator* = ref object of TransformInfoObjectConfigGenerator
        logUtil*: LogUtil
        commonStringsOfStoreFileGenerator*: CommonStrings
        output*: string
        fileAbPath*: AbPath
        file*: AbFile

proc newStoreFileGenerator*(transformInfoInterface: TransformInfoInterface): StoreFileGenerator
proc initStoreFileGenerator*(this: StoreFileGenerator, transformInfoInterface: TransformInfoInterface)
method process*(this: StoreFileGenerator, input: string): string {.discardable.}

import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/http/request/session/WeblisketSession as WeblisketSessionModule
export WeblisketSessionModule
import org/allbinary/logic/io/InputOutputTypeData as InputOutputTypeDataModule
export InputOutputTypeDataModule
import org/allbinary/logic/io/file/FileUtil as FileUtilModule
export FileUtilModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/string/regex/replace/Replace as ReplaceModule
export ReplaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface as TransformInfoHttpInterfaceModule
export TransformInfoHttpInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpStoreInterface as TransformInfoHttpStoreInterfaceModule
export TransformInfoHttpStoreInterfaceModule
import org/allbinary/logic/visual/transform/info/TransformInfosData as TransformInfosDataModule
export TransformInfosDataModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsStoreFileGenerator(this: StoreFileGenerator) =
    this.logUtil = LogUtil.getInstance()
    this.commonStringsOfStoreFileGenerator = CommonStrings.getInstance()
    
    
    
    discard

proc initStoreFileGenerator*(this: StoreFileGenerator, transformInfoInterface: TransformInfoInterface) =
        initTransformInfoObjectConfigGenerator(this)
        this.initFieldsStoreFileGenerator()
        var httpTransformInfoInterface: TransformInfoHttpInterface = TransformInfoHttpInterface(JObject(transformInfoInterface))
        var weblisketSession: WeblisketSession = newWeblisketSession(httpTransformInfoInterface.getPropertiesHashMap(), httpTransformInfoInterface.getPageContext())
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(URLGLOBALS.getWebappPath())
        stringBuffer.append(weblisketSession.getStoreName())
        stringBuffer.append(AbPathData.getInstance().SEPARATOR)
        var abPath: AbPath = newAbPath(stringBuffer.toString(), StringUtil.getInstance().EMPTY_STRING)
        var fileName: string = jCastString(httpTransformInfoInterface.getPropertiesHashMap().get(InputOutputTypeData.getInstance().FILE))
        var stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
        if stringValidationUtil.isEmpty(fileName):
            var transformInfoHttpStoreInterface: TransformInfoHttpStoreInterface = TransformInfoHttpStoreInterface(JObject(transformInfoInterface))
            fileName = jSubstring(transformInfoInterface.getName(), transformInfoHttpStoreInterface.getStoreName().length() +% 1)
            var outputMappingHashMap: HashMap = StdUtil.getInstance().createHashMap()
            outputMappingHashMap.put(TransformInfosData.getInstance().PREVIEW, "Preview")
            outputMappingHashMap.put(TransformInfosData.getInstance().SMALL_PREVIEW, "SmallPreview")
            outputMappingHashMap.put(CommonSeps.getInstance().SPACE, StringUtil.getInstance().EMPTY_STRING)
            var replace: Replace = newReplace(outputMappingHashMap)
            fileName = replace.all(fileName)
        if stringValidationUtil.isEmpty(fileName):
            raise newJException("Exception", "TransformInfoObjectConfigGenerator FileName Not Specified")
        var tempOutput: string = jCastString(httpTransformInfoInterface.getPropertiesHashMap().get(InputOutputTypeData.getInstance().NAME))
        if stringValidationUtil.isEmpty(tempOutput):
            tempOutput = InputOutputTypeData.getInstance().DEFAULT
        this.output = tempOutput
        if stringValidationUtil.isEmpty(this.output):
            raise newJException("Exception", "TransformInfoObjectConfigGenerator Output=extension Not Specified")
        stringBuffer = newStringMaker()
        stringBuffer.append(fileName)
        stringBuffer.append(AbPathData.getInstance().EXTENSION_SEP)
        stringBuffer.append(this.output)
        abPath = newAbPath(abPath.toString(), stringBuffer.toString())
        this.fileAbPath = abPath
        this.file = AbFile.createAbFileFromAbPath(this.fileAbPath)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("File: ") & jstr(this.fileAbPath.toString()), this, this.commonStringsOfStoreFileGenerator.CONSTRUCTOR)

proc newStoreFileGenerator*(transformInfoInterface: TransformInfoInterface): StoreFileGenerator =
    result = jnewNamed(StoreFileGenerator(), "org.allbinary.logic.visual.transform.info.objectConfig.generator.StoreFileGenerator")
    initStoreFileGenerator(result, transformInfoInterface)

method process*(this: StoreFileGenerator, input: string): string {.discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF("Processing", this, this.commonStringsOfStoreFileGenerator.PROCESS)
        if (not this.file.exists()):
            this.file.createNewFile()
        if this.file.exists():
            var inputStream: InputStream = newByteArrayInputStream(jGetBytes(input))
            FileUtil.getInstance().write(inputStream, this.file)
            discard
        else:
            raise newJException("Exception", jstr("Could Not Create: ") & jstr(this.fileAbPath.toString()))
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF("Processed", this, this.commonStringsOfStoreFileGenerator.PROCESS)
        return StringUtil.getInstance().EMPTY_STRING

when declared(newStoreFileGeneratorHook1):
    newStoreFileGeneratorHook1 = proc (transformInfoInterface: TransformInfoInterface): TransformInfoObjectConfigGenerator = newStoreFileGenerator(transformInfoInterface)

