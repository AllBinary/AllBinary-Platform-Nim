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
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/category/hierarchy/CategoryHierarchyInterface as CategoryHierarchyInterfaceModule
export CategoryHierarchyInterfaceModule
import org/allbinary/business/category/properties/CategoryPropertiesInterface as CategoryPropertiesInterfaceModule
export CategoryPropertiesInterfaceModule
import org/allbinary/data/tables/TableMappingInterface as TableMappingInterfaceModule
export TableMappingInterfaceModule
import org/allbinary/logic/control/validate/ValidationInterface as ValidationInterfaceModule
export ValidationInterfaceModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule

type
    CategoryInterface* = ref object of TableMappingInterface

converter jAsValidationInterface*(value: CategoryInterface): ValidationInterface = cast[ValidationInterface](value)
proc newCategoryInterface*(): CategoryInterface = CategoryInterface()



method getChildNodes*(this: CategoryInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getChildNodes")

method addChildProperty*(this: CategoryInterface, categoryPropertiesInterface: CategoryPropertiesInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "addChildProperty")

method addChild*(this: CategoryInterface, categoryInterface: CategoryInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "addChild")

method removeChild*(this: CategoryInterface, categoryInterface: CategoryInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "removeChild")

method isLeaf*(this: CategoryInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isLeaf")

method getProperties*(this: CategoryInterface): CategoryPropertiesInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getProperties")

method setProperties*(this: CategoryInterface, categoryPropertiesInterface: CategoryPropertiesInterface) {.base.} =
        raise newJException("AbstractMethodError", "setProperties")

method getHierarchy*(this: CategoryInterface): CategoryHierarchyInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getHierarchy")

method setHierarchy*(this: CategoryInterface, categoryHierarchyInterface: CategoryHierarchyInterface) {.base.} =
        raise newJException("AbstractMethodError", "setHierarchy")

method getPath*(this: CategoryInterface): AbPath {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPath")

method getFilePath*(this: CategoryInterface): AbPath {.base, discardable.} =
        raise newJException("AbstractMethodError", "getFilePath")

method getWebAppPath*(this: CategoryInterface): AbPath {.base, discardable.} =
        raise newJException("AbstractMethodError", "getWebAppPath")

method getRootFilePath*(this: CategoryInterface): AbPath {.base, discardable.} =
        raise newJException("AbstractMethodError", "getRootFilePath")

method log*(this: CategoryInterface) {.base.} =
        raise newJException("AbstractMethodError", "log")

