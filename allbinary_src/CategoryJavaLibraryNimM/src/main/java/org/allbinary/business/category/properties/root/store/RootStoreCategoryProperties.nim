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
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/category/hierarchy/CategoryHierarchyInterface as CategoryHierarchyInterfaceModule
export CategoryHierarchyInterfaceModule
import org/allbinary/business/category/properties/CategoryPropertiesInterface as CategoryPropertiesInterfaceModule
export CategoryPropertiesInterfaceModule
import org/allbinary/business/category/properties/root/RootCategoryPropertiesInterface as RootCategoryPropertiesInterfaceModule
export RootCategoryPropertiesInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/visual/transform/info/TransformInfoInterface as TransformInfoInterfaceModule
export TransformInfoInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule

type
    RootStoreCategoryProperties* = ref object of RootCategoryPropertiesInterface
        logUtil*: LogUtil
        pathData*: AbPathData
        fileAbPath*: AbPath
        abPath*: AbPath
        category*: string
        isRealRoot*: bool
        webAppAbPath*: AbPath
        transformInfoInterface*: TransformInfoInterface

converter jAsCategoryPropertiesInterface*(value: RootStoreCategoryProperties): CategoryPropertiesInterface = cast[CategoryPropertiesInterface](value)
converter jAsTableMappingInterface*(value: RootStoreCategoryProperties): TableMappingInterface = cast[TableMappingInterface](value)
converter jAsValidationInterface*(value: RootStoreCategoryProperties): ValidationInterface = cast[ValidationInterface](value)
proc newRootStoreCategoryProperties*(transformInfoInterface: TransformInfoInterface): RootStoreCategoryProperties
proc newRootStoreCategoryProperties*(transformInfoInterface: TransformInfoInterface, categoryAbPath: AbPath): RootStoreCategoryProperties
proc newRootStoreCategoryProperties*(transformInfoInterface: TransformInfoInterface, node: Node): RootStoreCategoryProperties
proc newRootStoreCategoryProperties*(transformInfoInterface: TransformInfoInterface, categoryPropertiesHashMap: HashMap): RootStoreCategoryProperties
proc initRootStoreCategoryProperties*(this: RootStoreCategoryProperties, transformInfoInterface: TransformInfoInterface)
proc initRootStoreCategoryProperties*(this: RootStoreCategoryProperties, transformInfoInterface: TransformInfoInterface, categoryAbPath: AbPath)
proc initRootStoreCategoryProperties*(this: RootStoreCategoryProperties, transformInfoInterface: TransformInfoInterface, node: Node)
proc initRootStoreCategoryProperties*(this: RootStoreCategoryProperties, transformInfoInterface: TransformInfoInterface, categoryPropertiesHashMap: HashMap)
method initPath*(this: RootStoreCategoryProperties) {.base.}
method isRealRoot*(this: RootStoreCategoryProperties): bool {.base, discardable.}
method isRoot*(this: RootStoreCategoryProperties): bool {.base, discardable.}
method getKey*(this: RootStoreCategoryProperties): JObject {.base, discardable.}
method setPath*(this: RootStoreCategoryProperties, path: AbPath) {.base.}
method setRootFilePath*(this: RootStoreCategoryProperties, value: AbPath)
method getRootFilePath*(this: RootStoreCategoryProperties): AbPath {.discardable.}
method getValue*(this: RootStoreCategoryProperties): string {.base, discardable.}
method getWebAppPath*(this: RootStoreCategoryProperties): AbPath {.base, discardable.}
method getPath*(this: RootStoreCategoryProperties, categoryHierarchyInterface: CategoryHierarchyInterface): AbPath {.base, discardable.}
method getFileName*(this: RootStoreCategoryProperties): string {.base, discardable.}
method setValue*(this: RootStoreCategoryProperties, value: string) {.base.}
method isValid*(this: RootStoreCategoryProperties): bool {.base, discardable.}
method toHashMap*(this: RootStoreCategoryProperties): HashMap {.base, discardable.}
method toVector*(this: RootStoreCategoryProperties): BasicArrayList {.base, discardable.}
method toValidationInfoDoc*(this: RootStoreCategoryProperties): Document {.base, discardable.}
method toValidationInfoNode*(this: RootStoreCategoryProperties, document: Document): Node {.base, discardable.}
method validationInfo*(this: RootStoreCategoryProperties): string {.base, discardable.}
method log*(this: RootStoreCategoryProperties) {.base.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/category/CategoryData as CategoryDataModule
export CategoryDataModule
import org/allbinary/business/category/CategoryUtil as CategoryUtilModule
export CategoryUtilModule
import org/allbinary/business/context/modules/storefront/StoreFrontFactory as StoreFrontFactoryModule
export StoreFrontFactoryModule
import org/allbinary/business/context/modules/storefront/StoreFrontInterface as StoreFrontInterfaceModule
export StoreFrontInterfaceModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/visual/transform/info/TransformInfoHttpInterface as TransformInfoHttpInterfaceModule
export TransformInfoHttpInterfaceModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsRootStoreCategoryProperties(this: RootStoreCategoryProperties) =
    this.logUtil = LogUtil.getInstance()
    this.pathData = AbPathData.getInstance()
    
    
    
    
    
    
    discard

proc initRootStoreCategoryProperties*(this: RootStoreCategoryProperties, transformInfoInterface: TransformInfoInterface) =
        this.initFieldsRootStoreCategoryProperties()
        this.transformInfoInterface = transformInfoInterface
        this.abPath = AbPath.createAbPath()
        this.category = CategoryData.getInstance().ROOTCATEGORY
        this.isRealRoot = true
        this.initPath()
        this.log()

proc newRootStoreCategoryProperties*(transformInfoInterface: TransformInfoInterface): RootStoreCategoryProperties =
    result = jnewNamed(RootStoreCategoryProperties(), "org.allbinary.business.category.properties.root.store.RootStoreCategoryProperties")
    initRootStoreCategoryProperties(result, transformInfoInterface)

proc initRootStoreCategoryProperties*(this: RootStoreCategoryProperties, transformInfoInterface: TransformInfoInterface, categoryAbPath: AbPath) =
        this.initFieldsRootStoreCategoryProperties()
        this.transformInfoInterface = transformInfoInterface
        this.abPath = categoryAbPath
        this.category = this.pathData.getNameFromPath(categoryAbPath.toString())
        if StringValidationUtil.getInstance().isEmpty(this.category):
            this.isRealRoot = true
            this.category = CategoryData.getInstance().ROOTCATEGORY
        this.initPath()
        this.log()

proc newRootStoreCategoryProperties*(transformInfoInterface: TransformInfoInterface, categoryAbPath: AbPath): RootStoreCategoryProperties =
    result = jnewNamed(RootStoreCategoryProperties(), "org.allbinary.business.category.properties.root.store.RootStoreCategoryProperties")
    initRootStoreCategoryProperties(result, transformInfoInterface, categoryAbPath)

proc initRootStoreCategoryProperties*(this: RootStoreCategoryProperties, transformInfoInterface: TransformInfoInterface, node: Node) =
        this.initFieldsRootStoreCategoryProperties()
        this.transformInfoInterface = transformInfoInterface
        let categoryPath: string = CategoryUtil.getNameFromNode(node)
        this.abPath = newAbPath(categoryPath, StringUtil.getInstance().EMPTY_STRING)
        this.category = this.pathData.getNameFromPath(categoryPath)
        if StringValidationUtil.getInstance().isEmpty(this.category):
            this.isRealRoot = true
            this.category = CategoryData.getInstance().ROOTCATEGORY
        this.initPath()
        this.log()

proc newRootStoreCategoryProperties*(transformInfoInterface: TransformInfoInterface, node: Node): RootStoreCategoryProperties =
    result = jnewNamed(RootStoreCategoryProperties(), "org.allbinary.business.category.properties.root.store.RootStoreCategoryProperties")
    initRootStoreCategoryProperties(result, transformInfoInterface, node)

proc initRootStoreCategoryProperties*(this: RootStoreCategoryProperties, transformInfoInterface: TransformInfoInterface, categoryPropertiesHashMap: HashMap) =
        this.initFieldsRootStoreCategoryProperties()
        this.transformInfoInterface = transformInfoInterface
        let categoryPath: string = jNewString(jCastString(categoryPropertiesHashMap.get(CategoryData.getInstance().NAME)))
        this.abPath = newAbPath(categoryPath, StringUtil.getInstance().EMPTY_STRING)
        this.category = this.pathData.getNameFromPath(categoryPath)
        if StringValidationUtil.getInstance().isEmpty(this.category):
            this.isRealRoot = true
            this.category = CategoryData.getInstance().ROOTCATEGORY
        this.initPath()
        this.log()

proc newRootStoreCategoryProperties*(transformInfoInterface: TransformInfoInterface, categoryPropertiesHashMap: HashMap): RootStoreCategoryProperties =
    result = jnewNamed(RootStoreCategoryProperties(), "org.allbinary.business.category.properties.root.store.RootStoreCategoryProperties")
    initRootStoreCategoryProperties(result, transformInfoInterface, categoryPropertiesHashMap)

method initPath*(this: RootStoreCategoryProperties) {.base.} =
        let transformInfoHttpStoreInterface: TransformInfoHttpInterface = TransformInfoHttpInterface(JObject(this.transformInfoInterface))
        let storeFrontInterface: StoreFrontInterface = StoreFrontFactory.getInstance(transformInfoHttpStoreInterface.getStoreName())
        let postPath: string = jstr(storeFrontInterface.getCurrentHostNamePath()) & jstr(storeFrontInterface.getCategoryPath())
        let httpServletRequest: HttpServletRequest = HttpServletRequest(JObject(transformInfoHttpStoreInterface.getPageContext().getRequest()))
        this.webAppAbPath = newAbPath(jstr(httpServletRequest.getContextPath()) & jstr(postPath), StringUtil.getInstance().EMPTY_STRING)
        this.setRootFilePath(newAbPath(jstr(URLGLOBALS.getMainPath()) & jstr(postPath), StringUtil.getInstance().EMPTY_STRING))

method isRealRoot*(this: RootStoreCategoryProperties): bool {.base, discardable.} =
        return this.isRealRoot

method isRoot*(this: RootStoreCategoryProperties): bool {.base, discardable.} =
        return true

method getKey*(this: RootStoreCategoryProperties): JObject {.base, discardable.} =
        return JObject(JObject(this.getValue()))

method setPath*(this: RootStoreCategoryProperties, path: AbPath) {.base.} =
        this.abPath = path

method setRootFilePath*(this: RootStoreCategoryProperties, value: AbPath) =
        this.fileAbPath = value

method getRootFilePath*(this: RootStoreCategoryProperties): AbPath {.discardable.} =
        return this.fileAbPath

method getValue*(this: RootStoreCategoryProperties): string {.base, discardable.} =
        return this.category

method getWebAppPath*(this: RootStoreCategoryProperties): AbPath {.base, discardable.} =
        return this.webAppAbPath

method getPath*(this: RootStoreCategoryProperties, categoryHierarchyInterface: CategoryHierarchyInterface): AbPath {.base, discardable.} =
        return this.abPath

method getFileName*(this: RootStoreCategoryProperties): string {.base, discardable.} =
        return jstr(jstr(this.getValue()) & jstr(AbPathData.getInstance().EXTENSION_SEP)) & jstr(CategoryData.getInstance().UNCRYPTED_EXTENSION)

method setValue*(this: RootStoreCategoryProperties, value: string) {.base.} =
        this.category = value

method isValid*(this: RootStoreCategoryProperties): bool {.base, discardable.} =
        return true

method toHashMap*(this: RootStoreCategoryProperties): HashMap {.base, discardable.} =
        let categoryHashMap: HashMap = StdUtil.getInstance().createHashMap()
        categoryHashMap.put(CategoryData.getInstance().NAME, this.getValue())
        return categoryHashMap

method toVector*(this: RootStoreCategoryProperties): BasicArrayList {.base, discardable.} =
        var categoryVector: BasicArrayList = newBasicArrayListD()
        categoryVector.add(this.getValue())
        return categoryVector

method toValidationInfoDoc*(this: RootStoreCategoryProperties): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: RootStoreCategoryProperties, document: Document): Node {.base, discardable.} =
        return nil

method validationInfo*(this: RootStoreCategoryProperties): string {.base, discardable.} =
        return ""

method log*(this: RootStoreCategoryProperties) {.base.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY):
            this.logUtil.putF(newStringMaker().append("filePath = ").append(this.fileAbPath.toString()).append("\npath = ").append(this.abPath.toString()).append("\ncategory = ").append(this.category).toString(), this, "log()")

