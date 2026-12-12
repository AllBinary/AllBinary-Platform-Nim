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
# package org.allbinary.logic.visual.transform.info

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttp as TransformInfoHttpModule
export TransformInfoHttpModule

type
    TransformInfoHttpContext* = ref object of TransformInfoHttp
        logUtilOfTransformInfoHttpContext*: LogUtil

proc newTransformInfoHttpContext*(databaseHashMap: HashMap, propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoHttpContext
proc newTransformInfoHttpContext*(propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoHttpContext
proc initTransformInfoHttpContext*(this: TransformInfoHttpContext, databaseHashMap: HashMap, propertiesHashMap: HashMap, pageContext: PageContext)
proc initTransformInfoHttpContext*(this: TransformInfoHttpContext, propertiesHashMap: HashMap, pageContext: PageContext)
method getPath*(this: TransformInfoHttpContext): string {.base, discardable.}
method getTemplateFilePath*(this: TransformInfoHttpContext): AbPath {.discardable.}
method getObjectConfigFilePath*(this: TransformInfoHttpContext): AbPath {.discardable.}
method getDataFilePath*(this: TransformInfoHttpContext): AbPath {.discardable.}

import org/allbinary/globals/FREEBLISKET_PATH_GLOBALS as FREEBLISKET_PATH_GLOBALSModule
export FREEBLISKET_PATH_GLOBALSModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsTransformInfoHttpContext(this: TransformInfoHttpContext) =
    this.logUtilOfTransformInfoHttpContext = LogUtil.getInstance()
    discard

proc initTransformInfoHttpContext*(this: TransformInfoHttpContext, databaseHashMap: HashMap, propertiesHashMap: HashMap, pageContext: PageContext) =
        initTransformInfoHttp(this, databaseHashMap, propertiesHashMap, pageContext)
        this.initFieldsTransformInfoHttpContext()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            var stringBuffer: StringMaker = newStringMaker()
            stringBuffer.append("Database HashMap: ")
            stringBuffer.append(databaseHashMap.toString())
            stringBuffer.append("\nProperties HashMap: ")
            stringBuffer.append(propertiesHashMap.toString())
            this.logUtilOfTransformInfoHttpContext.putF(stringBuffer.toString(), this, this.commonStrings.CONSTRUCTOR)
        this.setStoreName(StringUtil.getInstance().EMPTY_STRING)

proc newTransformInfoHttpContext*(databaseHashMap: HashMap, propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoHttpContext =
    result = jnewNamed(TransformInfoHttpContext(), "org.allbinary.logic.visual.transform.info.TransformInfoHttpContext")
    initTransformInfoHttpContext(result, databaseHashMap, propertiesHashMap, pageContext)

proc initTransformInfoHttpContext*(this: TransformInfoHttpContext, propertiesHashMap: HashMap, pageContext: PageContext) =
        initTransformInfoHttp(this, propertiesHashMap, pageContext)
        this.initFieldsTransformInfoHttpContext()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfTransformInfoHttpContext.putF(jstr("Properties HashMap: ") & jstr(propertiesHashMap.toString()), this, this.commonStrings.CONSTRUCTOR)
        this.setStoreName(StringUtil.getInstance().EMPTY_STRING)

proc newTransformInfoHttpContext*(propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoHttpContext =
    result = jnewNamed(TransformInfoHttpContext(), "org.allbinary.logic.visual.transform.info.TransformInfoHttpContext")
    initTransformInfoHttpContext(result, propertiesHashMap, pageContext)

method getPath*(this: TransformInfoHttpContext): string {.base, discardable.} =
        var stringBuffer: StringMaker = newStringMaker()
        stringBuffer.append(URLGLOBALS.getMainPath())
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS.getInstance().INSTALLPATH)
        stringBuffer.append(this.getStoreName())
        stringBuffer.append(AbPathData.getInstance().SEPARATOR)
        return stringBuffer.toString()

method getTemplateFilePath*(this: TransformInfoHttpContext): AbPath {.discardable.} =
        return newAbPath(this.getPath(), this.getTemplateFile())

method getObjectConfigFilePath*(this: TransformInfoHttpContext): AbPath {.discardable.} =
        return newAbPath(this.getPath(), this.getObjectConfigFile())

method getDataFilePath*(this: TransformInfoHttpContext): AbPath {.discardable.} =
        return newAbPath(this.getPath(), this.getDataFile())

when declared(newTransformInfoHttpContextHook3):
    newTransformInfoHttpContextHook3 = proc (databaseHashMap: HashMap, propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoHttp = newTransformInfoHttpContext(databaseHashMap, propertiesHashMap, pageContext)

when declared(newTransformInfoHttpContextHook2):
    newTransformInfoHttpContextHook2 = proc (propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoHttp = newTransformInfoHttpContext(propertiesHashMap, pageContext)

