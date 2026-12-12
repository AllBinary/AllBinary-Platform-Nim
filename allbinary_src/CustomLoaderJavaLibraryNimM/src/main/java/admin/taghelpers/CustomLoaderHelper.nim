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
# package admin.taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    CustomLoaderHelper* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings

proc newCustomLoaderHelper*(hashMap: HashMap, pageContext: PageContext): CustomLoaderHelper
proc newCustomLoaderHelper*(): CustomLoaderHelper
proc initCustomLoaderHelper*(this: CustomLoaderHelper, hashMap: HashMap, pageContext: PageContext)
proc initCustomLoaderHelper*(this: CustomLoaderHelper)
method getWebappPath*(this: CustomLoaderHelper): string {.base, discardable.}
method setWebappPath*(this: CustomLoaderHelper, path: string) {.base.}

import org/allbinary/globals/AppUrlGlobals as AppUrlGlobalsModule
export AppUrlGlobalsModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsCustomLoaderHelper(this: CustomLoaderHelper) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    discard

proc initCustomLoaderHelper*(this: CustomLoaderHelper, hashMap: HashMap, pageContext: PageContext) =
        this.initFieldsCustomLoaderHelper()
        discard

proc newCustomLoaderHelper*(hashMap: HashMap, pageContext: PageContext): CustomLoaderHelper =
    result = jnewNamed(CustomLoaderHelper(), "admin.taghelpers.CustomLoaderHelper")
    initCustomLoaderHelper(result, hashMap, pageContext)

proc initCustomLoaderHelper*(this: CustomLoaderHelper) =
        this.initFieldsCustomLoaderHelper()
        discard

proc newCustomLoaderHelper*(): CustomLoaderHelper =
    result = jnewNamed(CustomLoaderHelper(), "admin.taghelpers.CustomLoaderHelper")
    initCustomLoaderHelper(result)

method getWebappPath*(this: CustomLoaderHelper): string {.base, discardable.} =
        try:
            return URLGLOBALS.getWebappPath()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            return ""

method setWebappPath*(this: CustomLoaderHelper, path: string) {.base.} =
        try:
            var urlGlobals: AppUrlGlobals = newAppUrlGlobals()
            urlGlobals.setWebappPath(path)
            URLGLOBALS.init(urlGlobals)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setWebappPath()", e)

