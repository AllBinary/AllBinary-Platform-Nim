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
    TransformInfoHelperFactory* = ref object of TagHelperFactoryInterface

proc newTransformInfoHelperFactory*(): TransformInfoHelperFactory
proc initTransformInfoHelperFactory*(this: TransformInfoHelperFactory)
method getInstance*(this: TransformInfoHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var TransformInfoHelperFactory_CLASSNAMEValue: string
var TransformInfoHelperFactory_CLASSNAMESet = false
var TransformInfoHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[TransformInfoHelperFactory]): string =
    if not TransformInfoHelperFactory_CLASSNAMESet:
        TransformInfoHelperFactory_CLASSNAMESet = true
        try:
            TransformInfoHelperFactory_CLASSNAMEValue = "taghelpers.transform.info.TransformInfoHelper"
        except JException:
            TransformInfoHelperFactory_CLASSNAMEFailed = true
            raise
    elif TransformInfoHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformInfoHelperFactory")
    TransformInfoHelperFactory_CLASSNAMEValue

var TransformInfoHelperFactory_FACTORYNAMEValue: string
var TransformInfoHelperFactory_FACTORYNAMESet = false
var TransformInfoHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[TransformInfoHelperFactory]): string =
    if not TransformInfoHelperFactory_FACTORYNAMESet:
        TransformInfoHelperFactory_FACTORYNAMESet = true
        try:
            TransformInfoHelperFactory_FACTORYNAMEValue = "TransformInfoHelperFactory"
        except JException:
            TransformInfoHelperFactory_FACTORYNAMEFailed = true
            raise
    elif TransformInfoHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class TransformInfoHelperFactory")
    TransformInfoHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initTransformInfoHelperFactory*(this: TransformInfoHelperFactory) =
        discard
        discard

proc newTransformInfoHelperFactory*(): TransformInfoHelperFactory =
    result = jnewNamed(TransformInfoHelperFactory(), "taghelpers.transform.info.TransformInfoHelperFactory")
    initTransformInfoHelperFactory(result)

method getInstance*(this: TransformInfoHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(TransformInfoHelperFactory.FACTORYNAME, TransformInfoHelperFactory.CLASSNAME, hashMap, pageContext)

