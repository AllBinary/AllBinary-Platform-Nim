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
# package taghelpers.transform.info

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import admin/taghelpers/TagHelperFactory as TagHelperFactoryModule
export TagHelperFactoryModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    TransformInfoHelperFactory* = ref object of TagHelperFactory
        logUtil*: LogUtil

proc newTransformInfoHelperFactory*(): TransformInfoHelperFactory
proc initTransformInfoHelperFactory*(this: TransformInfoHelperFactory)
method getInstance*(this: TransformInfoHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import taghelpers/transform/info/TransformInfoHelper as TransformInfoHelperModule
export TransformInfoHelperModule


# Java field initializers run after the base initializer
proc initFieldsTransformInfoHelperFactory(this: TransformInfoHelperFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initTransformInfoHelperFactory*(this: TransformInfoHelperFactory) =
        initTagHelperFactory(this)
        this.initFieldsTransformInfoHelperFactory()
        discard

proc newTransformInfoHelperFactory*(): TransformInfoHelperFactory =
    result = jnewNamed(TransformInfoHelperFactory(), "taghelpers.transform.info.TransformInfoHelperFactory")
    initTransformInfoHelperFactory(result)

method getInstance*(this: TransformInfoHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        try:
            return newTransformInfoHelper(hashMap, pageContext)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e)
            return nil

when declared(newTransformInfoHelperFactoryHook0):
    newTransformInfoHelperFactoryHook0 = proc (): TagHelperFactory = newTransformInfoHelperFactory()

