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
proc CLASSNAME*(t: typedesc[ValidatedViewHelperFactory]): string =
    if not ValidatedViewHelperFactory_CLASSNAMESet:
        ValidatedViewHelperFactory_CLASSNAMESet = true
        ValidatedViewHelperFactory_CLASSNAMEValue = "taghelpers.ValidationViewHelper"
    ValidatedViewHelperFactory_CLASSNAMEValue

var ValidatedViewHelperFactory_FACTORYNAMEValue: string
var ValidatedViewHelperFactory_FACTORYNAMESet = false
proc FACTORYNAME*(t: typedesc[ValidatedViewHelperFactory]): string =
    if not ValidatedViewHelperFactory_FACTORYNAMESet:
        ValidatedViewHelperFactory_FACTORYNAMESet = true
        ValidatedViewHelperFactory_FACTORYNAMEValue = "taghelpers.ValidationViewHelperFactory"
    ValidatedViewHelperFactory_FACTORYNAMEValue

import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule


proc initValidatedViewHelperFactory*(this: ValidatedViewHelperFactory) =
        discard
        discard

proc newValidatedViewHelperFactory*(): ValidatedViewHelperFactory =
    result = ValidatedViewHelperFactory()
    initValidatedViewHelperFactory(result)

method getInstance*(this: ValidatedViewHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(ValidatedViewHelperFactory.FACTORYNAME, ValidatedViewHelperFactory.CLASSNAME, hashMap, pageContext)

