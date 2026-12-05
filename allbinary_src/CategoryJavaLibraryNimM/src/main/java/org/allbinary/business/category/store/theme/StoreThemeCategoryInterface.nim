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
# package org.allbinary.business.category.store.theme

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/business/category/CategoryInterface as CategoryInterfaceModule
export CategoryInterfaceModule
import org/allbinary/data/tables/TableMappingInterface as TableMappingInterfaceModule
export TableMappingInterfaceModule
import org/allbinary/logic/control/validate/ValidationInterface as ValidationInterfaceModule
export ValidationInterfaceModule
import org/allbinary/logic/visual/theme/ThemeValidation as ThemeValidationModule
export ThemeValidationModule
import org/allbinary/logic/visual/transform/info/CompositeTransformInfoInterface as CompositeTransformInfoInterfaceModule
export CompositeTransformInfoInterfaceModule

type
    StoreThemeCategoryInterface* = ref object of CategoryInterface

converter jAsValidationInterface*(value: StoreThemeCategoryInterface): ValidationInterface = cast[ValidationInterface](value)
converter jAsCompositeTransformInfoInterface*(value: StoreThemeCategoryInterface): CompositeTransformInfoInterface = cast[CompositeTransformInfoInterface](value)
proc newStoreThemeCategoryInterface*(): StoreThemeCategoryInterface = StoreThemeCategoryInterface()



method addTheme*(this: StoreThemeCategoryInterface, themeValidation: ThemeValidation) {.base.} =
        raise newJException("AbstractMethodError", "addTheme")

method getThemes*(this: StoreThemeCategoryInterface): BasicArrayList {.base, discardable.} =
        raise newJException("AbstractMethodError", "getThemes")

