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
# package org.allbinary.input.automation.module.generic.configuration

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/input/automation/module/generic/configuration/profile/GenericProfile as GenericProfileModule
export GenericProfileModule

type
    GenericModuleConfigurationInterface* = ref object of JObject

proc newGenericModuleConfigurationInterface*(): GenericModuleConfigurationInterface = GenericModuleConfigurationInterface()



method getSelectedGenericProfile*(this: GenericModuleConfigurationInterface): GenericProfile {.base, discardable.} =
        raise newJException("AbstractMethodError", "getSelectedGenericProfile")

method setSelectedGenericProfile*(this: GenericModuleConfigurationInterface, selectedGenericProfile: GenericProfile) {.base.} =
        raise newJException("AbstractMethodError", "setSelectedGenericProfile")

