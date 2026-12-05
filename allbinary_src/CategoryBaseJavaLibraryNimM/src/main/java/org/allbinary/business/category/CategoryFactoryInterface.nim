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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/category/CategoryInterface as CategoryInterfaceModule
export CategoryInterfaceModule

type
    CategoryFactoryInterface* = ref object of JObject

proc newCategoryFactoryInterface*(): CategoryFactoryInterface = CategoryFactoryInterface()



method getRootInstance*(this: CategoryFactoryInterface): CategoryInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getRootInstance")

method getRootInstance*(this: CategoryFactoryInterface, categoryPath: AbPath): CategoryInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getRootInstance")

method getRootInstanceFromNode*(this: CategoryFactoryInterface, node: Node): CategoryInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getRootInstanceFromNode")

method getInstance*(this: CategoryFactoryInterface, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, name: string): CategoryInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInstance")

method getInstance*(this: CategoryFactoryInterface, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, node: Node): CategoryInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInstance")

method getInstance*(this: CategoryFactoryInterface, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPropertiesHashMap: HashMap): CategoryInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getInstance")

