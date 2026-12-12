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
# package org.allbinary.business.category.properties.root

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
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/category/properties/root/RootCategoryPropertiesInterface as RootCategoryPropertiesInterfaceModule
export RootCategoryPropertiesInterfaceModule

type
    RootCategoryPropertiesAbstract* = ref object of RootCategoryPropertiesInterface
        category*: string
        fileName*: string

proc newRootCategoryPropertiesAbstract*(): RootCategoryPropertiesAbstract
proc initRootCategoryPropertiesAbstract*(this: RootCategoryPropertiesAbstract)
method getKey*(this: RootCategoryPropertiesAbstract): JObject {.base, discardable.}
method getValue*(this: RootCategoryPropertiesAbstract): string {.base, discardable.}
method setValue*(this: RootCategoryPropertiesAbstract, value: string) {.base.}
method setRootFilePath*(this: RootCategoryPropertiesAbstract, value: AbPath)
method setRootFilePath*(this: RootCategoryPropertiesAbstract, value: string)
method getRootFilePath*(this: RootCategoryPropertiesAbstract): AbPath {.discardable.}
method isRealRoot*(this: RootCategoryPropertiesAbstract): bool {.base, discardable.}
method isRoot*(this: RootCategoryPropertiesAbstract): bool {.base, discardable.}
method getWebAppPath*(this: RootCategoryPropertiesAbstract, categoryHierarchyInterface: CategoryHierarchyInterface): string {.base, discardable.}
method getPath*(this: RootCategoryPropertiesAbstract, categoryHierarchyInterface: CategoryHierarchyInterface): AbPath {.base, discardable.}
method getFileName*(this: RootCategoryPropertiesAbstract): string {.base, discardable.}
method isValid*(this: RootCategoryPropertiesAbstract): bool {.base, discardable.}
method toHashMap*(this: RootCategoryPropertiesAbstract): HashMap {.base, discardable.}
method toVector*(this: RootCategoryPropertiesAbstract): BasicArrayList {.base, discardable.}
method toValidationInfoDoc*(this: RootCategoryPropertiesAbstract): Document {.base, discardable.}
method toValidationInfoNode*(this: RootCategoryPropertiesAbstract, document: Document): Node {.base, discardable.}
method validationInfo*(this: RootCategoryPropertiesAbstract): string {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/category/CategoryData as CategoryDataModule
export CategoryDataModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule


# Java field initializers run after the base initializer
proc initFieldsRootCategoryPropertiesAbstract(this: RootCategoryPropertiesAbstract) =
    this.category = CategoryData.getInstance().ROOTCATEGORY
    this.fileName = jstr(jstr(this.category) & jstr(AbPathData.getInstance().EXTENSION_SEP)) & jstr(CategoryData.getInstance().UNCRYPTED_EXTENSION)
    discard

proc initRootCategoryPropertiesAbstract*(this: RootCategoryPropertiesAbstract) =
        this.initFieldsRootCategoryPropertiesAbstract()
        discard

proc newRootCategoryPropertiesAbstract*(): RootCategoryPropertiesAbstract =
    result = jnewNamed(RootCategoryPropertiesAbstract(), "org.allbinary.business.category.properties.root.RootCategoryPropertiesAbstract")
    initRootCategoryPropertiesAbstract(result)

method getKey*(this: RootCategoryPropertiesAbstract): JObject {.base, discardable.} =
        return JObject(JObject(this.getValue()))

method getValue*(this: RootCategoryPropertiesAbstract): string {.base, discardable.} =
        return this.category

method setValue*(this: RootCategoryPropertiesAbstract, value: string) {.base.} =
        raise newJException("Exception", "No Value Allowed")

method setRootFilePath*(this: RootCategoryPropertiesAbstract, value: AbPath) =
        raise newJException("RuntimeException", "")

method setRootFilePath*(this: RootCategoryPropertiesAbstract, value: string) =
        raise newJException("Exception", "No Value Allowed")

method getRootFilePath*(this: RootCategoryPropertiesAbstract): AbPath {.discardable.} =
        raise newJException("Exception", "No Value Allowed")

method isRealRoot*(this: RootCategoryPropertiesAbstract): bool {.base, discardable.} =
        raise newJException("Exception", "No A Real Root")

method isRoot*(this: RootCategoryPropertiesAbstract): bool {.base, discardable.} =
        raise newJException("Exception", "Root but not implemented")

method getWebAppPath*(this: RootCategoryPropertiesAbstract, categoryHierarchyInterface: CategoryHierarchyInterface): string {.base, discardable.} =
        raise newJException("Exception", "Not Root")

method getPath*(this: RootCategoryPropertiesAbstract, categoryHierarchyInterface: CategoryHierarchyInterface): AbPath {.base, discardable.} =
        return AbPath.createAbPath()

method getFileName*(this: RootCategoryPropertiesAbstract): string {.base, discardable.} =
        return this.fileName

method isValid*(this: RootCategoryPropertiesAbstract): bool {.base, discardable.} =
        return true

method toHashMap*(this: RootCategoryPropertiesAbstract): HashMap {.base, discardable.} =
        var categoryHashMap: HashMap = StdUtil.getInstance().createHashMap()
        categoryHashMap.put(CategoryData.getInstance().NAME, this.category)
        return categoryHashMap

method toVector*(this: RootCategoryPropertiesAbstract): BasicArrayList {.base, discardable.} =
        var categoryVector: BasicArrayList = newBasicArrayListD()
        categoryVector.add(this.category)
        return categoryVector

method toValidationInfoDoc*(this: RootCategoryPropertiesAbstract): Document {.base, discardable.} =
        return nil

method toValidationInfoNode*(this: RootCategoryPropertiesAbstract, document: Document): Node {.base, discardable.} =
        return nil

method validationInfo*(this: RootCategoryPropertiesAbstract): string {.base, discardable.} =
        return ""

