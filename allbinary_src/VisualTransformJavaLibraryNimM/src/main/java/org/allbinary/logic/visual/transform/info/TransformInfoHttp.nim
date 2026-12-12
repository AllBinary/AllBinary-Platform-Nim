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
import org/allbinary/business/context/AbContext as AbContextModule
export AbContextModule
import org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface as WeblisketSessionInterfaceModule
export WeblisketSessionInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/visual/transform/info/TransformInfo as TransformInfoModule
export TransformInfoModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface as TransformInfoHttpInterfaceModule
export TransformInfoHttpInterfaceModule

type
    TransformInfoHttp* = ref object of TransformInfo
        logUtilOfTransformInfoHttp*: LogUtil
        abContext*: AbContext

converter jAsTransformInfoHttpInterface*(value: TransformInfoHttp): TransformInfoHttpInterface = cast[TransformInfoHttpInterface](value)
converter jAsTransformInfoInterface*(value: TransformInfoHttp): TransformInfoInterface = cast[TransformInfoInterface](value)
converter jAsTableMappingInterface*(value: TransformInfoHttp): TableMappingInterface = cast[TableMappingInterface](value)
proc newTransformInfoHttp*(propertiesHashMap: HashMap, pageContext: PageContext, crud: bool): TransformInfoHttp
proc newTransformInfoHttp*(request: HttpServletRequest, propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoHttp
proc newTransformInfoHttp*(databaseHashMap: HashMap, propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoHttp
proc newTransformInfoHttp*(propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoHttp
proc newTransformInfoHttp*(parentViewOfThisTransformInfoInterface: TransformInfoHttp): TransformInfoHttp
proc initTransformInfoHttp*(this: TransformInfoHttp, propertiesHashMap: HashMap, pageContext: PageContext, crud: bool)
proc initTransformInfoHttp*(this: TransformInfoHttp, request: HttpServletRequest, propertiesHashMap: HashMap, pageContext: PageContext)
proc initTransformInfoHttp*(this: TransformInfoHttp, databaseHashMap: HashMap, propertiesHashMap: HashMap, pageContext: PageContext)
proc initTransformInfoHttp*(this: TransformInfoHttp, propertiesHashMap: HashMap, pageContext: PageContext)
proc initTransformInfoHttp*(this: TransformInfoHttp, parentViewOfThisTransformInfoInterface: TransformInfoHttp)
method set*(this: TransformInfoHttp, hashMap: HashMap) {.base.}
method getWeblisketSession*(this: TransformInfoHttp): WeblisketSessionInterface {.base, discardable.}
method getPageContext*(this: TransformInfoHttp): PageContext {.base, discardable.}
method getPropertiesHashMap*(this: TransformInfoHttp): HashMap {.base, discardable.}
method getTemplateFilePath*(this: TransformInfoHttp): AbPath {.discardable.}
method getObjectConfigFilePath*(this: TransformInfoHttp): AbPath {.discardable.}
method getDataFilePath*(this: TransformInfoHttp): AbPath {.discardable.}

import org/allbinary/business/context/modules/storefront/StoreFrontData as StoreFrontDataModule
export StoreFrontDataModule
import org/allbinary/globals/FREEBLISKET_PATH_GLOBALS as FREEBLISKET_PATH_GLOBALSModule
export FREEBLISKET_PATH_GLOBALSModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/communication/http/request/RequestParams as RequestParamsModule
export RequestParamsModule
import org/allbinary/logic/communication/sql/AbSqlData as AbSqlDataModule
export AbSqlDataModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/visual/transform/info/objectConfig/TransformInfoObjectConfig as TransformInfoObjectConfigModule
export TransformInfoObjectConfigModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/visual/transform/info/TransformInfoData as TransformInfoDataModule
export TransformInfoDataModule


# Java field initializers run after the base initializer
proc initFieldsTransformInfoHttp(this: TransformInfoHttp) =
    this.logUtilOfTransformInfoHttp = LogUtil.getInstance()
    
    discard

proc initTransformInfoHttp*(this: TransformInfoHttp, propertiesHashMap: HashMap, pageContext: PageContext, crud: bool) =
        initTransformInfo(this)
        this.initFieldsTransformInfoHttp()
        this.abContext = newAbContext(propertiesHashMap, pageContext)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfTransformInfoHttp.putF(jstr("Properties HashMap: ") & jstr(propertiesHashMap.toString()), this, "Constructor(HashMap, PageContext, boolean)")
        this.override(propertiesHashMap)

proc newTransformInfoHttp*(propertiesHashMap: HashMap, pageContext: PageContext, crud: bool): TransformInfoHttp =
    result = jnewNamed(TransformInfoHttp(), "org.allbinary.logic.visual.transform.info.TransformInfoHttp")
    initTransformInfoHttp(result, propertiesHashMap, pageContext, crud)

proc initTransformInfoHttp*(this: TransformInfoHttp, request: HttpServletRequest, propertiesHashMap: HashMap, pageContext: PageContext) =
        initTransformInfo(this)
        this.initFieldsTransformInfoHttp()
        this.abContext = newAbContext(propertiesHashMap, pageContext)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfTransformInfoHttp.putF(jstr("Properties HashMap: ") & jstr(propertiesHashMap.toString()), this, "Constructor(HttpServletRequest, HashMap, PageContext)")
        this.set(newRequestParams(HttpServletRequest(JObject(request))).toHashMap())
        this.override(propertiesHashMap)

proc newTransformInfoHttp*(request: HttpServletRequest, propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoHttp =
    result = jnewNamed(TransformInfoHttp(), "org.allbinary.logic.visual.transform.info.TransformInfoHttp")
    initTransformInfoHttp(result, request, propertiesHashMap, pageContext)

proc initTransformInfoHttp*(this: TransformInfoHttp, databaseHashMap: HashMap, propertiesHashMap: HashMap, pageContext: PageContext) =
        initTransformInfo(this)
        this.initFieldsTransformInfoHttp()
        this.abContext = newAbContext(propertiesHashMap, pageContext)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfTransformInfoHttp.putF(jstr("Properties HashMap: ") & jstr(propertiesHashMap.toString()), this, "Constructor(HashMap, HashMap, PageContext)")
        this.set(databaseHashMap)

proc newTransformInfoHttp*(databaseHashMap: HashMap, propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoHttp =
    result = jnewNamed(TransformInfoHttp(), "org.allbinary.logic.visual.transform.info.TransformInfoHttp")
    initTransformInfoHttp(result, databaseHashMap, propertiesHashMap, pageContext)

proc initTransformInfoHttp*(this: TransformInfoHttp, propertiesHashMap: HashMap, pageContext: PageContext) =
        initTransformInfo(this)
        this.initFieldsTransformInfoHttp()
        this.abContext = newAbContext(propertiesHashMap, pageContext)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfTransformInfoHttp.putF(jstr("Properties HashMap: ") & jstr(propertiesHashMap.toString()), this, "Constructor(HashMap, PageContext)")
        this.set(propertiesHashMap)

proc newTransformInfoHttp*(propertiesHashMap: HashMap, pageContext: PageContext): TransformInfoHttp =
    result = jnewNamed(TransformInfoHttp(), "org.allbinary.logic.visual.transform.info.TransformInfoHttp")
    initTransformInfoHttp(result, propertiesHashMap, pageContext)

proc initTransformInfoHttp*(this: TransformInfoHttp, parentViewOfThisTransformInfoInterface: TransformInfoHttp) =
        initTransformInfo(this)
        this.initFieldsTransformInfoHttp()
        this.abContext = newAbContext(parentViewOfThisTransformInfoInterface.getPropertiesHashMap(), parentViewOfThisTransformInfoInterface.getPageContext())

proc newTransformInfoHttp*(parentViewOfThisTransformInfoInterface: TransformInfoHttp): TransformInfoHttp =
    result = jnewNamed(TransformInfoHttp(), "org.allbinary.logic.visual.transform.info.TransformInfoHttp")
    initTransformInfoHttp(result, parentViewOfThisTransformInfoInterface)

method set*(this: TransformInfoHttp, hashMap: HashMap) {.base.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtilOfTransformInfoHttp.putF(jstr("Properties HashMap: ") & jstr(hashMap.toString()), this, "set()")
        var transformInfoData: TransformInfoData = TransformInfoData.getInstance()
        this.setName(jCastString(hashMap.get(transformInfoData.NAME)))
        this.setStoreName(jCastString(hashMap.get(StoreFrontData.getInstance().NAME)))
        this.setObjectFile(jCastString(hashMap.get(transformInfoData.OBJECTFILENAME)))
        this.setObject(jCastString(hashMap.get(transformInfoData.OBJECT)))
        var stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
        var objectConfigString: string = jCastString(hashMap.get(transformInfoData.OBJECTCONFIG))
        if stringValidationUtil.isValidRequired(objectConfigString, 10, AbSqlData.MAXBLOB):
            this.setObjectConfig(objectConfigString)
            discard
        else:
            this.setObjectConfig(newTransformInfoObjectConfig(this).toString())
        if (not stringValidationUtil.isEmpty(jCastString(hashMap.get(transformInfoData.OBJECTCONFIGFILENAME)))):
            this.setObjectConfigFile(jCastString(hashMap.get(transformInfoData.OBJECTCONFIGFILENAME)))
        this.setTemplateFile(jCastString(hashMap.get(transformInfoData.TEMPLATEFILENAME)))
        this.setTemplate(jCastString(hashMap.get(transformInfoData.TEMPLATE)))
        this.setDataFile(jCastString(hashMap.get(transformInfoData.DATAFILENAME)))
        this.setData(jCastString(hashMap.get(transformInfoData.DATA)))
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY):
            this.logUtilOfTransformInfoHttp.putF(this.log(), this, "set()")

method getWeblisketSession*(this: TransformInfoHttp): WeblisketSessionInterface {.base, discardable.} =
        return this.abContext.getWeblisketSession()

method getPageContext*(this: TransformInfoHttp): PageContext {.base, discardable.} =
        return this.abContext.getPageContext()

method getPropertiesHashMap*(this: TransformInfoHttp): HashMap {.base, discardable.} =
        return this.abContext.getPropertiesHashMap()

method getTemplateFilePath*(this: TransformInfoHttp): AbPath {.discardable.} =
        return newAbPath(jstr(URLGLOBALS.getMainPath()) & jstr(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH), this.getTemplateFile())

method getObjectConfigFilePath*(this: TransformInfoHttp): AbPath {.discardable.} =
        return newAbPath(jstr(URLGLOBALS.getMainPath()) & jstr(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH), this.getObjectConfigFile())

method getDataFilePath*(this: TransformInfoHttp): AbPath {.discardable.} =
        return newAbPath(jstr(URLGLOBALS.getMainPath()) & jstr(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH), this.getDataFile())

when declared(newTransformInfoHttpHook3):
    newTransformInfoHttpHook3 = proc (propertiesHashMap: HashMap, pageContext: PageContext, crud: bool): TransformInfo = newTransformInfoHttp(propertiesHashMap, pageContext, crud)

when declared(newTransformInfoHttpHook3):
    newTransformInfoHttpHook3 = proc (request: HttpServletRequest, propertiesHashMap: HashMap, pageContext: PageContext): TransformInfo = newTransformInfoHttp(request, propertiesHashMap, pageContext)

when declared(newTransformInfoHttpHook3):
    newTransformInfoHttpHook3 = proc (databaseHashMap: HashMap, propertiesHashMap: HashMap, pageContext: PageContext): TransformInfo = newTransformInfoHttp(databaseHashMap, propertiesHashMap, pageContext)

when declared(newTransformInfoHttpHook2):
    newTransformInfoHttpHook2 = proc (propertiesHashMap: HashMap, pageContext: PageContext): TransformInfo = newTransformInfoHttp(propertiesHashMap, pageContext)

when declared(newTransformInfoHttpHook1):
    newTransformInfoHttpHook1 = proc (parentViewOfThisTransformInfoInterface: TransformInfoHttp): TransformInfo = newTransformInfoHttp(parentViewOfThisTransformInfoInterface)

