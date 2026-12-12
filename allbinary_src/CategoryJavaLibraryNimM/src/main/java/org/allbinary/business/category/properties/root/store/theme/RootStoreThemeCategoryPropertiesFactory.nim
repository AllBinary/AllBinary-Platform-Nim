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
# package org.allbinary.business.category.properties.root.store.theme

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/category/properties/CategoryPropertiesFactoryInterface as CategoryPropertiesFactoryInterfaceModule
export CategoryPropertiesFactoryInterfaceModule
import org/allbinary/business/category/properties/CategoryPropertiesInterface as CategoryPropertiesInterfaceModule
export CategoryPropertiesInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    RootStoreThemeCategoryPropertiesFactory* = ref object of CategoryPropertiesFactoryInterface
        logUtil*: LogUtil
        categoryPropertiesInterface*: CategoryPropertiesInterface

proc newRootStoreThemeCategoryPropertiesFactory*(transformInfoInterface: TransformInfoInterface): RootStoreThemeCategoryPropertiesFactory
proc newRootStoreThemeCategoryPropertiesFactory*(transformInfoInterface: TransformInfoInterface, abPath: AbPath): RootStoreThemeCategoryPropertiesFactory
proc newRootStoreThemeCategoryPropertiesFactory*(transformInfoInterface: TransformInfoInterface, node: Node): RootStoreThemeCategoryPropertiesFactory
proc newRootStoreThemeCategoryPropertiesFactory*(transformInfoInterface: TransformInfoInterface, categoryPropertiesHashMap: HashMap): RootStoreThemeCategoryPropertiesFactory
proc initRootStoreThemeCategoryPropertiesFactory*(this: RootStoreThemeCategoryPropertiesFactory, transformInfoInterface: TransformInfoInterface)
proc initRootStoreThemeCategoryPropertiesFactory*(this: RootStoreThemeCategoryPropertiesFactory, transformInfoInterface: TransformInfoInterface, abPath: AbPath)
proc initRootStoreThemeCategoryPropertiesFactory*(this: RootStoreThemeCategoryPropertiesFactory, transformInfoInterface: TransformInfoInterface, node: Node)
proc initRootStoreThemeCategoryPropertiesFactory*(this: RootStoreThemeCategoryPropertiesFactory, transformInfoInterface: TransformInfoInterface, categoryPropertiesHashMap: HashMap)
method getInstance*(this: RootStoreThemeCategoryPropertiesFactory): CategoryPropertiesInterface {.discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/business/category/properties/root/store/theme/RootStoreThemeCategoryProperties as RootStoreThemeCategoryPropertiesModule
export RootStoreThemeCategoryPropertiesModule


# Java field initializers run after the base initializer
proc initFieldsRootStoreThemeCategoryPropertiesFactory(this: RootStoreThemeCategoryPropertiesFactory) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initRootStoreThemeCategoryPropertiesFactory*(this: RootStoreThemeCategoryPropertiesFactory, transformInfoInterface: TransformInfoInterface) =
        this.initFieldsRootStoreThemeCategoryPropertiesFactory()
        this.categoryPropertiesInterface = CategoryPropertiesInterface(JObject(newRootStoreThemeCategoryProperties(transformInfoInterface)))

proc newRootStoreThemeCategoryPropertiesFactory*(transformInfoInterface: TransformInfoInterface): RootStoreThemeCategoryPropertiesFactory =
    result = jnewNamed(RootStoreThemeCategoryPropertiesFactory(), "org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryPropertiesFactory")
    initRootStoreThemeCategoryPropertiesFactory(result, transformInfoInterface)

proc initRootStoreThemeCategoryPropertiesFactory*(this: RootStoreThemeCategoryPropertiesFactory, transformInfoInterface: TransformInfoInterface, abPath: AbPath) =
        this.initFieldsRootStoreThemeCategoryPropertiesFactory()
        this.categoryPropertiesInterface = CategoryPropertiesInterface(JObject(newRootStoreThemeCategoryProperties(transformInfoInterface, abPath)))

proc newRootStoreThemeCategoryPropertiesFactory*(transformInfoInterface: TransformInfoInterface, abPath: AbPath): RootStoreThemeCategoryPropertiesFactory =
    result = jnewNamed(RootStoreThemeCategoryPropertiesFactory(), "org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryPropertiesFactory")
    initRootStoreThemeCategoryPropertiesFactory(result, transformInfoInterface, abPath)

proc initRootStoreThemeCategoryPropertiesFactory*(this: RootStoreThemeCategoryPropertiesFactory, transformInfoInterface: TransformInfoInterface, node: Node) =
        this.initFieldsRootStoreThemeCategoryPropertiesFactory()
        this.categoryPropertiesInterface = CategoryPropertiesInterface(JObject(newRootStoreThemeCategoryProperties(transformInfoInterface, node)))

proc newRootStoreThemeCategoryPropertiesFactory*(transformInfoInterface: TransformInfoInterface, node: Node): RootStoreThemeCategoryPropertiesFactory =
    result = jnewNamed(RootStoreThemeCategoryPropertiesFactory(), "org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryPropertiesFactory")
    initRootStoreThemeCategoryPropertiesFactory(result, transformInfoInterface, node)

proc initRootStoreThemeCategoryPropertiesFactory*(this: RootStoreThemeCategoryPropertiesFactory, transformInfoInterface: TransformInfoInterface, categoryPropertiesHashMap: HashMap) =
        this.initFieldsRootStoreThemeCategoryPropertiesFactory()
        this.categoryPropertiesInterface = CategoryPropertiesInterface(JObject(newRootStoreThemeCategoryProperties(transformInfoInterface, categoryPropertiesHashMap)))

proc newRootStoreThemeCategoryPropertiesFactory*(transformInfoInterface: TransformInfoInterface, categoryPropertiesHashMap: HashMap): RootStoreThemeCategoryPropertiesFactory =
    result = jnewNamed(RootStoreThemeCategoryPropertiesFactory(), "org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryPropertiesFactory")
    initRootStoreThemeCategoryPropertiesFactory(result, transformInfoInterface, categoryPropertiesHashMap)

method getInstance*(this: RootStoreThemeCategoryPropertiesFactory): CategoryPropertiesInterface {.discardable.} =
        try:
            return CategoryPropertiesInterface(JObject(this.categoryPropertiesInterface))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return nil

