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
# package org.allbinary.business.user.modules.admin.configuration

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/business/context/configuration/ContextConfigurationInterface as ContextConfigurationInterfaceModule
export ContextConfigurationInterfaceModule

type
    AdminConfigurationInterface* = ref object of JObject

proc newAdminConfigurationInterface*(): AdminConfigurationInterface = AdminConfigurationInterface()



method write*(this: AdminConfigurationInterface) {.base.} =
        raise newJException("AbstractMethodError", "write")

method getContextConfigurationInterface*(this: AdminConfigurationInterface): ContextConfigurationInterface {.base, discardable.} =
        raise newJException("AbstractMethodError", "getContextConfigurationInterface")

method setContextConfigurationInterface*(this: AdminConfigurationInterface, contextConfigurationInterface: ContextConfigurationInterface) {.base.} =
        raise newJException("AbstractMethodError", "setContextConfigurationInterface")

