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
import admin/taghelpers/TagHelperFactoryInterface as TagHelperFactoryInterfaceModule
export TagHelperFactoryInterfaceModule

type
    CategoryHelperFactory* = ref object of TagHelperFactoryInterface

proc newCategoryHelperFactory*(): CategoryHelperFactory
proc initCategoryHelperFactory*(this: CategoryHelperFactory)
method getInstance*(this: CategoryHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var CategoryHelperFactory_CLASSNAMEValue: string
var CategoryHelperFactory_CLASSNAMESet = false
proc CLASSNAME*(t: typedesc[CategoryHelperFactory]): string =
    if not CategoryHelperFactory_CLASSNAMESet:
        CategoryHelperFactory_CLASSNAMESet = true
        CategoryHelperFactory_CLASSNAMEValue = "admin.taghelpers.CategoryHelper"
    CategoryHelperFactory_CLASSNAMEValue

var CategoryHelperFactory_FACTORYNAMEValue: string
var CategoryHelperFactory_FACTORYNAMESet = false
proc FACTORYNAME*(t: typedesc[CategoryHelperFactory]): string =
    if not CategoryHelperFactory_FACTORYNAMESet:
        CategoryHelperFactory_FACTORYNAMESet = true
        CategoryHelperFactory_FACTORYNAMEValue = "CategoryHelperFactory"
    CategoryHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initCategoryHelperFactory*(this: CategoryHelperFactory) =
        discard
        discard

proc newCategoryHelperFactory*(): CategoryHelperFactory =
    result = CategoryHelperFactory()
    initCategoryHelperFactory(result)

method getInstance*(this: CategoryHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(CategoryHelperFactory.FACTORYNAME, CategoryHelperFactory.CLASSNAME, hashMap, pageContext)

