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

type
    AdminConfigurationData* = ref object of JObject

proc newAdminConfigurationData*(): AdminConfigurationData

var AdminConfigurationData_CONTEXTNAMEValue: string
var AdminConfigurationData_CONTEXTNAMESet = false
var AdminConfigurationData_CONTEXTNAMEFailed = false
proc CONTEXTNAME*(t: typedesc[AdminConfigurationData]): string =
    if not AdminConfigurationData_CONTEXTNAMESet:
        AdminConfigurationData_CONTEXTNAMESet = true
        try:
            AdminConfigurationData_CONTEXTNAMEValue = "Admin"
        except JException:
            AdminConfigurationData_CONTEXTNAMEFailed = true
            raise
    elif AdminConfigurationData_CONTEXTNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class AdminConfigurationData")
    AdminConfigurationData_CONTEXTNAMEValue



proc initAdminConfigurationData*(this: AdminConfigurationData) =
    discard

proc newAdminConfigurationData*(): AdminConfigurationData =
    result = jnewNamed(AdminConfigurationData(), "org.allbinary.business.user.modules.admin.configuration.AdminConfigurationData")
    initAdminConfigurationData(result)

