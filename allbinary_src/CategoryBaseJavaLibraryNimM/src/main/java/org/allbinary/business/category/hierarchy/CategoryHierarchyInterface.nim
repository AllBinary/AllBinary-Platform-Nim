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
# package org.allbinary.business.category.hierarchy

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/category/CategoryInterface as CategoryInterfaceModule
export CategoryInterfaceModule

type
    CategoryHierarchyInterface* = ref object of JObject

proc newCategoryHierarchyInterface*(): CategoryHierarchyInterface = CategoryHierarchyInterface()



method getLevel*(this: CategoryHierarchyInterface): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "getLevel")

method getLevelString*(this: CategoryHierarchyInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getLevelString")

method getRoot*(this: CategoryHierarchyInterface): CategoryInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getRoot")

method getParent*(this: CategoryHierarchyInterface): CategoryInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getParent")

method setLevel*(this: CategoryHierarchyInterface, level: int32) {.base.} =
        raise newJException("AbstractMethodError", "setLevel")

method setRoot*(this: CategoryHierarchyInterface, categoryInterface: CategoryInterface) {.base.} =
        raise newJException("AbstractMethodError", "setRoot")

method setParent*(this: CategoryHierarchyInterface, categoryInterface: CategoryInterface) {.base.} =
        raise newJException("AbstractMethodError", "setParent")

