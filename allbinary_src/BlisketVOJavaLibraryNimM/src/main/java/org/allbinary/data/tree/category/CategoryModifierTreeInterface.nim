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
# package org.allbinary.data.tree.category

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/category/CategoryInterface as CategoryInterfaceModule
export CategoryInterfaceModule

type
    CategoryModifierTreeInterface* = ref object of JObject

proc newCategoryModifierTreeInterface*(): CategoryModifierTreeInterface = CategoryModifierTreeInterface()



method insert*(this: CategoryModifierTreeInterface, parentCategoryInterface: CategoryInterface, newChildCategoryInterface: CategoryInterface) {.base.} =
        raise newJException("AbstractMethodError", "insert")

method delete*(this: CategoryModifierTreeInterface, parentCategoryInterface: CategoryInterface, newChildCategoryInterface: CategoryInterface) {.base.} =
        raise newJException("AbstractMethodError", "delete")

