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
import org/allbinary/business/category/hierarchy/CategoryHierarchyInterface as CategoryHierarchyInterfaceModule
export CategoryHierarchyInterfaceModule
import org/allbinary/data/tables/TableMappingInterface as TableMappingInterfaceModule
export TableMappingInterfaceModule
import org/allbinary/logic/control/validate/ValidationInterface as ValidationInterfaceModule
export ValidationInterfaceModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule

type
    CategoryPropertiesInterface* = ref object of TableMappingInterface

converter jAsValidationInterface*(value: CategoryPropertiesInterface): ValidationInterface = cast[ValidationInterface](value)
proc newCategoryPropertiesInterface*(): CategoryPropertiesInterface = CategoryPropertiesInterface()



method setValue*(this: CategoryPropertiesInterface, value: string) {.base.} =
        raise newJException("AbstractMethodError", "setValue")

method getValue*(this: CategoryPropertiesInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getValue")

method getWebAppPath*(this: CategoryPropertiesInterface): AbPath {.base, discardable.} =
        raise newJException("AbstractMethodError", "getWebAppPath")

method getPath*(this: CategoryPropertiesInterface, categoryHierarchyInterface: CategoryHierarchyInterface): AbPath {.base, discardable.} =
        raise newJException("AbstractMethodError", "getPath")

method getFileName*(this: CategoryPropertiesInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getFileName")

method isRoot*(this: CategoryPropertiesInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isRoot")

method isRealRoot*(this: CategoryPropertiesInterface): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "isRealRoot")

