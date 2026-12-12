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
# package org.allbinary.business.category.store.theme

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/category/CategoryFactoryInterface as CategoryFactoryInterfaceModule
export CategoryFactoryInterfaceModule
import org/allbinary/business/category/CategoryInterface as CategoryInterfaceModule
export CategoryInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    StoreThemeCategoryFactory* = ref object of CategoryFactoryInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        transformInfoInterface*: TransformInfoInterface

proc newStoreThemeCategoryFactory*(transformInfoInterface: TransformInfoInterface): StoreThemeCategoryFactory
proc initStoreThemeCategoryFactory*(this: StoreThemeCategoryFactory, transformInfoInterface: TransformInfoInterface)
method getRootInstance*(this: StoreThemeCategoryFactory): CategoryInterface {.discardable.}
method getRootInstance*(this: StoreThemeCategoryFactory, categoryAbPath: AbPath): CategoryInterface {.discardable.}
method getRootInstanceFromNode*(this: StoreThemeCategoryFactory, node: Node): CategoryInterface {.discardable.}
method getInstance*(this: StoreThemeCategoryFactory, categoryPath: string, level: int32): CategoryInterface {.base, discardable.}
method getInstance*(this: StoreThemeCategoryFactory, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPath: string): CategoryInterface {.discardable.}
method getInstance*(this: StoreThemeCategoryFactory, node: Node, level: int32): CategoryInterface {.base, discardable.}
method getInstance*(this: StoreThemeCategoryFactory, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, node: Node): CategoryInterface {.discardable.}
method getInstance*(this: StoreThemeCategoryFactory, categoryPropertiesHashMap: HashMap, level: int32): CategoryInterface {.base, discardable.}
method getInstance*(this: StoreThemeCategoryFactory, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPropertiesHashMap: HashMap): CategoryInterface {.discardable.}

import org/allbinary/business/category/CategoryUtil as CategoryUtilModule
export CategoryUtilModule
import org/allbinary/business/category/properties/CategoryPropertiesFactory as CategoryPropertiesFactoryModule
export CategoryPropertiesFactoryModule
import org/allbinary/business/category/properties/CategoryPropertiesFactoryInterface as CategoryPropertiesFactoryInterfaceModule
export CategoryPropertiesFactoryInterfaceModule
import org/allbinary/business/category/properties/root/store/theme/RootStoreThemeCategoryPropertiesFactory as RootStoreThemeCategoryPropertiesFactoryModule
export RootStoreThemeCategoryPropertiesFactoryModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/business/category/store/theme/StoreThemeCategory as StoreThemeCategoryModule
export StoreThemeCategoryModule


# Java field initializers run after the base initializer
proc initFieldsStoreThemeCategoryFactory(this: StoreThemeCategoryFactory) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    discard

proc initStoreThemeCategoryFactory*(this: StoreThemeCategoryFactory, transformInfoInterface: TransformInfoInterface) =
        this.initFieldsStoreThemeCategoryFactory()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
            this.logUtil.putF(this.commonStrings.START, this, "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)")
        this.transformInfoInterface = transformInfoInterface

proc newStoreThemeCategoryFactory*(transformInfoInterface: TransformInfoInterface): StoreThemeCategoryFactory =
    result = jnewNamed(StoreThemeCategoryFactory(), "org.allbinary.business.category.store.theme.StoreThemeCategoryFactory")
    initStoreThemeCategoryFactory(result, transformInfoInterface)

method getRootInstance*(this: StoreThemeCategoryFactory): CategoryInterface {.discardable.} =
        try:
            var categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(JObject(newRootStoreThemeCategoryPropertiesFactory(this.transformInfoInterface)))
            return CategoryInterface(JObject(newStoreThemeCategory(this.transformInfoInterface, categoryPropertiesFactoryInterface, 0)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getRootInstance()", e)
            return nil

method getRootInstance*(this: StoreThemeCategoryFactory, categoryAbPath: AbPath): CategoryInterface {.discardable.} =
        try:
            var level: int32 = CategoryUtil.getPathLevel(categoryAbPath)
            var categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(JObject(newRootStoreThemeCategoryPropertiesFactory(this.transformInfoInterface, categoryAbPath)))
            return CategoryInterface(JObject(newStoreThemeCategory(this.transformInfoInterface, categoryPropertiesFactoryInterface, level)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getRootInstance(String)", e)
            return nil

method getRootInstanceFromNode*(this: StoreThemeCategoryFactory, node: Node): CategoryInterface {.discardable.} =
        try:
            var categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(JObject(newRootStoreThemeCategoryPropertiesFactory(this.transformInfoInterface, node)))
            var categoryPath: AbPath = newAbPath(CategoryUtil.getNameFromNode(node), StringUtil.getInstance().EMPTY_STRING)
            var level: int32 = CategoryUtil.getPathLevel(categoryPath)
            return CategoryInterface(JObject(newStoreThemeCategory(this.transformInfoInterface, node, categoryPropertiesFactoryInterface, level)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getRootInstance(node)", e)
            return nil

method getInstance*(this: StoreThemeCategoryFactory, categoryPath: string, level: int32): CategoryInterface {.base, discardable.} =
        try:
            var categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(JObject(newCategoryPropertiesFactory(categoryPath)))
            return CategoryInterface(JObject(newStoreThemeCategory(this.transformInfoInterface, categoryPropertiesFactoryInterface, level)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstance(String, int)", e)
            return nil

method getInstance*(this: StoreThemeCategoryFactory, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPath: string): CategoryInterface {.discardable.} =
        try:
            var categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(JObject(newCategoryPropertiesFactory(categoryPath)))
            return CategoryInterface(JObject(newStoreThemeCategory(this.transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface , String, int)", e)
            return nil

method getInstance*(this: StoreThemeCategoryFactory, node: Node, level: int32): CategoryInterface {.base, discardable.} =
        try:
            var categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(JObject(newCategoryPropertiesFactory(node)))
            return CategoryInterface(JObject(newStoreThemeCategory(this.transformInfoInterface, categoryPropertiesFactoryInterface, level)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstance(Node, int)", e)
            return nil

method getInstance*(this: StoreThemeCategoryFactory, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, node: Node): CategoryInterface {.discardable.} =
        try:
            var categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(JObject(newCategoryPropertiesFactory(node)))
            return CategoryInterface(JObject(newStoreThemeCategory(this.transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface, Node, int)", e)
            return nil

method getInstance*(this: StoreThemeCategoryFactory, categoryPropertiesHashMap: HashMap, level: int32): CategoryInterface {.base, discardable.} =
        try:
            var categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(JObject(newCategoryPropertiesFactory(categoryPropertiesHashMap)))
            return CategoryInterface(JObject(newStoreThemeCategory(this.transformInfoInterface, categoryPropertiesFactoryInterface, level)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstance(HashMap)", e)
            return nil

method getInstance*(this: StoreThemeCategoryFactory, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPropertiesHashMap: HashMap): CategoryInterface {.discardable.} =
        try:
            var categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(JObject(newCategoryPropertiesFactory(categoryPropertiesHashMap)))
            return CategoryInterface(JObject(newStoreThemeCategory(this.transformInfoInterface, rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface, HashMap)", e)
            return nil

