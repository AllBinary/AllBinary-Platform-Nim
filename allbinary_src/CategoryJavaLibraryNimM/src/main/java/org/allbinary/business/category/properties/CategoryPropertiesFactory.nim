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
# package org.allbinary.business.category.properties

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/category/properties/CategoryPropertiesFactoryInterface as CategoryPropertiesFactoryInterfaceModule
export CategoryPropertiesFactoryInterfaceModule
import org/allbinary/business/category/properties/CategoryPropertiesInterface as CategoryPropertiesInterfaceModule
export CategoryPropertiesInterfaceModule

type
    CategoryPropertiesFactory* = ref object of CategoryPropertiesFactoryInterface
        logUtil*: LogUtil
        categoryPropertiesInterface*: CategoryPropertiesInterface

proc newCategoryPropertiesFactory*(name: string): CategoryPropertiesFactory
proc newCategoryPropertiesFactory*(node: Node): CategoryPropertiesFactory
proc newCategoryPropertiesFactory*(categoryPropertiesHashMap: HashMap): CategoryPropertiesFactory
proc initCategoryPropertiesFactory*(this: CategoryPropertiesFactory, name: string)
proc initCategoryPropertiesFactory*(this: CategoryPropertiesFactory, node: Node)
proc initCategoryPropertiesFactory*(this: CategoryPropertiesFactory, categoryPropertiesHashMap: HashMap)
method getInstance*(this: CategoryPropertiesFactory): CategoryPropertiesInterface {.discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/business/category/properties/CategoryProperties as CategoryPropertiesModule
export CategoryPropertiesModule


# Java field initializers run after the base initializer
proc initFieldsCategoryPropertiesFactory(this: CategoryPropertiesFactory) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initCategoryPropertiesFactory*(this: CategoryPropertiesFactory, name: string) =
        this.initFieldsCategoryPropertiesFactory()
        this.categoryPropertiesInterface = CategoryPropertiesInterface(JObject(newCategoryProperties(name)))

proc newCategoryPropertiesFactory*(name: string): CategoryPropertiesFactory =
    result = jnewNamed(CategoryPropertiesFactory(), "org.allbinary.business.category.properties.CategoryPropertiesFactory")
    initCategoryPropertiesFactory(result, name)

proc initCategoryPropertiesFactory*(this: CategoryPropertiesFactory, node: Node) =
        this.initFieldsCategoryPropertiesFactory()
        this.categoryPropertiesInterface = CategoryPropertiesInterface(JObject(newCategoryProperties(node)))

proc newCategoryPropertiesFactory*(node: Node): CategoryPropertiesFactory =
    result = jnewNamed(CategoryPropertiesFactory(), "org.allbinary.business.category.properties.CategoryPropertiesFactory")
    initCategoryPropertiesFactory(result, node)

proc initCategoryPropertiesFactory*(this: CategoryPropertiesFactory, categoryPropertiesHashMap: HashMap) =
        this.initFieldsCategoryPropertiesFactory()
        this.categoryPropertiesInterface = CategoryPropertiesInterface(JObject(newCategoryProperties(categoryPropertiesHashMap)))

proc newCategoryPropertiesFactory*(categoryPropertiesHashMap: HashMap): CategoryPropertiesFactory =
    result = jnewNamed(CategoryPropertiesFactory(), "org.allbinary.business.category.properties.CategoryPropertiesFactory")
    initCategoryPropertiesFactory(result, categoryPropertiesHashMap)

method getInstance*(this: CategoryPropertiesFactory): CategoryPropertiesInterface {.discardable.} =
        try:
            return CategoryPropertiesInterface(JObject(this.categoryPropertiesInterface))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return nil

