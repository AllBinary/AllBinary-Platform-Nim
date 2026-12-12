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
# package org.allbinary.business.category

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/category/CategoryFactoryInterface as CategoryFactoryInterfaceModule
export CategoryFactoryInterfaceModule
import org/allbinary/business/category/CategoryInterface as CategoryInterfaceModule
export CategoryInterfaceModule

type
    CategoryAbstractFactory* = ref object of CategoryFactoryInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings

proc newCategoryAbstractFactory*(): CategoryAbstractFactory
proc initCategoryAbstractFactory*(this: CategoryAbstractFactory)
method getRootInstance*(this: CategoryAbstractFactory): CategoryInterface {.discardable.}
method getRootInstance*(this: CategoryAbstractFactory, categoryAbPath: AbPath): CategoryInterface {.discardable.}
method getRootInstanceFromNode*(this: CategoryAbstractFactory, node: Node): CategoryInterface {.discardable.}
method getInstance*(this: CategoryAbstractFactory, categoryName: string): CategoryInterface {.base, discardable.}
method getInstance*(this: CategoryAbstractFactory, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryName: string): CategoryInterface {.discardable.}
method getInstance*(this: CategoryAbstractFactory, node: Node): CategoryInterface {.base, discardable.}
method getInstance*(this: CategoryAbstractFactory, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, node: Node): CategoryInterface {.discardable.}
method getInstance*(this: CategoryAbstractFactory, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPropertiesHashMap: HashMap): CategoryInterface {.discardable.}

import org/allbinary/business/category/properties/CategoryPropertiesFactory as CategoryPropertiesFactoryModule
export CategoryPropertiesFactoryModule
import org/allbinary/business/category/properties/CategoryPropertiesFactoryInterface as CategoryPropertiesFactoryInterfaceModule
export CategoryPropertiesFactoryInterfaceModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/business/category/Category as CategoryModule
export CategoryModule


# Java field initializers run after the base initializer
proc initFieldsCategoryAbstractFactory(this: CategoryAbstractFactory) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    discard

proc initCategoryAbstractFactory*(this: CategoryAbstractFactory) =
        this.initFieldsCategoryAbstractFactory()
        discard

proc newCategoryAbstractFactory*(): CategoryAbstractFactory =
    result = jnewNamed(CategoryAbstractFactory(), "org.allbinary.business.category.CategoryAbstractFactory")
    initCategoryAbstractFactory(result)

method getRootInstance*(this: CategoryAbstractFactory): CategoryInterface {.discardable.} =
        raise newJException("RuntimeException", "")

method getRootInstance*(this: CategoryAbstractFactory, categoryAbPath: AbPath): CategoryInterface {.discardable.} =
        raise newJException("RuntimeException", "")

method getRootInstanceFromNode*(this: CategoryAbstractFactory, node: Node): CategoryInterface {.discardable.} =
        raise newJException("RuntimeException", "")

method getInstance*(this: CategoryAbstractFactory, categoryName: string): CategoryInterface {.base, discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
                this.logUtil.putF(this.commonStrings.START, this, "getInstance(String)")
            var categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(JObject(newCategoryPropertiesFactory(categoryName)))
            return CategoryInterface(JObject(newCategory(categoryPropertiesFactoryInterface)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstance(String, int)", e)
            return nil

method getInstance*(this: CategoryAbstractFactory, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryName: string): CategoryInterface {.discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
                this.logUtil.putF(this.commonStrings.START, this, "getInstance(CategoryInterface, CategoryInterface, String)")
            var categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(JObject(newCategoryPropertiesFactory(categoryName)))
            return CategoryInterface(JObject(newCategory(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface , String, int)", e)
            return nil

method getInstance*(this: CategoryAbstractFactory, node: Node): CategoryInterface {.base, discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
                this.logUtil.putF(this.commonStrings.START, this, "getInstance(Node)")
            var categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(JObject(newCategoryPropertiesFactory(node)))
            return CategoryInterface(JObject(newCategory(categoryPropertiesFactoryInterface)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstance(Node, int)", e)
            return nil

method getInstance*(this: CategoryAbstractFactory, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, node: Node): CategoryInterface {.discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
                this.logUtil.putF(this.commonStrings.START, this, "getInstance(CategoryInterface, CategoryInterface, Node)")
            var categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(JObject(newCategoryPropertiesFactory(node)))
            return CategoryInterface(JObject(newCategory(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface, Node, int)", e)
            return nil

method getInstance*(this: CategoryAbstractFactory, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPropertiesHashMap: HashMap): CategoryInterface {.discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
                this.logUtil.putF(this.commonStrings.START, this, "getInstance(CategoryInterface, CategoryInterface, HashMap)")
            var categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(JObject(newCategoryPropertiesFactory(categoryPropertiesHashMap)))
            return CategoryInterface(JObject(newCategory(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface, HashMap)", e)
            return nil

