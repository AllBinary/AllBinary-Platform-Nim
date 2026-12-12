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
# package org.allbinary.logic.visual.transform.template.util

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    TransformTemplateCustomizerUtil* = ref object of JObject
        logUtil*: LogUtil
        CUSTOMIZER_NAME*: string
        BODY_VIEWNAMEKEY*: string
        TITLE_VIEWNAMEKEY*: string
        GLOBALS_NEW*: string
        GLOBALS_INSERT*: string
        GLOBALS_DELETE*: string
        GLOBALS_EDIT*: string
        GLOBALS_UPDATE*: string

proc newTransformTemplateCustomizerUtil*(): TransformTemplateCustomizerUtil
proc initTransformTemplateCustomizerUtil*(this: TransformTemplateCustomizerUtil)
proc getInstance*(t: typedesc[TransformTemplateCustomizerUtil]): TransformTemplateCustomizerUtil {.discardable.}
method getPageNameHack*(this: TransformTemplateCustomizerUtil, viewName: string, storeName: string): string {.base, discardable.}

import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/regex/replace/Replace as ReplaceModule
export ReplaceModule
import org/allbinary/logic/visual/transform/info/CustomizerTransformInfoData as CustomizerTransformInfoDataModule
export CustomizerTransformInfoDataModule
import org/allbinary/logic/visual/transform/template/customizer/bodies/BodyData as BodyDataModule
export BodyDataModule
import org/allbinary/logic/visual/transform/template/customizer/widgets/title/TitleData as TitleDataModule
export TitleDataModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var TransformTemplateCustomizerUtil_instanceValue: TransformTemplateCustomizerUtil
var TransformTemplateCustomizerUtil_instanceSet = false
var TransformTemplateCustomizerUtil_instanceFailed = false
proc instance*(t: typedesc[TransformTemplateCustomizerUtil]): TransformTemplateCustomizerUtil =
    if not TransformTemplateCustomizerUtil_instanceSet:
        TransformTemplateCustomizerUtil_instanceSet = true
        try:
            TransformTemplateCustomizerUtil_instanceValue = newTransformTemplateCustomizerUtil()
        except JException:
            TransformTemplateCustomizerUtil_instanceFailed = true
            raise
    elif TransformTemplateCustomizerUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformTemplateCustomizerUtil")
    TransformTemplateCustomizerUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsTransformTemplateCustomizerUtil(this: TransformTemplateCustomizerUtil) =
    this.logUtil = LogUtil.getInstance()
    
    
    
    
    
    
    
    
    discard

proc getInstance*(t: typedesc[TransformTemplateCustomizerUtil]): TransformTemplateCustomizerUtil {.discardable.} =
        return TransformTemplateCustomizerUtil.instance

proc initTransformTemplateCustomizerUtil*(this: TransformTemplateCustomizerUtil) =
        this.initFieldsTransformTemplateCustomizerUtil()
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        let SPACE: string = CommonSeps.getInstance().SPACE
        this.CUSTOMIZER_NAME = jstr(SPACE) & jstr(CustomizerTransformInfoData.NAME)
        this.BODY_VIEWNAMEKEY = jstr(SPACE) & jstr(BodyData.getInstance().VIEWNAMEKEY)
        this.TITLE_VIEWNAMEKEY = jstr(SPACE) & jstr(TitleData.getInstance().VIEWNAMEKEY)
        this.GLOBALS_NEW = jstr(GLOBALS2.NEW) & jstr(SPACE)
        this.GLOBALS_INSERT = jstr(commonStrings.INSERT) & jstr(SPACE)
        this.GLOBALS_DELETE = jstr(commonStrings.DELETE) & jstr(SPACE)
        this.GLOBALS_EDIT = jstr(GLOBALS2.EDIT) & jstr(SPACE)
        this.GLOBALS_UPDATE = jstr(commonStrings.UPDATE) & jstr(SPACE)

proc newTransformTemplateCustomizerUtil*(): TransformTemplateCustomizerUtil =
    result = jnewNamed(TransformTemplateCustomizerUtil(), "org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil")
    initTransformTemplateCustomizerUtil(result)

method getPageNameHack*(this: TransformTemplateCustomizerUtil, viewName: string, storeName: string): string {.base, discardable.} =
        let SPACE: string = CommonSeps.getInstance().SPACE
        let ONE_EMPTY_STRING_ARRAY: JArray[string] = StringUtil.getInstance().ONE_EMPTY_STRING_ARRAY
        var hashMap: HashMap = StdUtil.getInstance().createHashMap()
        hashMap.put(newJArrayFrom[string]([jstr(viewName) & jstr(SPACE)]), ONE_EMPTY_STRING_ARRAY)
        hashMap.put(newJArrayFrom[string]([jstr(storeName) & jstr(SPACE)]), ONE_EMPTY_STRING_ARRAY)
        hashMap.put(newJArrayFrom[string]([this.CUSTOMIZER_NAME]), ONE_EMPTY_STRING_ARRAY)
        hashMap.put(newJArrayFrom[string]([this.BODY_VIEWNAMEKEY]), ONE_EMPTY_STRING_ARRAY)
        hashMap.put(newJArrayFrom[string]([this.TITLE_VIEWNAMEKEY]), ONE_EMPTY_STRING_ARRAY)
        hashMap.put(newJArrayFrom[string]([this.GLOBALS_NEW]), ONE_EMPTY_STRING_ARRAY)
        hashMap.put(newJArrayFrom[string]([this.GLOBALS_INSERT]), ONE_EMPTY_STRING_ARRAY)
        hashMap.put(newJArrayFrom[string]([this.GLOBALS_DELETE]), ONE_EMPTY_STRING_ARRAY)
        hashMap.put(newJArrayFrom[string]([this.GLOBALS_EDIT]), ONE_EMPTY_STRING_ARRAY)
        hashMap.put(newJArrayFrom[string]([this.GLOBALS_UPDATE]), ONE_EMPTY_STRING_ARRAY)
        var replace: Replace = nil
        var rootViewName: string = replace.all(viewName)
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
            this.logUtil.putF(jstr("RootViewName for ObjectConfig: ") & jstr(rootViewName), this, "getPageNameHack")
        return rootViewName

when defined(jStaticCheck):
    proc jStaticCheckTransformTemplateCustomizerUtil() {.used.} =
        discard TransformTemplateCustomizerUtil.getInstance()
        discard TransformTemplateCustomizerUtil.instance


when defined(jClinits):
    proc jclinitTransformTemplateCustomizerUtil*() =
        discard TransformTemplateCustomizerUtil.instance


