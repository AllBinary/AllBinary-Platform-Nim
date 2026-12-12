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
# package org.allbinary.business.category.store

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/category/CategoryAbstractFactory as CategoryAbstractFactoryModule
export CategoryAbstractFactoryModule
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
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    StoreCategoryFactory* = ref object of CategoryAbstractFactory
        logUtilOfStoreCategoryFactory*: LogUtil
        transformInfoInterface*: TransformInfoInterface

converter jAsCategoryFactoryInterface*(value: StoreCategoryFactory): CategoryFactoryInterface = cast[CategoryFactoryInterface](value)
proc newStoreCategoryFactory*(transformInfoInterface: TransformInfoInterface): StoreCategoryFactory
proc initStoreCategoryFactory*(this: StoreCategoryFactory, transformInfoInterface: TransformInfoInterface)
method getRootInstance*(this: StoreCategoryFactory): CategoryInterface {.discardable.}
method getRootInstance*(this: StoreCategoryFactory, categoryPath: AbPath): CategoryInterface {.discardable.}
method getRootInstanceFromNode*(this: StoreCategoryFactory, node: Node): CategoryInterface {.discardable.}

import org/allbinary/business/category/Category as CategoryModule
export CategoryModule
import org/allbinary/business/category/CategoryUtil as CategoryUtilModule
export CategoryUtilModule
import org/allbinary/business/category/properties/CategoryPropertiesFactoryInterface as CategoryPropertiesFactoryInterfaceModule
export CategoryPropertiesFactoryInterfaceModule
import org/allbinary/business/category/properties/root/store/RootStoreCategoryPropertiesFactory as RootStoreCategoryPropertiesFactoryModule
export RootStoreCategoryPropertiesFactoryModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsStoreCategoryFactory(this: StoreCategoryFactory) =
    this.logUtilOfStoreCategoryFactory = LogUtil.getInstance()
    
    discard

proc initStoreCategoryFactory*(this: StoreCategoryFactory, transformInfoInterface: TransformInfoInterface) =
        initCategoryAbstractFactory(this)
        this.initFieldsStoreCategoryFactory()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
            this.logUtilOfStoreCategoryFactory.putF(this.commonStrings.START, this, "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)")
        this.transformInfoInterface = transformInfoInterface

proc newStoreCategoryFactory*(transformInfoInterface: TransformInfoInterface): StoreCategoryFactory =
    result = jnewNamed(StoreCategoryFactory(), "org.allbinary.business.category.store.StoreCategoryFactory")
    initStoreCategoryFactory(result, transformInfoInterface)

method getRootInstance*(this: StoreCategoryFactory): CategoryInterface {.discardable.} =
        try:
            var categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(JObject(newRootStoreCategoryPropertiesFactory(this.transformInfoInterface)))
            return CategoryInterface(JObject(newCategory(categoryPropertiesFactoryInterface)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtilOfStoreCategoryFactory.put(this.commonStrings.EXCEPTION, this, "getInstance(String, int)", e)
            return nil

method getRootInstance*(this: StoreCategoryFactory, categoryPath: AbPath): CategoryInterface {.discardable.} =
        try:
            var level: int32 = CategoryUtil.getPathLevel(categoryPath)
            var categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(JObject(newRootStoreCategoryPropertiesFactory(this.transformInfoInterface, categoryPath)))
            return CategoryInterface(JObject(newCategory(categoryPropertiesFactoryInterface, level)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtilOfStoreCategoryFactory.put(this.commonStrings.EXCEPTION, this, "getInstance(String, int)", e)
            return nil

method getRootInstanceFromNode*(this: StoreCategoryFactory, node: Node): CategoryInterface {.discardable.} =
        try:
            var categoryPropertiesFactoryInterface: CategoryPropertiesFactoryInterface = CategoryPropertiesFactoryInterface(JObject(newRootStoreCategoryPropertiesFactory(this.transformInfoInterface, node)))
            var categoryPath: AbPath = newAbPath(CategoryUtil.getNameFromNode(node), StringUtil.getInstance().EMPTY_STRING)
            var level: int32 = CategoryUtil.getPathLevel(categoryPath)
            return CategoryInterface(JObject(newCategory(categoryPropertiesFactoryInterface, level)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtilOfStoreCategoryFactory.put(this.commonStrings.EXCEPTION, this, "getInstance(String, int)", e)
            return nil

when declared(newStoreCategoryFactoryHook1):
    newStoreCategoryFactoryHook1 = proc (transformInfoInterface: TransformInfoInterface): CategoryAbstractFactory = newStoreCategoryFactory(transformInfoInterface)

