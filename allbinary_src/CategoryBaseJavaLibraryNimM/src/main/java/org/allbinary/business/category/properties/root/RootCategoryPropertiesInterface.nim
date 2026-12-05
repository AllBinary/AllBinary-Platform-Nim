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
import org/allbinary/logic/io/path/AbPath as AbPathModule
export AbPathModule

type
    RootCategoryPropertiesInterface* = ref object of JObject

proc newRootCategoryPropertiesInterface*(): RootCategoryPropertiesInterface = RootCategoryPropertiesInterface()



method setRootFilePath*(this: RootCategoryPropertiesInterface, value: AbPath) {.base.} =
        raise newJException("AbstractMethodError", "setRootFilePath")

method getRootFilePath*(this: RootCategoryPropertiesInterface): AbPath {.base, discardable.} =
        raise newJException("AbstractMethodError", "getRootFilePath")

