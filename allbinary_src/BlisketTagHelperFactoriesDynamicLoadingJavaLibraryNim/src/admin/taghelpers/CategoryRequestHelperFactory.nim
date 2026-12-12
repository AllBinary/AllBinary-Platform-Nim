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
    CategoryRequestHelperFactory* = ref object of TagHelperFactoryInterface

proc newCategoryRequestHelperFactory*(): CategoryRequestHelperFactory
proc initCategoryRequestHelperFactory*(this: CategoryRequestHelperFactory)
method getInstance*(this: CategoryRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.}

var CategoryRequestHelperFactory_CLASSNAMEValue: string
var CategoryRequestHelperFactory_CLASSNAMESet = false
var CategoryRequestHelperFactory_CLASSNAMEFailed = false
proc CLASSNAME*(t: typedesc[CategoryRequestHelperFactory]): string =
    if not CategoryRequestHelperFactory_CLASSNAMESet:
        CategoryRequestHelperFactory_CLASSNAMESet = true
        try:
            CategoryRequestHelperFactory_CLASSNAMEValue = "admin.taghelpers.CategoryRequestHelper"
        except JException:
            CategoryRequestHelperFactory_CLASSNAMEFailed = true
            raise
    elif CategoryRequestHelperFactory_CLASSNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CategoryRequestHelperFactory")
    CategoryRequestHelperFactory_CLASSNAMEValue

var CategoryRequestHelperFactory_FACTORYNAMEValue: string
var CategoryRequestHelperFactory_FACTORYNAMESet = false
var CategoryRequestHelperFactory_FACTORYNAMEFailed = false
proc FACTORYNAME*(t: typedesc[CategoryRequestHelperFactory]): string =
    if not CategoryRequestHelperFactory_FACTORYNAMESet:
        CategoryRequestHelperFactory_FACTORYNAMESet = true
        try:
            CategoryRequestHelperFactory_FACTORYNAMEValue = "CategoryRequestHelperFactory"
        except JException:
            CategoryRequestHelperFactory_FACTORYNAMEFailed = true
            raise
    elif CategoryRequestHelperFactory_FACTORYNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CategoryRequestHelperFactory")
    CategoryRequestHelperFactory_FACTORYNAMEValue

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import admin/taghelpers/HelperFactory as HelperFactoryModule
export HelperFactoryModule


proc initCategoryRequestHelperFactory*(this: CategoryRequestHelperFactory) =
        discard
        discard

proc newCategoryRequestHelperFactory*(): CategoryRequestHelperFactory =
    result = jnewNamed(CategoryRequestHelperFactory(), "admin.taghelpers.CategoryRequestHelperFactory")
    initCategoryRequestHelperFactory(result)

method getInstance*(this: CategoryRequestHelperFactory, hashMap: HashMap, pageContext: PageContext): JObject {.discardable.} =
        return HelperFactory.getInstance(CategoryRequestHelperFactory.FACTORYNAME, CategoryRequestHelperFactory.CLASSNAME, hashMap, pageContext)

