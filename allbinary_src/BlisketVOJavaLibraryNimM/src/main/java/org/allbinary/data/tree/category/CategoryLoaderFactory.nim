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
# package org.allbinary.data.tree.category

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/category/CategoryFactoryInterface as CategoryFactoryInterfaceModule
export CategoryFactoryInterfaceModule
import org/allbinary/data/tree/category/CategoryLoaderInterface as CategoryLoaderInterfaceModule
export CategoryLoaderInterfaceModule

type
    CategoryLoaderFactory* = ref object of JObject

proc newCategoryLoaderFactory*(): CategoryLoaderFactory
proc initCategoryLoaderFactory*(this: CategoryLoaderFactory)
proc getInstance*(t: typedesc[CategoryLoaderFactory], categoryFactoryInterface: CategoryFactoryInterface): CategoryLoaderInterface {.discardable.}

import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/data/tree/category/CategoryLoader as CategoryLoaderModule
export CategoryLoaderModule


proc initCategoryLoaderFactory*(this: CategoryLoaderFactory) =
        discard
        discard

proc newCategoryLoaderFactory*(): CategoryLoaderFactory =
    result = jnewNamed(CategoryLoaderFactory(), "org.allbinary.data.tree.category.CategoryLoaderFactory")
    initCategoryLoaderFactory(result)

proc getInstance*(t: typedesc[CategoryLoaderFactory], categoryFactoryInterface: CategoryFactoryInterface): CategoryLoaderInterface {.discardable.} =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            return newCategoryLoader(categoryFactoryInterface)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                logUtil.put(commonStrings.EXCEPTION, "CategoryNodeFactory", commonStrings.GET_INSTANCE, e)
            return nil

when defined(jStaticCheck):
    proc jStaticCheckCategoryLoaderFactory() {.used.} =
        discard CategoryLoaderFactory.getInstance(default(CategoryFactoryInterface))


