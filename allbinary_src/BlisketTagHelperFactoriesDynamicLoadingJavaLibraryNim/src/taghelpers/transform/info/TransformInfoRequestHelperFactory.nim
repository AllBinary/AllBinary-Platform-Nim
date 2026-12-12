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
import admin/taghelpers/TagHelperFactoryInterface as TagHelperFactoryInterfaceModule
export TagHelperFactoryInterfaceModule

type
    TransformInfoRequestHelperFactory* = ref object of TagHelperFactoryInterface

proc newTransformInfoRequestHelperFactory*(): TransformInfoRequestHelperFactory
proc initTransformInfoRequestHelperFactory*(this: TransformInfoRequestHelperFactory)
method getInstance*(this: TransformInfoRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var TransformInfoRequestHelperFactory_CLASSNAMEValue: string
var TransformInfoRequestHelperFactory_CLASSNAMESet = false
var TransformInfoRequestHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[TransformInfoRequestHelperFactory]): string =
    if not TransformInfoRequestHelperFactory_CLASSNAMESet:
        TransformInfoRequestHelperFactory_CLASSNAMESet = true
        try:
            TransformInfoRequestHelperFactory_CLASSNAMEValue = "taghelpers.transform.info.TransformInfoRequestHelper"
        except JException:
            TransformInfoRequestHelperFactory_CLASSNAMEFailed = true
            raise
    elif TransformInfoRequestHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformInfoRequestHelperFactory")
    TransformInfoRequestHelperFactory_CLASSNAMEValue

var TransformInfoRequestHelperFactory_FACTORYNAMEValue: string
var TransformInfoRequestHelperFactory_FACTORYNAMESet = false
var TransformInfoRequestHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[TransformInfoRequestHelperFactory]): string =
    if not TransformInfoRequestHelperFactory_FACTORYNAMESet:
        TransformInfoRequestHelperFactory_FACTORYNAMESet = true
        try:
            TransformInfoRequestHelperFactory_FACTORYNAMEValue = "TransformInfoRequestHelperFactory"
        except JException:
            TransformInfoRequestHelperFactory_FACTORYNAMEFailed = true
            raise
    elif TransformInfoRequestHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformInfoRequestHelperFactory")
    TransformInfoRequestHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initTransformInfoRequestHelperFactory*(this: TransformInfoRequestHelperFactory) =
        discard
        discard

proc newTransformInfoRequestHelperFactory*(): TransformInfoRequestHelperFactory =
    result = jnewNamed(TransformInfoRequestHelperFactory(), "taghelpers.transform.info.TransformInfoRequestHelperFactory")
    initTransformInfoRequestHelperFactory(result)

method getInstance*(this: TransformInfoRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(TransformInfoRequestHelperFactory.FACTORYNAME, TransformInfoRequestHelperFactory.CLASSNAME, hashMap, pageContext)

