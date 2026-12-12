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
import java/lang/Integer as IntegerModule
export IntegerModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/category/CategoryInterface as CategoryInterfaceModule
export CategoryInterfaceModule
import org/allbinary/business/category/hierarchy/CategoryHierarchyInterface as CategoryHierarchyInterfaceModule
export CategoryHierarchyInterfaceModule

type
    CategoryHierarchy* = ref object of CategoryHierarchyInterface
        rootCategoryInterface*: CategoryInterface
        parentCategoryInterface*: CategoryInterface
        level*: int32

proc newCategoryHierarchy*(rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface): CategoryHierarchy
proc newCategoryHierarchy*(rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, level: int32): CategoryHierarchy
proc newCategoryHierarchy*(rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPropertiesHashMap: HashMap): CategoryHierarchy
proc initCategoryHierarchy*(this: CategoryHierarchy, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface)
proc initCategoryHierarchy*(this: CategoryHierarchy, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, level: int32)
proc initCategoryHierarchy*(this: CategoryHierarchy, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPropertiesHashMap: HashMap)
method getLevel*(this: CategoryHierarchy): int32 {.discardable.}
method getLevelString*(this: CategoryHierarchy): string {.discardable.}
method setLevel*(this: CategoryHierarchy, level: int32)
method setParent*(this: CategoryHierarchy, categoryInterface: CategoryInterface)
method setRoot*(this: CategoryHierarchy, categoryInterface: CategoryInterface)
method getRoot*(this: CategoryHierarchy): CategoryInterface {.discardable.}
method getParent*(this: CategoryHierarchy): CategoryInterface {.discardable.}

import org/allbinary/business/category/CategoryData as CategoryDataModule
export CategoryDataModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule


# Java field initializers run after the base initializer
proc initFieldsCategoryHierarchy(this: CategoryHierarchy) =
    
    
    
    discard

proc initCategoryHierarchy*(this: CategoryHierarchy, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface) =
        this.initFieldsCategoryHierarchy()
        this.level = 0
        this.setRoot(rootCategoryInterface)
        this.setParent(parentCategoryInterface)

proc newCategoryHierarchy*(rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface): CategoryHierarchy =
    result = jnewNamed(CategoryHierarchy(), "org.allbinary.business.category.hierarchy.CategoryHierarchy")
    initCategoryHierarchy(result, rootCategoryInterface, parentCategoryInterface)

proc initCategoryHierarchy*(this: CategoryHierarchy, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, level: int32) =
        this.initFieldsCategoryHierarchy()
        this.level = level
        this.setRoot(rootCategoryInterface)
        this.setParent(parentCategoryInterface)

proc newCategoryHierarchy*(rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, level: int32): CategoryHierarchy =
    result = jnewNamed(CategoryHierarchy(), "org.allbinary.business.category.hierarchy.CategoryHierarchy")
    initCategoryHierarchy(result, rootCategoryInterface, parentCategoryInterface, level)

proc initCategoryHierarchy*(this: CategoryHierarchy, rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPropertiesHashMap: HashMap) =
        this.initFieldsCategoryHierarchy()
        var levelString: string = StringUtil.getInstance().getNonNull(jCastString(categoryPropertiesHashMap.get(CategoryData.getInstance().LEVEL)))
        this.level = jValueOfInt(levelString).intValue()
        this.setRoot(rootCategoryInterface)
        this.setParent(parentCategoryInterface)

proc newCategoryHierarchy*(rootCategoryInterface: CategoryInterface, parentCategoryInterface: CategoryInterface, categoryPropertiesHashMap: HashMap): CategoryHierarchy =
    result = jnewNamed(CategoryHierarchy(), "org.allbinary.business.category.hierarchy.CategoryHierarchy")
    initCategoryHierarchy(result, rootCategoryInterface, parentCategoryInterface, categoryPropertiesHashMap)

method getLevel*(this: CategoryHierarchy): int32 {.discardable.} =
        return this.level

method getLevelString*(this: CategoryHierarchy): string {.discardable.} =
        return jstr(this.level)

method setLevel*(this: CategoryHierarchy, level: int32) =
        this.level = level

method setParent*(this: CategoryHierarchy, categoryInterface: CategoryInterface) =
        this.parentCategoryInterface = categoryInterface

method setRoot*(this: CategoryHierarchy, categoryInterface: CategoryInterface) =
        this.rootCategoryInterface = categoryInterface

method getRoot*(this: CategoryHierarchy): CategoryInterface {.discardable.} =
        return this.rootCategoryInterface

method getParent*(this: CategoryHierarchy): CategoryInterface {.discardable.} =
        return this.parentCategoryInterface

