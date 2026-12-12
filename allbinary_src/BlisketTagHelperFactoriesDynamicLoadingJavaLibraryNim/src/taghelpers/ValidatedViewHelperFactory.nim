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
import admin/taghelpers/TagHelperFactoryInterface as TagHelperFactoryInterfaceModule
export TagHelperFactoryInterfaceModule

type
    ValidatedViewHelperFactory* = ref object of TagHelperFactoryInterface

proc newValidatedViewHelperFactory*(): ValidatedViewHelperFactory
proc initValidatedViewHelperFactory*(this: ValidatedViewHelperFactory)
method getInstance*(this: ValidatedViewHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var ValidatedViewHelperFactory_CLASSNAMEValue: string
var ValidatedViewHelperFactory_CLASSNAMESet = false
var ValidatedViewHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[ValidatedViewHelperFactory]): string =
    if not ValidatedViewHelperFactory_CLASSNAMESet:
        ValidatedViewHelperFactory_CLASSNAMESet = true
        try:
            ValidatedViewHelperFactory_CLASSNAMEValue = "taghelpers.ValidationViewHelper"
        except JException:
            ValidatedViewHelperFactory_CLASSNAMEFailed = true
            raise
    elif ValidatedViewHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ValidatedViewHelperFactory")
    ValidatedViewHelperFactory_CLASSNAMEValue

var ValidatedViewHelperFactory_FACTORYNAMEValue: string
var ValidatedViewHelperFactory_FACTORYNAMESet = false
var ValidatedViewHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[ValidatedViewHelperFactory]): string =
    if not ValidatedViewHelperFactory_FACTORYNAMESet:
        ValidatedViewHelperFactory_FACTORYNAMESet = true
        try:
            ValidatedViewHelperFactory_FACTORYNAMEValue = "taghelpers.ValidationViewHelperFactory"
        except JException:
            ValidatedViewHelperFactory_FACTORYNAMEFailed = true
            raise
    elif ValidatedViewHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ValidatedViewHelperFactory")
    ValidatedViewHelperFactory_FACTORYNAMEValue

import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule


proc initValidatedViewHelperFactory*(this: ValidatedViewHelperFactory) =
        discard
        discard

proc newValidatedViewHelperFactory*(): ValidatedViewHelperFactory =
    result = jnewNamed(ValidatedViewHelperFactory(), "taghelpers.ValidatedViewHelperFactory")
    initValidatedViewHelperFactory(result)

method getInstance*(this: ValidatedViewHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(ValidatedViewHelperFactory.FACTORYNAME, ValidatedViewHelperFactory.CLASSNAME, hashMap, pageContext)

