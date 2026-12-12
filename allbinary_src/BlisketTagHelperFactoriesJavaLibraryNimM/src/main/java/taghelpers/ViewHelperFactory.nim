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
# package taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import admin/taghelpers/TagHelperFactory as TagHelperFactoryModule
export TagHelperFactoryModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    ViewHelperFactory* = ref object of TagHelperFactory
        logUtil*: LogUtil

proc newViewHelperFactory*(): ViewHelperFactory
proc initViewHelperFactory*(this: ViewHelperFactory)
method getInstance*(this: ViewHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import taghelpers/ViewHelper as ViewHelperModule
export ViewHelperModule


# Java field initializers run after the base initializer
proc initFieldsViewHelperFactory(this: ViewHelperFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initViewHelperFactory*(this: ViewHelperFactory) =
        initTagHelperFactory(this)
        this.initFieldsViewHelperFactory()
        discard

proc newViewHelperFactory*(): ViewHelperFactory =
    result = jnewNamed(ViewHelperFactory(), "taghelpers.ViewHelperFactory")
    initViewHelperFactory(result)

method getInstance*(this: ViewHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        try:
            return newViewHelper(hashMap, pageContext)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e)
            return nil

when declared(newViewHelperFactoryHook0):
    newViewHelperFactoryHook0 = proc (): TagHelperFactory = newViewHelperFactory()

