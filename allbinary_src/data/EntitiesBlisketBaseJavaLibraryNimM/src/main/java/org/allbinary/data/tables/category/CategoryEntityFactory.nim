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
# package org.allbinary.data.tables.category

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/data/tables/category/CategoryEntity as CategoryEntityModule
export CategoryEntityModule

type
    CategoryEntityFactory* = ref object of JObject
        logUtil*: LogUtil

proc newCategoryEntityFactory*(): CategoryEntityFactory
proc initCategoryEntityFactory*(this: CategoryEntityFactory)
proc getInstance*(t: typedesc[CategoryEntityFactory]): CategoryEntityFactory {.discardable.}
method getCategoryEntityInstance*(this: CategoryEntityFactory): CategoryEntity {.base, discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var CategoryEntityFactory_instanceValue: CategoryEntityFactory
var CategoryEntityFactory_instanceSet = false
var CategoryEntityFactory_instanceFailed = false
proc instance*(t: typedesc[CategoryEntityFactory]): CategoryEntityFactory =
    if not CategoryEntityFactory_instanceSet:
        CategoryEntityFactory_instanceSet = true
        try:
            CategoryEntityFactory_instanceValue = newCategoryEntityFactory()
        except JException:
            CategoryEntityFactory_instanceFailed = true
            raise
    elif CategoryEntityFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class CategoryEntityFactory")
    CategoryEntityFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsCategoryEntityFactory(this: CategoryEntityFactory) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[CategoryEntityFactory]): CategoryEntityFactory {.discardable.} =
        return CategoryEntityFactory.instance

proc initCategoryEntityFactory*(this: CategoryEntityFactory) =
        this.initFieldsCategoryEntityFactory()
        discard

proc newCategoryEntityFactory*(): CategoryEntityFactory =
    result = jnewNamed(CategoryEntityFactory(), "org.allbinary.data.tables.category.CategoryEntityFactory")
    initCategoryEntityFactory(result)

method getCategoryEntityInstance*(this: CategoryEntityFactory): CategoryEntity {.base, discardable.} =
        try:
            return newCategoryEntity()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, "getCategoryEntityInstance()", e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckCategoryEntityFactory() {.used.} =
        discard CategoryEntityFactory.getInstance()
        discard CategoryEntityFactory.instance


when defined(jClinits):
    proc jclinitCategoryEntityFactory*() =
        discard CategoryEntityFactory.instance


