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
# package org.allbinary.business.user.role

{.warning[UnusedImport]: off.}
import allbinary_java

type
    BasicUserRoleData* = ref object of JObject

proc newBasicUserRoleData*(): BasicUserRoleData
proc initBasicUserRoleData*(this: BasicUserRoleData)

var BasicUserRoleData_NAMEValue: string
var BasicUserRoleData_NAMESet = false
var BasicUserRoleData_NAMEFailed = false
proc NAME*(t: typedesc[BasicUserRoleData]): string =
    if not BasicUserRoleData_NAMESet:
        BasicUserRoleData_NAMESet = true
        try:
            BasicUserRoleData_NAMEValue = "BASIC_USER_ROLE_NAME"
        except JException:
            BasicUserRoleData_NAMEFailed = true
            raise
    elif BasicUserRoleData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class BasicUserRoleData")
    BasicUserRoleData_NAMEValue



proc initBasicUserRoleData*(this: BasicUserRoleData) =
        discard
        discard

proc newBasicUserRoleData*(): BasicUserRoleData =
    result = jnewNamed(BasicUserRoleData(), "org.allbinary.business.user.role.BasicUserRoleData")
    initBasicUserRoleData(result)

