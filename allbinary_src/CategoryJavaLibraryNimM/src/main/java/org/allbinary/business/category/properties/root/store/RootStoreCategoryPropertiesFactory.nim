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
# package org.allbinary.business.category.properties.root.store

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
    RootStoreCategoryPropertiesFactory* = ref object of CategoryPropertiesFactoryInterface
        logUtil*: LogUtil
        categoryPropertiesInterface*: CategoryPropertiesInterface

proc newRootStoreCategoryPropertiesFactory*(transformInfoInterface: TransformInfoInterface): RootStoreCategoryPropertiesFactory
proc newRootStoreCategoryPropertiesFactory*(transformInfoInterface: TransformInfoInterface, abPath: AbPath): RootStoreCategoryPropertiesFactory
proc newRootStoreCategoryPropertiesFactory*(transformInfoInterface: TransformInfoInterface, node: Node): RootStoreCategoryPropertiesFactory
proc newRootStoreCategoryPropertiesFactory*(transformInfoInterface: TransformInfoInterface, categoryPropertiesHashMap: HashMap): RootStoreCategoryPropertiesFactory
proc initRootStoreCategoryPropertiesFactory*(this: RootStoreCategoryPropertiesFactory, transformInfoInterface: TransformInfoInterface)
proc initRootStoreCategoryPropertiesFactory*(this: RootStoreCategoryPropertiesFactory, transformInfoInterface: TransformInfoInterface, abPath: AbPath)
proc initRootStoreCategoryPropertiesFactory*(this: RootStoreCategoryPropertiesFactory, transformInfoInterface: TransformInfoInterface, node: Node)
proc initRootStoreCategoryPropertiesFactory*(this: RootStoreCategoryPropertiesFactory, transformInfoInterface: TransformInfoInterface, categoryPropertiesHashMap: HashMap)
method getInstance*(this: RootStoreCategoryPropertiesFactory): CategoryPropertiesInterface {.discardable.}

import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/business/category/properties/root/store/RootStoreCategoryProperties as RootStoreCategoryPropertiesModule
export RootStoreCategoryPropertiesModule


# Java field initializers run after the base initializer
proc initFieldsRootStoreCategoryPropertiesFactory(this: RootStoreCategoryPropertiesFactory) =
    this.logUtil = LogUtil.getInstance()
    
    discard

proc initRootStoreCategoryPropertiesFactory*(this: RootStoreCategoryPropertiesFactory, transformInfoInterface: TransformInfoInterface) =
        this.initFieldsRootStoreCategoryPropertiesFactory()
        this.categoryPropertiesInterface = CategoryPropertiesInterface(JObject(newRootStoreCategoryProperties(transformInfoInterface)))

proc newRootStoreCategoryPropertiesFactory*(transformInfoInterface: TransformInfoInterface): RootStoreCategoryPropertiesFactory =
    result = jnewNamed(RootStoreCategoryPropertiesFactory(), "org.allbinary.business.category.properties.root.store.RootStoreCategoryPropertiesFactory")
    initRootStoreCategoryPropertiesFactory(result, transformInfoInterface)

proc initRootStoreCategoryPropertiesFactory*(this: RootStoreCategoryPropertiesFactory, transformInfoInterface: TransformInfoInterface, abPath: AbPath) =
        this.initFieldsRootStoreCategoryPropertiesFactory()
        this.categoryPropertiesInterface = CategoryPropertiesInterface(JObject(newRootStoreCategoryProperties(transformInfoInterface, abPath)))

proc newRootStoreCategoryPropertiesFactory*(transformInfoInterface: TransformInfoInterface, abPath: AbPath): RootStoreCategoryPropertiesFactory =
    result = jnewNamed(RootStoreCategoryPropertiesFactory(), "org.allbinary.business.category.properties.root.store.RootStoreCategoryPropertiesFactory")
    initRootStoreCategoryPropertiesFactory(result, transformInfoInterface, abPath)

proc initRootStoreCategoryPropertiesFactory*(this: RootStoreCategoryPropertiesFactory, transformInfoInterface: TransformInfoInterface, node: Node) =
        this.initFieldsRootStoreCategoryPropertiesFactory()
        this.categoryPropertiesInterface = CategoryPropertiesInterface(JObject(newRootStoreCategoryProperties(transformInfoInterface, node)))

proc newRootStoreCategoryPropertiesFactory*(transformInfoInterface: TransformInfoInterface, node: Node): RootStoreCategoryPropertiesFactory =
    result = jnewNamed(RootStoreCategoryPropertiesFactory(), "org.allbinary.business.category.properties.root.store.RootStoreCategoryPropertiesFactory")
    initRootStoreCategoryPropertiesFactory(result, transformInfoInterface, node)

proc initRootStoreCategoryPropertiesFactory*(this: RootStoreCategoryPropertiesFactory, transformInfoInterface: TransformInfoInterface, categoryPropertiesHashMap: HashMap) =
        this.initFieldsRootStoreCategoryPropertiesFactory()
        this.categoryPropertiesInterface = CategoryPropertiesInterface(JObject(newRootStoreCategoryProperties(transformInfoInterface, categoryPropertiesHashMap)))

proc newRootStoreCategoryPropertiesFactory*(transformInfoInterface: TransformInfoInterface, categoryPropertiesHashMap: HashMap): RootStoreCategoryPropertiesFactory =
    result = jnewNamed(RootStoreCategoryPropertiesFactory(), "org.allbinary.business.category.properties.root.store.RootStoreCategoryPropertiesFactory")
    initRootStoreCategoryPropertiesFactory(result, transformInfoInterface, categoryPropertiesHashMap)

method getInstance*(this: RootStoreCategoryPropertiesFactory): CategoryPropertiesInterface {.discardable.} =
        try:
            return CategoryPropertiesInterface(JObject(this.categoryPropertiesInterface))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return nil

