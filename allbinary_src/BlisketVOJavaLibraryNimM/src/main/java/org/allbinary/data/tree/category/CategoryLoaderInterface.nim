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
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/data/tree/category/CategoryModifierTreeInterface as CategoryModifierTreeInterfaceModule
export CategoryModifierTreeInterfaceModule

type
    CategoryLoaderInterface* = ref object of CategoryModifierTreeInterface

proc newCategoryLoaderInterface*(): CategoryLoaderInterface = CategoryLoaderInterface()



method getDoc*(this: CategoryLoaderInterface, categoryInterface: CategoryInterface): Document {.base, discardable.} =
        raise newJException("AbstractMethodError", "getDoc")

method get*(this: CategoryLoaderInterface, categoryInterface: CategoryInterface): CategoryInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "get")

method getAll*(this: CategoryLoaderInterface, categoryInterface: CategoryInterface): CategoryInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getAll")

